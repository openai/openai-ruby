# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferAppendEvent = Beta::BetaResponseContentPartBufferAppendEvent

    module Beta

      class BetaResponseContentPartBufferAppendEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferAppendEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The buffer identifier, scoped to this WebSocket connection and lane.
        sig { returns(String) }
        attr_accessor :buffer_id

        # Independently encoded standard base64 audio bytes, without a data URL prefix.
        sig { returns(String) }
        attr_accessor :data

        sig { returns(Symbol) }
        attr_accessor :type

        # The WebSocket lane. Omit this field to use the default lane.
        sig { returns(T.nilable(String)) }
        attr_reader :stream_id

        sig { params(stream_id: String).void }
        attr_writer :stream_id

        # Append successive chunks of one recording in order. Encode each chunk
        # independently as standard base64, without a data URL prefix, and wait for
        # `content_part_buffer.appended` before appending again or creating a response.
        # Each append is limited to 256 KiB of decoded audio and 512 KiB of control-event
        # JSON. The complete clip must be at most 20 minutes and fit within the 50 MiB
        # data URL limit after base64 encoding, including its prefix. Do not replay an
        # append after an error or connection loss when acceptance is uncertain.
        sig do
          params(

            buffer_id: String,

            data: String,

            stream_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The buffer identifier, scoped to this WebSocket connection and lane.
          buffer_id:,

          # Independently encoded standard base64 audio bytes, without a data URL prefix.
          data:,

          # The WebSocket lane. Omit this field to use the default lane.
          stream_id: nil,

          type: :"content_part_buffer.append"
        )
        end

        sig do
          override.returns(
            {buffer_id: String, data: String, type: Symbol, stream_id: T.nilable(String)}
          )
        end
        def to_hash
        end

      end

    end

  end
end
