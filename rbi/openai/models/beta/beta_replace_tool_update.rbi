# typed: strong

module OpenAI
  module Models

    BetaReplaceToolUpdate = Beta::BetaReplaceToolUpdate

    module Beta

      class BetaReplaceToolUpdate < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaReplaceToolUpdate,
            OpenAI::Internal::AnyHash
          )
        end

        # Replace the active tools with these entries. An empty array clears all tools.
        sig {
          returns(
            T::Array[T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)]
          )
        }
        attr_accessor :replace

        sig do
          params(

            replace: T::Array[
              T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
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
                T.any(OpenAI::Beta::BetaToolDefinitionEntry::OrHash, OpenAI::Beta::BetaToolReferenceEntry::OrHash)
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
