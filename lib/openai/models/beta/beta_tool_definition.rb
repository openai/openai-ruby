# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A tool that can be used to generate a response.
      module BetaToolDefinition
        extend OpenAI::Internal::Type::Union

        discriminator :type

        variant :function, -> { OpenAI::Beta::BetaToolDefinition::Function }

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

        # Reads metadata, frames, and audio from video references in user messages. Supply this tool once. Set `execution` on the tool and each new reference to the same value. With `server`, supply a Files API `file_id` on the reference. The service performs reads and includes calls and their outputs in the response. With `client`, supply a local `video_id` and fulfill the returned calls.
        # Hosted reads require unrestricted processing and cannot be combined with tools that require a client handoff. In the beta Responses API, hosted reads also cannot be combined with `multi_agent.enabled: true`. Both modes support response creation and compaction. Neither mode supports Conversations, signed assistant history, or input token counting. Background requests require `store: false` and inline history without `previous_response_id`.
        # For client reads with `store: true`, send the matching tool outputs with `previous_response_id` set to the response that requested them. With stateless HTTP, replay prior input and response items in order before appending the tool outputs. For hosted replay, include the original video reference and completed calls with their matching results in order. On a WebSocket connection, use `previous_response_id` on that same connection to continue an unstored response.
        # The combined inline image and audio data in `input`, including data URL prefixes and encoded bytes, must be less than 512 MiB per request.
        variant :video_read, -> { OpenAI::Beta::BetaResponseVideoReadTool }

        # Search the Internet for sources related to the prompt. Learn more about the
        # [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Beta::BetaWebSearchTool }

        # This tool searches the web for relevant results to use in a response. Learn more about the [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Beta::BetaWebSearchPreviewTool }

        class Function < OpenAI::Internal::Type::BaseModel
          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute type
          #
          #   @return [Symbol, :function]
          required :type, const: :function

          # @!attribute allowed_callers
          #   The tool invocation context(s).
          #
          #   @return [Array<Symbol, OpenAI::Models::Beta::BetaToolDefinition::Function::AllowedCaller>, nil]
          optional(
            :allowed_callers,
            -> {
              OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::BetaToolDefinition::Function::AllowedCaller]
            },
            nil?: true
          )

          # @!attribute async
          #   Whether the tool response can be returned asynchronously versus immediately
          #   returned on next response creation.
          #
          #   @return [Boolean, nil]
          optional :async, OpenAI::Internal::Type::Boolean

          # @!attribute defer_loading
          #   Whether this function should be deferred and discovered via tool search.
          #
          #   @return [Boolean, nil]
          optional :defer_loading, OpenAI::Internal::Type::Boolean

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute output_schema
          #   A JSON Schema describing the JSON value encoded in string outputs for this
          #   function tool. This does not describe content-array outputs.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :output_schema, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Unknown], nil?: true

          # @!attribute parameters
          #
          #   @return [Object, nil]
          optional :parameters, OpenAI::Internal::Type::Unknown, nil?: true

          # @!attribute strict
          #   Whether to enforce strict parameter validation. If omitted, Responses attempts
          #   to use strict validation when the schema is compatible, and falls back to
          #   non-strict validation otherwise.
          #
          #   @return [Boolean, nil]
          optional :strict, OpenAI::Internal::Type::Boolean, nil?: true

          # @!method initialize(name:, allowed_callers: nil, async: nil, defer_loading: nil, description: nil, output_schema: nil, parameters: nil, strict: nil, type: :function)
          #   @param name [String]
          #
          #   @param allowed_callers [Array<Symbol, OpenAI::Models::Beta::BetaToolDefinition::Function::AllowedCaller>, nil]
          #     The tool invocation context(s).
          #
          #   @param async [Boolean]
          #     Whether the tool response can be returned asynchronously versus immediately
          #     returned on next response creation.
          #
          #   @param defer_loading [Boolean]
          #     Whether this function should be deferred and discovered via tool search.
          #
          #   @param description [String, nil]
          #
          #   @param output_schema [Hash{Symbol=>Object}, nil]
          #     A JSON Schema describing the JSON value encoded in string outputs for this
          #     function tool. This does not describe content-array outputs.
          #
          #   @param parameters [Object, nil]
          #
          #   @param strict [Boolean, nil]
          #     Whether to enforce strict parameter validation. If omitted, Responses attempts
          #     to use strict validation when the schema is compatible, and falls back to
          #     non-strict validation otherwise.
          #
          #   @param type [Symbol, :function]

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            DIRECT = :direct
            PROGRAMMATIC = :programmatic

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaToolDefinition::Function, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool)]
      end
    end

    BetaToolDefinition = Beta::BetaToolDefinition
  end
end
