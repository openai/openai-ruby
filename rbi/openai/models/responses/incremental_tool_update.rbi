# typed: strong

module OpenAI
  module Models

    module Responses

      class IncrementalToolUpdate < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::IncrementalToolUpdate,
            OpenAI::Internal::AnyHash
          )
        end

        # Add or update tool definitions, or restore tools by reference.
        sig {
          returns(
            T.nilable(
              T::Array[
                T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
              ]
            )
          )
        }
        attr_reader :add

        sig {
          params(
            add: T::Array[
              T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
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
                  OpenAI::Responses::FunctionToolReference::OrHash,
                  OpenAI::Responses::CustomToolReference::OrHash,
                  OpenAI::Responses::NamespaceToolReference::OrHash,
                  OpenAI::Responses::McpToolReference::OrHash,
                  OpenAI::Responses::HostedToolReference::OrHash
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
                OpenAI::Responses::FunctionToolReference::OrHash,
                OpenAI::Responses::CustomToolReference::OrHash,
                OpenAI::Responses::NamespaceToolReference::OrHash,
                OpenAI::Responses::McpToolReference::OrHash,
                OpenAI::Responses::HostedToolReference::OrHash
              )
            ]
          )
            .void
        }
        attr_writer :remove

        sig do
          params(

            add: T::Array[
              T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
            ],

            remove: T::Array[
              T.any(
                OpenAI::Responses::FunctionToolReference::OrHash,
                OpenAI::Responses::CustomToolReference::OrHash,
                OpenAI::Responses::NamespaceToolReference::OrHash,
                OpenAI::Responses::McpToolReference::OrHash,
                OpenAI::Responses::HostedToolReference::OrHash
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
                T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
              ],
              remove: T::Array[
                T.any(
                  OpenAI::Responses::FunctionToolReference::OrHash,
                  OpenAI::Responses::CustomToolReference::OrHash,
                  OpenAI::Responses::NamespaceToolReference::OrHash,
                  OpenAI::Responses::McpToolReference::OrHash,
                  OpenAI::Responses::HostedToolReference::OrHash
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
