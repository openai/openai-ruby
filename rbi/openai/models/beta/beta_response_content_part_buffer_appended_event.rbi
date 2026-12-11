# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferAppendedEvent = Beta::BetaResponseContentPartBufferAppendedEvent

    module Beta

      class BetaResponseContentPartBufferAppendedEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferAppendedEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The buffer identifier, scoped to this WebSocket connection and lane.
        sig { returns(String) }
        attr_accessor :buffer_id

        # Unix timestamp in seconds when this unused buffer expires.
        sig { returns(Integer) }
        attr_accessor :expires_at

        sig { returns(Symbol) }
        attr_accessor :type

        # The WebSocket lane. Omit this field to use the default lane.
        sig { returns(T.nilable(String)) }
        attr_reader :stream_id

        sig { params(stream_id: String).void }
        attr_writer :stream_id

        # Acknowledges an append and reports the refreshed expiration time.
        sig do
          params(

            buffer_id: String,

            expires_at: Integer,

            stream_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The buffer identifier, scoped to this WebSocket connection and lane.
          buffer_id:,

          # Unix timestamp in seconds when this unused buffer expires.
          expires_at:,

          # The WebSocket lane. Omit this field to use the default lane.
          stream_id: nil,

          type: :"content_part_buffer.appended"
        )
        end

        sig do
          override.returns(
            {buffer_id: String, expires_at: Integer, type: Symbol, stream_id: T.nilable(String)}
          )
        end
        def to_hash
        end

      end

    end

  end
end
