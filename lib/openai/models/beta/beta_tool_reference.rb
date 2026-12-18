# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module BetaToolReference
        extend OpenAI::Internal::Type::Union

        discriminator :type

        variant :function, -> { OpenAI::Beta::BetaFunctionToolReference }

        variant :custom, -> { OpenAI::Beta::BetaCustomToolReference }

        variant :namespace, -> { OpenAI::Beta::BetaNamespaceToolReference }

        variant :mcp, -> { OpenAI::Beta::BetaMcpToolReference }

        variant -> { OpenAI::Beta::BetaHostedToolReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaFunctionToolReference, OpenAI::Models::Beta::BetaCustomToolReference, OpenAI::Models::Beta::BetaNamespaceToolReference, OpenAI::Models::Beta::BetaMcpToolReference, OpenAI::Models::Beta::BetaHostedToolReference)]
      end
    end

    BetaToolReference = Beta::BetaToolReference
  end
end
