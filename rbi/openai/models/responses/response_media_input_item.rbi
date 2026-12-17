# typed: strong

module OpenAI
  module Models

    module Responses

      # An input item for response creation or compaction, including user media, tool
      # audio, and replay of client or hosted video reads.
      module ResponseMediaInputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseMediaUserMessage,
            T.any(OpenAI::Responses::ResponseInputItem::Variants, T::Hash[Symbol, T.anything]),
            OpenAI::Responses::ResponseVideoMetadataCallInput,
            OpenAI::Responses::ResponseVideoReadCallInput,
            OpenAI::Responses::ResponseVideoMetadataCallOutputInput,
            OpenAI::Responses::ResponseVideoReadCallOutputInput
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseMediaInputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
