# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferReference = Beta::BetaResponseContentPartBufferReference

    module Beta

      class BetaResponseContentPartBufferReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferReference,
            OpenAI::Internal::AnyHash
          )
        end

        # The identifier supplied when creating the buffer.
        sig { returns(String) }
        attr_accessor :buffer_id

        sig { returns(Symbol) }
        attr_accessor :type

        # A reference to one temporary content buffer on this WebSocket connection and
        # lane. Only valid inside user-message content in `response.create`. Acceptance
        # consumes the buffer once. A connection accepts at most 16 in-flight buffered
        # responses. The reference contains exactly `type` and `buffer_id`; it is not a
        # stored item or output content.
        sig do
          params(

            buffer_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The identifier supplied when creating the buffer.
          buffer_id:,

          type: :content_part_buffer_reference
        )
        end

        sig do
          override.returns(
            {buffer_id: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
