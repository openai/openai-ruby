# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class IncrementalToolUpdate < OpenAI::Internal::Type::BaseModel
        # @!attribute add
        #   Add or update tool definitions, or restore tools by reference.
        #
        #   @return [Array<OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Responses::ToolReferenceEntry>, nil]
        optional :add, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ToolUpdateEntry] }

        # @!attribute remove
        #   Disable the tools selected by these references.
        #
        #   @return [Array<OpenAI::Models::Responses::FunctionToolReference, OpenAI::Models::Responses::CustomToolReference, OpenAI::Models::Responses::NamespaceToolReference, OpenAI::Models::Responses::McpToolReference, OpenAI::Models::Responses::HostedToolReference>, nil]
        optional :remove, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ToolReference] }

        # @!method initialize(add: nil, remove: nil)
        #   @param add [Array<OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Responses::ToolReferenceEntry>]
        #     Add or update tool definitions, or restore tools by reference.
        #
        #   @param remove [Array<OpenAI::Models::Responses::FunctionToolReference, OpenAI::Models::Responses::CustomToolReference, OpenAI::Models::Responses::NamespaceToolReference, OpenAI::Models::Responses::McpToolReference, OpenAI::Models::Responses::HostedToolReference>]
        #     Disable the tools selected by these references.
      end
    end
  end
end
