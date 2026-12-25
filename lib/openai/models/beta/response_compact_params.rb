# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # @see OpenAI::Resources::Beta::Responses#compact
      class ResponseCompactParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute model
        #   Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        #   wide range of models with different capabilities, performance characteristics,
        #   and price points. Refer to the
        #   [model guide](https://developers.openai.com/api/docs/models) to browse and
        #   compare available models.
        #
        #   For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        #   explicit model ID approved for your project.
        #
        #   @return [Symbol, String, OpenAI::Models::Beta::ResponseCompactParams::Model, nil]
        required :model, union: -> { OpenAI::Beta::ResponseCompactParams::Model }, nil?: true

        # @!attribute image
        #   Request level image options.
        #
        #   @return [OpenAI::Models::Beta::ResponseCompactParams::Image, nil]
        optional :image, -> { OpenAI::Beta::ResponseCompactParams::Image }

        # @!attribute input
        #   The input items to compact.
        #
        #   @return [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaResponseMediaUserMessage, OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>, nil]
        optional :input, union: -> { OpenAI::Beta::ResponseCompactParams::Input }, nil?: true

        # @!attribute instructions
        #   @deprecated
        #
        #   A system (or developer) message inserted into the model's context. When used
        #   along with `previous_response_id`, the instructions from a previous response
        #   will not be carried over to the next response. This makes it simple to swap out
        #   system (or developer) messages in new responses.
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!attribute previous_response_id
        #   The unique ID of the previous response to the model. Use this to create
        #   multi-turn conversations. Learn more about
        #   [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #   Cannot be used in conjunction with `conversation`.
        #
        #   @return [String, nil]
        optional :previous_response_id, String, nil?: true

        # @!attribute prompt_cache_key
        #   A key to use when reading from or writing to the prompt cache.
        #
        #   @return [String, nil]
        optional :prompt_cache_key, String, nil?: true

        # @!attribute prompt_cache_options
        #   Options for prompt caching. Supported for `gpt-5.6` and later models. By
        #   default, OpenAI automatically chooses one implicit cache breakpoint. You can add
        #   explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
        #   request can write up to four breakpoints. For cache matching, OpenAI considers
        #   up to the latest 80 breakpoints in the conversation, without a content-block
        #   lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
        #   `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
        #   [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
        #   for current details.
        #
        #   @return [OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions, nil]
        optional(
          :prompt_cache_options,
          -> {
            OpenAI::Beta::ResponseCompactParams::PromptCacheOptions
          },
          nil?: true
        )

        # @!attribute prompt_cache_retention
        #   @deprecated
        #
        #   How long to retain a prompt cache entry created by this request.
        #
        #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheRetention, nil]
        optional(
          :prompt_cache_retention,
          enum: -> { OpenAI::Beta::ResponseCompactParams::PromptCacheRetention },
          nil?: true
        )

        # @!attribute reasoning
        #   Configuration options for reasoning behavior.
        #
        #   @return [OpenAI::Models::Beta::ResponseCompactParams::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Beta::ResponseCompactParams::Reasoning }, nil?: true

        # @!attribute safety_identifier
        #   A stable identifier used for safety monitoring and abuse detection.
        #
        #   @return [String, nil]
        optional :safety_identifier, String, nil?: true

        # @!attribute service_tier
        #   Specifies the processing type used for serving the request. - If set to 'auto',
        #   then the request will be processed with the service tier configured in the
        #   Project settings. Unless otherwise configured, the Project will use 'default'. -
        #   If set to 'default', then the request will be processed with the standard
        #   pricing and performance for the selected model. - If set to
        #   '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        #   the request will be processed with the Flex Processing service tier. - To opt-in
        #   to [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        #   request level, include the `service_tier=fast` or `service_tier=priority`
        #   parameter for Responses or Chat Completions. For models with a dedicated Fast
        #   tier, either value resolves to `service_tier=fast`; for other models, either
        #   value resolves to `service_tier=priority`. - When not set, the default behavior
        #   is 'auto'. When the `service_tier` parameter is set, the response body will
        #   include the `service_tier` value based on the processing mode actually used to
        #   serve the request. This response value may be different from the value set in
        #   the parameter.
        #
        #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::ServiceTier, nil]
        optional :service_tier, enum: -> { OpenAI::Beta::ResponseCompactParams::ServiceTier }, nil?: true

        # @!attribute tools
        #   A list of tools that the model may call while generating the response.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool>, nil]
        optional :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaTool] }, nil?: true

        # @!attribute betas
        #
        #   @return [Array<Symbol, OpenAI::Models::Beta::ResponseCompactParams::Beta>, nil]
        optional :betas, -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::ResponseCompactParams::Beta] }

        # @!method initialize(model:, image: nil, input: nil, instructions: nil, previous_response_id: nil, prompt_cache_key: nil, prompt_cache_options: nil, prompt_cache_retention: nil, reasoning: nil, safety_identifier: nil, service_tier: nil, tools: nil, betas: nil, request_options: {})
        #   @param model [Symbol, String, OpenAI::Models::Beta::ResponseCompactParams::Model, nil]
        #     Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        #     wide range of models with different capabilities, performance characteristics,
        #     and price points. Refer to the
        #     [model guide](https://developers.openai.com/api/docs/models) to browse and
        #     compare available models.
        #
        #     For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        #     explicit model ID approved for your project.
        #
        #   @param image [OpenAI::Models::Beta::ResponseCompactParams::Image]
        #     Request level image options.
        #
        #   @param input [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaResponseMediaUserMessage, OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>, nil]
        #     The input items to compact.
        #
        #   @param instructions [String, nil]
        #     A system (or developer) message inserted into the model's context. When used
        #     along with `previous_response_id`, the instructions from a previous response
        #     will not be carried over to the next response. This makes it simple to swap out
        #     system (or developer) messages in new responses.
        #
        #   @param previous_response_id [String, nil]
        #     The unique ID of the previous response to the model. Use this to create
        #     multi-turn conversations. Learn more about
        #     [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #     Cannot be used in conjunction with `conversation`.
        #
        #   @param prompt_cache_key [String, nil]
        #     A key to use when reading from or writing to the prompt cache.
        #
        #   @param prompt_cache_options [OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions, nil]
        #     Options for prompt caching. Supported for `gpt-5.6` and later models. By
        #     default, OpenAI automatically chooses one implicit cache breakpoint. You can add
        #     explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
        #     request can write up to four breakpoints. For cache matching, OpenAI considers
        #     up to the latest 80 breakpoints in the conversation, without a content-block
        #     lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
        #     `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
        #     [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
        #     for current details.
        #
        #   @param prompt_cache_retention [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheRetention, nil]
        #     How long to retain a prompt cache entry created by this request.
        #
        #   @param reasoning [OpenAI::Models::Beta::ResponseCompactParams::Reasoning, nil]
        #     Configuration options for reasoning behavior.
        #
        #   @param safety_identifier [String, nil]
        #     A stable identifier used for safety monitoring and abuse detection.
        #
        #   @param service_tier [Symbol, OpenAI::Models::Beta::ResponseCompactParams::ServiceTier, nil]
        #     Specifies the processing type used for serving the request. - If set to 'auto',
        #     then the request will be processed with the service tier configured in the
        #     Project settings. Unless otherwise configured, the Project will use 'default'. -
        #     If set to 'default', then the request will be processed with the standard
        #     pricing and performance for the selected model. - If set to
        #     '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        #     the request will be processed with the Flex Processing service tier. - To opt-in
        #     to [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        #     request level, include the `service_tier=fast` or `service_tier=priority`
        #     parameter for Responses or Chat Completions. For models with a dedicated Fast
        #     tier, either value resolves to `service_tier=fast`; for other models, either
        #     value resolves to `service_tier=priority`. - When not set, the default behavior
        #     is 'auto'. When the `service_tier` parameter is set, the response body will
        #     include the `service_tier` value based on the processing mode actually used to
        #     serve the request. This response value may be different from the value set in
        #     the parameter.
        #
        #   @param tools [Array<OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool>, nil]
        #     A list of tools that the model may call while generating the response.
        #
        #   @param betas [Array<Symbol, OpenAI::Models::Beta::ResponseCompactParams::Beta>]
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

        # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        # wide range of models with different capabilities, performance characteristics,
        # and price points. Refer to the
        # [model guide](https://developers.openai.com/api/docs/models) to browse and
        # compare available models.
        #
        # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        # explicit model ID approved for your project.
        module Model
          extend OpenAI::Internal::Type::Union

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_ASTRA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_ASTRA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_3_ASTRA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_1_SOL }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_SOL }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_1_TERRA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_SOL }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_LUNA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_6_SOL }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_6_TERRA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_6_LUNA }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_5 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_5_2026_04_23 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_4 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_4_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_4_NANO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_4_MINI_2026_03_17 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_4_NANO_2026_03_17 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_3_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2_2025_12_11 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2_PRO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2_PRO_2025_12_11 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1_2025_11_13 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1_CODEX }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_NANO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_MINI_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_NANO_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1_NANO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1_MINI_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1_NANO_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O4_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O4_MINI_2025_04_16 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_2025_04_16 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_MINI_2025_01_31 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_2024_12_17 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_PREVIEW_2024_09_12 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_MINI_2024_09_12 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_2024_11_20 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_2024_08_06 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_2024_05_13 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_AUDIO_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_AUDIO_MINI_2025_12_15 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_AUDIO_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_AUDIO_PREVIEW_2024_10_01 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_AUDIO_PREVIEW_2024_12_17 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_AUDIO_PREVIEW_2025_06_03 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI_AUDIO_PREVIEW }

          variant(
            const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17 }
          )

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_SEARCH_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI_SEARCH_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_SEARCH_PREVIEW_2025_03_11 }

          variant(
            const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11 }
          )

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::CHATGPT_4O_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::CODEX_MINI_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4O_MINI_2024_07_18 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_TURBO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_TURBO_2024_04_09 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_0125_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_TURBO_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_1106_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_0314 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_0613 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_32K }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_32K_0314 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_4_32K_0613 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_3_5_TURBO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_3_5_TURBO_16K }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_3_5_TURBO_0301 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_3_5_TURBO_1106 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_3_5_TURBO_0125 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_PRO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O1_PRO_2025_03_19 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_PRO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_PRO_2025_06_10 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_DEEP_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O3_DEEP_RESEARCH_2025_06_26 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O4_MINI_DEEP_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::O4_MINI_DEEP_RESEARCH_2025_06_26 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::COMPUTER_USE_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::COMPUTER_USE_PREVIEW_2025_03_11 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_5_PRO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_5_PRO_2026_04_23 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_CODEX }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_PRO }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_PRO_2025_10_06 }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_1_CODEX_MAX }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_DAYBREAK_BLUE_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_DAYBREAK_RED_LATEST }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_5_6_CYBER }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_CYBER }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_CYBER }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_ROSALIND_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_ROSALIND }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_ASTRA_LAW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_3_ASTRA_LAW }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_1_SOL_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_2_SOL_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_3_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_1_TERRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Model::GPT_6_LUNA_HEALTHCARE }

          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol, String) }
          end

          # @!group

          GPT_6_ASTRA = :"gpt-6-astra"
          GPT_6_2_ASTRA = :"gpt-6.2-astra"
          GPT_6_3_ASTRA = :"gpt-6.3-astra"
          GPT_6_1_SOL = :"gpt-6.1-sol"
          GPT_6_2_SOL = :"gpt-6.2-sol"
          GPT_6_1_TERRA = :"gpt-6.1-terra"
          GPT_6_SOL = :"gpt-6-sol"
          GPT_6_LUNA = :"gpt-6-luna"
          GPT_5_6_SOL = :"gpt-5.6-sol"
          GPT_5_6_TERRA = :"gpt-5.6-terra"
          GPT_5_6_LUNA = :"gpt-5.6-luna"
          GPT_5_5 = :"gpt-5.5"
          GPT_5_5_2026_04_23 = :"gpt-5.5-2026-04-23"
          GPT_5_4 = :"gpt-5.4"
          GPT_5_4_MINI = :"gpt-5.4-mini"
          # @deprecated Announced shutdown date: 2027-04-01. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_4_NANO = :"gpt-5.4-nano"
          GPT_5_4_MINI_2026_03_17 = :"gpt-5.4-mini-2026-03-17"
          # @deprecated Announced shutdown date: 2027-04-01. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_4_NANO_2026_03_17 = :"gpt-5.4-nano-2026-03-17"
          # @deprecated Announced shutdown date: 2026-08-10. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_3_CHAT_LATEST = :"gpt-5.3-chat-latest"
          GPT_5_2 = :"gpt-5.2"
          GPT_5_2_2025_12_11 = :"gpt-5.2-2025-12-11"
          # @deprecated Announced shutdown date: 2026-08-10. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_2_CHAT_LATEST = :"gpt-5.2-chat-latest"
          GPT_5_2_PRO = :"gpt-5.2-pro"
          GPT_5_2_PRO_2025_12_11 = :"gpt-5.2-pro-2025-12-11"
          # @deprecated Announced shutdown date: 2027-04-01. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_1 = :"gpt-5.1"
          # @deprecated Announced shutdown date: 2027-04-01. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_1_2025_11_13 = :"gpt-5.1-2025-11-13"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_1_CODEX = :"gpt-5.1-codex"
          # @deprecated Not a supported model ID. Retained for SDK compatibility.
          GPT_5_1_MINI = :"gpt-5.1-mini"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_1_CHAT_LATEST = :"gpt-5.1-chat-latest"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5 = :"gpt-5"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_MINI = :"gpt-5-mini"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_NANO = :"gpt-5-nano"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_2025_08_07 = :"gpt-5-2025-08-07"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_MINI_2025_08_07 = :"gpt-5-mini-2025-08-07"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_NANO_2025_08_07 = :"gpt-5-nano-2025-08-07"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_CHAT_LATEST = :"gpt-5-chat-latest"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1 = :"gpt-4.1"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1_MINI = :"gpt-4.1-mini"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1_NANO = :"gpt-4.1-nano"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1_2025_04_14 = :"gpt-4.1-2025-04-14"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1_MINI_2025_04_14 = :"gpt-4.1-mini-2025-04-14"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1_NANO_2025_04_14 = :"gpt-4.1-nano-2025-04-14"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O4_MINI = :"o4-mini"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O4_MINI_2025_04_16 = :"o4-mini-2025-04-16"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3 = :o3
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_2025_04_16 = :"o3-2025-04-16"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_MINI = :"o3-mini"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_MINI_2025_01_31 = :"o3-mini-2025-01-31"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1 = :o1
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_2024_12_17 = :"o1-2024-12-17"
          # @deprecated Announced shutdown date: 2025-07-28. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_PREVIEW = :"o1-preview"
          # @deprecated Announced shutdown date: 2025-07-28. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_PREVIEW_2024_09_12 = :"o1-preview-2024-09-12"
          # @deprecated Announced shutdown date: 2025-10-27. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_MINI = :"o1-mini"
          # @deprecated Announced shutdown date: 2025-10-27. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_MINI_2024_09_12 = :"o1-mini-2024-09-12"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O = :"gpt-4o"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_2024_11_20 = :"gpt-4o-2024-11-20"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_2024_08_06 = :"gpt-4o-2024-08-06"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_2024_05_13 = :"gpt-4o-2024-05-13"
          # @deprecated Announced shutdown date: 2027-01-20. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_AUDIO_MINI = :"gpt-audio-mini"
          # @deprecated Announced shutdown date: 2027-01-20. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_AUDIO_MINI_2025_12_15 = :"gpt-audio-mini-2025-12-15"
          # @deprecated Announced shutdown date: 2026-05-07. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_AUDIO_PREVIEW = :"gpt-4o-audio-preview"
          # @deprecated Announced shutdown date: 2025-10-10. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_AUDIO_PREVIEW_2024_10_01 = :"gpt-4o-audio-preview-2024-10-01"
          # @deprecated Announced shutdown date: 2026-05-07. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_AUDIO_PREVIEW_2024_12_17 = :"gpt-4o-audio-preview-2024-12-17"
          # @deprecated Announced shutdown date: 2026-05-07. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_AUDIO_PREVIEW_2025_06_03 = :"gpt-4o-audio-preview-2025-06-03"
          # @deprecated Announced shutdown date: 2026-05-07. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_AUDIO_PREVIEW = :"gpt-4o-mini-audio-preview"
          # @deprecated Announced shutdown date: 2026-05-07. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17 = :"gpt-4o-mini-audio-preview-2024-12-17"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_SEARCH_PREVIEW = :"gpt-4o-search-preview"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_SEARCH_PREVIEW = :"gpt-4o-mini-search-preview"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_SEARCH_PREVIEW_2025_03_11 = :"gpt-4o-search-preview-2025-03-11"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11 = :"gpt-4o-mini-search-preview-2025-03-11"
          # @deprecated Announced shutdown date: 2026-02-17. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          CHATGPT_4O_LATEST = :"chatgpt-4o-latest"
          # @deprecated Announced shutdown date: 2026-02-12. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          CODEX_MINI_LATEST = :"codex-mini-latest"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI = :"gpt-4o-mini"
          # @deprecated Announced shutdown date: 2027-01-14. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_2024_07_18 = :"gpt-4o-mini-2024-07-18"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_TURBO = :"gpt-4-turbo"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_TURBO_2024_04_09 = :"gpt-4-turbo-2024-04-09"
          # @deprecated Announced shutdown date: 2026-03-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_0125_PREVIEW = :"gpt-4-0125-preview"
          # @deprecated Announced shutdown date: 2026-03-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_TURBO_PREVIEW = :"gpt-4-turbo-preview"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_1106_PREVIEW = :"gpt-4-1106-preview"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4 = :"gpt-4"
          # @deprecated Announced shutdown date: 2026-03-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_0314 = :"gpt-4-0314"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_0613 = :"gpt-4-0613"
          # @deprecated Announced shutdown date: 2025-06-06. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_32K = :"gpt-4-32k"
          # @deprecated Announced shutdown date: 2025-06-06. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_32K_0314 = :"gpt-4-32k-0314"
          # @deprecated Announced shutdown date: 2025-06-06. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4_32K_0613 = :"gpt-4-32k-0613"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_3_5_TURBO = :"gpt-3.5-turbo"
          # @deprecated Announced shutdown date: 2024-09-13. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_3_5_TURBO_16K = :"gpt-3.5-turbo-16k"
          # @deprecated Announced shutdown date: 2024-09-13. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_3_5_TURBO_0301 = :"gpt-3.5-turbo-0301"
          # @deprecated Announced shutdown date: 2026-09-28. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_3_5_TURBO_1106 = :"gpt-3.5-turbo-1106"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_3_5_TURBO_0125 = :"gpt-3.5-turbo-0125"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_PRO = :"o1-pro"
          # @deprecated Announced shutdown date: 2026-10-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O1_PRO_2025_03_19 = :"o1-pro-2025-03-19"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_PRO = :"o3-pro"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_PRO_2025_06_10 = :"o3-pro-2025-06-10"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_DEEP_RESEARCH = :"o3-deep-research"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O3_DEEP_RESEARCH_2025_06_26 = :"o3-deep-research-2025-06-26"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O4_MINI_DEEP_RESEARCH = :"o4-mini-deep-research"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          O4_MINI_DEEP_RESEARCH_2025_06_26 = :"o4-mini-deep-research-2025-06-26"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          COMPUTER_USE_PREVIEW = :"computer-use-preview"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          COMPUTER_USE_PREVIEW_2025_03_11 = :"computer-use-preview-2025-03-11"
          GPT_5_5_PRO = :"gpt-5.5-pro"
          GPT_5_5_PRO_2026_04_23 = :"gpt-5.5-pro-2026-04-23"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_CODEX = :"gpt-5-codex"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_PRO = :"gpt-5-pro"
          # @deprecated Announced shutdown date: 2026-12-11. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_PRO_2025_10_06 = :"gpt-5-pro-2025-10-06"
          # @deprecated Announced shutdown date: 2026-07-23. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_5_1_CODEX_MAX = :"gpt-5.1-codex-max"
          # @deprecated This alias retired on December 14, 2026 for organizations with an approved
          # exception. Use an explicit model ID approved for your project. For response
          # creation requests, choose an `access_programs.cyber` value compatible with the
          # model and your access. See
          # https://developers.openai.com/api/docs/guides/daybreak.
          GPT_DAYBREAK_BLUE_LATEST = :"gpt-daybreak-blue-latest"
          # @deprecated This alias retired on December 14, 2026 for organizations with an approved
          # exception. Use an explicit model ID approved for your project. For response
          # creation requests, choose an `access_programs.cyber` value compatible with the
          # model and your access. See
          # https://developers.openai.com/api/docs/guides/daybreak.
          GPT_DAYBREAK_RED_LATEST = :"gpt-daybreak-red-latest"
          GPT_5_6_CYBER = :"gpt-5.6-cyber"
          GPT_6_CYBER = :"gpt-6-cyber"
          GPT_6_2_CYBER = :"gpt-6.2-cyber"
          GPT_ROSALIND_RESEARCH = :"gpt-rosalind-research"
          GPT_6_ROSALIND = :"gpt-6-rosalind"
          GPT_6_2_ASTRA_LAW = :"gpt-6.2-astra-law"
          GPT_6_3_ASTRA_LAW = :"gpt-6.3-astra-law"
          GPT_6_ASTRA_HEALTHCARE = :"gpt-6-astra-healthcare"
          GPT_6_1_SOL_HEALTHCARE = :"gpt-6.1-sol-healthcare"
          GPT_6_2_ASTRA_HEALTHCARE = :"gpt-6.2-astra-healthcare"
          GPT_6_2_SOL_HEALTHCARE = :"gpt-6.2-sol-healthcare"
          GPT_6_3_ASTRA_HEALTHCARE = :"gpt-6.3-astra-healthcare"
          GPT_6_1_TERRA_HEALTHCARE = :"gpt-6.1-terra-healthcare"
          GPT_6_LUNA_HEALTHCARE = :"gpt-6-luna-healthcare"

          # @!endgroup
        end

        class Image < OpenAI::Internal::Type::BaseModel
          # @!attribute context_compression
          #   Controls image context compression. The default, `auto`, depends on the model,
          #   transport, and input. WebSocket and HTTP requests can represent the same tool
          #   images differently, reducing prompt cache reuse. When replaying history with the
          #   same model, pass the `enabled` or `disabled` value from the earlier response's
          #   `image.context_compression` field, if present. Models that don't support
          #   compression reject `enabled`.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Image::ContextCompression, nil]
          optional :context_compression, enum: -> { OpenAI::Beta::ResponseCompactParams::Image::ContextCompression }

          # @!method initialize(context_compression: nil)
          #   Request level image options.
          #
          #   @param context_compression [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Image::ContextCompression]
          #     Controls image context compression. The default, `auto`, depends on the model,
          #     transport, and input. WebSocket and HTTP requests can represent the same tool
          #     images differently, reducing prompt cache reuse. When replaying history with the
          #     same model, pass the `enabled` or `disabled` value from the earlier response's
          #     `image.context_compression` field, if present. Models that don't support
          #     compression reject `enabled`.

          # Controls image context compression. The default, `auto`, depends on the model,
          # transport, and input. WebSocket and HTTP requests can represent the same tool
          # images differently, reducing prompt cache reuse. When replaying history with the
          # same model, pass the `enabled` or `disabled` value from the earlier response's
          # `image.context_compression` field, if present. Models that don't support
          # compression reject `enabled`.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Image#context_compression
          module ContextCompression
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The input items to compact.
        module Input
          extend OpenAI::Internal::Type::Union

          variant String

          variant -> { OpenAI::Beta::BetaResponseInput }

          variant -> { OpenAI::Models::Beta::ResponseCompactParams::Input::BetaResponseMediaInputItemArray }

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaResponseMediaUserMessage, OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>)]

          # @type [OpenAI::Internal::Type::Converter]
          BetaResponseMediaInputItemArray = OpenAI::Internal::Type::ArrayOf[
            union: -> { OpenAI::Beta::BetaResponseMediaInputItem }
          ]
        end

        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   Controls whether OpenAI automatically creates an implicit cache breakpoint.
          #   Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          #   and writes up to the latest three explicit breakpoints in the request. With
          #   `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          #   latest four explicit breakpoints. If there are no explicit breakpoints, the
          #   request does not use prompt caching.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions::Mode, nil]
          optional :mode, enum: -> { OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode }

          # @!attribute ttl
          #   The minimum lifetime applied to every implicit and explicit cache breakpoint
          #   written by the request. Defaults to `30m`, which is currently the only supported
          #   value. The backend may retain cache entries for longer.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl }

          # @!method initialize(mode: nil, ttl: nil)
          #   Options for prompt caching. Supported for `gpt-5.6` and later models. By
          #   default, OpenAI automatically chooses one implicit cache breakpoint. You can add
          #   explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
          #   request can write up to four breakpoints. For cache matching, OpenAI considers
          #   up to the latest 80 breakpoints in the conversation, without a content-block
          #   lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
          #   `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
          #   [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
          #   for current details.
          #
          #   @param mode [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions::Mode]
          #     Controls whether OpenAI automatically creates an implicit cache breakpoint.
          #     Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          #     and writes up to the latest three explicit breakpoints in the request. With
          #     `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          #     latest four explicit breakpoints. If there are no explicit breakpoints, the
          #     request does not use prompt caching.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions::Ttl]
          #     The minimum lifetime applied to every implicit and explicit cache breakpoint
          #     written by the request. Defaults to `30m`, which is currently the only supported
          #     value. The backend may retain cache entries for longer.

          # Controls whether OpenAI automatically creates an implicit cache breakpoint.
          # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          # and writes up to the latest three explicit breakpoints in the request. With
          # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          # latest four explicit breakpoints. If there are no explicit breakpoints, the
          # request does not use prompt caching.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions#mode
          module Mode
            extend OpenAI::Internal::Type::Enum

            IMPLICIT = :implicit
            EXPLICIT = :explicit

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The minimum lifetime applied to every implicit and explicit cache breakpoint
          # written by the request. Defaults to `30m`, which is currently the only supported
          # value. The backend may retain cache entries for longer.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::PromptCacheOptions#ttl
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TTL_30M = :"30m"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @deprecated
        #
        # How long to retain a prompt cache entry created by this request.
        module PromptCacheRetention
          extend OpenAI::Internal::Type::Enum

          IN_MEMORY = :in_memory
          PROMPT_CACHE_RETENTION_24H = :"24h"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute context
          #   Controls which reasoning items are rendered back to the model on later turns. If
          #   omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          #   model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          #   When returned on a response, this is the effective reasoning context mode used
          #   for the response.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Context, nil]
          optional(
            :context,
            enum: -> {
              OpenAI::Beta::ResponseCompactParams::Reasoning::Context
            },
            nil?: true
          )

          # @!attribute effort
          #   Controls how much the model reasons. Lower effort can reduce latency and
          #   reasoning token use. Supported values and defaults depend on the model and API.
          #   Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
          #   `max`.
          #
          #   The schema lists `medium` as the default. If you omit this field, the model's
          #   default can be `none`. If you need `medium`, set it explicitly when supported. A
          #   client that inserts `medium` can enable reasoning and cause the API to reject a
          #   custom `temperature` or `top_p`.
          #
          #   When creating a response, use `reasoning.effort`. In Chat Completions, use
          #   `reasoning_effort`. The same model can accept `max` on Responses and reject it
          #   on Chat Completions. Chat Completions can reject an explicit `null`. See the
          #   [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Effort, nil]
          optional :effort, enum: -> { OpenAI::Beta::ResponseCompactParams::Reasoning::Effort }, nil?: true

          # @!attribute experimental
          #   Experimental reasoning capabilities.
          #
          #   @return [OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental, nil]
          optional :experimental, -> { OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental }

          # @!attribute generate_summary
          #   @deprecated
          #
          #   **Deprecated:** use `summary` instead.
          #
          #   A summary of the reasoning performed by the model. This can be useful for
          #   debugging and understanding the model's reasoning process. One of `auto`,
          #   `concise`, or `detailed`.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::GenerateSummary, nil]
          optional(
            :generate_summary,
            enum: -> { OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary },
            nil?: true
          )

          # @!attribute mode
          #   Controls the reasoning execution mode for the request. Some models support only
          #   `standard`. With those models, omit `reasoning.mode` to use the default. See
          #   [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          #   When returned on a response, this is the effective execution mode.
          #
          #   @return [String, Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Mode, nil]
          optional :mode, union: -> { OpenAI::Beta::ResponseCompactParams::Reasoning::Mode }

          # @!attribute summary
          #   A summary of the reasoning performed by the model. This can be useful for
          #   debugging and understanding the model's reasoning process. One of `auto`,
          #   `concise`, or `detailed`.
          #
          #   Summary formats vary by model. Use `auto` to select the most detailed supported
          #   summary.
          #
          #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Summary, nil]
          optional(
            :summary,
            enum: -> {
              OpenAI::Beta::ResponseCompactParams::Reasoning::Summary
            },
            nil?: true
          )

          # @!method initialize(context: nil, effort: nil, experimental: nil, generate_summary: nil, mode: nil, summary: nil)
          #   Configuration options for reasoning behavior.
          #
          #   @param context [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Context, nil]
          #     Controls which reasoning items are rendered back to the model on later turns. If
          #     omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          #     model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          #     When returned on a response, this is the effective reasoning context mode used
          #     for the response.
          #
          #   @param effort [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Effort, nil]
          #     Controls how much the model reasons. Lower effort can reduce latency and
          #     reasoning token use. Supported values and defaults depend on the model and API.
          #     Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
          #     `max`.
          #
          #     The schema lists `medium` as the default. If you omit this field, the model's
          #     default can be `none`. If you need `medium`, set it explicitly when supported. A
          #     client that inserts `medium` can enable reasoning and cause the API to reject a
          #     custom `temperature` or `top_p`.
          #
          #     When creating a response, use `reasoning.effort`. In Chat Completions, use
          #     `reasoning_effort`. The same model can accept `max` on Responses and reject it
          #     on Chat Completions. Chat Completions can reject an explicit `null`. See the
          #     [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
          #
          #   @param experimental [OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental]
          #     Experimental reasoning capabilities.
          #
          #   @param generate_summary [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::GenerateSummary, nil]
          #     **Deprecated:** use `summary` instead.
          #
          #     A summary of the reasoning performed by the model. This can be useful for
          #     debugging and understanding the model's reasoning process. One of `auto`,
          #     `concise`, or `detailed`.
          #
          #   @param mode [String, Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Mode]
          #     Controls the reasoning execution mode for the request. Some models support only
          #     `standard`. With those models, omit `reasoning.mode` to use the default. See
          #     [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          #     When returned on a response, this is the effective execution mode.
          #
          #   @param summary [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Summary, nil]
          #     A summary of the reasoning performed by the model. This can be useful for
          #     debugging and understanding the model's reasoning process. One of `auto`,
          #     `concise`, or `detailed`.
          #
          #     Summary formats vary by model. Use `auto` to select the most detailed supported
          #     summary.

          # Controls which reasoning items are rendered back to the model on later turns. If
          # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          # model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          # When returned on a response, this is the effective reasoning context mode used
          # for the response.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#context
          module Context
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            CURRENT_TURN = :current_turn
            ALL_TURNS = :all_turns

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Controls how much the model reasons. Lower effort can reduce latency and
          # reasoning token use. Supported values and defaults depend on the model and API.
          # Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
          # `max`.
          #
          # The schema lists `medium` as the default. If you omit this field, the model's
          # default can be `none`. If you need `medium`, set it explicitly when supported. A
          # client that inserts `medium` can enable reasoning and cause the API to reject a
          # custom `temperature` or `top_p`.
          #
          # When creating a response, use `reasoning.effort`. In Chat Completions, use
          # `reasoning_effort`. The same model can accept `max` on Responses and reject it
          # on Chat Completions. Chat Completions can reject an explicit `null`. See the
          # [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#effort
          module Effort
            extend OpenAI::Internal::Type::Enum

            NONE = :none
            MINIMAL = :minimal
            LOW = :low
            MEDIUM = :medium
            HIGH = :high
            XHIGH = :xhigh
            MAX = :max

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #   instructions keep the existing deadline. A new user turn after a final answer
            #   starts another 24 hours.
            #
            #   @return [OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent, nil]
            optional :persistent, -> { OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent }

            # @!method initialize(persistent: nil)
            #   Experimental reasoning capabilities.
            #
            #   @param persistent [OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent]
            #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #     instructions keep the existing deadline. A new user turn after a final answer
            #     starts another 24 hours.

            # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental#persistent
            class Persistent < OpenAI::Internal::Type::BaseModel
              # @!attribute deadline
              #   Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #   `reasoning_deadline` item records the exact UTC cutoff.
              #
              #   @return [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline]
              required(
                :deadline,
                enum: -> { OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline }
              )

              # @!method initialize(deadline:)
              #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              #   instructions keep the existing deadline. A new user turn after a final answer
              #   starts another 24 hours.
              #
              #   @param deadline [Symbol, OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline]
              #     Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #     `reasoning_deadline` item records the exact UTC cutoff.

              # Allow up to 24 hours for the turn, including time spent waiting for tools. The
              # `reasoning_deadline` item records the exact UTC cutoff.
              #
              # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent#deadline
              module Deadline
                extend OpenAI::Internal::Type::Enum

                DEADLINE_24H = :"24h"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end

          # @deprecated
          #
          # **Deprecated:** use `summary` instead.
          #
          # A summary of the reasoning performed by the model. This can be useful for
          # debugging and understanding the model's reasoning process. One of `auto`,
          # `concise`, or `detailed`.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#generate_summary
          module GenerateSummary
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            CONCISE = :concise
            DETAILED = :detailed

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Controls the reasoning execution mode for the request. Some models support only
          # `standard`. With those models, omit `reasoning.mode` to use the default. See
          # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          # When returned on a response, this is the effective execution mode.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#mode
          module Mode
            extend OpenAI::Internal::Type::Union

            variant String

            variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Mode::STANDARD }

            variant const: -> { OpenAI::Models::Beta::ResponseCompactParams::Reasoning::Mode::PRO }

            # @!method self.variants
            #   @return [Array(String, Symbol)]

            define_sorbet_constant!(:Variants) do
              T.type_alias { T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::TaggedSymbol) }
            end

            # @!group

            STANDARD = :standard
            PRO = :pro

            # @!endgroup
          end

          # A summary of the reasoning performed by the model. This can be useful for
          # debugging and understanding the model's reasoning process. One of `auto`,
          # `concise`, or `detailed`.
          #
          # Summary formats vary by model. Use `auto` to select the most detailed supported
          # summary.
          #
          # @see OpenAI::Models::Beta::ResponseCompactParams::Reasoning#summary
          module Summary
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            CONCISE = :concise
            DETAILED = :detailed

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Specifies the processing type used for serving the request. - If set to 'auto',
        # then the request will be processed with the service tier configured in the
        # Project settings. Unless otherwise configured, the Project will use 'default'. -
        # If set to 'default', then the request will be processed with the standard
        # pricing and performance for the selected model. - If set to
        # '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        # the request will be processed with the Flex Processing service tier. - To opt-in
        # to [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        # request level, include the `service_tier=fast` or `service_tier=priority`
        # parameter for Responses or Chat Completions. For models with a dedicated Fast
        # tier, either value resolves to `service_tier=fast`; for other models, either
        # value resolves to `service_tier=priority`. - When not set, the default behavior
        # is 'auto'. When the `service_tier` parameter is set, the response body will
        # include the `service_tier` value based on the processing mode actually used to
        # serve the request. This response value may be different from the value set in
        # the parameter.
        module ServiceTier
          extend OpenAI::Internal::Type::Enum

          AUTO = :auto
          DEFAULT = :default
          FAST = :fast
          FLEX = :flex
          PRIORITY = :priority

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        module Beta
          extend OpenAI::Internal::Type::Enum

          RESPONSES_MULTI_AGENT_V1 = :"responses_multi_agent=v1"

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
