# frozen_string_literal: true

module OpenAI
  # Specify HTTP behaviour to use for a specific request. These options supplement
  # or override those provided at the client level.
  #
  # When making a request, you can pass an actual {RequestOptions} instance, or
  # simply pass a Hash with symbol keys matching the attributes on this class.
  class RequestOptions < OpenAI::Internal::Type::BaseModel
    # @api private
    module ExtraQueryValue
      extend OpenAI::Internal::Type::Union

      variant String
      variant OpenAI::Internal::Type::ArrayOf[String]
    end

    private_constant :ExtraQueryValue

    # @api private
    #
    # @param opts [OpenAI::RequestOptions, Hash{Symbol=>Object}]
    #
    # @raise [ArgumentError]
    def self.validate!(opts)
      case opts
      in OpenAI::RequestOptions | Hash
        opts.to_h.each do |k, value|
          unless fields.include?(k)
            raise ArgumentError.new("Request `opts` keys must be one of #{fields.keys}, got #{k.inspect}")
          end

          if (k == :on_retry || k == :on_call_finished) && !value.nil? && !value.respond_to?(:call)
            raise ArgumentError, "`#{k}` must respond to `call`"
          end

          if k == :retry_deadline && !value.nil? && !value.is_a?(Time)
            raise ArgumentError, "`retry_deadline` must be a Time"
          end

          if k == :max_saved_error_bytes && !value.nil? && (!value.is_a?(Integer) || value.negative?)
            raise ArgumentError, "`max_saved_error_bytes` must be a nonnegative integer"
          end
        end
      else
        raise ArgumentError.new("Request `opts` must be a Hash or RequestOptions, got #{opts.inspect}")
      end
    end

    # @!attribute idempotency_key
    #   Idempotency key to send with request and all associated retries. Will only be
    #   sent for write requests.
    #
    #   @return [String, nil]
    optional :idempotency_key, String

    # @!attribute extra_query
    #   Extra query params to send with the request. These are `.merge`’d into any
    #   `query` given at the client level.
    #
    #   @return [Hash{String=>Array<String>, String, nil}, nil]
    optional(
      :extra_query,
      OpenAI::Internal::Type::HashOf[{union: ExtraQueryValue}, nil?: true]
    )

    # @!attribute extra_headers
    #   Extra headers to send with the request. These are `.merged`’d into any
    #   `extra_headers` given at the client level.
    #
    #   @return [Hash{String=>String, nil}, nil]
    optional :extra_headers, OpenAI::Internal::Type::HashOf[String, nil?: true]

    # @!attribute extra_body
    #   Extra data to send with the request. These are deep merged into any data
    #   generated as part of the normal request.
    #
    #   @return [Object, nil]
    optional :extra_body, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Unknown]

    # @!attribute max_retries
    #   Maximum number of retries to attempt after a failed initial request.
    #
    #   @return [Integer, nil]
    optional :max_retries, Integer

    # @!attribute retry_deadline
    #   Latest time to start a retry after HTTP 429. Does not interrupt a request in flight.
    #
    #   @return [Time, nil]
    optional :retry_deadline, Time

    # @!attribute max_saved_error_bytes
    #   Bytes to retain from a streamed 429 body when a retry deadline applies.
    #   Defaults to 4 MiB. Set to zero to skip this copy.
    #
    #   @return [Integer, nil]
    optional :max_saved_error_bytes, Integer

    # @!attribute on_retry
    #   Override the client retry callback. Pass nil to disable it for this request.
    #   @return [Proc, nil]
    optional :on_retry, OpenAI::Internal::Type::Unknown

    # @!attribute on_call_finished
    #   Override the completion callback. Pass nil to disable it for this request.
    #   @return [Proc, nil]
    optional :on_call_finished, OpenAI::Internal::Type::Unknown

    # @!attribute timeout
    #   Request timeout in seconds.
    #
    #   @return [Float, nil]
    optional :timeout, Float

    # @!attribute include_raw_body
    #   Retain the exact successful HTTP response body on the returned model,
    #   page, or direct binary StringIO response through `last_response.body`.
    #   Body retention is disabled by default and cannot be enabled for
    #   streaming responses.
    #
    #   @return [Boolean, nil]
    optional :include_raw_body, OpenAI::Internal::Type::Boolean

    # @!method initialize(values = {})
    #   Returns a new instance of RequestOptions.
    #
    #   @param values [Hash{Symbol=>Object}]

    define_sorbet_constant!(:OrHash) do
      T.type_alias { T.any(OpenAI::RequestOptions, OpenAI::Internal::AnyHash) }
    end
  end
end
