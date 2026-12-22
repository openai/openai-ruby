# frozen_string_literal: true

require "digest/sha2"

module OpenAI
  module Internal
    # Request logging helpers shared by generated clients.
    #
    # @api private
    module Logging
      LOG_LEVELS = {off: 0, error: 1, warn: 2, info: 3, debug: 4}.freeze
      REDACTED_HEADERS = %w[
        api-key
        authorization
        cookie
        proxy-authorization
        set-cookie
        x-amz-security-token
        x-api-key
      ]
        .freeze
      MAX_BODY_BYTES = 16 * 1024
      MAX_ARRAY_ITEMS = 100
      OPAQUE_STRING_BYTES = 1_024
      SENSITIVE_BODY_KEY = /(?:api[-_]?key|authorization|credential|password|secret|signature|token)/i
      SENSITIVE_QUERY_KEY = /(?:(?:\A|[-_\[])(?:key|sig)|(?-i:K)ey|api[-_]?key|authorization|credentials?|password|secret|signature|token)(?:\[|\]|\z)/i
      CALL_ID_ALIASES = %w[callid call-id call_id].freeze
      DIAGNOSTIC_HEADERS = %w[accept content-length content-type content-encoding retry-after retry-after-ms].freeze
      private_constant :DIAGNOSTIC_HEADERS
      URL_HEADER_KEY = /\A(?:location|content-location|link|refresh|x-download-url)\z/i

      class Context
        def initialize(logger:, log_level:, on_retry:, method:, url: nil, on_call_finished: nil, on_response: nil)
          @logger = logger
          @log_level = log_level
          @on_retry = on_retry
          @on_call_finished = on_call_finished
          @attempts_sent = 0
          @redirect_count = 0
          @total_wait = 0.0
          @on_response = on_response
          @id = nil
          @method = method.to_s.upcase
          @url = url
          @request_url = url
          @first_request_url = nil
          @started_at = OpenAI::Internal::Util.monotonic_secs
          @attempt_started_at = @started_at
          @attempts = 0
        end

        # @api private
        attr_accessor :stop_reason

        # The first API dispatch consumes this check even if authentication later
        # reuses the same request (for example, after a 401).
        # @api private
        attr_accessor :pending_rate_limit

        # @api private
        def authentication_rejected_at?(redirect_count)
          @status == 401 && @redirect_count == redirect_count
        end

        # A credential refresh or preparation failure must not carry the last
        # response forward into a new attempt.
        # @api private
        def begin_attempt(url)
          @url ||= url
          @status = @request_id = nil
          @stop_reason = nil
        end

        # @api private
        def measure_wait
          started = OpenAI::Internal::Util.monotonic_secs if @on_call_finished
          yield
        ensure
          @total_wait += OpenAI::Internal::Util.monotonic_secs - started if started
        end

        # @api private
        def call_finished(outcome)
          return unless @on_call_finished

          event = OpenAI::CallFinishedEvent.new(
            call_id: id,
            outcome: outcome,
            stop_reason: outcome == :error ? @stop_reason || :error : outcome,
            attempts_sent: @attempts_sent,
            retries_sent: [@attempts_sent - 1, 0].max,
            total_wait: @total_wait,
            elapsed: OpenAI::Internal::Util.monotonic_secs - @started_at,
            status: @status,
            request_id: @request_id
          )
          @on_call_finished.call(event)
        rescue StandardError
          nil
        end

        def request_started(request, redirect_count:)
          log(:debug) do
            "[openai] request started log_id=#{id} attempt=#{@attempts + 1} " \
              "redirect=#{redirect_count} method=#{request.method.to_s.upcase} " \
              "url=#{OpenAI::Internal::Logging.safe_url(request.url)} " \
              "headers=#{OpenAI::Internal::Logging.format_headers(request.headers)} " \
              "body=#{OpenAI::Internal::Logging.format_body(request.body, headers: request.headers)}"
          end

          @pending_rate_limit&.call(0)
          @pending_rate_limit = nil
          @request_url = request.url
          @first_request_url ||= request.url
          @attempts += 1
          # Redirect hops belong to the same SDK attempt. A retry after a
          # redirect carries the previous redirect count forward.
          @attempts_sent += 1 if redirect_count <= @redirect_count
          @redirect_count = redirect_count
          @attempt_started_at = OpenAI::Internal::Util.monotonic_secs
        end

        def record_response(response)
          @status = response.status
          @request_id = response.metadata.observer_request_id
        end

        def response_received(response)
          record_response(response)
          @on_response&.call(response, @first_request_url || @url, @request_url)
          log(:debug) do
            "[openai] response received log_id=#{id} attempt=#{@attempts} " \
              "status=#{response.status} request_id=#{request_id_field(response.headers["x-request-id"])} " \
              "duration_ms=#{attempt_duration_ms} " \
              "headers=#{response_headers(response.headers)}"
          end

          return response unless enabled?(:debug)

          observed = ObservedBody.new(
            body: response.body,
            headers: response.headers,
            context: self,
            attempt: @attempts
          )
          OpenAI::HTTPClient::Response
            .new(
              status: response.status,
              headers: response.headers,
              body: observed
            )
            .tap do |wrapped|
              OpenAI::Internal::Util.preserve_buffering!(response.body, wrapped.body)
            end
        end

        def attempt_failed(error)
          log(:debug) do
            "[openai] request attempt failed log_id=#{id} attempt=#{@attempts} " \
              "error=#{error.class} duration_ms=#{attempt_duration_ms}"
          end
        end

        def retry_scheduled(
          cause,
          delay:,
          response:,
          retry_count:,
          max_retries:,
          delay_source:,
          server_delay:,
          authentication: false
        )
          reason = cause.is_a?(Integer) ? "status=#{cause}" : "error=#{cause.class}"
          log(:warn) do
            "[openai] request retry log_id=#{id} attempt=#{@attempts} " \
              "#{reason} delay_seconds=#{delay}"
          end

          return unless @on_retry

          if cause.is_a?(OpenAI::Errors::APIConnectionError)
            # A custom transport can raise the same exception on the next send.
            # The legacy callback may inspect it, but must not mutate that error.
            klass = if cause.is_a?(OpenAI::Errors::APITimeoutError)
              OpenAI::Errors::APITimeoutError
            else
              OpenAI::Errors::APIConnectionError
            end

            error = klass.new(
              url: URI(cause.url.to_s),
              status: cause.status,
              headers: cause.headers&.transform_values(&:dup),
              message: cause.message.dup,
              request_may_have_been_sent: cause.request_may_have_been_sent?
            )
            error.set_backtrace(cause.backtrace&.map(&:dup))
          end

          event = OpenAI::RetryEvent.new(
            call_id: id,
            attempts_sent: @attempts_sent,
            reason: if authentication
              :authentication
            elsif cause.is_a?(Integer)
              :http
            elsif cause.is_a?(OpenAI::Errors::APITimeoutError)
              :timeout
            else
              :connection
            end,
            delay_source: delay_source,
            server_delay: server_delay,
            attempt: retry_count + 2,
            max_attempts: max_retries + 1,
            delay: delay,
            response: response,
            error: error
          )
          @on_retry.call(event)
        rescue StandardError
          nil
        end

        def completed(response)
          log(:info) do
            "[openai] request complete log_id=#{id} method=#{@method} " \
              "path=#{OpenAI::Internal::Logging.safe_path(@url)} " \
              "status=#{response.status} request_id=#{request_id_field(response.headers["x-request-id"])} " \
              "attempts=#{@attempts} duration_ms=#{duration_ms}"
          end
        end

        def observe_stream(stream, response:)
          return stream unless enabled?(:error)

          stream.observe(context: self, response: response)
        end

        def request_failed(error)
          return unless @url

          status = error.is_a?(OpenAI::Errors::APIError) ? error.status : nil
          request_id = error.is_a?(OpenAI::Errors::APIError) ? error.request_id : nil
          log(:error) do
            "[openai] request failed log_id=#{id} method=#{@method} " \
              "path=#{OpenAI::Internal::Logging.safe_path(@url)} " \
              "status=#{status || "none"} request_id=#{request_id_field(request_id)} " \
              "error=#{error.class} attempts=#{@attempts} duration_ms=#{duration_ms}"
          end
        end

        def response_body(body, headers:, complete:, total_bytes:, attempt:)
          log(:debug) do
            formatted = OpenAI::Internal::Logging.format_observed_body(
              body,
              headers: headers,
              complete: complete,
              total_bytes: total_bytes
            )
            "[openai] response body log_id=#{id} " \
              "attempt=#{attempt} duration_ms=#{duration_ms} body=#{formatted}"
          end
        end

        private def duration_ms
          ((OpenAI::Internal::Util.monotonic_secs - @started_at) * 1_000).round(2)
        end

        private def id = @id ||= "log_#{SecureRandom.hex(6)}".freeze

        private def attempt_duration_ms
          ((OpenAI::Internal::Util.monotonic_secs - @attempt_started_at) * 1_000).round(2)
        end

        private def enabled?(event_level)
          !@logger.nil? && OpenAI::Internal::Logging.enabled?(@log_level, event_level)
        end

        private def request_id_field(value)
          return "none" if value.nil?

          "sha256-#{Digest::SHA256.hexdigest(value.to_s)[0, 16]}"
        end

        # Only render known routing fields through the URL sanitizer. Other
        # response headers can reflect arbitrary application data.
        private def response_headers(headers)
          routing = headers.slice("location", "link", "refresh", "content-location", "x-download-url")
          OpenAI::Internal::Logging.format_headers(routing)
        end

        private def log(event_level)
          return unless enabled?(event_level)

          message = yield
          case event_level
          in :debug
            @logger.debug(message)
          in :info
            @logger.info(message)
          in :warn
            @logger.warn(message)
          in :error
            @logger.error(message)
          end

        rescue StandardError
          nil
        end
      end

      class ObservedBody
        include Enumerable

        def initialize(body:, headers:, context:, attempt:)
          @body = body
          @headers = headers
          @context = context
          @attempt = attempt
          @captured = String.new(encoding: Encoding::BINARY)
          @capture_body = OpenAI::Internal::Logging.capture_response_body?(headers)
          @bytes = 0
          @complete = false
          @closed = false
        end

        def each
          return enum_for unless block_given?
          return if @closed

          begin
            @body.each do |chunk|
              capture(chunk)
              yield(chunk)
            end

            @complete = true
          ensure
            close
          end
        end

        def close
          return if @closed

          @closed = true
          OpenAI::Internal::Util.close_fused!(@body)
          @context.response_body(
            @captured,
            headers: @headers,
            complete: @complete,
            total_bytes: @bytes,
            attempt: @attempt
          )
        end

        private def capture(chunk)
          @bytes += chunk.bytesize
          return unless @capture_body

          remaining = OpenAI::Internal::Logging::MAX_BODY_BYTES - @captured.bytesize
          @captured << chunk.byteslice(0, remaining) if remaining.positive?
        end
      end

      class << self
        def normalize_level(value)
          level = value.to_s.downcase.to_sym if value.is_a?(String) || value.is_a?(Symbol)
          return level if LOG_LEVELS.key?(level)

          raise ArgumentError, "`log_level` must be one of :off, :error, :warn, :info, or :debug"
        end

        def validate_logger!(logger)
          return if logger.nil?

          methods = [:debug, :info, :warn, :error]
          return if methods.all? { logger.respond_to?(_1) }

          raise ArgumentError, "`logger` must respond to `debug`, `info`, `warn`, and `error`"
        end

        def default_logger = ::Logger.new($stderr)

        def enabled?(configured_level, event_level)
          LOG_LEVELS.fetch(configured_level) >= LOG_LEVELS.fetch(event_level)
        end

        def safe_path(url)
          uri = sanitized_uri(url)
          path = uri.path.to_s.empty? ? "/" : uri.path
          uri.query.nil? ? path : "#{path}?#{uri.query}"
        rescue ArgumentError, URI::Error
          "[URL OMITTED]"
        end

        def safe_url(url)
          sanitized_uri(url).to_s
        rescue ArgumentError, URI::Error
          "[URL OMITTED]"
        end

        def safe_field(value)
          return "none" if value.nil?

          value.to_s.dump.delete_prefix("\"").delete_suffix("\"")
        end

        # @api private
        def sensitive_header?(name)
          normalized_name = name.to_s.downcase
          REDACTED_HEADERS.include?(normalized_name) ||
            /(?:\A|[-_])(?:auth|authentication|bearer|assertion)(?:[-_]|\z)/.match?(normalized_name) ||
            SENSITIVE_QUERY_KEY.match?(normalized_name) ||
            sensitive_call_id?(normalized_name)
        end

        # @api private
        def credential_header?(name)
          normalized_name = name.to_s.downcase
          idempotency = normalized_name.match(/(?:\A|[-_])idempotency[-_]key\z/)
          return sensitive_header?(normalized_name) unless idempotency

          prefix = normalized_name[...idempotency.begin(0)]
          prefix.split(/[-_]/).any? { sensitive_header?(_1) }
        end

        # @api private
        def diagnostic_header_value(name, value)
          normalized = name.to_s.downcase
          return "[REDACTED]" if sensitive_header?(normalized)
          return sanitized_header_url(value) if URL_HEADER_KEY.match?(normalized)

          DIAGNOSTIC_HEADERS.include?(normalized) ? value : "[REDACTED]"
        end

        def format_headers(headers)
          redacted = headers.sort.to_h { |name, value| [name, diagnostic_header_value(name, value)] }

          JSON.generate(redacted)
        end

        def format_body(body, headers:)
          content_type = headers["content-type"].to_s
          return "[NO BODY]" if body.nil?
          return "[MULTIPART BODY OMITTED]" if content_type.match?(%r{\Amultipart/}i)
          return "[STREAMING BODY OMITTED]" unless body.is_a?(String)
          return "[BINARY BODY OMITTED] bytes=#{body.bytesize}" unless textual_content_type?(content_type)

          format_text_body(body, content_type: content_type, total_bytes: body.bytesize)
        end

        def capture_response_body?(headers)
          content_type = headers["content-type"].to_s
          textual_content_type?(content_type) && !content_type.match?(%r{\Atext/event-stream}i)
        end

        def format_observed_body(body, headers:, complete:, total_bytes:)
          content_type = headers["content-type"].to_s
          return "[STREAM BODY OMITTED] bytes=#{total_bytes}" if content_type.match?(%r{\Atext/event-stream}i)
          return "[BODY CLOSED EARLY] bytes=#{total_bytes}" unless complete
          unless textual_content_type?(content_type)
            return "[BINARY BODY OMITTED] bytes=#{total_bytes}"
          end

          if total_bytes > MAX_BODY_BYTES && json_content_type?(content_type)
            return "[JSON BODY OMITTED] bytes=#{total_bytes} reason=too_large"
          end

          format_text_body(body, content_type: content_type, total_bytes: total_bytes)
        end

        # @api private
        # @param url [URI::Generic]
        # @return [URI::Generic]
        def sanitized_uri(url, realtime: false)
          uri = url.dup
          uri.user = nil
          uri.password = nil
          uri.fragment = nil
          sensitive_route = sanitize_route!(uri)
          if realtime && url.query
            # Connection errors preserve the original spelling of safe query fields.
            uri.query = sanitized_query(url.query, redact_call_ids: true, replacement: "[REDACTED]")
          elsif uri.query
            query = sanitized_query(uri.query, redact_call_ids: sensitive_route)
            uri.query = query && URI.encode_www_form(URI.decode_www_form(query.tr(";", "&")))
          end

          uri
        end

        # @api private
        # Trace only. The transport writes the original target to the socket.
        def safe_websocket_target(target, sensitive_query_parameter:)
          path, separator, query = target.partition("?")
          uri = URI(path)
          sensitive_route = sanitize_route!(uri)
          return uri.path if separator.empty?

          safe_query = sanitized_query(
            query,
            redact_call_ids: sensitive_route,
            extra_key: sensitive_query_parameter,
            replacement: "[REDACTED]"
          )
          safe_query.nil? ? uri.path : "#{uri.path}?#{safe_query}"
        rescue ArgumentError, URI::Error
          "[URL OMITTED]"
        end

        private def sanitize_route!(uri)
          segments = uri.path.to_s.split("/", -1)
          normalized = segments.map { URI::RFC2396_PARSER.unescape(_1) }
          indexes = []
          effective_indexes = []
          normalized.each_with_index do |segment, index|
            next if segment.empty? || segment == "."

            if segment == ".."
              indexes << index
              effective_indexes.pop
            else
              indexes << index
              effective_indexes << index
            end
          end

          redact_route_segments!(segments, normalized, indexes)
          redact_route_segments!(segments, normalized, effective_indexes)
          sensitive_route = normalized.any? { |segment| segment == "realtime" || segment == "live" }
          uri.path = segments.join("/") if sensitive_route
          sensitive_route
        end

        private def redact_route_segments!(segments, normalized, indexes)
          indexes.each_cons(3) do |first, second, identifier|
            route = [normalized[first], normalized[second]]
            if (route == ["realtime", "calls"] || route == ["live", "sessions"]) &&
                normalized[identifier] != ".."
              segments[identifier] = "%5BREDACTED%5D"
            end
          end
        end

        private def sanitized_query(query, redact_call_ids:, extra_key: nil, replacement: "%5BREDACTED%5D")
          query
            .split("&", -1)
            .map do |field|
              # A semicolon may delimit a parameter or be part of its value.
              # Mask the entire ampersand-delimited field when its key is sensitive.
              redacted = redact_query_field(field, redact_call_ids:, extra_key:, replacement:)
              next redacted unless redacted.equal?(field) && field.include?(";")

              field
                .split(";", -1)
                .map do |subfield|
                  redact_query_field(subfield, redact_call_ids:, extra_key:, replacement:)
                end
                .join(";")
            end
            .join("&")
        rescue ArgumentError
          nil
        end

        private def redact_query_field(field, redact_call_ids:, extra_key:, replacement:)
          key, equals, = field.partition("=")

          name = URI.decode_www_form_component(key)
          # Filter keys inside metadata brackets are also customer data.
          return "metadata=#{replacement}" if /\Ametadata(?:\[|\z)/i.match?(name)
          return field if equals.empty?

          sensitive = /\A(?:actor_)?emails?(?:\[|\z)/i.match?(name) ||
            SENSITIVE_QUERY_KEY.match?(name) ||
            name == extra_key ||
            (redact_call_ids && sensitive_call_id?(name))
          sensitive ? "#{key}=#{replacement}" : field
        end

        private def sensitive_call_id?(name)
          normalized = name.to_s.downcase
          bytes = normalized.b
          bracket = bytes.index("[")
          identifier = bracket.nil? ? normalized : normalized.byteslice(0, bracket)
          recognized = CALL_ID_ALIASES.any? do |candidate|
            identifier == candidate || identifier.end_with?("-#{candidate}", "_#{candidate}")
          end

          unless recognized
            return false if bracket.nil?

            return nested_call_id_alias?(bytes, bracket)
          end

          return true if bracket.nil?

          first_bracket = bracket
          while bracket < bytes.bytesize
            unless bytes.getbyte(bracket) == "[".ord
              return nested_call_id_alias?(bytes, first_bracket)
            end

            closing = bytes.index("]", bracket + 1)
            return nested_call_id_alias?(bytes, first_bracket) if closing.nil?

            bracket = closing + 1
          end

          true
        end

        private def nested_call_id_alias?(bytes, bracket)
          terminal_alias = CALL_ID_ALIASES.any? do |candidate|
            bytes.end_with?("-#{candidate}", "_#{candidate}")
          end

          return false unless bytes.end_with?("]") || terminal_alias

          CALL_ID_ALIASES.any? do |candidate|
            bytes.index("-#{candidate}", bracket) || bytes.index("_#{candidate}", bracket)
          end
        end

        private def sanitized_header_url(value)
          safe_url(URI(value.to_s))
        rescue URI::InvalidURIError
          "[URL OMITTED]"
        end

        private def textual_content_type?(content_type)
          content_type.empty? ||
            content_type.match?(%r{\Atext/}i) ||
            content_type.match?(/(?:json|xml|x-www-form-urlencoded)/i)
        end

        private def json_content_type?(content_type) = content_type.match?(%r{(?:\A|[+/])json(?:;|\z)}i)

        private def format_text_body(body, content_type:, total_bytes:)
          if json_content_type?(content_type)
            return "[JSON BODY OMITTED] bytes=#{total_bytes} reason=too_large" if total_bytes > MAX_BODY_BYTES

            parsed = JSON.parse(body)
            return summarize_json_body(parsed, total_bytes: total_bytes)
          end

          unless content_type.match?(%r{\Aapplication/x-www-form-urlencoded(?:;|\z)}i)
            return "[TEXT BODY OMITTED] bytes=#{total_bytes}"
          end

          return "[FORM BODY OMITTED] bytes=#{total_bytes} reason=too_large" if total_bytes > MAX_BODY_BYTES

          fields = URI.decode_www_form(body).length
          "[FORM BODY] bytes=#{total_bytes} fields=#{fields}"
        rescue JSON::ParserError
          "[INVALID JSON BODY OMITTED] bytes=#{total_bytes}"
        rescue ArgumentError
          "[INVALID FORM BODY OMITTED] bytes=#{total_bytes}"
        end

        private def summarize_json_body(value, total_bytes:)
          shape = case value
          in Hash
            "object fields=#{value.length}"
          in Array
            "array items=#{value.length}"
          in String
            "string"
          in Integer | Float
            "number"
          in true | false
            "boolean"
          in nil
            "null"
          end

          "[JSON BODY] bytes=#{total_bytes} type=#{shape}"
        end
      end
    end
  end
end
