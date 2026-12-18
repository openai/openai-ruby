# typed: strong

module OpenAI
  module Models

    module Responses

      class ReplaceToolUpdate < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ReplaceToolUpdate,
            OpenAI::Internal::AnyHash
          )
        end

        # Replace the active tools with these entries. An empty array clears all tools.
        sig {
          returns(
            T::Array[
              T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
            ]
          )
        }
        attr_accessor :replace

        sig do
          params(

            replace: T::Array[
              T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
            ]
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Replace the active tools with these entries. An empty array clears all tools.

          replace:
        )
        end

        sig do
          override.returns(
            {
              replace: T::Array[
                T.any(OpenAI::Responses::ToolDefinitionEntry::OrHash, OpenAI::Responses::ToolReferenceEntry::OrHash)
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
