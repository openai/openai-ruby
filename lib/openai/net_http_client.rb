# frozen_string_literal: true

require_relative "internal/read_io_adapter"
require "timeout"

module OpenAI
  # The SDK's pooled Net::HTTP implementation.
  #
  # Network operations from a non-blocking fiber cooperate with its active Ruby
  # Fiber scheduler, allowing concurrent requests and streams without occupying
  # one thread per request.
  #
  # Pass a block to configure each SDK-created connection before it is pooled
  # and started.
  class NetHTTPClient < HTTPClient
    # from the golang stdlib
    # https://github.com/golang/go/blob/c8eced8580028328fde7c03cbfcb720ce15b2358/src/net/http/transport.go#L49
    KEEP_ALIVE_TIMEOUT = 30

    # Bound idle origin retention without limiting concurrent destinations.
    MAX_IDLE_ORIGINS = 16
    private_constant :MAX_IDLE_ORIGINS

    DEFAULT_MAX_CONNECTIONS = [Etc.nprocessors, 99].max

    NETWORK_ERRORS = [
      EOFError,
      IOError,
      SocketError,
      SystemCallError,
      OpenSSL::SSL::SSLError,
      Net::HTTPBadResponse,
      Net::HTTPHeaderSyntaxError,
      Net::ProtocolError,
      (defined?(Zlib::Error) ? Zlib::Error : nil),
      ConnectionPool::PoolShuttingDownError
    ].compact.freeze
    private_constant :NETWORK_ERRORS

    class ConnectionConfigurationError < StandardError
      attr_reader :original

      def initialize(original)
        @original = original
        super()
      end
    end

    private_constant :ConnectionConfigurationError

    PooledConnection = Struct.new(:connection)
    private_constant :PooledConnection

    # @api private
    #
    # @param url [URI::Generic]
    #
    # @return [Net::HTTP]
    private def connect(url:)
      port = case [url.port, url.scheme]
      in [Integer, _]
        url.port
      in [nil, "http" | "ws"]
        Net::HTTP.http_default_port
      in [nil, "https" | "wss"]
        Net::HTTP.https_default_port
      end

      # A caller can edit the host in an error URL after this connection returns to the pool.
      Net::HTTP.new(url.host.dup, port).tap do
        _1.use_ssl = %w[https wss].include?(url.scheme)
        _1.keep_alive_timeout = KEEP_ALIVE_TIMEOUT
        _1.max_retries = 0

        (_1.cert_store = @cert_store) if _1.use_ssl?
      end
    end

    # @api private
    #
    # @param conn [Net::HTTP]
    # @param deadline [Float, nil]
    private def calibrate_socket_timeout(conn, deadline)
      timeout = deadline&.then { remaining_timeout(_1) }
      conn.open_timeout = conn.read_timeout = conn.write_timeout = conn.continue_timeout = timeout
    end

    # @api private
    #
    # @param deadline [Float, nil]
    # @return [Float]
    # @raise [Timeout::Error]
    private def remaining_timeout(deadline)
      timeout = deadline - OpenAI::Internal::Util.monotonic_secs
      raise Timeout::Error, "request timed out" unless timeout.positive?

      timeout
    end

    # @api private
    #
    # @param request [OpenAI::HTTPClient::Request]
    # @param blk [Proc]
    #
    # @yieldparam [String]
    # @return [Array(Net::HTTPGenericRequest, Proc)]
    private def build_request(request, &blk)
      method = request.method
      body = request.body
      req = Net::HTTPGenericRequest.new(
        method.to_s.upcase,
        !body.nil?,
        method != :head,
        URI(request.url.to_s)
      )

      request.headers.each { req[_1] = _2 }

      case body
      in nil
        req["content-length"] ||= 0 unless req["transfer-encoding"]
      in String
        req["content-length"] ||= body.bytesize.to_s unless req["transfer-encoding"]
        req.body_stream = OpenAI::Internal::Util::ReadIOAdapter.new(body, &blk)
      in StringIO
        req["content-length"] ||= [body.size - body.pos, 0].max.to_s unless req["transfer-encoding"]
        req.body_stream = OpenAI::Internal::Util::ReadIOAdapter.new(body, &blk)
      in Pathname | IO | Enumerator
        req["transfer-encoding"] ||= "chunked" unless req["content-length"]
        req.body_stream = OpenAI::Internal::Util::ReadIOAdapter.new(body, &blk)
      end

      [req, req.body_stream&.method(:close)]
    end

    # @api private
    #
    # @param url [URI::Generic]
    # @param deadline [Float, nil]
    # @param blk [Proc]
    #
    # @raise [Timeout::Error]
    # @yieldparam [Net::HTTP]
    private def with_pool(url, deadline:, &blk)
      origin = OpenAI::Internal::Util.uri_origin(url)
      pool = nil
      ::Thread.handle_interrupt(Object => :never) do
        @mutex.synchronize do
          pool = @pools[origin] ||= ConnectionPool.new(size: @size) { PooledConnection.new }
          # Count waiters too, so eviction cannot race a pending checkout.
          @pool_users[pool] += 1
          @idle_origins.delete(origin)
        end
      end

      checkout = lambda do |pooled_connection|
        if pooled_connection.connection.nil?
          connection = nil
          begin
            connection = connect(url: url)
            configure_connection(connection, url, deadline: deadline)
            pooled_connection.connection = connection
          ensure
            if pooled_connection.connection.nil?
              close_connection(connection) unless connection.nil?
              # Return the empty slot to the pool so a later checkout retries setup.
              # This also keeps compatibility with connection_pool 2.x.
            end
          end
        end

        blk.call(pooled_connection.connection, pooled_connection)
      end

      return pool.with(timeout: remaining_timeout(deadline), &checkout) if deadline

      checked_out = false
      begin
        pool.with do |pooled_connection|
          checked_out = true
          checkout.call(pooled_connection)
        end

      rescue ConnectionPool::TimeoutError
        retry unless checked_out
        raise
      end

    ensure
      if pool
        retired = @mutex.synchronize do
          @pool_users[pool] -= 1
          next unless @pool_users[pool].zero?

          @pool_users.delete(pool)
          # close may have replaced it
          next unless @pools[origin].equal?(pool)

          @idle_origins[origin] = true
          @pools.delete(@idle_origins.shift.first) if @idle_origins.size > MAX_IDLE_ORIGINS
        end
        # User-configured connections may block on finish. Never hold @mutex here.
        retired&.shutdown { |slot| close_connection(slot.connection) }
      end
    end

    # @api private
    #
    # @param connection [Net::HTTP]
    # @param url [URI::Generic]
    # @param deadline [Float, nil]
    # @return [void]
    private def configure_connection(connection, url, deadline:)
      remaining_timeout(deadline) unless deadline.nil?
      begin
        @connection_configurator&.call(connection)
      rescue StandardError => e
        raise ConnectionConfigurationError.new(e)
      end

      if connection.started?
        raise ArgumentError, "connection configuration must leave the connection unstarted"
      end

      expected_ssl = %w[https wss].include?(url.scheme)
      unless connection.use_ssl? == expected_ssl
        raise ArgumentError, "connection configuration must preserve TLS for the requested URL"
      end

      connection.max_retries = 0
      remaining_timeout(deadline) unless deadline.nil?
      nil
    end

    # @api private
    private def close_connection(connection)
      connection.finish if connection.started?
    rescue StandardError
      nil
    end

    # Closes current pooled connections. The client remains reusable and will
    # create fresh pools on subsequent requests.
    #
    # In-flight requests are allowed to finish before their connection closes.
    #
    # @return [void]
    def close
      pools = @mutex.synchronize do
        @idle_origins.clear
        current_pools = @pools
        @pools = {}
        current_pools
      end

      pools.each_value do |pool|
        pool.shutdown { |pooled_connection| close_connection(pooled_connection.connection) }
      end

      nil
    end

    # Executes a request using a pooled Net::HTTP connection.
    #
    # @param request [OpenAI::HTTPClient::Request]
    # @yieldparam connection [Net::HTTP] configured connection, before any network I/O
    # @return [OpenAI::HTTPClient::Response]
    def execute(request, &connection_validator)
      url = request.url
      deadline = request.timeout&.then { OpenAI::Internal::Util.monotonic_secs + _1 }

      req = nil
      finished = false
      request_may_have_been_sent = false

      enum = Enumerator.new do |y|
        next if finished

        with_pool(url, deadline: deadline) do |conn, pooled_connection|
          previously_started = conn.started?
          validation_complete = false
          begin
            connection_validator&.call(conn)

            if !previously_started && conn.started?
              raise ArgumentError, "connection validation must leave the connection unstarted"
            end

            expected_ssl = %w[https wss].include?(url.scheme)
            unless conn.use_ssl? == expected_ssl
              raise ArgumentError, "connection validation must preserve TLS for the requested URL"
            end

            validation_complete = true
          ensure
            unless validation_complete
              close_connection(conn)
              pooled_connection.connection = nil
            end
          end

          eof = false
          closing = nil
          ::Thread.handle_interrupt(Object => :never) do
            ::Thread.handle_interrupt(Object => :immediate) do
              req, closing = build_request(request) do
                calibrate_socket_timeout(conn, deadline)
              end

              calibrate_socket_timeout(conn, deadline)
              # Only a plain HTTP forward proxy receives the request itself.
              # Net::HTTP authenticates CONNECT separately before the TLS handshake.
              if req.key?("proxy-authorization") && (conn.use_ssl? || !conn.proxy?)
                req.delete("proxy-authorization")
              end

              conn.start unless conn.started?

              calibrate_socket_timeout(conn, deadline)
              ::Kernel.catch(:jump) do
                request_may_have_been_sent = true
                conn.request(req) do |rsp|
                  y << [req, rsp]
                  ::Kernel.throw(:jump) if finished

                  rsp.read_body do |bytes|
                    y << bytes.force_encoding(Encoding::BINARY)
                    ::Kernel.throw(:jump) if finished

                    calibrate_socket_timeout(conn, deadline)
                  end

                  eof = true
                end
              end
            end

          ensure
            begin
              conn.finish if !eof && conn&.started?
            ensure
              closing&.call
            end
          end
        end

      rescue ConnectionConfigurationError => e
        raise e.original, cause: e.original.cause
      rescue Timeout::Error => error
        raise(
          OpenAI::Errors::APITimeoutError.new(
            url: url,
            request_may_have_been_sent: request_may_have_been_sent
          ),
          cause: diagnostic_cause(error)
        )
      rescue *NETWORK_ERRORS => error
        raise(
          OpenAI::Errors::APIConnectionError.new(
            url: url,
            request_may_have_been_sent: request_may_have_been_sent
          ),
          cause: diagnostic_cause(error)
        )
      end

      _, response = enum.next
      on_close = lambda do
        finished = true
        loop { enum.next }
      end

      OpenAI::HTTPClient::Response.new(
        status: Integer(response.code),
        headers: response.each_header.to_h,
        body: ExternalBody.new(enum, on_close)
      )
    end

    # Keep the failure category without retaining the original exception or its
    # message, which can carry remote text or reference the connection.
    private def diagnostic_cause(error)
      return SystemCallError.new("Network request failed", error.errno) if error.instance_of?(SystemCallError)

      error.class.new
    rescue ArgumentError
      nil
    end

    # @param size [Integer]
    # @param connection_configurator [#call, nil] A block that configures every
    #   SDK-created Net::HTTP connection before it is pooled and started.
    def initialize(size: self.class::DEFAULT_MAX_CONNECTIONS, &connection_configurator)
      super()
      @mutex = Mutex.new
      @size = size
      @cert_store = OpenSSL::X509::Store.new.tap(&:set_default_paths)
      @connection_configurator = connection_configurator
      @pool_users = Hash.new(0).compare_by_identity
      @idle_origins = {}
      @pools = {}
    end

    # Whether this HTTP client has the same connection policy as the SDK default.
    # @api private
    def default_configuration?
      @size == DEFAULT_MAX_CONNECTIONS && @connection_configurator.nil?
    end
  end
end
