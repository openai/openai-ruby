# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ToolReferenceEntry < OpenAI::Internal::Type::BaseModel
        # @!attribute reference
        #
        #   @return [OpenAI::Models::Responses::FunctionToolReference, OpenAI::Models::Responses::CustomToolReference, OpenAI::Models::Responses::NamespaceToolReference, OpenAI::Models::Responses::McpToolReference, OpenAI::Models::Responses::HostedToolReference]
        required :reference, union: -> { OpenAI::Responses::ToolReference }

        # @!method initialize(reference:)
        #   @param reference [OpenAI::Models::Responses::FunctionToolReference, OpenAI::Models::Responses::CustomToolReference, OpenAI::Models::Responses::NamespaceToolReference, OpenAI::Models::Responses::McpToolReference, OpenAI::Models::Responses::HostedToolReference]
      end
    end
  end
end
