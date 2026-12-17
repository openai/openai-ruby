# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ToolDefinitionEntry < OpenAI::Internal::Type::BaseModel
        # @!attribute definition
        #   A tool that can be used to generate a response.
        #
        #   @return [OpenAI::Models::Responses::ToolDefinition::Function, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::ToolDefinition::Mcp, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::ToolDefinition::ProgrammaticToolCalling, OpenAI::Models::Responses::ToolDefinition::ImageGeneration, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool]
        required :definition, union: -> { OpenAI::Responses::ToolDefinition }

        # @!method initialize(definition:)
        #   @param definition [OpenAI::Models::Responses::ToolDefinition::Function, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::ToolDefinition::Mcp, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::ToolDefinition::ProgrammaticToolCalling, OpenAI::Models::Responses::ToolDefinition::ImageGeneration, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool]
        #     A tool that can be used to generate a response.
      end
    end
  end
end
