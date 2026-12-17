# typed: strong

module OpenAI
  module Models

    BetaToolUpdate = Beta::BetaToolUpdate

    module Beta

      module BetaToolUpdate
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaReplaceToolUpdate,
            OpenAI::Beta::BetaIncrementalToolUpdate
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaToolUpdate::Variants]) }
        def self.variants
        end

      end

    end

  end
end
