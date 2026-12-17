# typed: strong

module OpenAI
  module Models

    module Responses

      module ToolUpdateEntry
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ToolDefinitionEntry,
            OpenAI::Responses::ToolReferenceEntry
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ToolUpdateEntry::Variants]) }
        def self.variants
        end

      end

    end

  end
end
