# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferCreateEvent = Beta::BetaResponseContentPartBufferCreateEvent

    module Beta

      class BetaResponseContentPartBufferCreateEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferCreateEvent,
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

        sig { returns(Symbol) }
        attr_accessor :type

        # The WebSocket lane. Omit this field to use the default lane.
        sig { returns(T.nilable(String)) }
        attr_reader :stream_id

        sig { params(stream_id: String).void }
        attr_writer :stream_id

        # Create a temporary audio buffer on this connection and lane. Declare the actual
        # source format and wait for `content_part_buffer.created` before appending. The
        # buffer expires five minutes after creation or the last successful append. At
        # most 16 buffers may be live on one connection. Live buffers and accepted
        # in-flight buffered responses share a 64 MiB audio budget. Closing the connection
        # discards its buffers. Each control event must fit within 512 KiB of JSON.
        sig do
          params(

            buffer_id: String,

            content: OpenAI::Beta::BetaResponseContentPartBufferAudio::OrHash,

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

          # The WebSocket lane. Omit this field to use the default lane.
          stream_id: nil,

          type: :"content_part_buffer.create"
        )
        end

        sig do
          override.returns(
            {
              buffer_id: String,
              content: OpenAI::Beta::BetaResponseContentPartBufferAudio,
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
