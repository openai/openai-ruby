# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      module ToolReference
        extend OpenAI::Internal::Type::Union

        discriminator :type

        variant :function, -> { OpenAI::Responses::FunctionToolReference }

        variant :custom, -> { OpenAI::Responses::CustomToolReference }

        variant :namespace, -> { OpenAI::Responses::NamespaceToolReference }

        variant :mcp, -> { OpenAI::Responses::McpToolReference }

        variant -> { OpenAI::Responses::HostedToolReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::FunctionToolReference, OpenAI::Models::Responses::CustomToolReference, OpenAI::Models::Responses::NamespaceToolReference, OpenAI::Models::Responses::McpToolReference, OpenAI::Models::Responses::HostedToolReference)]
      end
    end
  end
end
