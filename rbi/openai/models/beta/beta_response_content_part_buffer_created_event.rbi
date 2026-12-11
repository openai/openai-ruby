# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferCreatedEvent = Beta::BetaResponseContentPartBufferCreatedEvent

    module Beta

      class BetaResponseContentPartBufferCreatedEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferCreatedEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The buffer identifier, scoped to this WebSocket connection and lane.
        sig { returns(String) }
        attr_accessor :buffer_id

        # Declares the format of the audio that will be appended to a buffer. Encoded
        # chunks must concatenate into a single valid file; raw chunks must concatenate
        # into valid samples in the declared format.
        sig { returns(OpenAI::Beta::BetaResponseContentPartBufferAudio) }
        attr_reader :content

        sig { params(content: OpenAI::Beta::BetaResponseContentPartBufferAudio::OrHash).void }
        attr_writer :content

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

        # Acknowledges buffer creation and reports its expiration time.
        sig do
          params(

            buffer_id: String,

            content: OpenAI::Beta::BetaResponseContentPartBufferAudio::OrHash,

            expires_at: Integer,

            stream_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The buffer identifier, scoped to this WebSocket connection and lane.
          buffer_id:,

          # Declares the format of the audio that will be appended to a buffer. Encoded
          # chunks must concatenate into a single valid file; raw chunks must concatenate
          # into valid samples in the declared format.
          content:,

          # Unix timestamp in seconds when this unused buffer expires.
          expires_at:,

          # The WebSocket lane. Omit this field to use the default lane.
          stream_id: nil,

          type: :"content_part_buffer.created"
        )
        end

        sig do
          override.returns(
            {
              buffer_id: String,
              content: OpenAI::Beta::BetaResponseContentPartBufferAudio,
              expires_at: Integer,
              type: Symbol,
              stream_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
