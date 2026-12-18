# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module BetaToolUpdate
        extend OpenAI::Internal::Type::Union

        variant -> { OpenAI::Beta::BetaReplaceToolUpdate }

        variant -> { OpenAI::Beta::BetaIncrementalToolUpdate }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaReplaceToolUpdate, OpenAI::Models::Beta::BetaIncrementalToolUpdate)]
      end
    end

    BetaToolUpdate = Beta::BetaToolUpdate
  end
end
