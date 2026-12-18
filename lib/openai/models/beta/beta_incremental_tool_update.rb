# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaIncrementalToolUpdate < OpenAI::Internal::Type::BaseModel
        # @!attribute add
        #   Add or update tool definitions, or restore tools by reference.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaToolDefinitionEntry, OpenAI::Models::Beta::BetaToolReferenceEntry>, nil]
        optional :add, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaToolUpdateEntry] }

        # @!attribute remove
        #   Disable the tools selected by these references.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaFunctionToolReference, OpenAI::Models::Beta::BetaCustomToolReference, OpenAI::Models::Beta::BetaNamespaceToolReference, OpenAI::Models::Beta::BetaMcpToolReference, OpenAI::Models::Beta::BetaHostedToolReference>, nil]
        optional :remove, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaToolReference] }

        # @!method initialize(add: nil, remove: nil)
        #   @param add [Array<OpenAI::Models::Beta::BetaToolDefinitionEntry, OpenAI::Models::Beta::BetaToolReferenceEntry>]
        #     Add or update tool definitions, or restore tools by reference.
        #
        #   @param remove [Array<OpenAI::Models::Beta::BetaFunctionToolReference, OpenAI::Models::Beta::BetaCustomToolReference, OpenAI::Models::Beta::BetaNamespaceToolReference, OpenAI::Models::Beta::BetaMcpToolReference, OpenAI::Models::Beta::BetaHostedToolReference>]
        #     Disable the tools selected by these references.
      end
    end

    BetaIncrementalToolUpdate = Beta::BetaIncrementalToolUpdate
  end
end
