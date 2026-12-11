# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # A tool that can be used to generate a response.
      module ResponseContextTool
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Defines a function in your own code the model can choose to call. Learn more about [function calling](https://developers.openai.com/api/docs/guides/function-calling).
        variant :function, -> { OpenAI::Responses::FunctionTool }

        # A tool that searches for relevant content from uploaded files. Learn more about the [file search tool](https://developers.openai.com/api/docs/guides/tools-file-search).
        variant :file_search, -> { OpenAI::Responses::FileSearchTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer, -> { OpenAI::Responses::ComputerTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer_use_preview, -> { OpenAI::Responses::ComputerUsePreviewTool }

        # Give the model access to additional tools via remote Model Context Protocol
        # (MCP) servers. [Learn more about MCP](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
        variant :mcp, -> { OpenAI::Responses::Tool::Mcp }

        # A tool that runs Python code to help generate a response to a prompt.
        variant :code_interpreter, -> { OpenAI::Responses::Tool::CodeInterpreter }

        variant :clock, -> { OpenAI::Responses::ClockTool }

        variant :programmatic_tool_calling, -> { OpenAI::Responses::Tool::ProgrammaticToolCalling }

        # A tool that generates images using the GPT image models.
        variant :image_generation, -> { OpenAI::Responses::Tool::ImageGeneration }

        # A tool that allows the model to execute shell commands in a local environment.
        variant :local_shell, -> { OpenAI::Responses::Tool::LocalShell }

        # A tool that allows the model to execute shell commands.
        variant :shell, -> { OpenAI::Responses::FunctionShellTool }

        # A custom tool that processes input using a specified format. Learn more about   [custom tools](https://developers.openai.com/api/docs/guides/function-calling#custom-tools)
        variant :custom, -> { OpenAI::Responses::CustomTool }

        # Groups function/custom tools under a shared namespace.
        variant :namespace, -> { OpenAI::Responses::NamespaceTool }

        # Hosted or BYOT tool search configuration for deferred tools.
        variant :tool_search, -> { OpenAI::Responses::ToolSearchTool }

        # Allows the assistant to create, delete, or update files using unified diffs.
        variant :apply_patch, -> { OpenAI::Responses::ApplyPatchTool }

        # Search the Internet for sources related to the prompt. Learn more about the
        # [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Responses::WebSearchTool }

        # This tool searches the web for relevant results to use in a response. Learn more about the [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Responses::WebSearchPreviewTool }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool)]
      end
    end
  end
end
