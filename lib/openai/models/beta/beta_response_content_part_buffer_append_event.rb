# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferAppendEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute buffer_id
        #   The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @return [String]
        required :buffer_id, String

        # @!attribute data
        #   Independently encoded standard base64 audio bytes, without a data URL prefix.
        #
        #   @return [String]
        required :data, String

        # @!attribute type
        #
        #   @return [Symbol, :"content_part_buffer.append"]
        required :type, const: :"content_part_buffer.append"

        # @!attribute stream_id
        #   The WebSocket lane. Omit this field to use the default lane.
        #
        #   @return [String, nil]
        optional :stream_id, String

        # @!method initialize(buffer_id:, data:, stream_id: nil, type: :"content_part_buffer.append")
        #   Append successive chunks of one recording in order. Encode each chunk
        #   independently as standard base64, without a data URL prefix, and wait for
        #   `content_part_buffer.appended` before appending again or creating a response.
        #   Each append is limited to 256 KiB of decoded audio and 512 KiB of control-event
        #   JSON. The complete clip must be at most 20 minutes and fit within the 50 MiB
        #   data URL limit after base64 encoding, including its prefix. Do not replay an
        #   append after an error or connection loss when acceptance is uncertain.
        #
        #   @param buffer_id [String]
        #     The buffer identifier, scoped to this WebSocket connection and lane.
        #
        #   @param data [String]
        #     Independently encoded standard base64 audio bytes, without a data URL prefix.
        #
        #   @param stream_id [String]
        #     The WebSocket lane. Omit this field to use the default lane.
        #
        #   @param type [Symbol, :"content_part_buffer.append"]
      end
    end

    BetaResponseContentPartBufferAppendEvent = Beta::BetaResponseContentPartBufferAppendEvent
  end
end
