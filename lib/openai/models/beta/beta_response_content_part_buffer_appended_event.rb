# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferAppendedEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute buffer_id
        #   The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @return [String]
        required :buffer_id, String

        # @!attribute expires_at
        #   Unix timestamp in seconds when this unused buffer expires.
        #
        #   @return [Integer]
        required :expires_at, Integer

        # @!attribute type
        #
        #   @return [Symbol, :"content_part_buffer.appended"]
        required :type, const: :"content_part_buffer.appended"

        # @!attribute stream_id
        #   The WebSocket lane. Omit this field to use the default lane.
        #
        #   @return [String, nil]
        optional :stream_id, String

        # @!method initialize(buffer_id:, expires_at:, stream_id: nil, type: :"content_part_buffer.appended")
        #   Acknowledges an append and reports the refreshed expiration time.
        #
        #   @param buffer_id [String]
        #     The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @param expires_at [Integer]
        #     Unix timestamp in seconds when this unused buffer expires.
        #
        #   @param stream_id [String]
        #     The WebSocket lane. Omit this field to use the default lane.
        #
        #   @param type [Symbol, :"content_part_buffer.appended"]
      end
    end

    BetaResponseContentPartBufferAppendedEvent = Beta::BetaResponseContentPartBufferAppendedEvent
  end
end
