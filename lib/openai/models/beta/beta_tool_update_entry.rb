# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module BetaToolUpdateEntry
        extend OpenAI::Internal::Type::Union

        variant -> { OpenAI::Beta::BetaToolDefinitionEntry }

        variant -> { OpenAI::Beta::BetaToolReferenceEntry }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaToolDefinitionEntry, OpenAI::Models::Beta::BetaToolReferenceEntry)]
      end
    end

    BetaToolUpdateEntry = Beta::BetaToolUpdateEntry
  end
end
