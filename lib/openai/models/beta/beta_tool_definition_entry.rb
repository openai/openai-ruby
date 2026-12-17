# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaToolDefinitionEntry < OpenAI::Internal::Type::BaseModel
        # @!attribute definition
        #   A tool that can be used to generate a response.
        #
        #   @return [OpenAI::Models::Beta::BetaToolDefinition::Function, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaToolDefinition::Mcp, OpenAI::Models::Beta::BetaToolDefinition::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaToolDefinition::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaToolDefinition::ImageGeneration, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool]
        required :definition, union: -> { OpenAI::Beta::BetaToolDefinition }

        # @!method initialize(definition:)
        #   @param definition [OpenAI::Models::Beta::BetaToolDefinition::Function, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaToolDefinition::Mcp, OpenAI::Models::Beta::BetaToolDefinition::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaToolDefinition::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaToolDefinition::ImageGeneration, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool]
        #     A tool that can be used to generate a response.
      end
    end

    BetaToolDefinitionEntry = Beta::BetaToolDefinitionEntry
  end
end
