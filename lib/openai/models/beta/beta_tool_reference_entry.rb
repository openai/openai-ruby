# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaToolReferenceEntry < OpenAI::Internal::Type::BaseModel
        # @!attribute reference
        #
        #   @return [OpenAI::Models::Beta::BetaFunctionToolReference, OpenAI::Models::Beta::BetaCustomToolReference, OpenAI::Models::Beta::BetaNamespaceToolReference, OpenAI::Models::Beta::BetaMcpToolReference, OpenAI::Models::Beta::BetaHostedToolReference]
        required :reference, union: -> { OpenAI::Beta::BetaToolReference }

        # @!method initialize(reference:)
        #   @param reference [OpenAI::Models::Beta::BetaFunctionToolReference, OpenAI::Models::Beta::BetaCustomToolReference, OpenAI::Models::Beta::BetaNamespaceToolReference, OpenAI::Models::Beta::BetaMcpToolReference, OpenAI::Models::Beta::BetaHostedToolReference]
      end
    end

    BetaToolReferenceEntry = Beta::BetaToolReferenceEntry
  end
end
