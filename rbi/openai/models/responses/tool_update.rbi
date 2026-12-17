# typed: strong

module OpenAI
  module Models

    module Responses

      module ToolUpdate
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ReplaceToolUpdate,
            OpenAI::Responses::IncrementalToolUpdate
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ToolUpdate::Variants]) }
        def self.variants
        end

      end

    end

  end
end
