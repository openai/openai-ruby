# typed: strong

module OpenAI
  module Models

    module Responses

      class ToolDefinitionEntry < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ToolDefinitionEntry,
            OpenAI::Internal::AnyHash
          )
        end

        # A tool that can be used to generate a response.
        sig {
          returns(
            T.any(
              OpenAI::Responses::ToolDefinition::Function::OrHash,
              OpenAI::Responses::FileSearchTool::OrHash,
              OpenAI::Responses::ComputerTool::OrHash,
              OpenAI::Responses::ComputerUsePreviewTool::OrHash,
              OpenAI::Responses::Tool::Mcp::OrHash,
              OpenAI::Responses::Tool::CodeInterpreter::OrHash,
              OpenAI::Responses::ClockTool::OrHash,
              OpenAI::Responses::Tool::ProgrammaticToolCalling::OrHash,
              OpenAI::Responses::Tool::ImageGeneration::OrHash,
              OpenAI::Responses::FunctionShellTool::OrHash,
              OpenAI::Responses::CustomTool::OrHash,
              OpenAI::Responses::NamespaceTool::OrHash,
              OpenAI::Responses::ToolSearchTool::OrHash,
              OpenAI::Responses::ApplyPatchTool::OrHash,
              OpenAI::Responses::ResponseVideoReadTool::OrHash,
              OpenAI::Responses::WebSearchTool::OrHash,
              OpenAI::Responses::WebSearchPreviewTool::OrHash
            )
          )
        }
        attr_accessor :definition

        sig do
          params(

            definition: T.any(
              OpenAI::Responses::ToolDefinition::Function::OrHash,
              OpenAI::Responses::FileSearchTool::OrHash,
              OpenAI::Responses::ComputerTool::OrHash,
              OpenAI::Responses::ComputerUsePreviewTool::OrHash,
              OpenAI::Responses::Tool::Mcp::OrHash,
              OpenAI::Responses::Tool::CodeInterpreter::OrHash,
              OpenAI::Responses::ClockTool::OrHash,
              OpenAI::Responses::Tool::ProgrammaticToolCalling::OrHash,
              OpenAI::Responses::Tool::ImageGeneration::OrHash,
              OpenAI::Responses::FunctionShellTool::OrHash,
              OpenAI::Responses::CustomTool::OrHash,
              OpenAI::Responses::NamespaceTool::OrHash,
              OpenAI::Responses::ToolSearchTool::OrHash,
              OpenAI::Responses::ApplyPatchTool::OrHash,
              OpenAI::Responses::ResponseVideoReadTool::OrHash,
              OpenAI::Responses::WebSearchTool::OrHash,
              OpenAI::Responses::WebSearchPreviewTool::OrHash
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
                OpenAI::Responses::ToolDefinition::Function::OrHash,
                OpenAI::Responses::FileSearchTool::OrHash,
                OpenAI::Responses::ComputerTool::OrHash,
                OpenAI::Responses::ComputerUsePreviewTool::OrHash,
                OpenAI::Responses::Tool::Mcp::OrHash,
                OpenAI::Responses::Tool::CodeInterpreter::OrHash,
                OpenAI::Responses::ClockTool::OrHash,
                OpenAI::Responses::Tool::ProgrammaticToolCalling::OrHash,
                OpenAI::Responses::Tool::ImageGeneration::OrHash,
                OpenAI::Responses::FunctionShellTool::OrHash,
                OpenAI::Responses::CustomTool::OrHash,
                OpenAI::Responses::NamespaceTool::OrHash,
                OpenAI::Responses::ToolSearchTool::OrHash,
                OpenAI::Responses::ApplyPatchTool::OrHash,
                OpenAI::Responses::ResponseVideoReadTool::OrHash,
                OpenAI::Responses::WebSearchTool::OrHash,
                OpenAI::Responses::WebSearchPreviewTool::OrHash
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
