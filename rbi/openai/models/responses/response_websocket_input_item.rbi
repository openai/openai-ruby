# typed: strong

module OpenAI
  module Models

    module Responses

      # An input item for a response over WebSocket. Existing input items remain
      # accepted; user messages may also reference temporary content buffers.
      module ResponseWebsocketInputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            T.any(OpenAI::Responses::ResponseInputItem::Variants, T::Hash[Symbol, T.anything]),
            OpenAI::Responses::ResponseWebsocketUserMessage,
            OpenAI::Responses::ResponseVideoMetadataCallInput,
            OpenAI::Responses::ResponseVideoReadCallInput,
            OpenAI::Responses::ResponseVideoMetadataCallOutputInput,
            OpenAI::Responses::ResponseVideoReadCallOutputInput
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseWebsocketInputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
