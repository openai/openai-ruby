# typed: strong

module OpenAI
  module Models

    BetaIncrementalToolUpdate = Beta::BetaIncrementalToolUpdate

    module Beta

      class BetaIncrementalToolUpdate < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaIncrementalToolUpdate,
            OpenAI::Internal::AnyHash
          )
        end

        # Add or update tool definitions, or restore tools by reference.
        sig {
          returns(
            T.nilable(
              T::Array[
                T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
              ]
            )
          )
        }
        attr_reader :add

        sig {
          params(
            add: T::Array[
              T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
            ]
          )
            .void
        }
        attr_writer :add

        # Disable the tools selected by these references.
        sig {
          returns(
            T.nilable(
              T::Array[
                T.any(
                  OpenAI::Beta::BetaFunctionToolReference::OrHash,
                  OpenAI::Beta::BetaCustomToolReference::OrHash,
                  OpenAI::Beta::BetaNamespaceToolReference::OrHash,
                  OpenAI::Beta::BetaMcpToolReference::OrHash,
                  OpenAI::Beta::BetaHostedToolReference::OrHash
                )
              ]
            )
          )
        }
        attr_reader :remove

        sig {
          params(
            remove: T::Array[
              T.any(
                OpenAI::Beta::BetaFunctionToolReference::OrHash,
                OpenAI::Beta::BetaCustomToolReference::OrHash,
                OpenAI::Beta::BetaNamespaceToolReference::OrHash,
                OpenAI::Beta::BetaMcpToolReference::OrHash,
                OpenAI::Beta::BetaHostedToolReference::OrHash
              )
            ]
          )
            .void
        }
        attr_writer :remove

        sig do
          params(

            add: T::Array[
              T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
            ],

            remove: T::Array[
              T.any(
                OpenAI::Beta::BetaFunctionToolReference::OrHash,
                OpenAI::Beta::BetaCustomToolReference::OrHash,
                OpenAI::Beta::BetaNamespaceToolReference::OrHash,
                OpenAI::Beta::BetaMcpToolReference::OrHash,
                OpenAI::Beta::BetaHostedToolReference::OrHash
              )
            ]
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Add or update tool definitions, or restore tools by reference.
          add: nil,

          # Disable the tools selected by these references.

          remove: nil
        )
        end

        sig do
          override.returns(
            {
              add: T::Array[
                T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
              ],
              remove: T::Array[
                T.any(
                  OpenAI::Beta::BetaFunctionToolReference::OrHash,
                  OpenAI::Beta::BetaCustomToolReference::OrHash,
                  OpenAI::Beta::BetaNamespaceToolReference::OrHash,
                  OpenAI::Beta::BetaMcpToolReference::OrHash,
                  OpenAI::Beta::BetaHostedToolReference::OrHash
                )
              ]
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
