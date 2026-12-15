# typed: strong

module OpenAI
  module Models

    module Realtime

      class RealtimeReasoning < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Realtime::RealtimeReasoning,
            OpenAI::Internal::AnyHash
          )
        end

        # Constrains effort on reasoning for reasoning-capable Realtime models such as
        # `gpt-realtime-2.1`.
        sig { returns(T.nilable(OpenAI::Realtime::RealtimeReasoningEffort::OrSymbol)) }
        attr_reader :effort

        sig { params(effort: OpenAI::Realtime::RealtimeReasoningEffort::OrSymbol).void }
        attr_writer :effort

        # Configuration for reasoning-capable Realtime models such as `gpt-realtime-2.1`.
        sig do
          params(

            effort: OpenAI::Realtime::RealtimeReasoningEffort::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Constrains effort on reasoning for reasoning-capable Realtime models such as
          # `gpt-realtime-2.1`.

          effort: nil
        )
        end

        sig do
          override.returns(
            {effort: OpenAI::Realtime::RealtimeReasoningEffort::OrSymbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
