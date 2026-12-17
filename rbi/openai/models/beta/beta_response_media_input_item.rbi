# typed: strong

module OpenAI
  module Models

    BetaResponseMediaInputItem = Beta::BetaResponseMediaInputItem

    module Beta

      # An input item for response creation or compaction, including user media, tool
      # audio, and replay of client or hosted video reads.
      module BetaResponseMediaInputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseMediaUserMessage,
            T.any(OpenAI::Beta::BetaResponseInputItem::Variants, T::Hash[Symbol, T.anything]),
            OpenAI::Beta::BetaResponseVideoMetadataCallInput,
            OpenAI::Beta::BetaResponseVideoReadCallInput,
            OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput,
            OpenAI::Beta::BetaResponseVideoReadCallOutputInput
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseMediaInputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
