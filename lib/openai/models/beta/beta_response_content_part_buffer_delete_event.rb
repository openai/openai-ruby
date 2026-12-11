# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferDeleteEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute buffer_id
        #   The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @return [String]
        required :buffer_id, String

        # @!attribute type
        #
        #   @return [Symbol, :"content_part_buffer.delete"]
        required :type, const: :"content_part_buffer.delete"

        # @!attribute stream_id
        #   The WebSocket lane. Omit this field to use the default lane.
        #
        #   @return [String, nil]
        optional :stream_id, String

        # @!method initialize(buffer_id:, stream_id: nil, type: :"content_part_buffer.delete")
        #   Discard a live, unused audio buffer on this connection and lane.
        #
        #   @param buffer_id [String]
        #     The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @param stream_id [String]
        #     The WebSocket lane. Omit this field to use the default lane.
        #
        #   @param type [Symbol, :"content_part_buffer.delete"]
      end
    end

    BetaResponseContentPartBufferDeleteEvent = Beta::BetaResponseContentPartBufferDeleteEvent
  end
end
