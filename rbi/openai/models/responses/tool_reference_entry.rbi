# typed: strong

module OpenAI
  module Models

    module Responses

      class ToolReferenceEntry < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ToolReferenceEntry,
            OpenAI::Internal::AnyHash
          )
        end

        sig {
          returns(
            T.any(
              OpenAI::Responses::FunctionToolReference::OrHash,
              OpenAI::Responses::CustomToolReference::OrHash,
              OpenAI::Responses::NamespaceToolReference::OrHash,
              OpenAI::Responses::McpToolReference::OrHash,
              OpenAI::Responses::HostedToolReference::OrHash
            )
          )
        }
        attr_accessor :reference

        sig do
          params(

            reference: T.any(
              OpenAI::Responses::FunctionToolReference::OrHash,
              OpenAI::Responses::CustomToolReference::OrHash,
              OpenAI::Responses::NamespaceToolReference::OrHash,
              OpenAI::Responses::McpToolReference::OrHash,
              OpenAI::Responses::HostedToolReference::OrHash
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
                OpenAI::Responses::FunctionToolReference::OrHash,
                OpenAI::Responses::CustomToolReference::OrHash,
                OpenAI::Responses::NamespaceToolReference::OrHash,
                OpenAI::Responses::McpToolReference::OrHash,
                OpenAI::Responses::HostedToolReference::OrHash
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
