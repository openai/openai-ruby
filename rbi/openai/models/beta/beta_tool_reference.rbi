# typed: strong

module OpenAI
  module Models

    BetaToolReference = Beta::BetaToolReference

    module Beta

      module BetaToolReference
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaFunctionToolReference,
            OpenAI::Beta::BetaCustomToolReference,
            OpenAI::Beta::BetaNamespaceToolReference,
            OpenAI::Beta::BetaMcpToolReference,
            OpenAI::Beta::BetaHostedToolReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaToolReference::Variants]) }
        def self.variants
        end

      end

    end

  end
end
