# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaReplaceToolUpdate < OpenAI::Internal::Type::BaseModel
        # @!attribute replace
        #   Replace the active tools with these entries. An empty array clears all tools.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaToolDefinitionEntry, OpenAI::Models::Beta::BetaToolReferenceEntry>]
        required :replace, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaToolUpdateEntry] }

        # @!method initialize(replace:)
        #   @param replace [Array<OpenAI::Models::Beta::BetaToolDefinitionEntry, OpenAI::Models::Beta::BetaToolReferenceEntry>]
        #     Replace the active tools with these entries. An empty array clears all tools.
      end
    end

    BetaReplaceToolUpdate = Beta::BetaReplaceToolUpdate
  end
end
