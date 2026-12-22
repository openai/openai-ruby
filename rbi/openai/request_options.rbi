# typed: strong

module OpenAI
  # Specify HTTP behaviour to use for a specific request. These options supplement
  # or override those provided at the client level.
  #
  # When making a request, you can pass an actual {RequestOptions} instance, or
  # simply pass a Hash with symbol keys matching the attributes on this class.
  class RequestOptions < OpenAI::Internal::Type::BaseModel
    OrHash = T.type_alias { T.any(OpenAI::RequestOptions, OpenAI::Internal::AnyHash) }

    # @api private
    sig { params(opts: OpenAI::RequestOptions::OrHash).void }
    def self.validate!(opts)
    end

    # Idempotency key to send with request and all associated retries. Will only be
    # sent for write requests.
    sig { returns(T.nilable(String)) }
    attr_accessor :idempotency_key

    # Extra query params to send with the request. These are `.merge`’d into any
    # `query` given at the client level.
    sig do
      returns(
        T.nilable(T::Hash[String, T.nilable(T.any(T::Array[String], String))])
      )
    end

    attr_accessor :extra_query

    # Extra headers to send with the request. These are `.merged`’d into any
    # `extra_headers` given at the client level.
    sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
    attr_accessor :extra_headers

    # Extra data to send with the request. These are deep merged into any data
    # generated as part of the normal request.
    sig { returns(T.nilable(T.anything)) }
    attr_accessor :extra_body

    # Maximum number of retries to attempt after a failed initial request.
    sig { returns(T.nilable(Integer)) }
    attr_accessor :max_retries

    sig { returns(T.nilable(Time)) }
    attr_accessor :retry_deadline

    sig { returns(T.nilable(Integer)) }
    attr_accessor :max_saved_error_bytes

    sig { returns(T.nilable(T.proc.params(event: OpenAI::RetryEvent).void)) }
    attr_accessor :on_retry

    sig { returns(T.nilable(T.proc.params(event: OpenAI::CallFinishedEvent).void)) }
    attr_accessor :on_call_finished

    # Request timeout in seconds.
    sig { returns(T.nilable(Float)) }
    attr_accessor :timeout

    # Retain the exact successful response body on `last_response.body`.
    sig { returns(T.nilable(T::Boolean)) }
    attr_accessor :include_raw_body

    # Returns a new instance of RequestOptions.
    sig { params(values: OpenAI::Internal::AnyHash).returns(T.attached_class) }
    def self.new(values = {})
    end
  end
end
