# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferDeleteEvent = Beta::BetaResponseContentPartBufferDeleteEvent

    module Beta

      class BetaResponseContentPartBufferDeleteEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferDeleteEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The buffer identifier, scoped to this WebSocket connection and lane.
        sig { returns(String) }
        attr_accessor :buffer_id

        sig { returns(Symbol) }
        attr_accessor :type

        # The WebSocket lane. Omit this field to use the default lane.
        sig { returns(T.nilable(String)) }
        attr_reader :stream_id

        sig { params(stream_id: String).void }
        attr_writer :stream_id

        # Discard a live, unused audio buffer on this connection and lane.
        sig do
          params(

            buffer_id: String,

            stream_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The buffer identifier, scoped to this WebSocket connection and lane.
          buffer_id:,

          # The WebSocket lane. Omit this field to use the default lane.
          stream_id: nil,

          type: :"content_part_buffer.delete"
        )
        end

        sig do
          override.returns(
            {buffer_id: String, type: Symbol, stream_id: T.nilable(String)}
          )
        end
        def to_hash
        end

      end

    end

  end
end
