# typed: strong

module OpenAI
  module Models

    BetaToolDefinitionEntry = Beta::BetaToolDefinitionEntry

    module Beta

      class BetaToolDefinitionEntry < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaToolDefinitionEntry,
            OpenAI::Internal::AnyHash
          )
        end

        # A tool that can be used to generate a response.
        sig {
          returns(
            T.any(
              OpenAI::Beta::BetaToolDefinition::Function,
              OpenAI::Beta::BetaFileSearchTool,
              OpenAI::Beta::BetaComputerTool,
              OpenAI::Beta::BetaComputerUsePreviewTool,
              OpenAI::Beta::BetaToolDefinition::Mcp,
              OpenAI::Beta::BetaToolDefinition::CodeInterpreter,
              OpenAI::Beta::BetaClockTool,
              OpenAI::Beta::BetaToolDefinition::ProgrammaticToolCalling,
              OpenAI::Beta::BetaToolDefinition::ImageGeneration,
              OpenAI::Beta::BetaFunctionShellTool,
              OpenAI::Beta::BetaCustomTool,
              OpenAI::Beta::BetaNamespaceTool,
              OpenAI::Beta::BetaToolSearchTool,
              OpenAI::Beta::BetaApplyPatchTool,
              OpenAI::Beta::BetaResponseVideoReadTool,
              OpenAI::Beta::BetaWebSearchTool,
              OpenAI::Beta::BetaWebSearchPreviewTool
            )
          )
        }
        attr_accessor :definition

        sig do
          params(

            definition: T.any(
              OpenAI::Beta::BetaToolDefinition::Function::OrHash,
              OpenAI::Beta::BetaFileSearchTool::OrHash,
              OpenAI::Beta::BetaComputerTool::OrHash,
              OpenAI::Beta::BetaComputerUsePreviewTool::OrHash,
              OpenAI::Beta::BetaToolDefinition::Mcp::OrHash,
              OpenAI::Beta::BetaToolDefinition::CodeInterpreter::OrHash,
              OpenAI::Beta::BetaClockTool::OrHash,
              OpenAI::Beta::BetaToolDefinition::ProgrammaticToolCalling::OrHash,
              OpenAI::Beta::BetaToolDefinition::ImageGeneration::OrHash,
              OpenAI::Beta::BetaFunctionShellTool::OrHash,
              OpenAI::Beta::BetaCustomTool::OrHash,
              OpenAI::Beta::BetaNamespaceTool::OrHash,
              OpenAI::Beta::BetaToolSearchTool::OrHash,
              OpenAI::Beta::BetaApplyPatchTool::OrHash,
              OpenAI::Beta::BetaResponseVideoReadTool::OrHash,
              OpenAI::Beta::BetaWebSearchTool::OrHash,
              OpenAI::Beta::BetaWebSearchPreviewTool::OrHash
            )
          )
            .returns(T.attached_class)
        end
        def self.new(

          # A tool that can be used to generate a response.

          definition:
        )
        end

        sig do
          override.returns(
            {
              definition: T.any(
                OpenAI::Beta::BetaToolDefinition::Function,
                OpenAI::Beta::BetaFileSearchTool,
                OpenAI::Beta::BetaComputerTool,
                OpenAI::Beta::BetaComputerUsePreviewTool,
                OpenAI::Beta::BetaToolDefinition::Mcp,
                OpenAI::Beta::BetaToolDefinition::CodeInterpreter,
                OpenAI::Beta::BetaClockTool,
                OpenAI::Beta::BetaToolDefinition::ProgrammaticToolCalling,
                OpenAI::Beta::BetaToolDefinition::ImageGeneration,
                OpenAI::Beta::BetaFunctionShellTool,
                OpenAI::Beta::BetaCustomTool,
                OpenAI::Beta::BetaNamespaceTool,
                OpenAI::Beta::BetaToolSearchTool,
                OpenAI::Beta::BetaApplyPatchTool,
                OpenAI::Beta::BetaResponseVideoReadTool,
                OpenAI::Beta::BetaWebSearchTool,
                OpenAI::Beta::BetaWebSearchPreviewTool
              )
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
