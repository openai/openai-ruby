# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferCreateEvent < OpenAI::Internal::Type::BaseModel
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

        # @!attribute type
        #
        #   @return [Symbol, :"content_part_buffer.create"]
        required :type, const: :"content_part_buffer.create"

        # @!attribute stream_id
        #   The WebSocket lane. Omit this field to use the default lane.
        #
        #   @return [String, nil]
        optional :stream_id, String

        # @!method initialize(buffer_id:, content:, stream_id: nil, type: :"content_part_buffer.create")
        #   Create a temporary audio buffer on this connection and lane. Declare the actual
        #   source format and wait for `content_part_buffer.created` before appending. The
        #   buffer expires five minutes after creation or the last successful append. At
        #   most 16 buffers may be live on one connection. Live buffers and accepted
        #   in-flight buffered responses share a 64 MiB audio budget. Closing the connection
        #   discards its buffers. Each control event must fit within 512 KiB of JSON.
        #
        #   @param buffer_id [String]
        #     The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @param content [OpenAI::Models::Beta::BetaResponseContentPartBufferAudio]
        #     Declares the format of the audio that will be appended to a buffer. Encoded
        #     chunks must concatenate into a single valid file; raw chunks must concatenate
        #     into valid samples in the declared format.
        #
        #   @param stream_id [String]
        #     The WebSocket lane. Omit this field to use the default lane.
        #
        #   @param type [Symbol, :"content_part_buffer.create"]
      end
    end

    BetaResponseContentPartBufferCreateEvent = Beta::BetaResponseContentPartBufferCreateEvent
  end
end
