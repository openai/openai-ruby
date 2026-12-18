# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ReplaceToolUpdate < OpenAI::Internal::Type::BaseModel
        # @!attribute replace
        #   Replace the active tools with these entries. An empty array clears all tools.
        #
        #   @return [Array<OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Responses::ToolReferenceEntry>]
        required :replace, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ToolUpdateEntry] }

        # @!method initialize(replace:)
        #   @param replace [Array<OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Responses::ToolReferenceEntry>]
        #     Replace the active tools with these entries. An empty array clears all tools.
      end
    end
  end
end
