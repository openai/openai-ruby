# frozen_string_literal: true

require "ipaddr"

require_relative "../logging"
require_relative "../type/duplicable_response_carrier"

module OpenAI
  module Internal
    module Transport
      # @api private
      #
      # @abstract
      class BaseClient
        extend OpenAI::Internal::Util::SorbetRuntimeSupport

        # from whatwg fetch spec
        MAX_REDIRECTS = 20
        REDIRECT_ENTITY_HEADERS = %w[
          content-encoding
          content-language
          content-length
          content-location
          content-type
          transfer-encoding
        ]
          .freeze
        private_constant :REDIRECT_ENTITY_HEADERS

        # Unknown extension headers may be credentials. Apply the same policy
        # again after providers have prepared an attempt, including on retries.
        CROSS_ORIGIN_HEADERS = %w[
          accept
          accept-encoding
          accept-language
          cache-control
          if-match
          if-modified-since
          if-none-match
          if-range
          if-unmodified-since
          pragma
          range
          user-agent
          traceparent
          x-trace-id
          x-safe-trace
          x-stainless-retry-count
          x-stainless-timeout
        ]
          .freeze
        private_constant :CROSS_ORIGIN_HEADERS

        # rubocop:disable Style/MutableConstant
        PLATFORM_HEADERS = {
          "x-stainless-arch" => OpenAI::Internal::Util.arch,
          "x-stainless-lang" => "ruby",
          "x-stainless-os" => OpenAI::Internal::Util.os,
          "x-stainless-package-version" => OpenAI::VERSION,
          "x-stainless-runtime" => ::RUBY_ENGINE,
          "x-stainless-runtime-version" => ::RUBY_ENGINE_VERSION
        }
        # rubocop:enable Style/MutableConstant

        class << self
          # @api private
          def cross_origin_header?(name)
            key = name.to_s.downcase
            return true if CROSS_ORIGIN_HEADERS.include?(key) || PLATFORM_HEADERS.key?(key)

            /(?:\A|[-_])idempotency[-_]key\z/.match?(key) && !OpenAI::Internal::Logging.credential_header?(key)
          end

          # @api private
          #
          # @param req [Hash{Symbol=>Object}]
          #
          # @raise [ArgumentError]
          def validate!(req)
            keys = [
              :method,
              :path,
              :query,
              :headers,
              :body,
              :unwrap,
              :page,
              :stream,
              :stream_mode,
              :model,
              :security,
              :options
            ]
            case req
            in Hash
              req.each_key do |k|
                unless keys.include?(k)
                  raise ArgumentError.new("Request `req` keys must be one of #{keys}, got #{k.inspect}")
                end
              end
            else
              raise ArgumentError.new("Request `req` must be a Hash or RequestOptions, got #{req.inspect}")
            end
          end

          # @api private
          #
          # @param status [Integer]
          # @param headers [Hash{String=>String}]
          #
          # @return [Boolean]
          def should_retry?(status, headers:)
            coerced = OpenAI::Internal::Util.coerce_boolean(headers["x-should-retry"])
            case [coerced, status]
            in [true | false, _]
              coerced
            in [_, 408 | 409 | 429 | (500..)]
              # retry on:
              # 408: timeouts
              # 409: locks
              # 429: rate limits
              # 500+: unknown errors
              true
            else
              false
            end
          end

          # @api private
          #
          # @param body [Object]
          #
          # @return [Boolean]
          def request_body_replayable?(body)
            case body
            in nil | String | StringIO | Pathname
              true
            in OpenAI::FilePart
              request_body_replayable?(body.content)
            in Hash
              body.each_value.all? { request_body_replayable?(_1) }
            in Array
              body.all? { request_body_replayable?(_1) }
            in IO | Enumerable
              false
            else
              !body.respond_to?(:read)
            end
          end

          # @api private
          #
          # @param request [Hash{Symbol=>Object}] .
          #
          #   @option request [Symbol] :method
          #
          #   @option request [URI::Generic] :url
          #
          #   @option request [Hash{String=>String}] :headers
          #
          #   @option request [Object] :body
          #
          #   @option request [Integer] :max_retries
          #
          #   @option request [Float] :timeout
          #
          # @param status [Integer]
          #
          # @param response_headers [Hash{String=>String}]
          #
          # @return [Hash{Symbol=>Object}]
          def follow_redirect(request, status:, response_headers:)
            method, url, headers = request.fetch_values(:method, :url, :headers)
            location = Kernel.then do
              URI.join(url, response_headers["location"])
            rescue ArgumentError
              message = "Server responded with status #{status} but no valid location header."
              raise(
                OpenAI::Errors::APIConnectionError.new(
                  url: url,
                  message: message
                ),
                cause: nil
              )
            end

            unless %w[http https].include?(location.scheme) && !location.host.to_s.empty?
              message = "Server responded with status #{status} but no valid location header."
              raise OpenAI::Errors::APIConnectionError.new(url: url, message: message)
            end

            request = {**request, url: location}

            case [url.scheme, location.scheme]
            in ["https", "http"]
              message = "Tried to redirect to a insecure URL"
              raise(
                OpenAI::Errors::APIConnectionError.new(
                  url: url,
                  message: message
                ),
                cause: nil
              )
            else
              nil
            end

            # from whatwg fetch spec
            case [status, method]
            in [301 | 302, :post] | [303, _]
              request = {
                **request,
                method: method == :head ? :head : :get,
                headers: headers.reject { |name, _| REDIRECT_ENTITY_HEADERS.include?(name.to_s.downcase) },
                body: nil,
                redirect_body_forbidden: true
              }
            else
            end

            # from undici
            origin = OpenAI::Internal::Util.uri_origin(URI(url.to_s))
            redirect_origin = OpenAI::Internal::Util.uri_origin(URI(location.to_s))
            if url.host.start_with?("[") && !url.hostname.start_with?("v", "V")
              origin = origin.sub(url.host, "[#{IPAddr.new(url.hostname)}]")
            end

            if location.host.start_with?("[") && !location.hostname.start_with?("v", "V")
              redirect_origin = redirect_origin.sub(location.host, "[#{IPAddr.new(location.hostname)}]")
            end

            unless origin.casecmp?(redirect_origin)
              unless request[:body].nil?
                # An attacker who controls a trusted endpoint's redirect destination could receive the body.
                message = "Cannot follow a cross-origin redirect with a request body."
                raise(
                  OpenAI::Errors::APIConnectionError.new(
                    url: URI(redirect_origin),
                    message: message
                  )
                )
              end

              headers = request.fetch(:headers).select { |name, _| cross_origin_header?(name) }

              request = {**request, headers: headers}
            end

            unless request_body_replayable?(request[:body])
              message = "Cannot follow a body-preserving redirect with a non-replayable request body."
              raise(
                OpenAI::Errors::APIConnectionError.new(
                  url: location,
                  message: message
                ),
                cause: nil
              )
            end

            request
          end

          # @api private
          #
          # @param status [Integer, OpenAI::Errors::APIConnectionError]
          # @param stream [Enumerable<String>, nil]
          def reap_connection!(status, stream:)
            case status
            in (..199) | (300..499)
              stream&.each { next }
            in OpenAI::Errors::APIConnectionError | (500..)
              OpenAI::Internal::Util.close_fused!(stream)
            else
            end
          end
        end

        # @return [URI::Generic]
        attr_reader :base_url

        # @return [Float, nil]
        attr_reader :timeout

        # @return [Integer]
        attr_reader :max_retries

        # @return [Float]
        attr_reader :initial_retry_delay

        # @return [Float]
        attr_reader :max_retry_delay

        # @return [Hash{String=>String}]
        attr_reader :headers

        # @return [String, nil]
        attr_reader :idempotency_header

        # @return [#debug, #info, #warn, #error, nil]
        attr_reader :logger

        # @return [Symbol]
        attr_reader :log_level

        # @return [Proc, nil]
        attr_reader :on_retry

        # @return [Proc, nil]
        attr_reader :on_call_finished

        # @api private
        # @return [#execute]
        attr_reader :requester

        # @api private
        #
        # @param base_url [String]
        # @param timeout [Float, nil]
        # @param max_retries [Integer]
        # @param initial_retry_delay [Float]
        # @param max_retry_delay [Float]
        # @param headers [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}]
        # @param idempotency_header [String, nil]
        # @param http_client [#execute, nil]
        # @param logger [#debug, #info, #warn, #error, nil]
        # @param log_level [Symbol, String, nil]
        # @param on_retry [Proc, nil]
        # @param on_call_finished [Proc, nil]
        def initialize(
          base_url:,
          timeout: 0.0,
          max_retries: 0,
          initial_retry_delay: 0.0,
          max_retry_delay: 0.0,
          headers: {},
          idempotency_header: nil,
          http_client: nil,
          logger: nil,
          log_level: nil,
          on_retry: nil,
          on_call_finished: nil
        )
          unless http_client.nil? || http_client.respond_to?(:execute)
            raise ArgumentError, "`http_client` must respond to `execute`"
          end

          unless on_retry.nil? || on_retry.respond_to?(:call)
            raise ArgumentError, "`on_retry` must respond to `call`"
          end

          unless on_call_finished.nil? || on_call_finished.respond_to?(:call)
            raise ArgumentError, "`on_call_finished` must respond to `call`"
          end

          if log_level.nil?
            log_level = ENV.fetch("OPENAI_LOG", logger.nil? ? :off : :info)
          end

          @log_level = OpenAI::Internal::Logging.normalize_level(log_level)
          OpenAI::Internal::Logging.validate_logger!(logger)
          @logger = logger
          @logger ||= OpenAI::Internal::Logging.default_logger unless @log_level == :off
          @on_retry = on_retry
          @on_call_finished = on_call_finished
          @requester = http_client || OpenAI::NetHTTPClient.new
          @headers = OpenAI::Internal::Util.normalized_headers(
            self.class::PLATFORM_HEADERS,
            {
              "accept" => "application/json",
              "content-type" => "application/json",
              "user-agent" => user_agent
            },
            headers
          )
          @base_url_components = OpenAI::Internal::Util.parse_uri(base_url)
          @base_url = OpenAI::Internal::Util.unparse_uri(@base_url_components)
          @idempotency_header = idempotency_header&.to_s&.downcase
          @timeout = timeout
          @max_retries = max_retries
          @initial_retry_delay = initial_retry_delay
          @max_retry_delay = max_retry_delay
        end

        # @api private
        #
        # @return [Hash{String=>String}]
        private def auth_headers = {}

        # Apply final per-attempt request transformations after retry headers are
        # set and immediately before the request reaches the transport.
        #
        # @api private
        private def prepare_request(request, **_context)
          request
        end

        # Validate the effective request after all per-attempt preparation hooks.
        #
        # @api private
        private def validate_prepared_request(request, **_context)
          request
        end

        # @api private
        #
        # @return [String]
        private def user_agent = "#{self.class.name}/Ruby #{OpenAI::VERSION}"

        # @api private
        #
        # @return [String]
        private def generate_idempotency_key = "stainless-ruby-retry-#{SecureRandom.uuid}"

        # @api private
        #
        # @param req [Hash{Symbol=>Object}] .
        #
        #   @option req [Symbol] :method
        #
        #   @option req [String, Array<String>] :path
        #
        #   @option req [Hash{String=>Array<String>, String, nil}, nil] :query
        #
        #   @option req [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}, nil] :headers
        #
        #   @option req [Object, nil] :body
        #
        #   @option req [Symbol, Integer, Array<Symbol, Integer>, Proc, nil] :unwrap
        #
        #   @option req [Class<OpenAI::Internal::Type::BasePage>, nil] :page
        #
        #   @option req [Class<OpenAI::Internal::Type::BaseStream>, nil] :stream
        #
        #   @option req [Symbol, :legacy, :events, nil] :stream_mode
        #
        #   @option req [OpenAI::Internal::Type::Converter, Class, nil] :model
        #
        #   @option req [Hash{Symbol=>Boolean}, nil] :security
        #
        # @param opts [Hash{Symbol=>Object}] .
        #
        #   @option opts [String, nil] :idempotency_key
        #
        #   @option opts [Hash{String=>Array<String>, String, nil}, nil] :extra_query
        #
        #   @option opts [Hash{String=>String, nil}, nil] :extra_headers
        #
        #   @option opts [Object, nil] :extra_body
        #
        #   @option opts [Integer, nil] :max_retries
        #
        #   @option opts [Float, nil] :timeout
        #
        # @return [Hash{Symbol=>Object}]
        private def build_request(req, opts)
          method, uninterpolated_path = req.fetch_values(:method, :path)

          path = OpenAI::Internal::Util.interpolate_path(uninterpolated_path)

          query = OpenAI::Internal::Transport::RequestBodyMerge.merge(
            req[:query].to_h,
            opts[:extra_query].to_h
          )

          url = OpenAI::Internal::Util.join_parsed_uri(
            @base_url_components,
            {**req, path: path, query: query}
          )
          request_origin = URI.parse(url.to_s).normalize
          base_origin = URI.parse(OpenAI::Internal::Util.unparse_uri(@base_url_components).to_s).normalize
          [request_origin, base_origin].each do |origin|
            next unless origin.hostname&.include?(":")

            begin
              address = IPAddr.new(origin.hostname)
            rescue IPAddr::InvalidAddressError
              next
            end

            origin.hostname = address.to_s if address.ipv6?
          end

          unless !request_origin.host.to_s.empty? &&
              !base_origin.host.to_s.empty? &&
              OpenAI::Internal::Util.uri_origin(request_origin) == OpenAI::Internal::Util.uri_origin(base_origin)
            raise OpenAI::Errors::Error, "Request path must resolve to the configured base URL origin"
          end

          headers = OpenAI::Internal::Util.normalized_headers(
            @headers,
            auth_headers(
              security: req.fetch(
                :security,
                {bearer_auth: true, admin_api_key_auth: true}
              )
            ),
            req[:headers].to_h,
            opts[:extra_headers].to_h
          )

          if @idempotency_header &&
              !headers.key?(@idempotency_header) &&
              (!Net::HTTP::IDEMPOTENT_METHODS_.include?(method.to_s.upcase) || opts.key?(:idempotency_key))
            headers[@idempotency_header] = opts.fetch(:idempotency_key) { generate_idempotency_key }
          end

          unless headers.key?("x-stainless-retry-count")
            headers["x-stainless-retry-count"] = "0"
          end

          timeout = opts.fetch(:timeout, @timeout)
          timeout = Float(timeout).clamp(0..) unless timeout.nil?
          unless headers.key?("x-stainless-timeout") || timeout.nil? || timeout.zero?
            headers["x-stainless-timeout"] = timeout.to_s
          end

          headers.reject! { |_, v| v.to_s.empty? }

          body = case method
          in :get | :head | :options | :trace
            nil
          else
            OpenAI::Internal::Transport::RequestBodyMerge.merge(req[:body], opts[:extra_body])
          end

          # Generated methods always pass `req[:body]` for operations that define a
          # request body, so only elide the content-type header when the operation
          # has no body at all, not when an optional body param was omitted.
          headers.delete("content-type") if body.nil? && !req.key?(:body)

          max_retries = opts.fetch(:max_retries, @max_retries)
          max_retries = 0 unless self.class.request_body_replayable?(body)
          {
            method: method,
            url: url,
            headers: headers,
            body: body,
            max_retries: max_retries,
            timeout: timeout
          }
        end

        # @api private
        private def request_replayable?(request)
          self.class.request_body_replayable?(request[:body])
        end

        # A connection failure has an unknown outcome unless the transport can
        # prove that no request bytes were sent. Retrying an ambiguous failure
        # is only safe when the HTTP method itself is idempotent or the caller
        # supplied a stable idempotency key.
        #
        # @api private
        private def request_retryable_after_connection_error?(request, error:)
          return true if false.equal?(error.request_may_have_been_sent?)
          return true if Net::HTTP::IDEMPOTENT_METHODS_.include?(request.fetch(:method).to_s.upcase)

          idempotency_header = @idempotency_header || "idempotency-key"
          request.fetch(:headers).any? do |name, value|
            name.to_s.casecmp?(idempotency_header) && !value.to_s.empty?
          end
        end

        # @api private
        #
        # @param headers [Hash{String=>String}]
        # @param retry_count [Integer]
        #
        # @return [Array] Planned delay in seconds, source, server hint and absolute retry time.
        private def retry_plan(headers, retry_count:, respect_hint: false)
          retry_header = headers["retry-after"]
          numeric = lambda do |value|
            next if respect_hint && !/\A(?:\d+(?:\.\d+)?|\.\d+)\z/.match?(value&.strip)

            Float(value, exception: false)
          end

          retry_at = nil
          delays = [
            numeric.call(headers["retry-after-ms"])&.then { _1 / 1000 },
            numeric.call(retry_header),
            retry_header&.then do
              retry_at = Time.httpdate(_1)
              respect_hint ? [retry_at - Time.now, 0.0].max : retry_at - Time.now
            rescue ArgumentError
              nil
            end
          ]
          # A decimal that overflowed Float is too long to honor. Don't replace
          # it with a shorter hint or backoff on HTTP 429.
          index = delays.index { _1 && (_1.finite? || respect_hint) && !_1.negative? }
          if index
            server_delay = delays.fetch(index)
            source = index.zero? ? :retry_after_ms : :retry_after
            delay = respect_hint ? server_delay : [server_delay, @max_retry_delay].min
            return [delay, source, server_delay, respect_hint && index == 2 ? retry_at : nil]
          end

          delay = (@initial_retry_delay * (2 ** retry_count)).clamp(0, @max_retry_delay)
          jitter = 1 - (0.25 * rand)
          [delay * jitter, :backoff, nil, nil]
        end

        # Allow authentication strategies to enforce a shared request deadline
        # before publishing or sleeping for an API retry.
        #
        # @api private
        private def validate_retry_delay!(_request, **_context)
          nil
        end

        # @api private
        private def status_error(url, response)
          decoded = Kernel.then do
            OpenAI::Internal::Util.decode_content(response.headers, stream: response.body, suppress_error: true)
          ensure
            self.class.reap_connection!(response.status, stream: response.body)
          end

          OpenAI::Errors::APIStatusError.for(
            url: url,
            status: response.status,
            headers: response.headers,
            body: decoded,
            request: nil,
            response: response
          )
        end

        # Keep the current 429 only until we hand another attempt to the
        # transport. A new dispatch makes the old outcome obsolete.
        # @api private
        private def save_rate_limit(log_context, url, response, delay, buffered:)
          remaining = log_context.retry_deadline - OpenAI::Internal::Util.monotonic_secs
          refused = delay > @max_retry_delay || delay >= remaining
          error = begin
            if refused || buffered
              status_error(url, response)
            else
              # A live body can stall and occupy the only available connection.
              OpenAI::Internal::Util.close_fused!(response.body)
              nil
            end

          rescue OpenAI::Errors::APIConnectionError
            # A partial read has no trustworthy error body.
            nil
          end

          error ||= OpenAI::Errors::RateLimitError.new(
            url: url,
            status: response.status,
            headers: response.headers,
            body: nil,
            request: nil,
            response: nil
          )

          if refused
            log_context.stop_reason = :retry_delay_exceeded
            raise error
          end

          log_context.pending_rate_limit = error
        end

        # @api private
        #
        # @param request [Hash{Symbol=>Object}] .
        #
        #   @option request [Symbol] :method
        #
        #   @option request [URI::Generic] :url
        #
        #   @option request [Hash{String=>String}] :headers
        #
        #   @option request [Object] :body
        #
        #   @option request [Integer] :max_retries
        #
        #   @option request [Float, nil] :timeout
        #
        # @param redirect_count [Integer]
        #
        # @param retry_count [Integer]
        #
        # @param send_retry_header [Boolean]
        #
        # @yieldreturn [OpenAI::Internal::Logging::Context]
        #
        # @raise [OpenAI::Errors::APIError]
        # @return [OpenAI::HTTPClient::Response]
        def send_request(request, redirect_count:, retry_count:, send_retry_header:, &context_provider)
          # Generated clients override this hook. A block keeps observability
          # state out of their stable keyword signature and is forwarded by
          # their existing `super` calls.
          log_context = context_provider.call
          log_context.begin_attempt(request.fetch(:url))
          if send_retry_header
            request = request.merge(
              headers: request.fetch(:headers).merge("x-stainless-retry-count" => retry_count.to_s)
            )
          end

          # Finish the attempt's frame before recursing through client auth.
          # Only the pending guard needs the 429 body until the next dispatch.
          response = send_attempt(
            request,
            log_context,
            redirect_count:,
            retry_count:,
            send_retry_header:,
            &context_provider
          )
          return response unless response.equal?(:retry)

          send_request(request, redirect_count:, retry_count: retry_count + 1, send_retry_header:, &context_provider)
        end

        # @api private
        private def send_attempt(
          request,
          log_context,
          redirect_count:,
          retry_count:,
          send_retry_header:,
          &context_provider
        )
          url, max_retries = request.fetch_values(:url, :max_retries)
          authorized_url = url.class.new(*URI.split(url.to_s))
          prepared_request = request
          trusted_origin = request[:redirect_trusted_origin]
          request_dispatched = false

          begin
            encoded_headers, encoded_body = OpenAI::Internal::Util.encode_content(
              request.fetch(:headers),
              request[:body]
            )
            attempt_request = request.except(:redirect_trusted_origin, :redirect_body_forbidden).merge(
              url: authorized_url.class.new(*URI.split(authorized_url.to_s)),
              headers: encoded_headers.transform_values(&:dup),
              body: encoded_body
            )
            prepared_request = validate_prepared_request(
              prepare_request(
                attempt_request,
                redirect_count: redirect_count,
                retry_count: retry_count
              ),
              original_request: request
            )

            prepared_url = prepared_request.fetch(:url)
            prepared_origin = OpenAI::Internal::Util.uri_origin(URI(prepared_url.to_s))
            if prepared_url.host&.start_with?("[") && !prepared_url.hostname.start_with?("v", "V")
              prepared_origin = prepared_origin.sub(prepared_url.host, "[#{IPAddr.new(prepared_url.hostname)}]")
            end

            trusted_origin ||= prepared_origin
            authorized_origin = OpenAI::Internal::Util.uri_origin(URI(authorized_url.to_s))
            if authorized_url.host.start_with?("[") && !authorized_url.hostname.start_with?("v", "V")
              authorized_origin = authorized_origin.sub(authorized_url.host, "[#{IPAddr.new(authorized_url.hostname)}]")
            end

            cross_origin = redirect_count.positive? && !trusted_origin.casecmp?(authorized_origin)
            escaped_origin = redirect_count.positive? && !authorized_origin.casecmp?(prepared_origin)
            restore_authorized_url = cross_origin || escaped_origin
            body_forbidden = request[:redirect_body_forbidden] || cross_origin
            if restore_authorized_url || body_forbidden
              safe_headers = prepared_request.fetch(:headers).reject do |name, _|
                normalized_name = name.to_s.downcase
                (restore_authorized_url && !self.class.cross_origin_header?(name)) ||
                  (body_forbidden && REDIRECT_ENTITY_HEADERS.include?(normalized_name))
              end

              prepared_request = prepared_request.merge(
                url: restore_authorized_url ? authorized_url : prepared_url,
                method: body_forbidden ? request.fetch(:method) : prepared_request.fetch(:method),
                headers: safe_headers,
                body: body_forbidden ? nil : prepared_request[:body]
              )
            end

            url, max_retries, timeout = prepared_request.fetch_values(:url, :max_retries, :timeout)
            input = OpenAI::HTTPClient::Request.new(
              method: prepared_request.fetch(:method),
              url: url,
              headers: prepared_request.fetch(:headers),
              body: prepared_request[:body],
              timeout: timeout
            )
            log_context.request_started(input, redirect_count: redirect_count)
            request_dispatched = true
            http_response = @requester.execute(input)
            unless http_response.is_a?(OpenAI::HTTPClient::Response)
              raise TypeError, "`http_client#execute` must return an OpenAI::HTTPClient::Response"
            end

            # The debug logger wraps the stream, so inspect the transport body first.
            bounded = http_response.status == 429 && !log_context.retry_deadline.nil?
            buffered = bounded && OpenAI::Internal::Util.buffered?(http_response.body)
            http_response = log_context.response_received(http_response)
            status = http_response.status
            headers = http_response.headers
            stream = http_response.body
          rescue OpenAI::Errors::APIConnectionError => e
            log_context.check_retry_deadline! unless request_dispatched
            status = e
            stream = nil
            headers = {}
            log_context.attempt_failed(e)
          end

          stop_reason = case status
          in 300..399
            :non_retryable if prepared_request[:follow_redirects] == false
          in (400..)
            if !self.class.should_retry?(status, headers: headers)
              :non_retryable
            elsif retry_count >= max_retries
              request_replayable?(request) ? :retries_exhausted : :streaming_body
            end

          in OpenAI::Errors::APIConnectionError
            if retry_count >= max_retries && !request_replayable?(request)
              :streaming_body
            elsif request_dispatched && !request_retryable_after_connection_error?(prepared_request, error: status)
              :unsafe_replay
            elsif retry_count >= max_retries
              :retries_exhausted
            end
          else
            nil
          end

          if stop_reason
            # Authentication may already have classified a pre-dispatch failure.
            log_context.stop_reason ||= stop_reason
            raise status if status.is_a?(OpenAI::Errors::APIConnectionError)

            raise status_error(url, http_response)
          end

          case status
          in ..299
            http_response
          in 300..399 if redirect_count >= self.class::MAX_REDIRECTS
            self.class.reap_connection!(status, stream: stream)

            message = "Failed to complete the request within #{self.class::MAX_REDIRECTS} redirects."
            raise OpenAI::Errors::APIConnectionError.new(url: url, message: message)
          in 300..399
            self.class.reap_connection!(status, stream: stream)

            redirect_body = request[:body]
            redirect_body = prepared_request[:body] if redirect_body.nil? || prepared_request[:body].nil?
            redirect_source = request.merge(
              method: prepared_request.fetch(:method),
              url: prepared_request.fetch(:url),
              body: redirect_body
            )
            redirected_request = self.class.follow_redirect(
              redirect_source,
              status: status,
              response_headers: headers
            )
            redirected_request = redirected_request.merge(body: nil) if request[:body].nil?
            redirected_request = redirected_request.merge(redirect_trusted_origin: trusted_origin)
            send_request(
              redirected_request,
              redirect_count: redirect_count + 1,
              retry_count: retry_count,
              send_retry_header: send_retry_header,
              &context_provider
            )
          in (400..) | OpenAI::Errors::APIConnectionError
            self.class.reap_connection!(status, stream: stream) unless bounded
            delay, source, server_delay, retry_at = retry_plan(
              headers,
              retry_count: retry_count,
              respect_hint: bounded
            )

            if bounded
              if (deadline = request[:workload_identity_deadline])
                log_context.retry_deadline = [log_context.retry_deadline, deadline].min
                url = OpenAI::Internal::Logging.sanitized_uri(url)
                url.query = nil
              end

              delay = [retry_at - Time.now, 0.0].max if retry_at
              save_rate_limit(log_context, url, http_response, delay, buffered: buffered)
            end

            begin
              delay = log_context.check_retry_deadline!(retry_at || delay)
              server_delay = delay if retry_at
              validate_retry_delay!(request, delay: delay) unless bounded
            rescue Timeout::Error
              log_context.stop_reason = :retry_delay_exceeded
              raise
            end

            log_context.retry_scheduled(
              status,
              delay: delay,
              response: http_response&.metadata,
              delay_source: source,
              server_delay: server_delay,
              retry_count: retry_count,
              max_retries: max_retries
            )
            delay = log_context.check_retry_deadline!(retry_at || delay)
            log_context.measure_wait do
              # Thread#wakeup can return from sleep before the server allows
              # a retry. Resume that wait without publishing a second event.
              if bounded && server_delay && delay.positive?
                wake_at = OpenAI::Internal::Util.monotonic_secs + delay
                while delay.positive?
                  sleep(delay)
                  delay = wake_at - OpenAI::Internal::Util.monotonic_secs
                end
              else
                sleep(delay)
              end
            end

            log_context.check_retry_deadline!
            :retry
          end
        end

        # Execute the request specified by `req`. This is the method that all resource
        # methods call into.
        #
        # @overload request(method, path, query: {}, headers: {}, body: nil, unwrap: nil, page: nil, stream: nil, stream_mode: nil, model: OpenAI::Internal::Type::Unknown, security: {bearer_auth: true, admin_api_key_auth: true}, options: {})
        #
        # @param method [Symbol]
        #
        # @param path [String, Array<String>]
        #
        # @param query [Hash{String=>Array<String>, String, nil}, nil]
        #
        # @param headers [Hash{String=>String, Integer, Array<String, Integer, nil>, nil}, nil]
        #
        # @param body [Object, nil]
        #
        # @param unwrap [Symbol, Integer, Array<Symbol, Integer>, Proc, nil]
        #
        # @param page [Class<OpenAI::Internal::Type::BasePage>, nil]
        #
        # @param stream [Class<OpenAI::Internal::Type::BaseStream>, nil]
        #
        # @param stream_mode [Symbol, :legacy, :events, nil]
        #   Deliver domain error events instead of raising when set to `:events`.
        #
        # @param model [OpenAI::Internal::Type::Converter, Class, nil]
        #
        # @param security [Hash{Symbol=>Boolean}, nil]
        #
        # @param options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil] .
        #
        #   @option options [String, nil] :idempotency_key
        #
        #   @option options [Hash{String=>Array<String>, String, nil}, nil] :extra_query
        #
        #   @option options [Hash{String=>String, nil}, nil] :extra_headers
        #
        #   @option options [Object, nil] :extra_body
        #
        #   @option options [Integer, nil] :max_retries
        #
        #   @option options [Float, nil] :timeout
        #
        #   @option options [Boolean, nil] :include_raw_body
        #
        # @raise [OpenAI::Errors::APIError]
        # @return [Object]
        def request(req)
          perform_request(req) do |url, response|
            parse_response(req, url: url, response: response)
          end
        end

        # @api private
        # Consume binary response chunks without buffering a complete body.
        def request_streaming_body(req, on_response = nil)
          if req[:options].to_h[:include_raw_body]
            raise ArgumentError, "include_raw_body is not supported for streaming downloads"
          end

          perform_request(req) do |_url, response|
            on_response&.call
            response.body.each { |chunk| yield chunk }
            nil
          ensure
            OpenAI::Internal::Util.close_fused!(response.body)
          end
        end

        # @api private
        #
        # @param req [Hash{Symbol=>Object}]
        # @yield [URI::Generic, OpenAI::HTTPClient::Response]
        # @return [Object]
        private def perform_request(req, on_response: nil)
          outcome = :cancelled
          result = nil
          handed_off = false
          self.class.validate!(req)
          opts = req[:options].to_h
          OpenAI::RequestOptions.validate!(opts)
          log_context = OpenAI::Internal::Logging::Context.new(
            logger: @logger,
            log_level: @log_level,
            on_retry: opts.fetch(:on_retry, @on_retry),
            on_call_finished: opts.fetch(:on_call_finished, @on_call_finished),
            method: req.fetch(:method),
            on_response: on_response
          )

          if (deadline = opts[:retry_deadline])
            log_context.retry_deadline = OpenAI::Internal::Util.monotonic_secs + (deadline - Time.now)
          end

          if req[:stream] && opts[:include_raw_body] == true
            raise ArgumentError, "`include_raw_body` is not supported for streaming responses"
          end

          request = build_request(req.except(:options), opts)
          url = request.fetch(:url)
          # Don't send the current retry count in the headers if the caller modified the header defaults.
          send_retry_header = request.fetch(:headers)["x-stainless-retry-count"] == "0"
          response = send_request(
            request,
            redirect_count: 0,
            retry_count: 0,
            send_retry_header: send_retry_header
          ) { log_context }

          # Until conversion returns, the caller cannot close an unread body.
          begin
            result = yield(url, response)
            converted = true
          ensure
            unless converted
              begin
                OpenAI::Internal::Util.close_fused!(response.body)
              rescue StandardError
                # Preserve the original conversion error or cancellation.
              end
            end
          end

          if result.is_a?(OpenAI::Internal::Type::BaseStream)
            result = log_context.observe_stream(result, response: response)
          else
            log_context.completed(response)
          end

          outcome = :success
          result
        rescue StandardError => e
          outcome = :error
          log_context&.request_failed(e)
          raise
        ensure
          # Until the observer returns, the caller cannot close the stream.
          # A cancellation may unwind via throw as well as an exception.
          begin
            log_context&.call_finished(outcome)
            handed_off = outcome == :success
          ensure
            if !handed_off && result.is_a?(OpenAI::Internal::Type::BaseStream)
              begin
                result.close
              rescue StandardError
                # Preserve the cancellation or original error.
              end
            end
          end
        end

        # @api private
        #
        # @param req [Hash{Symbol=>Object}]
        # @param url [URI::Generic]
        # @param response [OpenAI::HTTPClient::Response]
        # @return [Object]
        private def parse_response(req, url:, response:)
          model = req.fetch(:model) { OpenAI::Internal::Type::Unknown }
          if model == OpenAI::HTTPClient::Response
            return OpenAI::HTTPClient::Response.new(
              status: response.status,
              headers: response.headers,
              body: response.body.to_a.join
            )
          end

          unwrap = req[:unwrap]
          response_metadata = response.metadata
          direct_binary_response = model.is_a?(Class) && model <= StringIO
          include_raw_body = req[:options].to_h[:include_raw_body] == true &&
            (req[:page] ||
              (model.is_a?(Class) &&
                (model <= OpenAI::Internal::Type::BaseModel || direct_binary_response)) ||
              model.is_a?(OpenAI::Internal::Type::Union))
          raw_body = nil
          decoded = if direct_binary_response
            body = response.body.to_a.join
            raw_body = body if include_raw_body
            StringIO.new(body)
          elsif include_raw_body
            OpenAI::Internal::Util.decode_content(response.headers, stream: response.body) do |body|
              raw_body = body
            end
          else
            OpenAI::Internal::Util.decode_content(response.headers, stream: response.body)
          end

          if include_raw_body && (!decoded.is_a?(StringIO) || direct_binary_response)
            response_metadata = OpenAI::ResponseMetadata.new(
              status: response.status,
              headers: response.headers,
              body: decoded.is_a?(StringIO) ? raw_body&.dup&.freeze : raw_body&.freeze
            )
          end

          case req
          in {stream: Class => st}
            stream = st.new(
              model: model,
              url: url,
              response_metadata: response_metadata,
              response: response,
              unwrap: unwrap,
              stream: decoded
            )
            stream.set_stream_mode(req[:stream_mode]) if req[:stream_mode]
            stream
          in {page: Class => page}
            if decoded.is_a?(Enumerator)
              raise OpenAI::Errors::Error, "Expected a paginated JSON response, received a stream."
            end

            page.new(client: self, req: req, response_metadata: response_metadata, page_data: decoded)
          else
            unwrapped = OpenAI::Internal::Util.dig(decoded, unwrap)
            OpenAI::Internal::Type::Converter.coerce(model, unwrapped).tap do |result|
              if result.is_a?(OpenAI::Internal::Type::BaseModel)
                result._set_last_response(response_metadata)
              elsif result.is_a?(StringIO) && direct_binary_response
                result
                  .extend(OpenAI::ResponseCarrier, OpenAI::Internal::Type::DuplicableResponseCarrier)
                  ._set_last_response(response_metadata)
              end
            end
          end
        end

        # @api private
        #
        # @return [String]
        def inspect
          safe_base_url = OpenAI::Internal::Logging.safe_url(@base_url)
          "#<#{self.class.name}:0x#{object_id.to_s(16)} base_url=#{safe_base_url} max_retries=#{@max_retries} timeout=#{@timeout}>"
        end

        define_sorbet_constant!(:RequestComponents) do
          T.type_alias do
            {
              method: Symbol,
              path: T.any(String, T::Array[String]),
              query: T.nilable(T::Hash[String, T.nilable(T.any(T::Array[String], String))]),
              headers: T.nilable(
                T::Hash[
                  String,
                  T.nilable(
                    T.any(
                      String,
                      Integer,
                      T::Array[T.nilable(T.any(String, Integer))]
                    )
                  )
                ]
              ),
              body: T.nilable(T.anything),
              unwrap: T.nilable(
                T.any(
                  Symbol,
                  Integer,
                  T::Array[T.any(Symbol, Integer)],
                  T.proc.params(arg0: T.anything).returns(T.anything)
                )
              ),
              page: T.nilable(T::Class[OpenAI::Internal::Type::BasePage[OpenAI::Internal::Type::BaseModel]]),
              stream: T.nilable(
                T::Class[OpenAI::Internal::Type::BaseStream[T.anything, OpenAI::Internal::Type::BaseModel]]
              ),
              stream_mode: T.nilable(Symbol),
              model: T.nilable(OpenAI::Internal::Type::Converter::Input),
              security: T.nilable(T::Hash[Symbol, T::Boolean]),
              options: T.nilable(OpenAI::RequestOptions::OrHash)
            }
          end
        end

        define_sorbet_constant!(:RequestInput) do
          T.type_alias do
            {
              method: Symbol,
              url: URI::Generic,
              headers: T::Hash[String, String],
              body: T.anything,
              max_retries: Integer,
              timeout: T.nilable(Float)
            }
          end
        end
      end
    end
  end
end
