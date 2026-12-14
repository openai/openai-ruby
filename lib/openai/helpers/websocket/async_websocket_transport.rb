# frozen_string_literal: true

module OpenAI
  module WebSocket
    # Product-neutral transport backed by the optional async-websocket gem.
    #
    # @api private
    class AsyncWebSocketTransport
      REDACTED_HEADER_VALUE = "[REDACTED]"
      private_constant :REDACTED_HEADER_VALUE

      # Preserve real header fields for the wire while presenting a safe snapshot to
      # Protocol::HTTP1 tracing, which calls #to_h before writing the request.
      class TraceSafeHeaderFields
        include Enumerable

        def initialize(fields)
          @fields = fields.to_a.freeze
        end

        def each(&block) = @fields.each(&block)

        def to_h
          @fields.to_h do |name, value|
            safe_value = if OpenAI::Internal::Logging.sensitive_header?(name)
              REDACTED_HEADER_VALUE
            else
              value
            end

            [name, safe_value]
          end
        end
      end

      private_constant :TraceSafeHeaderFields

      module TraceSafeHeaders
        def header(&block)
          return super(&block) if block

          TraceSafeHeaderFields.new(super)
        end
      end

      private_constant :TraceSafeHeaders

      # HTTP/1 tracing observes the request target passed to #write_request.
      # Keep that target redacted while restoring the real target only at the
      # private connection's first serialized request-line boundary.
      class TraceSafeRequestStream
        def initialize(stream, trace_request_line:, wire_request_line:)
          @stream = stream
          @trace_request_line = trace_request_line
          @wire_request_line = wire_request_line
          @first_write = true
        end

        def write(data)
          if @first_write
            @first_write = false
            unless data == @trace_request_line
              raise IOError, "Unexpected WebSocket request-line serialization."
            end

            data = @wire_request_line
          end

          @stream.write(data)
        end
      end

      private_constant :TraceSafeRequestStream

      module TraceSafeRequestWriter
        def write_request(authority, method, target, version, headers)
          trace_target = OpenAI::Internal::Logging.safe_websocket_target(
            target,
            sensitive_query_parameter: @sensitive_query_parameter
          )
          return super if trace_target == target

          original_stream = @stream
          @stream = TraceSafeRequestStream.new(
            original_stream,
            trace_request_line: "#{method} #{trace_target} #{version}\r\n",
            wire_request_line: "#{method} #{target} #{version}\r\n"
          )

          begin
            super(authority, method, trace_target, version, headers)
          ensure
            @stream = original_stream
          end
        end
      end

      private_constant :TraceSafeRequestWriter

      class TraceSafeProtocol
        def initialize(protocol, sensitive_query_parameter:)
          @protocol = protocol
          @sensitive_query_parameter = sensitive_query_parameter
        end

        def client(peer, **options)
          @protocol.client(peer, **options).tap do |client|
            client.extend(TraceSafeRequestWriter)
            client.instance_variable_set(:@sensitive_query_parameter, @sensitive_query_parameter)
          end
        end

        def to_s = @protocol.to_s
      end

      private_constant :TraceSafeProtocol

      # Async's ordinary framer close flushes buffered output. Exceptional cleanup
      # must instead close the raw socket first, then release the acquired pool slot.
      module AbortableFramer
        def abort
          stream = @stream
          pool = @pool
          connection = @connection
          @pool = nil
          @connection = nil

          begin
            io = stream.to_io
            io.close unless io.closed?
          ensure
            pool&.release(connection)
          end
        end
      end

      private_constant :AbortableFramer

      # Configure the native TLS context used by secure WebSockets.
      # Peer and hostname verification and HTTP/1.1 ALPN remain SDK-owned.
      def initialize(
        product_name:,
        error_class:,
        error_factory:,
        dependency_message: nil,
        sensitive_query_parameter: nil,
        &tls_configurator
      )
        @product_name = product_name
        @error_class = error_class
        @error_factory = error_factory
        @dependency_message = dependency_message
        @sensitive_query_parameter = sensitive_query_parameter
        @tls_configurator = tls_configurator
      end

      class Socket
        # @api private
        def initialize(connection, url:, error_factory:)
          @connection = connection
          @url = url
          @error_factory = error_factory
          @aborted = false
          @writers = {}
        end

        def read
          @connection.read
        rescue StandardError => e
          error = @error_factory.call(url: @url, cause: e)
          # The factory retains explicit diagnostics; do not render them as a
          # native exception chain, which can include payloads or credentials.
          raise error, cause: nil
        end

        def write(message)
          @writers[Fiber.current] = Fiber.scheduler
          @connection.write(message)
          @connection.flush
        rescue StandardError => e
          error = @error_factory.call(url: @url, cause: e)
          raise error, cause: nil
        ensure
          @writers.delete(Fiber.current)
        end

        def close(code: 1000, reason: "")
          @connection.close(code, reason)
        rescue StandardError => e
          error = @error_factory.call(url: @url, cause: e)
          raise error, cause: nil
        end

        # @api private
        def abort
          return if @aborted

          framer = @connection.framer
          framer.extend(AbortableFramer) unless framer.respond_to?(:abort)
          framer.abort
          @aborted = true
          # Ruby 3.3 and 3.4 may leave a congested write parked in io_wait
          # after close. Wake only fibers still writing on this socket.
          scheduler = Fiber.scheduler
          if scheduler.respond_to?(:raise)
            @writers.keys.each do |writer|
              next if writer == Fiber.current || !@writers[writer].equal?(scheduler)
              scheduler.raise writer, IOError, "WebSocket aborted"
            end
          end

        rescue StandardError => e
          error = @error_factory.call(url: @url, cause: e)
          raise error, cause: nil
        end

        # @api private
        def aborted? = @aborted

        def closed? = @aborted || @connection.closed?
      end

      def open(url:, headers:, timeout:, **endpoint_options)
        load_dependencies(url)
        connect_options = negotiation_options(endpoint_options)

        # Proxy credentials belong only on the CONNECT request assembled from
        # proxy configuration. Never forward a caller-supplied value to the
        # origin handshake. The transport also owns extension negotiation.
        headers = headers.reject do |name, _value|
          name.to_s.casecmp?("proxy-authorization") || name.to_s.casecmp?("sec-websocket-extensions")
        end

        # Classic WebSocket negotiation uses HTTP/1.1. Pinning ALPN also avoids an
        # HTTP/2 selection on servers that advertise both protocols.
        options = {
          alpn_protocols: ::Async::HTTP::Protocol::HTTP11.names,
          **endpoint_options
        }
        if url.scheme == "wss" || @tls_configurator
          options[:ssl_context] = build_tls_context(url)
        end

        # Async traces the pooled endpoint separately from the HTTP request line.
        # Keep the actual request target out of that endpoint's diagnostic state.
        request_url = url.normalize
        request_target = request_url.path
        request_target = "/" if request_target.empty?
        request_target = "#{request_target}?#{url.query}" if url.query

        endpoint_url = url.dup
        endpoint_url.user = nil
        endpoint_url.password = nil
        endpoint_url.path = "/"
        endpoint_url.query = nil
        endpoint_url.fragment = nil

        endpoint = ::Async::HTTP::Endpoint.parse(endpoint_url.to_s, **options)
        proxy_client = nil
        if (proxy = proxy_uri(url))
          proxy_endpoint = ::Async::HTTP::Endpoint.parse(proxy_url(proxy).to_s)
          proxy_client = ::Async::HTTP::Client.open(proxy_endpoint)
          tunnel = ::Async::HTTP::Proxy.new(
            proxy_client,
            authority(url, include_default_port: true),
            trace_safe_headers(proxy_headers(proxy))
          )
          endpoint = tunnel.wrap_endpoint(endpoint)
        end

        block_error = nil
        # Keep the request timeout scoped to WebSocket negotiation. Endpoint timeouts
        # remain installed on the socket and would otherwise terminate healthy idle
        # sessions after the ordinary HTTP request timeout.
        ::Kernel.Sync() do
          client_options = {
            protocol: TraceSafeProtocol.new(
              endpoint.protocol,
              sensitive_query_parameter: @sensitive_query_parameter
            )
          }

          client = nil
          connection = nil
          socket = nil
          begin
            client = ::Async::WebSocket::Client.open(endpoint, **client_options)
            connection = negotiate(
              client,
              endpoint,
              request_target: request_target,
              headers: headers,
              timeout: timeout,
              connect_options: connect_options
            )
            socket = build_socket(connection, url: url)
            begin
              yield(socket)
            rescue StandardError => e
              block_error = e
              raise
            end

          ensure
            close_resources(
              connection,
              client,
              proxy_client,
              connection_aborted: socket&.aborted?,
              pending_error: $ERROR_INFO
            )
          end
        end

      rescue StandardError => e
        raise if @error_class === e
        raise if e.equal?(block_error)

        error = @error_factory.call(url: url, cause: e, http_status: handshake_status(e))
        raise error, cause: nil
      end

      # An unbounded reader must not implicitly opt into whole-message inflation.
      private def negotiation_options(_endpoint_options)
        {extensions: ::Protocol::WebSocket::Extensions::Client.new([])}
      end

      private def negotiate(client, endpoint, request_target:, headers:, timeout:, connect_options:)
        safe_headers = trace_safe_headers(headers)
        operation = lambda do
          client.connect(authority(endpoint.url), request_target, headers: safe_headers, **connect_options)
        end

        return operation.call if timeout.nil?

        ::Async::Task.current.with_timeout(timeout, &operation)
      end

      private def build_socket(connection, url:)
        Socket.new(connection, url: url, error_factory: @error_factory)
      end

      private def build_tls_context(url)
        unless url.scheme == "wss"
          raise ArgumentError, "TLS configuration requires a wss:// #{@product_name} endpoint"
        end

        context = OpenSSL::SSL::SSLContext.new
        @tls_configurator&.call(context)
        if context.verify_callback
          raise ArgumentError, "#{@product_name} WebSocket TLS configuration cannot set verify_callback"
        end

        context.set_params(verify_mode: OpenSSL::SSL::VERIFY_PEER)
        context.verify_hostname = true
        context.alpn_protocols = ::Async::HTTP::Protocol::HTTP11.names
        context
      end

      private def close_resources(connection, client, proxy_client, connection_aborted:, pending_error:)
        cleanup_error = nil
        resources = [client]
        # These tunnels belong to this connection. A peer may keep its read side
        # open after a failed TLS handshake, so retire them before draining the
        # proxy pool instead of waiting indefinitely for a remote EOF.
        resources.concat(proxy_client.pool.resources.keys) if proxy_client
        resources << proxy_client
        resources.unshift(connection) unless connection_aborted
        resources.compact.each do |resource|
          resource.close
        rescue StandardError => e
          cleanup_error ||= e
        end

        raise cleanup_error if pending_error.nil? && cleanup_error
      end

      private def load_dependencies(url)
        require("async/websocket/client")
        require("async/http/endpoint")
        require("async/http/proxy")

      rescue LoadError => e
        message = @dependency_message ||
          "#{@product_name} WebSockets require the `async-websocket` gem. " \
            "Add `gem \"async-websocket\"` to your Gemfile."
        error = @error_factory.call(url: url, message: message, cause: e)
        raise error, cause: nil
      end

      private def authority(url, include_default_port: false)
        host = url.hostname
        host = "[#{host}]" if host.include?(":")
        default_port = %w[https wss].include?(url.scheme) ? 443 : 80
        port = url.port || default_port
        return host if !include_default_port && port == default_port

        "#{host}:#{port}"
      end

      private def proxy_uri(url)
        policy_url = url.dup
        policy_url.scheme = {"ws" => "http", "wss" => "https"}.fetch(url.scheme, url.scheme)
        policy_url.find_proxy
      end

      private def proxy_url(proxy)
        unless %w[http https].include?(proxy.scheme) && proxy.hostname
          raise ArgumentError, "#{@product_name} WebSocket proxy must be an absolute HTTP or HTTPS URL"
        end

        proxy.dup.tap do |url|
          url.user = nil
          url.password = nil
        end
      end

      private def proxy_headers(proxy)
        return {} unless proxy.user

        user = URI::RFC2396_PARSER.unescape(proxy.user)
        password = URI::RFC2396_PARSER.unescape(proxy.password.to_s)
        {"proxy-authorization" => "Basic #{["#{user}:#{password}"].pack("m0")}"}
      end

      private def trace_safe_headers(headers)
        fields = ::Protocol::HTTP::Headers[headers].to_a
        trace_safe_headers_class.new(fields)
      end

      private def trace_safe_headers_class
        @trace_safe_headers_class ||= Class.new(::Protocol::HTTP::Headers) do
          include(TraceSafeHeaders)
        end
      end

      private def handshake_status(error)
        return unless error.is_a?(::Async::WebSocket::ConnectionError)

        error.response.status
      end
    end
  end
end
