# frozen_string_literal: true

require "logger"

module OpenAI
  # Metadata from the HTTP response backing a top-level SDK value.
  class ResponseMetadata
    # The HTTP response status code.
    #
    # @return [Integer]
    attr_reader :status

    # Immutable response headers with lowercase String keys.
    #
    # @return [Hash{String=>String}]
    attr_reader :headers

    # The request ID returned in the `x-request-id` response header.
    #
    # @return [String, nil]
    attr_reader :request_id

    # The exact response body when `include_raw_body: true` was requested.
    # Bodies are never retained by default or for streaming responses.
    #
    # @return [String, nil]
    attr_reader :body

    # @api private
    #
    # @param status [Integer]
    # @param headers [Hash{String=>String}]
    # @param body [String, nil]
    def initialize(status:, headers:, body: nil)
      @status = Integer(status)
      @headers = headers
        .to_h do |name, value|
          [name.to_s.downcase.freeze, value.to_s.dup.freeze]
        end
        .freeze
      @request_id = @headers["x-request-id"]
      @body = body.nil? || body.frozen? ? body : body.dup.freeze
      freeze
    end

    # Inspect metadata without exposing sensitive response headers.
    #
    # @return [String]
    def inspect = "#<#{self.class} status=#{@status}>"

    # @api private
    def observer_request_id
      @request_id if @request_id&.ascii_only? && /\A[a-zA-Z0-9_.:-]{1,256}\z/.match?(@request_id)
    end

    # Keep retained response bodies out of Psych object serialization.
    #
    # @api private
    # @param coder [Psych::Coder]
    # @return [void]
    def encode_with(coder)
      coder["status"] = @status
      coder["headers"] = @headers
    end

    # @api private
    # @param coder [Psych::Coder]
    # @return [void]
    def init_with(coder)
      initialize(status: coder["status"], headers: coder["headers"])
    end

    # Keep retained response bodies out of Marshal object serialization.
    #
    # @api private
    # @return [Array(Integer, Hash{String=>String})]
    def marshal_dump = [@status, @headers]

    # @api private
    # @param values [Array(Integer, Hash{String=>String})]
    # @return [void]
    def marshal_load(values)
      status, headers = values
      initialize(status: status, headers: headers)
    end
  end

  # Details about an API request retry that is about to run.
  class RetryEvent
    # Immutable fields for observers that don't need response headers or exceptions.
    Summary = Data.define(
      :call_id,
      :attempts_sent,
      :attempt,
      :max_attempts,
      :reason,
      :status,
      :request_id,
      :server_delay,
      :delay,
      :delay_source
    ) do
      def inspect = "#<#{self.class} attempt=#{attempt} max_attempts=#{max_attempts}>"
      alias to_s inspect

      # @api private
      def pretty_print(printer) = printer.text(inspect)
    end

    # Create an on_retry callback that receives only a {Summary}.
    #
    # @yieldparam summary [OpenAI::RetryEvent::Summary]
    # @return [Proc]
    def self.observer(&block)
      raise ArgumentError, "a block is required" unless block

      lambda do |event|
        block.call(
          Summary.new(
            call_id: event.call_id,
            attempts_sent: event.attempts_sent,
            attempt: event.attempt,
            max_attempts: event.max_attempts,
            reason: event.reason,
            status: event.status,
            request_id: event.response&.observer_request_id,
            server_delay: event.server_delay,
            delay: event.delay,
            delay_source: event.delay_source
          )
        )
      end
    end

    # Opaque identifier shared with the final call event.
    # @return [String]
    attr_reader :call_id

    # API dispatches so far, excluding redirects and credential exchanges.
    # @return [Integer]
    attr_reader :attempts_sent

    # One of :http, :timeout, :connection or :authentication.
    # @return [Symbol]
    attr_reader :reason

    # One of :retry_after_ms, :retry_after or :backoff.
    # @return [Symbol]
    attr_reader :delay_source

    # Valid server hint in seconds before any delay limit.
    # @return [Float, nil]
    attr_reader :server_delay

    # The one-based number of the upcoming attempt in the retry budget.
    #
    # @return [Integer]
    attr_reader :attempt

    # The maximum number of attempts, including the initial request.
    #
    # @return [Integer]
    attr_reader :max_attempts

    # The number of seconds the SDK will wait before the next attempt.
    #
    # @return [Float]
    attr_reader :delay

    # Metadata from the retryable HTTP response, if one was received.
    #
    # @return [OpenAI::ResponseMetadata, nil]
    attr_reader :response

    # A copy of the connection or timeout error for a failure before a response.
    #
    # @return [OpenAI::Errors::APIConnectionError, nil]
    attr_reader :error

    # @api private
    #
    # @param attempt [Integer]
    # @param max_attempts [Integer]
    # @param delay [Float]
    # @param response [OpenAI::ResponseMetadata, nil]
    # @param error [OpenAI::Errors::APIConnectionError, nil]
    def initialize(
      attempt:,
      max_attempts:,
      delay:,
      response:,
      error:,
      call_id: SecureRandom.uuid,
      attempts_sent: Integer(attempt) - 1,
      reason: nil,
      delay_source: :backoff,
      server_delay: nil
    )
      @call_id = call_id.dup.freeze
      @attempts_sent = attempts_sent
      @reason = reason || (error ? :connection : :http)
      @delay_source = delay_source
      @server_delay = server_delay
      @attempt = Integer(attempt)
      @max_attempts = Integer(max_attempts)
      @delay = Float(delay)
      @response = response
      @error = error
      freeze
    end

    # The status of the retryable response, if one was received.
    #
    # @return [Integer, nil]
    def status = @response&.status

    # The request ID of the retryable response, if one was received.
    #
    # @return [String, nil]
    def request_id = @response&.request_id

    # Keep response headers, URLs, and exception messages out of diagnostics.
    #
    # @return [String]
    def inspect = "#<#{self.class} attempt=#{@attempt} max_attempts=#{@max_attempts}>"
  end

  # One SDK call through response decoding or stream handoff. Durations are
  # monotonic seconds. No request body, URL, headers or exception is retained.
  CallFinishedEvent = Data.define(
    :call_id,
    :outcome,
    :stop_reason,
    :attempts_sent,
    :retries_sent,
    :total_wait,
    :elapsed,
    :status,
    :request_id
  ) do
    def inspect = "#<#{self.class} outcome=#{outcome} status=#{status}>"

    alias to_s inspect

    # Data's default pretty printer exposes every field, including request IDs.
    #
    # @api private
    # @param printer [PP]
    # @return [void]
    def pretty_print(printer) = printer.text(inspect)
  end

  # The transport boundary used by {OpenAI::Client}.
  #
  # Implement {#execute} to replace the SDK's HTTP transport. Subclassing this
  # class is optional; any object that implements the same method is accepted.
  # Most applications should use {OpenAI::NetHTTPClient}.
  class HTTPClient
    # NetHTTPClient has already advanced this reader past the headers. Let
    # Response apply the one-shot wrapper and cleanup together, exactly once.
    ExternalBody = Data.define(:reader, :on_close)
    private_constant :ExternalBody

    # An HTTP request prepared by the SDK.
    class Request
      # @return [Symbol]
      attr_reader :method

      # @return [URI::Generic]
      attr_reader :url

      # @return [Hash{String=>String}]
      attr_reader :headers

      # @return [Object, nil]
      attr_reader :body

      # @return [Float, nil]
      attr_reader :timeout

      # @param method [Symbol]
      # @param url [URI::Generic]
      # @param headers [Hash{String=>String}]
      # @param body [Object, nil]
      # @param timeout [Float, nil]
      def initialize(method:, url:, headers:, body:, timeout:)
        @method = method
        @url = url
        @headers = headers.dup.freeze
        @body = body
        @timeout = timeout
        freeze
      end
    end

    # An HTTP response returned to the SDK.
    class Response
      # @return [Integer]
      attr_reader :status

      # @return [Hash{String=>String}]
      attr_reader :headers

      # The body is normalized to a one-shot enumerable. If the supplied body
      # responds to `close`, the SDK calls it when the body is consumed or
      # discarded.
      #
      # @return [Enumerable<String>]
      attr_reader :body

      # Immutable metadata safe to retain after the response body is consumed.
      #
      # @return [OpenAI::ResponseMetadata]
      attr_reader :metadata

      # @param status [Integer]
      # @param headers [Hash{String=>String}]
      # @param body [String, Enumerable<String>]
      def initialize(status:, headers:, body:)
        unless body.is_a?(String) || body.respond_to?(:each) || body.is_a?(ExternalBody)
          raise ArgumentError, "`body` must be a String or respond to `each`"
        end

        @metadata = OpenAI::ResponseMetadata.new(status: status, headers: headers)
        @status = @metadata.status
        @headers = @metadata.headers
        @body = if body.is_a?(ExternalBody)
          OpenAI::Internal::Util.fused_enum(body.reader, external: true, &body.on_close)
        else
          source = body.is_a?(String) ? [body].freeze : body
          OpenAI::Internal::Util.fused_enum(source) do
            if source.respond_to?(:close)
              source.close
            else
              OpenAI::Internal::Util.close_fused!(source)
            end
          end
        end

        freeze
      end

      # Inspect response metadata without exposing sensitive headers or body content.
      #
      # @return [String]
      def inspect = "#<#{self.class} status=#{@status}>"
    end

    # Executes one SDK-prepared HTTP request.
    #
    # Implementations must return an {OpenAI::HTTPClient::Response}. Connection
    # pooling and transport-specific retries belong to the implementation; the
    # SDK remains responsible for API-level retries and redirects. Transport
    # failures should be raised as {OpenAI::Errors::APIConnectionError} or
    # {OpenAI::Errors::APITimeoutError} so the SDK can apply its retry policy;
    # other exceptions propagate without an SDK retry.
    #
    # @param request [OpenAI::HTTPClient::Request]
    # @return [OpenAI::HTTPClient::Response]
    def execute(request)
      raise NotImplementedError, "#{self.class} must implement #execute for #{request.class}"
    end
  end
end
