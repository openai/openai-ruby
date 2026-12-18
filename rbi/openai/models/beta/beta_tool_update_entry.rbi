# typed: strong

module OpenAI
  module Models

    BetaToolUpdateEntry = Beta::BetaToolUpdateEntry

    module Beta

      module BetaToolUpdateEntry
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaToolDefinitionEntry,
            OpenAI::Beta::BetaToolReferenceEntry
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaToolUpdateEntry::Variants]) }
        def self.variants
        end

      end

    end

  end
end
