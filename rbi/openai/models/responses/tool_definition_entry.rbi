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
              OpenAI::Responses::ToolDefinition::Function,
              OpenAI::Responses::FileSearchTool,
              OpenAI::Responses::ComputerTool,
              OpenAI::Responses::ComputerUsePreviewTool,
              OpenAI::Responses::ToolDefinition::Mcp,
              OpenAI::Responses::ToolDefinition::CodeInterpreter,
              OpenAI::Responses::ClockTool,
              OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling,
              OpenAI::Responses::ToolDefinition::ImageGeneration,
              OpenAI::Responses::FunctionShellTool,
              OpenAI::Responses::CustomTool,
              OpenAI::Responses::NamespaceTool,
              OpenAI::Responses::ToolSearchTool,
              OpenAI::Responses::ApplyPatchTool,
              OpenAI::Responses::ResponseVideoReadTool,
              OpenAI::Responses::WebSearchTool,
              OpenAI::Responses::WebSearchPreviewTool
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
              OpenAI::Responses::ToolDefinition::Mcp::OrHash,
              OpenAI::Responses::ToolDefinition::CodeInterpreter::OrHash,
              OpenAI::Responses::ClockTool::OrHash,
              OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling::OrHash,
              OpenAI::Responses::ToolDefinition::ImageGeneration::OrHash,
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
                OpenAI::Responses::ToolDefinition::Function,
                OpenAI::Responses::FileSearchTool,
                OpenAI::Responses::ComputerTool,
                OpenAI::Responses::ComputerUsePreviewTool,
                OpenAI::Responses::ToolDefinition::Mcp,
                OpenAI::Responses::ToolDefinition::CodeInterpreter,
                OpenAI::Responses::ClockTool,
                OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling,
                OpenAI::Responses::ToolDefinition::ImageGeneration,
                OpenAI::Responses::FunctionShellTool,
                OpenAI::Responses::CustomTool,
                OpenAI::Responses::NamespaceTool,
                OpenAI::Responses::ToolSearchTool,
                OpenAI::Responses::ApplyPatchTool,
                OpenAI::Responses::ResponseVideoReadTool,
                OpenAI::Responses::WebSearchTool,
                OpenAI::Responses::WebSearchPreviewTool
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
