# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferCreatedEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute buffer_id
        #   The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @return [String]
        required :buffer_id, String

        # @!attribute content
        #   Declares the format of the audio that will be appended to a buffer. Encoded
        #   chunks must concatenate into a single valid file; raw chunks must concatenate
        #   into valid samples in the declared format.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseContentPartBufferAudio]
        required :content, -> { OpenAI::Beta::BetaResponseContentPartBufferAudio }

        # @!attribute expires_at
        #   Unix timestamp in seconds when this unused buffer expires.
        #
        #   @return [Integer]
        required :expires_at, Integer

        # @!attribute type
        #
        #   @return [Symbol, :"content_part_buffer.created"]
        required :type, const: :"content_part_buffer.created"

        # @!attribute stream_id
        #   The WebSocket lane. Omit this field to use the default lane.
        #
        #   @return [String, nil]
        optional :stream_id, String

        # @!method initialize(buffer_id:, content:, expires_at:, stream_id: nil, type: :"content_part_buffer.created")
        #   Acknowledges buffer creation and reports its expiration time.
        #
        #   @param buffer_id [String]
        #     The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @param content [OpenAI::Models::Beta::BetaResponseContentPartBufferAudio]
        #     Declares the format of the audio that will be appended to a buffer. Encoded
        #     chunks must concatenate into a single valid file; raw chunks must concatenate
        #     into valid samples in the declared format.
        #
        #   @param expires_at [Integer]
        #     Unix timestamp in seconds when this unused buffer expires.
        #
        #   @param stream_id [String]
        #     The WebSocket lane. Omit this field to use the default lane.
        #
        #   @param type [Symbol, :"content_part_buffer.created"]
      end
    end

    BetaResponseContentPartBufferCreatedEvent = Beta::BetaResponseContentPartBufferCreatedEvent
  end
end
