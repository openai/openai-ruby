# typed: strong

module OpenAI
  module Models

    BetaResponseWebsocketInputItem = Beta::BetaResponseWebsocketInputItem

    module Beta

      # An input item for a response over WebSocket, including tool audio. Only user
      # messages may reference temporary content buffers.
      module BetaResponseWebsocketInputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            T.any(OpenAI::Beta::BetaResponseInputItem::Variants, T::Hash[Symbol, T.anything]),
            OpenAI::Beta::BetaResponseWebsocketUserMessage,
            OpenAI::Beta::BetaResponseVideoMetadataCallInput,
            OpenAI::Beta::BetaResponseVideoReadCallInput,
            OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput,
            OpenAI::Beta::BetaResponseVideoReadCallOutputInput
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketInputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
