# typed: strong

module OpenAI
  class ResponseMetadata
    sig { returns(Integer) }
    attr_reader :status

    sig { returns(T::Hash[String, String]) }
    attr_reader :headers

    sig { returns(T.nilable(String)) }
    attr_reader :request_id

    # @api private
    sig { returns(T.nilable(String)) }
    def observer_request_id
    end

    sig { returns(T.nilable(String)) }
    attr_reader :body

    # @api private
    sig do
      params(status: Integer, headers: T::Hash[String, String], body: T.nilable(String)).returns(
        T.attached_class
      )
    end
    def self.new(status:, headers:, body: nil)
    end

    # @api private
    sig { params(coder: T.untyped).void }
    def encode_with(coder)
    end

    # @api private
    sig { params(coder: T.untyped).void }
    def init_with(coder)
    end

    # @api private
    sig { returns(T::Array[T.any(Integer, T::Hash[String, String])]) }
    def marshal_dump
    end

    # @api private
    sig { params(values: T::Array[T.any(Integer, T::Hash[String, String])]).void }
    def marshal_load(values)
    end
  end

  class RetryEvent
    class Summary < Data
      sig { returns(String) }
      attr_reader :call_id

      sig { returns(Integer) }
      attr_reader :attempts_sent

      sig { returns(Integer) }
      attr_reader :attempt

      sig { returns(Integer) }
      attr_reader :max_attempts

      sig { returns(Symbol) }
      attr_reader :reason

      sig { returns(T.nilable(Integer)) }
      attr_reader :status

      sig { returns(T.nilable(String)) }
      attr_reader :request_id

      sig { returns(T.nilable(Float)) }
      attr_reader :server_delay

      sig { returns(Float) }
      attr_reader :delay

      sig { returns(Symbol) }
      attr_reader :delay_source

      sig { params(printer: T.untyped).void }
      def pretty_print(printer)
      end
    end

    sig do
      params(block: T.proc.params(summary: OpenAI::RetryEvent::Summary).void)
        .returns(T.proc.params(event: OpenAI::RetryEvent).void)
    end
    def self.observer(&block)
    end

    sig { returns(String) }
    attr_reader :call_id

    sig { returns(Integer) }
    attr_reader :attempts_sent

    sig { returns(Symbol) }
    attr_reader :reason

    sig { returns(Symbol) }
    attr_reader :delay_source

    sig { returns(T.nilable(Float)) }
    attr_reader :server_delay

    sig { returns(Integer) }
    attr_reader :attempt

    sig { returns(Integer) }
    attr_reader :max_attempts

    sig { returns(Float) }
    attr_reader :delay

    sig { returns(T.nilable(OpenAI::ResponseMetadata)) }
    attr_reader :response

    sig { returns(T.nilable(OpenAI::Errors::APIConnectionError)) }
    attr_reader :error

    sig do
      params(
        attempt: Integer,
        max_attempts: Integer,
        delay: Float,
        response: T.nilable(OpenAI::ResponseMetadata),
        error: T.nilable(OpenAI::Errors::APIConnectionError),
        call_id: String,
        attempts_sent: Integer,
        reason: Symbol,
        delay_source: Symbol,
        server_delay: T.nilable(Float)
      )
        .returns(T.attached_class)
    end
    def self.new(
      attempt:,
      max_attempts:,
      delay:,
      response:,
      error:,
      call_id: T.unsafe(nil),
      attempts_sent: T.unsafe(nil),
      reason: T.unsafe(nil),
      delay_source: :backoff,
      server_delay: nil
    )
    end

    sig { returns(T.nilable(Integer)) }
    def status
    end

    sig { returns(T.nilable(String)) }
    def request_id
    end
  end

  class CallFinishedEvent < Data
    sig { returns(String) }
    attr_reader :call_id

    sig { returns(Symbol) }
    attr_reader :outcome

    sig { returns(Symbol) }
    attr_reader :stop_reason

    sig { returns(Integer) }
    attr_reader :attempts_sent

    sig { returns(Float) }
    attr_reader :total_wait

    sig { returns(Float) }
    attr_reader :elapsed

    sig { returns(T.nilable(Integer)) }
    attr_reader :status

    sig { returns(T.nilable(String)) }
    attr_reader :request_id

    sig { returns(Integer) }
    attr_reader :retries_sent

    # @api private
    sig { params(printer: T.untyped).void }
    def pretty_print(printer)
    end
  end

  class HTTPClient
    class Request
      sig { returns(Symbol) }
      attr_reader :method

      sig { returns(URI::Generic) }
      attr_reader :url

      sig { returns(T::Hash[String, String]) }
      attr_reader :headers

      sig { returns(T.anything) }
      attr_reader :body

      sig { returns(T.nilable(Float)) }
      attr_reader :timeout

      sig do
        params(
          method: Symbol,
          url: URI::Generic,
          headers: T::Hash[String, String],
          body: T.anything,
          timeout: T.nilable(Float)
        )
          .returns(T.attached_class)
      end
      def self.new(method:, url:, headers:, body:, timeout:)
      end
    end

    class Response
      sig { returns(Integer) }
      attr_reader :status

      sig { returns(T::Hash[String, String]) }
      attr_reader :headers

      sig { returns(T::Enumerable[String]) }
      attr_reader :body

      sig { returns(OpenAI::ResponseMetadata) }
      attr_reader :metadata

      sig do
        params(
          status: Integer,
          headers: T::Hash[String, String],
          body: T.any(String, T::Enumerable[String])
        )
          .returns(T.attached_class)
      end
      def self.new(status:, headers:, body:)
      end
    end

    sig do
      params(request: OpenAI::HTTPClient::Request).returns(
        OpenAI::HTTPClient::Response
      )
    end
    def execute(request)
    end
  end
end
