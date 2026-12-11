# typed: strong

module OpenAI
  module Models

    module Responses

      # A tool that can be used to generate a response.
      module ResponseContextTool
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::FunctionTool,
            OpenAI::Responses::FileSearchTool,
            OpenAI::Responses::ComputerTool,
            OpenAI::Responses::ComputerUsePreviewTool,
            OpenAI::Responses::Tool::Mcp,
            OpenAI::Responses::Tool::CodeInterpreter,
            OpenAI::Responses::ClockTool,
            OpenAI::Responses::Tool::ProgrammaticToolCalling,
            OpenAI::Responses::Tool::ImageGeneration,
            OpenAI::Responses::Tool::LocalShell,
            OpenAI::Responses::FunctionShellTool,
            OpenAI::Responses::CustomTool,
            OpenAI::Responses::NamespaceTool,
            OpenAI::Responses::ToolSearchTool,
            OpenAI::Responses::ApplyPatchTool,
            OpenAI::Responses::WebSearchTool,
            OpenAI::Responses::WebSearchPreviewTool
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseContextTool::Variants]) }
        def self.variants
        end

      end

    end

  end
end
