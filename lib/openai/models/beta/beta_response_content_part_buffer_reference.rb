# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseContentPartBufferReference < OpenAI::Internal::Type::BaseModel
        # @!attribute buffer_id
        #   The identifier supplied when creating the buffer.
        #
        #   @return [String]
        required :buffer_id, String

        # @!attribute type
        #
        #   @return [Symbol, :content_part_buffer_reference]
        required :type, const: :content_part_buffer_reference

        # @!method initialize(buffer_id:, type: :content_part_buffer_reference)
        #   A reference to one temporary content buffer on this WebSocket connection and
        #   lane. Only valid inside user-message content in `response.create`. Acceptance
        #   consumes the buffer once. A connection accepts at most 16 in-flight buffered
        #   responses. The reference contains exactly `type` and `buffer_id`; it is not a
        #   stored item or output content.
        #
        #   @param buffer_id [String]
        #     The identifier supplied when creating the buffer.
        #
        #   @param type [Symbol, :content_part_buffer_reference]
      end
    end

    BetaResponseContentPartBufferReference = Beta::BetaResponseContentPartBufferReference
  end
end
