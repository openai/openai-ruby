# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A tool that can be used to generate a response.
      module BetaResponseContextTool
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Defines a function in your own code the model can choose to call. Learn more about [function calling](https://developers.openai.com/api/docs/guides/function-calling).
        variant :function, -> { OpenAI::Beta::BetaFunctionTool }

        # A tool that searches for relevant content from uploaded files. Learn more about the [file search tool](https://developers.openai.com/api/docs/guides/tools-file-search).
        variant :file_search, -> { OpenAI::Beta::BetaFileSearchTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer, -> { OpenAI::Beta::BetaComputerTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer_use_preview, -> { OpenAI::Beta::BetaComputerUsePreviewTool }

        # Give the model access to additional tools via remote Model Context Protocol
        # (MCP) servers. [Learn more about MCP](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
        variant :mcp, -> { OpenAI::Beta::BetaTool::Mcp }

        # A tool that runs Python code to help generate a response to a prompt.
        variant :code_interpreter, -> { OpenAI::Beta::BetaTool::CodeInterpreter }

        variant :clock, -> { OpenAI::Beta::BetaClockTool }

        variant :programmatic_tool_calling, -> { OpenAI::Beta::BetaTool::ProgrammaticToolCalling }

        # A tool that generates images using the GPT image models.
        variant :image_generation, -> { OpenAI::Beta::BetaTool::ImageGeneration }

        # A tool that allows the model to execute shell commands in a local environment.
        variant :local_shell, -> { OpenAI::Beta::BetaTool::LocalShell }

        # A tool that allows the model to execute shell commands.
        variant :shell, -> { OpenAI::Beta::BetaFunctionShellTool }

        # A custom tool that processes input using a specified format. Learn more about   [custom tools](https://developers.openai.com/api/docs/guides/function-calling#custom-tools)
        variant :custom, -> { OpenAI::Beta::BetaCustomTool }

        # Groups function/custom tools under a shared namespace.
        variant :namespace, -> { OpenAI::Beta::BetaNamespaceTool }

        # Hosted or BYOT tool search configuration for deferred tools.
        variant :tool_search, -> { OpenAI::Beta::BetaToolSearchTool }

        # Allows the assistant to create, delete, or update files using unified diffs.
        variant :apply_patch, -> { OpenAI::Beta::BetaApplyPatchTool }

        # Search the Internet for sources related to the prompt. Learn more about the
        # [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Beta::BetaWebSearchTool }

        # This tool searches the web for relevant results to use in a response. Learn more about the [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Beta::BetaWebSearchPreviewTool }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool)]
      end
    end

    BetaResponseContextTool = Beta::BetaResponseContextTool
  end
end
