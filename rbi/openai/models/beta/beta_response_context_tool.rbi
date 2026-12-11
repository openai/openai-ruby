# typed: strong

module OpenAI
  module Models

    BetaResponseContextTool = Beta::BetaResponseContextTool

    module Beta

      # A tool that can be used to generate a response.
      module BetaResponseContextTool
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaFunctionTool,
            OpenAI::Beta::BetaFileSearchTool,
            OpenAI::Beta::BetaComputerTool,
            OpenAI::Beta::BetaComputerUsePreviewTool,
            OpenAI::Beta::BetaTool::Mcp,
            OpenAI::Beta::BetaTool::CodeInterpreter,
            OpenAI::Beta::BetaClockTool,
            OpenAI::Beta::BetaTool::ProgrammaticToolCalling,
            OpenAI::Beta::BetaTool::ImageGeneration,
            OpenAI::Beta::BetaTool::LocalShell,
            OpenAI::Beta::BetaFunctionShellTool,
            OpenAI::Beta::BetaCustomTool,
            OpenAI::Beta::BetaNamespaceTool,
            OpenAI::Beta::BetaToolSearchTool,
            OpenAI::Beta::BetaApplyPatchTool,
            OpenAI::Beta::BetaWebSearchTool,
            OpenAI::Beta::BetaWebSearchPreviewTool
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseContextTool::Variants]) }
        def self.variants
        end

      end

    end

  end
end
