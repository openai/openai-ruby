# frozen_string_literal: true

module OpenAI
  module Errors
    class Error < StandardError
      # @!attribute [r] cause
      #
      #   @return [StandardError, nil]
    end

    class InvalidWebhookSignatureError < OpenAI::Errors::Error
    end

    # Raised when a polling helper cannot continue safely.
    class PollingError < OpenAI::Errors::Error
    end

    # Raised when a polling helper exceeds its overall timeout.
    class PollingTimeoutError < OpenAI::Errors::PollingError
      # The last resource returned by the API before the timeout, or `nil` when
      # the deadline elapsed before the first response.
      #
      # @return [Object, nil]
      attr_reader :resource

      # The configured overall polling timeout in seconds.
      #
      # @return [Float]
      attr_reader :timeout

      # A human-readable description of the operation being polled.
      #
      # @return [String]
      attr_reader :operation

      # @api private
      #
      # @param operation [String]
      # @param timeout [Float]
      # @param resource [Object, nil]
      def initialize(operation:, timeout:, resource:)
        @operation = operation
        @timeout = timeout
        @resource = resource
        super("Timed out waiting for #{operation} after #{timeout} seconds.")
      end
    end

    class ConversionError < OpenAI::Errors::Error
      # @return [StandardError, nil]
      def cause = @cause.nil? ? super : @cause

      # @api private
      #
      # @param on [Class<StandardError>]
      # @param method [Symbol]
      # @param target [Object]
      # @param value [Object]
      # @param cause [StandardError, nil]
      def initialize(on:, method:, target:, value:, cause: nil)
        cls = on.name.split("::").last

        message = [
          "Failed to parse #{cls}.#{method} from #{value.class} to #{target.inspect}.",
          "To get the unparsed API response, use #{cls}[#{method.inspect}]."
        ].join(" ")

        @cause = cause
        super(message)
      end
    end

    # @api private
    # Persist a diagnostic snapshot, never live requests, remote messages,
    # backtraces, causes, or queued user events.
    module DiagnosticSerialization
      # Exception subclasses cannot use marshal_load on all supported Rubies.
      # Use a plain decimal string, never a nested serialized object.
      module ClassMethods
        def _load(value)
          status = Integer(value, 10, exception: false) if value.bytesize <= 3
          allocate.tap { _1.init_with("status" => status) }
        end
      end

      def self.included(base) = base.extend(ClassMethods)

      def _dump(_depth)
        status = @status || @http_status
        status.is_a?(Integer) ? status.to_s : ""
      end

      def encode_with(coder)
        status = @status || @http_status
        coder["status"] = status if status.is_a?(Integer)
      end

      def init_with(coder)
        status = coder["status"]
        status = nil unless status.is_a?(Integer)
        case self
        when APIError
          APIError.instance_method(:initialize).bind_call(self, url: URI(""), status: status)
          # A diagnostic snapshot cannot prove a failed request was never sent.
          @request_may_have_been_sent = true if is_a?(APIConnectionError)
        when RealtimeConnectionError
          initialize(url: URI(""), http_status: status)
        when RealtimeProtocolError
          initialize(data: "[REDACTED]")
        when RealtimeReconnectError
          initialize(message: "Realtime reconnection failed.")
        end
      end
    end

    class APIError < OpenAI::Errors::Error
      include DiagnosticSerialization

      # @return [URI::Generic]
      attr_accessor :url

      # @return [Integer, nil]
      attr_accessor :status

      # @return [Hash{String=>String}, nil]
      attr_accessor :headers

      # @return [Object, nil]
      attr_accessor :body

      # @return [String, nil]
      attr_accessor :code

      # @return [String, nil]
      attr_accessor :param

      # @return [String, nil]
      attr_accessor :type

      # The ID of the API request, returned via the `x-request-id` response
      # header. This is nil when no HTTP response was received or the response
      # did not include the header.
      #
      # @return [String, nil]
      def request_id = headers&.[]("x-request-id")

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer, nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(url:, status: nil, headers: nil, body: nil, request: nil, response: nil, message: nil)
        @url = url
        @status = status
        @headers = headers
        @body = body
        @request = request
        @response = response
        super(message)
      end
    end

    class APIConnectionError < OpenAI::Errors::APIError
      # @!attribute status
      #
      #   @return [nil]

      # @!attribute body
      #
      #   @return [nil]

      # @!attribute code
      #
      #   @return [nil]

      # @!attribute param
      #
      #   @return [nil]

      # @!attribute type
      #
      #   @return [nil]

      # Whether request bytes might have reached the peer before the transport
      # failed. HTTP clients should only set this to `false` when they can
      # prove that no request bytes were sent.
      #
      # @api private
      #
      # @return [Boolean]
      def request_may_have_been_sent? = @request_may_have_been_sent

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      # @param request_may_have_been_sent [Boolean]
      def initialize(
        url:,
        status: nil,
        headers: nil,
        body: nil,
        request: nil,
        response: nil,
        message: "Connection error.",
        request_may_have_been_sent: true
      )
        @request_may_have_been_sent = request_may_have_been_sent
        safe_url = OpenAI::Internal::Logging.sanitized_uri(url)
        super(url: safe_url, status:, headers:, body:, request:, response:, message:)
      end
    end

    class APITimeoutError < OpenAI::Errors::APIConnectionError
      # @api private
      #
      # @param url [URI::Generic]
      # @param status [nil]
      # @param headers [Hash{String=>String}, nil]
      # @param body [nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      # @param request_may_have_been_sent [Boolean]
      def initialize(
        url:,
        status: nil,
        headers: nil,
        body: nil,
        request: nil,
        response: nil,
        message: "Request timed out.",
        request_may_have_been_sent: true
      )
        super
      end
    end

    class APIStatusError < OpenAI::Errors::APIError
      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      #
      # @return [self]
      def self.for(url:, status:, headers:, body:, request:, response:, message: nil)
        kwargs = {
          url: url,
          status: status,
          headers: headers,
          body: body,
          request: request,
          response: response,
          message: message
        }

        case status
        in 400
          OpenAI::Errors::BadRequestError.new(**kwargs)
        in 401
          OpenAI::Errors::AuthenticationError.new(**kwargs)
        in 403
          OpenAI::Errors::PermissionDeniedError.new(**kwargs)
        in 404
          OpenAI::Errors::NotFoundError.new(**kwargs)
        in 409
          OpenAI::Errors::ConflictError.new(**kwargs)
        in 422
          OpenAI::Errors::UnprocessableEntityError.new(**kwargs)
        in 429
          OpenAI::Errors::RateLimitError.new(**kwargs)
        in (500..)
          OpenAI::Errors::InternalServerError.new(**kwargs)
        else
          OpenAI::Errors::APIStatusError.new(**kwargs)
        end
      end

      # @!parse
      #   # @return [Integer]
      #   attr_accessor :status

      # @!parse
      #   # @return [String, nil]
      #   attr_accessor :code

      # @!parse
      #   # @return [String, nil]
      #   attr_accessor :param

      # @!parse
      #   # @return [String, nil]
      #   attr_accessor :type

      # @api private
      #
      # @param url [URI::Generic]
      # @param status [Integer]
      # @param headers [Hash{String=>String}, nil]
      # @param body [Object, nil]
      # @param request [nil]
      # @param response [nil]
      # @param message [String, nil]
      def initialize(url:, status:, headers:, body:, request:, response:, message: nil)
        message ||= case OpenAI::Internal::Util.dig(body, :message)
        in String | Symbol | Numeric | true | false => upstream_message
          upstream_message
        else
          safe_status_message(url: url, status: status, body: body)
        end

        @code = OpenAI::Internal::Type::Converter.coerce(String, error_metadata(body, :code))
        @param = OpenAI::Internal::Type::Converter.coerce(String, error_metadata(body, :param))
        @type = OpenAI::Internal::Type::Converter.coerce(String, error_metadata(body, :type))
        super(
          url: url,
          status: status,
          headers: headers,
          body: body,
          request: request,
          response: response,
          message: message&.to_s
        )
      end

      private def error_metadata(body, key)
        OpenAI::Internal::Util.dig(body, key) { OpenAI::Internal::Util.dig(body, [:error, key]) }
      end

      private def safe_status_message(url:, status:, body:)
        sensitive_description = %r{
          https?:// |
          \bdata:[^,]{0,512}, |
          \b(?:bearer|basic)\s+(?!tokens?\b|credentials?\b|authentication\b)\S |
          \b(?:(?:access|refresh|id|session)\s+)?(?:tokens?|credentials?)\s+
              (?!is\b|was\b|invalid\b|expired\b|missing\b|required\b)[a-z0-9._-]{8,} |
          \b[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}\b |
          \beyJ[a-z0-9_-]+\.[a-z0-9_-]+\.[a-z0-9_-]+ |
          \b(?:AKIA|ASIA)[a-z0-9]{16}\b |
          \b(?:sk|rk|ek)(?:[-_][a-z0-9]{16,}|(?:[-_][a-z0-9]+){2,}) |
          \b(?:invalid|expired|missing|required|malformed|unsupported|incorrect|unknown|
              revoked|disabled|empty|too\s+(?:long|short|large|small))\b
              (?:
                [\s\S]{0,512}\b(?:private|customer\s+(?:prompt|input|response|output|content|data)|
                    model\s+(?:response|output))\b |
                \s*[\r\n\(\[\{<"';,/—–-]+\s*
                    (?!expected\b|(?:a|an)\s+(?:string|integer|number|boolean|object|array)\b|
                        maximum\b|max\b|minimum\b|min\b|limit\b|check\b|please\b|add\b|
                        retry\b|refresh\b|sign\b)\S
              ) |
          \b(?:[a-z0-9]+[-_])*
              (?:api[-_\s]?key|access[-_\s]?token|client[-_\s]?secret|authorization|awsaccesskeyid|
                  (?:customer|user)[-_\s]?(?:id|identifier)|email|
                  (?:set[-_\s]?)?cookie|credentials?|assertions?|tokens?|keys?|signature|secret|password|
                  prompt|input|responses?|outputs?|messages?|content)
              (?:[-_][a-z0-9]+|\[[a-z0-9_-]*\])*
              (?:["']?\s*[:=]\s*|\s+(?:is|was)\s+|\s+["'“‘]\s*)
              (?!
                (?:invalid|valid|expired|missing|required|malformed|truncated|unsupported|incorrect|unknown|
                    revoked|disabled|empty|too\s+(?:long|short|large|small)|string|integer|
                    number|boolean|object|array|null|\d+(?:\s+tokens?)?)\b
                    (?!\s*[:=]\s*(?!expected\b|string\b|integer\b|number\b|boolean\b)\S)
              )
              \S
        }ix
        credential_description = %r{
          \b(?:api[-_\s]?keys?|(?:access|refresh|id|session)[-_\s]?tokens?|tokens?|
              client[-_\s]?secrets?|private[-_\s]?keys?|secrets?|credentials?|
              passwords?|authorization|(?:set[-_\s]?)?cookies?|assertions?|signatures?)\b
        }ix
        content_description = /\b(?:prompt|input|responses?|outputs?|messages?|content|customer|data)\b/i
        safe_description = %r{
          \A(?:
            [\s'"“”‘’().,:;!?-]+ | \d+ |
            \b(?:invalid_(?:request|client|grant|scope|token|subject_token|prompt|
                    image(?:_format|_url|_mode)?|base64_image)|
                unauthorized_client|unsupported_(?:grant_type|response_type|image_media_type)|
                access_denied|insufficient_scope|server_error|temporarily_unavailable|
                rate_limit_exceeded|data_residency_mismatch|bio_policy|vector_store_timeout|
                image_(?:too_(?:large|small)|parse_error|content_policy_violation|
                    file_(?:too_large|not_found))|empty_image_file|failed_to_download_image)\b |
            \b(?:a|an|the|this|your|for|of|to|from|in|on|with|by|and|or|has|have|is|was|were|
                be|not|no|does|do|could|cannot|must|should|when|it|invalid|expired|missing|
                required|malformed|unsupported|incorrect|unknown|revoked|disabled|empty|blank|
                unavailable|too|long|short|large|small|api|key|keys|access|refresh|id|session|
                bearer|basic|client|secret|secrets|token|tokens|credentials|authentication|
                authorization|signature|password|assertion|please|sign|again|add|one|account|
                settings|check|format|operation|configured|configuration|failed|rejected|
                denied|provided|permissions|expected|string|integer|number|boolean|object|
                array|null|maximum|max|minimum|min|limit|length|request|requested|provider|
                input|response|output|message|content|data|url|selected|model|processed|role|
                user|value|field|header|exist|match|exceeds|exceed|exceeded|context|contains|
                contain|many|parsed|as|json|truncated|because|valid|but|permission|resource|
                scopes|scope|nested|oauth|error|explanation|top|level|failure|forged|log|entry|
                rate|reached|try|later|you|current|quota|plan|billing|details|found|internal|
                server|service|temporarily|http|status)\b
          )+\z
        }ix
        upstream_message = [
          OpenAI::Internal::Util.dig(body, [:error, :message]),
          OpenAI::Internal::Util.dig(body, [:error, :error_description]),
          OpenAI::Internal::Util.dig(body, :error_description),
          OpenAI::Internal::Util.dig(body, :error)
        ].find do |candidate|
          next false unless candidate.is_a?(String)

          classified_candidate = candidate[...512].encode(Encoding::UTF_8, invalid: :replace, undef: :replace)
          next false if classified_candidate.strip.empty? || classified_candidate.match?(sensitive_description)
          next false unless classified_candidate.match?(safe_description)

          diagnostic_words = classified_candidate.downcase.scan(/[a-z]+|\d+/)
          safe_named_code = classified_candidate.match?(/\A[a-z]+(?:_[a-z0-9]+){1,4}\z/i)
          unless safe_named_code ||
              classified_candidate.match?(/\d/) ||
              safe_provider_diagnostic?(diagnostic_words)
            next false
          end

          classified_markers = classified_candidate.gsub(/(?<=[a-z0-9])(?=[A-Z])/, " ").tr("_-", "  ")
          credential = classified_markers.match?(credential_description)
          content = classified_markers.match?(content_description)
          if classified_candidate.match?(/\d/)
            if credential
              quantity_indexes = diagnostic_words.each_index.select { diagnostic_words[_1].match?(/\A\d+\z/) }
              quantity_prefix = quantity_indexes.one? ? diagnostic_words[...quantity_indexes.first] : []
              safe_prefix_words = %w[the your request input output context maximum max minimum min limit length] +
                %w[contains exceeds exceed exceeded is of too long]
              only_quantity_tokens = classified_markers.scan(credential_description).all? { _1.match?(/\Atokens?\z/i) }
              safe_limit = content &&
                only_quantity_tokens &&
                quantity_indexes.one? &&
                diagnostic_words[quantity_indexes.first].length <= 8 &&
                quantity_prefix.all? { safe_prefix_words.include?(_1) } &&
                quantity_prefix.any? { %w[request input output context].include?(_1) } &&
                quantity_prefix.any? do
                  %w[maximum max minimum min limit length contains exceeds exceed exceeded].include?(_1)
                end &&
                [%w[token], %w[tokens], %w[input token], %w[input tokens], %w[output token], %w[output tokens]].include?(
                  diagnostic_words[(quantity_indexes.first + 1)..]
                )
              next false unless safe_limit
            else
              status_code = diagnostic_words.last
              safe_status_code = status_code.length == 3 &&
                ("100".."599").cover?(status_code) &&
                [%w[error], %w[status], %w[http status]].include?(diagnostic_words[...-1])
              next false unless safe_status_code || safe_named_code
            end
          end

          true
        end

        safe_url = OpenAI::Internal::Logging.safe_url(url).sub(/[?#].*/, "")
        fields = ["status=#{status}", "url=#{safe_url}"]
        fields << "message=#{bounded_status_field(upstream_message, limit: 512)}" if upstream_message

        fields.join(" ")
      end

      private def safe_provider_diagnostic?(words)
        words = words.drop(1) if %w[the your].include?(words.first)
        safe_templates = [
          %w[nested provider error],
          %w[nested provider explanation],
          %w[nested oauth provider error],
          %w[oauth provider rejected the request],
          %w[oauth credentials were rejected],
          %w[provider error],
          %w[provider failure],
          %w[provider rejected the request],
          %w[top level explanation],
          %w[rate limit reached please try again later],
          %w[you exceeded your current quota please check your plan and billing details],
          %w[requested model was not found],
          %w[requested model is unavailable],
          %w[internal server error],
          %w[service temporarily unavailable],
          %w[invalid bearer token],
          %w[invalid access token],
          %w[invalid token expired],
          %w[api key missing],
          %w[basic authentication failed],
          %w[access token is expired],
          %w[access token is expired please sign in again],
          %w[token is invalid],
          %w[token is invalid or has expired],
          %w[api key is missing],
          %w[api key required],
          %w[api key required for this operation],
          %w[api key format is invalid],
          %w[api key authentication failed],
          %w[api key cannot be empty],
          %w[api key has expired],
          %w[api key does not exist],
          %w[client secret missing],
          %w[client secret does not match],
          %w[password too short],
          %w[password cannot be blank],
          %w[api key is missing add one to your account settings],
          %w[api key is valid but does not have permission to access this resource],
          %w[client secret is invalid],
          %w[access token does not contain the required scopes],
          %w[signature is invalid],
          %w[request input is invalid],
          %w[input exceeds the maximum context length],
          %w[request contains too many input tokens],
          %w[request input is invalid expected a string],
          %w[input is invalid expected a string],
          %w[input is required],
          %w[input is required for this operation],
          %w[response is malformed],
          %w[response is malformed and could not be processed],
          %w[response could not be parsed as json],
          %w[response is malformed expected an object],
          %w[output is too long],
          %w[output is too long for the selected model],
          %w[output was truncated because it exceeded the maximum token limit],
          %w[api key is invalid check your credentials],
          %w[message is required],
          %w[content is required],
          %w[data url is invalid],
          %w[invalid data expected a string],
          %w[expected input string],
          %w[authentication failed],
          %w[authorization failed],
          %w[request failed],
          %w[request rejected],
          %w[input invalid],
          %w[response invalid],
          %w[output invalid],
          %w[model unavailable],
          %w[rate limit exceeded],
          %w[quota exceeded],
          %w[invalid request],
          %w[resource not found],
          %w[permission denied]
        ]
        safe_templates.include?(words)
      end

      private def bounded_status_field(value, limit:)
        text = value.to_s
        escaped = OpenAI::Internal::Logging.safe_field(text[...limit])
        return escaped if text.length <= limit && escaped.bytesize <= limit

        "#{escaped.byteslice(0, limit)}..."
      end
    end

    class BadRequestError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 400
    end

    class AuthenticationError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 401
    end

    class PermissionDeniedError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 403
    end

    class NotFoundError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 404
    end

    class ConflictError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 409
    end

    class UnprocessableEntityError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 422
    end

    class RateLimitError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = 429
    end

    class InternalServerError < OpenAI::Errors::APIStatusError
      HTTP_STATUS = (500..)
    end

    class OAuthError < OpenAI::Errors::APIStatusError
      # @return [OpenAI::Models::OAuthErrorCode::Variants, nil]
      attr_reader :error_code

      def initialize(status:, body:, headers:)
        error = OpenAI::Internal::Util.dig(body, :error)
        @error_code = OpenAI::Internal::Type::Converter.coerce(OpenAI::Models::OAuthErrorCode, error)

        message = if (error_description = OpenAI::Internal::Util.dig(body, :error_description))
          error_description
        elsif @error_code
          @error_code
        else
          "OAuth2 authentication error"
        end

        super(
          url: URI("https://auth.openai.com/oauth/token"),
          status: status,
          headers: headers,
          body: body,
          request: nil,
          response: nil,
          message: message
        )
      end
    end

    class SubjectTokenProviderError < OpenAI::Errors::Error
      attr_reader :provider
      attr_accessor :cause

      def initialize(message:, provider:, cause: nil)
        super(message)
        @provider = provider
        @cause = cause
      end
    end
  end
end
