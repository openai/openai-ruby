# typed: strong

module OpenAI
  module Models

    module Responses

      module ToolReference
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::FunctionToolReference,
            OpenAI::Responses::CustomToolReference,
            OpenAI::Responses::NamespaceToolReference,
            OpenAI::Responses::McpToolReference,
            OpenAI::Responses::HostedToolReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ToolReference::Variants]) }
        def self.variants
        end

      end

    end

  end
end
