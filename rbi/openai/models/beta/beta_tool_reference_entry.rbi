# typed: strong

module OpenAI
  module Models

    BetaToolReferenceEntry = Beta::BetaToolReferenceEntry

    module Beta

      class BetaToolReferenceEntry < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaToolReferenceEntry,
            OpenAI::Internal::AnyHash
          )
        end

        sig {
          returns(
            T.any(
              OpenAI::Beta::BetaFunctionToolReference,
              OpenAI::Beta::BetaCustomToolReference,
              OpenAI::Beta::BetaNamespaceToolReference,
              OpenAI::Beta::BetaMcpToolReference,
              OpenAI::Beta::BetaHostedToolReference
            )
          )
        }
        attr_accessor :reference

        sig do
          params(

            reference: T.any(
              OpenAI::Beta::BetaFunctionToolReference::OrHash,
              OpenAI::Beta::BetaCustomToolReference::OrHash,
              OpenAI::Beta::BetaNamespaceToolReference::OrHash,
              OpenAI::Beta::BetaMcpToolReference::OrHash,
              OpenAI::Beta::BetaHostedToolReference::OrHash
            )
          )
            .returns(T.attached_class)
        end
        def self.new(

          reference:
        )
        end

        sig do
          override.returns(
            {
              reference: T.any(
                OpenAI::Beta::BetaFunctionToolReference,
                OpenAI::Beta::BetaCustomToolReference,
                OpenAI::Beta::BetaNamespaceToolReference,
                OpenAI::Beta::BetaMcpToolReference,
                OpenAI::Beta::BetaHostedToolReference
              )
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
