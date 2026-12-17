# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      module ToolUpdateEntry
        extend OpenAI::Internal::Type::Union

        variant -> { OpenAI::Responses::ToolDefinitionEntry }

        variant -> { OpenAI::Responses::ToolReferenceEntry }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Responses::ToolReferenceEntry)]
      end
    end
  end
end
