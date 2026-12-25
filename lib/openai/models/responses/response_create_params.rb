# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # @see OpenAI::Resources::Responses#create
      #
      # @see OpenAI::Resources::Responses#stream_raw
      class ResponseCreateParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute access_programs
        #   Domain-specific access programs to use for this request.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::AccessPrograms, nil]
        optional :access_programs, -> { OpenAI::Responses::ResponseCreateParams::AccessPrograms }

        # @!attribute background
        #   Whether to run the model response in the background.
        #   [Learn more](https://developers.openai.com/api/docs/guides/background).
        #
        #   @return [Boolean, nil]
        optional :background, OpenAI::Internal::Type::Boolean, nil?: true

        # @!attribute background_options
        #   Options for background execution on HTTP requests. The `2h` and `8h` completion
        #   windows require `background: true`, Standard processing, and `stream: false` or
        #   omitted.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::BackgroundOptions, nil]
        optional :background_options, -> { OpenAI::Responses::ResponseCreateParams::BackgroundOptions }

        # @!attribute context_management
        #   Context management configuration for this request.
        #
        #   @return [Array<OpenAI::Models::Responses::ResponseCreateParams::ContextManagement>, nil]
        optional(
          :context_management,
          -> {
            OpenAI::Internal::Type::ArrayOf[OpenAI::Responses::ResponseCreateParams::ContextManagement]
          },
          nil?: true
        )

        # @!attribute conversation
        #   The conversation that this response belongs to. Items from this conversation are
        #   prepended to `input_items` for this response request. Input items and output
        #   items from this response are automatically added to this conversation after this
        #   response completes.
        #
        #   @return [String, OpenAI::Models::Responses::ResponseConversationParam, nil]
        optional(
          :conversation,
          union: -> {
            OpenAI::Responses::ResponseCreateParams::Conversation
          },
          nil?: true
        )

        # @!attribute image
        #   Request level image options.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::Image, nil]
        optional :image, -> { OpenAI::Responses::ResponseCreateParams::Image }

        # @!attribute include
        #   Specify additional output data to include in the model response. Currently
        #   supported values are:
        #
        #   - `web_search_call.action.sources`: Include the sources of the web search tool
        #     call.
        #   - `code_interpreter_call.outputs`: Includes the outputs of python code execution
        #     in code interpreter tool call items.
        #   - `computer_call_output.output.image_url`: Include image urls from the computer
        #     call output.
        #   - `file_search_call.results`: Include the search results of the file search tool
        #     call.
        #   - `message.input_image.image_url`: Include image urls from the input message.
        #   - `message.output_text.logprobs`: Include logprobs with assistant messages.
        #   - `reasoning.encrypted_content`: Includes an encrypted version of reasoning
        #     tokens in reasoning item outputs. This enables reasoning items to be used in
        #     multi-turn conversations when using the Responses API statelessly (like when
        #     the `store` parameter is set to `false`, or when an organization is enrolled
        #     in the zero data retention program).
        #
        #   @return [Array<Symbol, OpenAI::Models::Responses::ResponseIncludable>, nil]
        optional(
          :include,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Responses::ResponseIncludable] },
          nil?: true
        )

        # @!attribute input
        #   Text, image, file, audio, or video inputs used to generate a response. You can
        #   include audio in user messages and in function and custom tool outputs. For each
        #   `input_audio` part, supply exactly one of `audio_url` (a base64 data URL) or
        #   `file_id` (an uploaded audio file). Remote audio URLs are not supported. For
        #   video, set the same `execution` on `video_read` and each new
        #   `input_video_reference`. Use `file_id` for server execution or `video_id` for
        #   client execution.
        #
        #   @return [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Responses::ResponseMediaUserMessage, OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput, OpenAI::Models::Responses::ResponseVideoMetadataCallInput, OpenAI::Models::Responses::ResponseVideoReadCallInput, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput>, nil]
        optional :input, union: -> { OpenAI::Responses::ResponseCreateParams::Input }

        # @!attribute instructions
        #   A system (or developer) message inserted into the model's context.
        #
        #   When using along with `previous_response_id`, the instructions from a previous
        #   response will not be carried over to the next response. This makes it simple to
        #   swap out system (or developer) messages in new responses.
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!attribute max_output_tokens
        #   An upper bound for the number of tokens that can be generated for a response,
        #   including visible output tokens and
        #   [reasoning tokens](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @return [Integer, nil]
        optional :max_output_tokens, Integer, nil?: true

        # @!attribute max_tool_calls
        #   The maximum number of total calls to built-in tools that can be processed in a
        #   response. This maximum number applies across all built-in tool calls, not per
        #   individual tool. Any further attempts to call a tool by the model will be
        #   ignored.
        #
        #   @return [Integer, nil]
        optional :max_tool_calls, Integer, nil?: true

        # @!attribute metadata
        #   Set of 16 key-value pairs that can be attached to an object. This can be useful
        #   for storing additional information about the object in a structured format.
        #
        #   Keys are strings with a maximum length of 64 characters. Values are strings with
        #   a maximum length of 512 characters.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

        # @!attribute model
        #   Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        #   wide range of models with different capabilities, performance characteristics,
        #   and price points. Refer to the
        #   [model guide](https://developers.openai.com/api/docs/models) to browse and
        #   compare available models.
        #
        #   For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        #   explicit model ID approved for your project. Set `access_programs.cyber` to
        #   match your approved access.
        #
        #   @return [String, Symbol, OpenAI::Models::ChatModel, OpenAI::Models::ResponsesModel::ResponsesOnlyModel, nil]
        optional :model, union: -> { OpenAI::ResponsesModel }

        # @!attribute moderation
        #   Configuration for running moderation on the input and output of this response.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::Moderation, nil]
        optional :moderation, -> { OpenAI::Responses::ResponseCreateParams::Moderation }, nil?: true

        # @!attribute parallel_tool_calls
        #   Whether to allow the model to run tool calls in parallel.
        #
        #   @return [Boolean, nil]
        optional :parallel_tool_calls, OpenAI::Internal::Type::Boolean, nil?: true

        # @!attribute previous_response_id
        #   The unique ID of the previous response to the model. Use this to create
        #   multi-turn conversations. Learn more about
        #   [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #   Cannot be used in conjunction with `conversation`.
        #
        #   @return [String, nil]
        optional :previous_response_id, String, nil?: true

        # @!attribute prompt
        #   @deprecated
        #
        #   You can no longer use a saved prompt to create a response. If the API returns
        #   HTTP 400 with `error.code` set to `saved_prompts_deprecated` and `error.param`
        #   set to `prompt`,
        #   [move the prompt into your application](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object).
        #   Remove `prompt`, fill in the template variables, and send `model` and `input`
        #   explicitly. Preserve the message roles, instructions, tools, and other settings.
        #
        #   @return [OpenAI::Models::Responses::ResponsePrompt, nil]
        optional :prompt, -> { OpenAI::Responses::ResponsePrompt }, nil?: true

        # @!attribute prompt_cache_key
        #   Used by OpenAI to cache responses for similar requests to optimize your cache
        #   hit rates. Replaces the `user` field.
        #   [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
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
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions, nil]
        optional :prompt_cache_options, -> { OpenAI::Responses::ResponseCreateParams::PromptCacheOptions }

        # @!attribute prompt_cache_retention
        #   @deprecated
        #
        #   Deprecated. Use `prompt_cache_options.ttl` instead.
        #
        #   The retention policy for the prompt cache. Set to `24h` to enable extended
        #   prompt caching, which keeps cached prefixes active for longer, up to a maximum
        #   of 24 hours.
        #   [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching#prompt-cache-retention).
        #   This field expresses a maximum retention policy, while
        #   `prompt_cache_options.ttl` expresses a minimum cache lifetime. The two fields
        #   are independent and do not interact. For `gpt-5.5`, `gpt-5.5-pro`, and future
        #   models, only `24h` is supported.
        #
        #   For older models that support both `in_memory` and `24h`, the default depends on
        #   your organization's data retention policy:
        #
        #   - Organizations without ZDR enabled default to `24h`.
        #   - Organizations with ZDR enabled default to `in_memory` when
        #     `prompt_cache_retention` is not specified.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheRetention, nil]
        optional(
          :prompt_cache_retention,
          enum: -> { OpenAI::Responses::ResponseCreateParams::PromptCacheRetention },
          nil?: true
        )

        # @!attribute reasoning
        #   Configuration options for
        #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @return [OpenAI::Models::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Reasoning }, nil?: true

        # @!attribute safety_identifier
        #   A stable identifier used to help detect users of your application that may be
        #   violating OpenAI's usage policies. The IDs should be a string that uniquely
        #   identifies each user, with a maximum length of 128 characters. We recommend
        #   hashing their username or email address, in order to avoid sending us any
        #   identifying information.
        #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        #
        #   @return [String, nil]
        optional :safety_identifier, String, nil?: true

        # @!attribute service_tier
        #   Specifies the processing type used for serving the request.
        #
        #   - If set to 'auto', then the request will be processed with the service tier
        #     configured in the Project settings. Unless otherwise configured, the Project
        #     will use 'default'.
        #   - If set to 'default', then the request will be processed with the standard
        #     pricing and performance for the selected model.
        #   - If set to
        #     '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        #     the request will be processed with the Flex Processing service tier.
        #   - To opt-in to
        #     [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        #     request level, include the `service_tier=fast` or `service_tier=priority`
        #     parameter for Responses or Chat Completions. The response will show
        #     `service_tier=priority` regardless of if you specify `service_tier=fast` or
        #     `priority` in your request.
        #   - If set to 'ultrafast', then the request will be processed with the
        #     access-controlled Ultrafast Processing service tier. Check
        #     [Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode)
        #     for eligible models and access requirements. A response served through this
        #     tier shows `service_tier=ultrafast`.
        #   - When not set, the default behavior is 'auto'.
        #
        #   When the `service_tier` parameter is set, the response body will include the
        #   `service_tier` value based on the processing mode actually used to serve the
        #   request. This response value may be different from the value set in the
        #   parameter.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::ServiceTier, nil]
        optional :service_tier, enum: -> { OpenAI::Responses::ResponseCreateParams::ServiceTier }, nil?: true

        # @!attribute storage_routing
        #   Routing for customer-hosted PSP storage.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::StorageRouting, nil]
        optional :storage_routing, -> { OpenAI::Responses::ResponseCreateParams::StorageRouting }, nil?: true

        # @!attribute store
        #   Whether to store the generated model response for later retrieval via API.
        #   Defaults to true when omitted. If set to true, response data will be stored for
        #   at least 30 days, subject to the
        #   [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
        #
        #   @return [Boolean, nil]
        optional :store, OpenAI::Internal::Type::Boolean, nil?: true

        # @!attribute stream_options
        #   Options for streaming responses. Only set this when you set `stream: true`.
        #
        #   @return [OpenAI::Models::Responses::ResponseCreateParams::StreamOptions, nil]
        optional :stream_options, -> { OpenAI::Responses::ResponseCreateParams::StreamOptions }, nil?: true

        # @!attribute temperature
        #   What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
        #   make the output more random, while lower values like 0.2 will make it more
        #   focused and deterministic. We generally recommend altering this or `top_p` but
        #   not both. When creating a response or chat completion, omit `temperature` if
        #   your model and reasoning effort require the default of `1`.
        #
        #   @return [Float, nil]
        optional :temperature, Float, nil?: true

        # @!attribute text
        #   Configuration options for a text response from the model. Can be plain text or
        #   structured JSON data. Learn more:
        #
        #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @return [OpenAI::Models::Responses::ResponseTextConfig, nil]
        optional(
          :text,
          union: -> {
            OpenAI::UnionOf[OpenAI::Responses::ResponseTextConfig, OpenAI::StructuredOutput::JsonSchemaConverter]
          }
        )

        # @!attribute tool_choice
        #   How the model should select which tool (or tools) to use when generating a
        #   response. See the `tools` parameter to see how to specify which tools the model
        #   can call.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell, nil]
        optional :tool_choice, union: -> { OpenAI::Responses::ResponseCreateParams::ToolChoice }

        # @!attribute tools
        #   An array of tools the model may call while generating a response. You can
        #   specify which tool to use by setting the `tool_choice` parameter.
        #
        #   We support the following categories of tools:
        #
        #   - **Built-in tools**: Tools that are provided by OpenAI that extend the model's
        #     capabilities, like
        #     [web search](https://developers.openai.com/api/docs/guides/tools-web-search)
        #     or
        #     [file search](https://developers.openai.com/api/docs/guides/tools-file-search).
        #     Learn more about
        #     [built-in tools](https://developers.openai.com/api/docs/guides/tools).
        #   - **MCP Tools**: Integrations with third-party systems via custom MCP servers or
        #     predefined connectors such as Google Drive and SharePoint. Learn more about
        #     [MCP Tools](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
        #   - **Function calls (custom tools)**: Functions that are defined by you, enabling
        #     the model to call your own code with strongly typed arguments and outputs.
        #     Learn more about
        #     [function calling](https://developers.openai.com/api/docs/guides/function-calling).
        #     You can also use custom tools to call your own code.
        #
        #   @return [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>, nil]
        optional :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::Tool] }

        # @!attribute top_logprobs
        #   An integer between 0 and 20 specifying the maximum number of most likely tokens
        #   to return at each token position, each with an associated log probability. In
        #   some cases, the number of returned tokens may be fewer than requested.
        #
        #   @return [Integer, nil]
        optional :top_logprobs, Integer, nil?: true

        # @!attribute top_p
        #   An alternative to sampling with temperature, called nucleus sampling, where the
        #   model considers the results of the tokens with top_p probability mass. So 0.1
        #   means only the tokens comprising the top 10% probability mass are considered.
        #
        #   We generally recommend altering this or `temperature` but not both. The schema
        #   lists `1` as the default. When creating a response or chat completion, omit
        #   `top_p` to use the default for your model and API. Responses can reject an
        #   explicit `1` with reasoning enabled. Chat Completions can reject `0` even with
        #   reasoning disabled. See the
        #   [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
        #
        #   @return [Float, nil]
        optional :top_p, Float, nil?: true

        # @!attribute truncation
        #   @deprecated
        #
        #   The truncation strategy to use for the model response.
        #
        #   - `auto`: If the input to this Response exceeds the model's context window size,
        #     the model will truncate the response to fit the context window by dropping
        #     items from the beginning of the conversation. On some models, trimming can
        #     begin earlier because the API subtracts the model's maximum output allowance
        #     from its input limit, even if you set a lower `max_output_tokens`.
        #   - `disabled` (default): If the input size will exceed the context window size
        #     for a model, the request will fail with a 400 error.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Truncation, nil]
        optional :truncation, enum: -> { OpenAI::Responses::ResponseCreateParams::Truncation }, nil?: true

        # @!attribute user
        #   @deprecated
        #
        #   This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use
        #   `prompt_cache_key` instead to maintain caching optimizations. A stable
        #   identifier for your end-users. Used to boost cache hit rates by better bucketing
        #   similar requests and to help OpenAI detect and prevent abuse.
        #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        #
        #   @return [String, nil]
        optional :user, String

        # @!method initialize(access_programs: nil, background: nil, background_options: nil, context_management: nil, conversation: nil, image: nil, include: nil, input: nil, instructions: nil, max_output_tokens: nil, max_tool_calls: nil, metadata: nil, model: nil, moderation: nil, parallel_tool_calls: nil, previous_response_id: nil, prompt: nil, prompt_cache_key: nil, prompt_cache_options: nil, prompt_cache_retention: nil, reasoning: nil, safety_identifier: nil, service_tier: nil, storage_routing: nil, store: nil, stream_options: nil, temperature: nil, text: nil, tool_choice: nil, tools: nil, top_logprobs: nil, top_p: nil, truncation: nil, user: nil, request_options: {})
        #   @param access_programs [OpenAI::Models::Responses::ResponseCreateParams::AccessPrograms]
        #     Domain-specific access programs to use for this request.
        #
        #   @param background [Boolean, nil]
        #     Whether to run the model response in the background.
        #     [Learn more](https://developers.openai.com/api/docs/guides/background).
        #
        #   @param background_options [OpenAI::Models::Responses::ResponseCreateParams::BackgroundOptions]
        #     Options for background execution on HTTP requests. The `2h` and `8h` completion
        #     windows require `background: true`, Standard processing, and `stream: false` or
        #     omitted.
        #
        #   @param context_management [Array<OpenAI::Models::Responses::ResponseCreateParams::ContextManagement>, nil]
        #     Context management configuration for this request.
        #
        #   @param conversation [String, OpenAI::Models::Responses::ResponseConversationParam, nil]
        #     The conversation that this response belongs to. Items from this conversation are
        #     prepended to `input_items` for this response request. Input items and output
        #     items from this response are automatically added to this conversation after this
        #     response completes.
        #
        #   @param image [OpenAI::Models::Responses::ResponseCreateParams::Image]
        #     Request level image options.
        #
        #   @param include [Array<Symbol, OpenAI::Models::Responses::ResponseIncludable>, nil]
        #     Specify additional output data to include in the model response. Currently
        #     supported values are:
        #
        #     - `web_search_call.action.sources`: Include the sources of the web search tool
        #       call.
        #     - `code_interpreter_call.outputs`: Includes the outputs of python code execution
        #       in code interpreter tool call items.
        #     - `computer_call_output.output.image_url`: Include image urls from the computer
        #       call output.
        #     - `file_search_call.results`: Include the search results of the file search tool
        #       call.
        #     - `message.input_image.image_url`: Include image urls from the input message.
        #     - `message.output_text.logprobs`: Include logprobs with assistant messages.
        #     - `reasoning.encrypted_content`: Includes an encrypted version of reasoning
        #       tokens in reasoning item outputs. This enables reasoning items to be used in
        #       multi-turn conversations when using the Responses API statelessly (like when
        #       the `store` parameter is set to `false`, or when an organization is enrolled
        #       in the zero data retention program).
        #
        #   @param input [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Responses::ResponseMediaUserMessage, OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput, OpenAI::Models::Responses::ResponseVideoMetadataCallInput, OpenAI::Models::Responses::ResponseVideoReadCallInput, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput>]
        #     Text, image, file, audio, or video inputs used to generate a response. You can
        #     include audio in user messages and in function and custom tool outputs. For each
        #     `input_audio` part, supply exactly one of `audio_url` (a base64 data URL) or
        #     `file_id` (an uploaded audio file). Remote audio URLs are not supported. For
        #     video, set the same `execution` on `video_read` and each new
        #     `input_video_reference`. Use `file_id` for server execution or `video_id` for
        #     client execution.
        #
        #   @param instructions [String, nil]
        #     A system (or developer) message inserted into the model's context.
        #
        #     When using along with `previous_response_id`, the instructions from a previous
        #     response will not be carried over to the next response. This makes it simple to
        #     swap out system (or developer) messages in new responses.
        #
        #   @param max_output_tokens [Integer, nil]
        #     An upper bound for the number of tokens that can be generated for a response,
        #     including visible output tokens and
        #     [reasoning tokens](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @param max_tool_calls [Integer, nil]
        #     The maximum number of total calls to built-in tools that can be processed in a
        #     response. This maximum number applies across all built-in tool calls, not per
        #     individual tool. Any further attempts to call a tool by the model will be
        #     ignored.
        #
        #   @param metadata [Hash{Symbol=>String}, nil]
        #     Set of 16 key-value pairs that can be attached to an object. This can be useful
        #     for storing additional information about the object in a structured format.
        #
        #     Keys are strings with a maximum length of 64 characters. Values are strings with
        #     a maximum length of 512 characters.
        #
        #   @param model [String, Symbol, OpenAI::Models::ChatModel, OpenAI::Models::ResponsesModel::ResponsesOnlyModel]
        #     Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        #     wide range of models with different capabilities, performance characteristics,
        #     and price points. Refer to the
        #     [model guide](https://developers.openai.com/api/docs/models) to browse and
        #     compare available models.
        #
        #     For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        #     explicit model ID approved for your project. Set `access_programs.cyber` to
        #     match your approved access.
        #
        #   @param moderation [OpenAI::Models::Responses::ResponseCreateParams::Moderation, nil]
        #     Configuration for running moderation on the input and output of this response.
        #
        #   @param parallel_tool_calls [Boolean, nil]
        #     Whether to allow the model to run tool calls in parallel.
        #
        #   @param previous_response_id [String, nil]
        #     The unique ID of the previous response to the model. Use this to create
        #     multi-turn conversations. Learn more about
        #     [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #     Cannot be used in conjunction with `conversation`.
        #
        #   @param prompt [OpenAI::Models::Responses::ResponsePrompt, nil]
        #     You can no longer use a saved prompt to create a response. If the API returns
        #     HTTP 400 with `error.code` set to `saved_prompts_deprecated` and `error.param`
        #     set to `prompt`,
        #     [move the prompt into your application](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object).
        #     Remove `prompt`, fill in the template variables, and send `model` and `input`
        #     explicitly. Preserve the message roles, instructions, tools, and other settings.
        #
        #   @param prompt_cache_key [String, nil]
        #     Used by OpenAI to cache responses for similar requests to optimize your cache
        #     hit rates. Replaces the `user` field.
        #     [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
        #
        #   @param prompt_cache_options [OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions]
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
        #   @param prompt_cache_retention [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheRetention, nil]
        #     Deprecated. Use `prompt_cache_options.ttl` instead.
        #
        #     The retention policy for the prompt cache. Set to `24h` to enable extended
        #     prompt caching, which keeps cached prefixes active for longer, up to a maximum
        #     of 24 hours.
        #     [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching#prompt-cache-retention).
        #     This field expresses a maximum retention policy, while
        #     `prompt_cache_options.ttl` expresses a minimum cache lifetime. The two fields
        #     are independent and do not interact. For `gpt-5.5`, `gpt-5.5-pro`, and future
        #     models, only `24h` is supported.
        #
        #     For older models that support both `in_memory` and `24h`, the default depends on
        #     your organization's data retention policy:
        #
        #     - Organizations without ZDR enabled default to `24h`.
        #     - Organizations with ZDR enabled default to `in_memory` when
        #       `prompt_cache_retention` is not specified.
        #
        #   @param reasoning [OpenAI::Models::Reasoning, nil]
        #     Configuration options for
        #     [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @param safety_identifier [String, nil]
        #     A stable identifier used to help detect users of your application that may be
        #     violating OpenAI's usage policies. The IDs should be a string that uniquely
        #     identifies each user, with a maximum length of 128 characters. We recommend
        #     hashing their username or email address, in order to avoid sending us any
        #     identifying information.
        #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        #
        #   @param service_tier [Symbol, OpenAI::Models::Responses::ResponseCreateParams::ServiceTier, nil]
        #     Specifies the processing type used for serving the request.
        #
        #     - If set to 'auto', then the request will be processed with the service tier
        #       configured in the Project settings. Unless otherwise configured, the Project
        #       will use 'default'.
        #     - If set to 'default', then the request will be processed with the standard
        #       pricing and performance for the selected model.
        #     - If set to
        #       '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        #       the request will be processed with the Flex Processing service tier.
        #     - To opt-in to
        #       [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        #       request level, include the `service_tier=fast` or `service_tier=priority`
        #       parameter for Responses or Chat Completions. The response will show
        #       `service_tier=priority` regardless of if you specify `service_tier=fast` or
        #       `priority` in your request.
        #     - If set to 'ultrafast', then the request will be processed with the
        #       access-controlled Ultrafast Processing service tier. Check
        #       [Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode)
        #       for eligible models and access requirements. A response served through this
        #       tier shows `service_tier=ultrafast`.
        #     - When not set, the default behavior is 'auto'.
        #
        #     When the `service_tier` parameter is set, the response body will include the
        #     `service_tier` value based on the processing mode actually used to serve the
        #     request. This response value may be different from the value set in the
        #     parameter.
        #
        #   @param storage_routing [OpenAI::Models::Responses::ResponseCreateParams::StorageRouting, nil]
        #     Routing for customer-hosted PSP storage.
        #
        #   @param store [Boolean, nil]
        #     Whether to store the generated model response for later retrieval via API.
        #     Defaults to true when omitted. If set to true, response data will be stored for
        #     at least 30 days, subject to the
        #     [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
        #
        #   @param stream_options [OpenAI::Models::Responses::ResponseCreateParams::StreamOptions, nil]
        #     Options for streaming responses. Only set this when you set `stream: true`.
        #
        #   @param temperature [Float, nil]
        #     What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
        #     make the output more random, while lower values like 0.2 will make it more
        #     focused and deterministic. We generally recommend altering this or `top_p` but
        #     not both. When creating a response or chat completion, omit `temperature` if
        #     your model and reasoning effort require the default of `1`.
        #
        #   @param text [OpenAI::Models::Responses::ResponseTextConfig]
        #     Configuration options for a text response from the model. Can be plain text or
        #     structured JSON data. Learn more:
        #
        #     - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #     - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @param tool_choice [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell]
        #     How the model should select which tool (or tools) to use when generating a
        #     response. See the `tools` parameter to see how to specify which tools the model
        #     can call.
        #
        #   @param tools [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>]
        #     An array of tools the model may call while generating a response. You can
        #     specify which tool to use by setting the `tool_choice` parameter.
        #
        #     We support the following categories of tools:
        #
        #     - **Built-in tools**: Tools that are provided by OpenAI that extend the model's
        #       capabilities, like
        #       [web search](https://developers.openai.com/api/docs/guides/tools-web-search)
        #       or
        #       [file search](https://developers.openai.com/api/docs/guides/tools-file-search).
        #       Learn more about
        #       [built-in tools](https://developers.openai.com/api/docs/guides/tools).
        #     - **MCP Tools**: Integrations with third-party systems via custom MCP servers or
        #       predefined connectors such as Google Drive and SharePoint. Learn more about
        #       [MCP Tools](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
        #     - **Function calls (custom tools)**: Functions that are defined by you, enabling
        #       the model to call your own code with strongly typed arguments and outputs.
        #       Learn more about
        #       [function calling](https://developers.openai.com/api/docs/guides/function-calling).
        #       You can also use custom tools to call your own code.
        #
        #   @param top_logprobs [Integer, nil]
        #     An integer between 0 and 20 specifying the maximum number of most likely tokens
        #     to return at each token position, each with an associated log probability. In
        #     some cases, the number of returned tokens may be fewer than requested.
        #
        #   @param top_p [Float, nil]
        #     An alternative to sampling with temperature, called nucleus sampling, where the
        #     model considers the results of the tokens with top_p probability mass. So 0.1
        #     means only the tokens comprising the top 10% probability mass are considered.
        #
        #     We generally recommend altering this or `temperature` but not both. The schema
        #     lists `1` as the default. When creating a response or chat completion, omit
        #     `top_p` to use the default for your model and API. Responses can reject an
        #     explicit `1` with reasoning enabled. Chat Completions can reject `0` even with
        #     reasoning disabled. See the
        #     [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
        #
        #   @param truncation [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Truncation, nil]
        #     The truncation strategy to use for the model response.
        #
        #     - `auto`: If the input to this Response exceeds the model's context window size,
        #       the model will truncate the response to fit the context window by dropping
        #       items from the beginning of the conversation. On some models, trimming can
        #       begin earlier because the API subtracts the model's maximum output allowance
        #       from its input limit, even if you set a lower `max_output_tokens`.
        #     - `disabled` (default): If the input size will exceed the context window size
        #       for a model, the request will fail with a 400 error.
        #
        #   @param user [String]
        #     This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use
        #     `prompt_cache_key` instead to maintain caching optimizations. A stable
        #     identifier for your end-users. Used to boost cache hit rates by better bucketing
        #     similar requests and to help OpenAI detect and prevent abuse.
        #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          # @!attribute cyber
          #   The Cyber access program to use for this request. Supported values are
          #   `standard`, `daybreak_blue`, and `daybreak_red`. If omitted, the API resolves
          #   the program from the model's Cyber tier and your organization and project
          #   access, subject to model-specific eligibility restrictions. By default, models
          #   without a Cyber tier use Standard. Blue-tier models use Daybreak Blue when
          #   authorized; otherwise they fall back to Standard unless the model requires
          #   Daybreak access. Red-tier models use Daybreak Red and require authorization.
          #   Requests that require unavailable Daybreak access return 403. An implicit
          #   Standard fallback is represented by null in the response's access_programs
          #   field, rather than an explicit Standard selection.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::AccessPrograms::Cyber, nil]
          optional :cyber, enum: -> { OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber }

          # @!method initialize(cyber: nil)
          #   Domain-specific access programs to use for this request.
          #
          #   @param cyber [Symbol, OpenAI::Models::Responses::ResponseCreateParams::AccessPrograms::Cyber]
          #     The Cyber access program to use for this request. Supported values are
          #     `standard`, `daybreak_blue`, and `daybreak_red`. If omitted, the API resolves
          #     the program from the model's Cyber tier and your organization and project
          #     access, subject to model-specific eligibility restrictions. By default, models
          #     without a Cyber tier use Standard. Blue-tier models use Daybreak Blue when
          #     authorized; otherwise they fall back to Standard unless the model requires
          #     Daybreak access. Red-tier models use Daybreak Red and require authorization.
          #     Requests that require unavailable Daybreak access return 403. An implicit
          #     Standard fallback is represented by null in the response's access_programs
          #     field, rather than an explicit Standard selection.

          # The Cyber access program to use for this request. Supported values are
          # `standard`, `daybreak_blue`, and `daybreak_red`. If omitted, the API resolves
          # the program from the model's Cyber tier and your organization and project
          # access, subject to model-specific eligibility restrictions. By default, models
          # without a Cyber tier use Standard. Blue-tier models use Daybreak Blue when
          # authorized; otherwise they fall back to Standard unless the model requires
          # Daybreak access. Red-tier models use Daybreak Red and require authorization.
          # Requests that require unavailable Daybreak access return 403. An implicit
          # Standard fallback is represented by null in the response's access_programs
          # field, rather than an explicit Standard selection.
          #
          # @see OpenAI::Models::Responses::ResponseCreateParams::AccessPrograms#cyber
          module Cyber
            extend OpenAI::Internal::Type::Enum

            STANDARD = :standard
            DAYBREAK_BLUE = :daybreak_blue
            DAYBREAK_RED = :daybreak_red

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class BackgroundOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute completion_window
          #   The completion window for background execution. Defaults to `soonest`; `2h` and
          #   `8h` select discounted background execution.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow, nil]
          optional(
            :completion_window,
            enum: -> { OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow }
          )

          # @!attribute continuation_id
          #   A customer-provided opaque identifier used to prioritize related background
          #   requests. It does not add prior history to the input.
          #
          #   @return [String, nil]
          optional :continuation_id, String

          # @!method initialize(completion_window: nil, continuation_id: nil)
          #   Options for background execution on HTTP requests. The `2h` and `8h` completion
          #   windows require `background: true`, Standard processing, and `stream: false` or
          #   omitted.
          #
          #   @param completion_window [Symbol, OpenAI::Models::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow]
          #     The completion window for background execution. Defaults to `soonest`; `2h` and
          #     `8h` select discounted background execution.
          #
          #   @param continuation_id [String]
          #     A customer-provided opaque identifier used to prioritize related background
          #     requests. It does not add prior history to the input.

          # The completion window for background execution. Defaults to `soonest`; `2h` and
          # `8h` select discounted background execution.
          #
          # @see OpenAI::Models::Responses::ResponseCreateParams::BackgroundOptions#completion_window
          module CompletionWindow
            extend OpenAI::Internal::Type::Enum

            SOONEST = :soonest
            COMPLETION_WINDOW_2H = :"2h"
            COMPLETION_WINDOW_8H = :"8h"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ContextManagement < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The context management entry type. Currently only 'compaction' is supported.
          #
          #   @return [String]
          required :type, String

          # @!attribute compact_threshold
          #   Token threshold at which compaction should be triggered for this entry.
          #
          #   @return [Integer, nil]
          optional :compact_threshold, Integer, nil?: true

          # @!method initialize(type:, compact_threshold: nil)
          #   @param type [String]
          #     The context management entry type. Currently only 'compaction' is supported.
          #
          #   @param compact_threshold [Integer, nil]
          #     Token threshold at which compaction should be triggered for this entry.
        end

        # The conversation that this response belongs to. Items from this conversation are
        # prepended to `input_items` for this response request. Input items and output
        # items from this response are automatically added to this conversation after this
        # response completes.
        module Conversation
          extend OpenAI::Internal::Type::Union

          # The unique ID of the conversation.
          variant String

          # The conversation that this response belongs to.
          variant -> { OpenAI::Responses::ResponseConversationParam }

          # @!method self.variants
          #   @return [Array(String, OpenAI::Models::Responses::ResponseConversationParam)]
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
          #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Image::ContextCompression, nil]
          optional(
            :context_compression,
            enum: -> { OpenAI::Responses::ResponseCreateParams::Image::ContextCompression }
          )

          # @!method initialize(context_compression: nil)
          #   Request level image options.
          #
          #   @param context_compression [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Image::ContextCompression]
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
          # @see OpenAI::Models::Responses::ResponseCreateParams::Image#context_compression
          module ContextCompression
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Text, image, file, audio, or video inputs used to generate a response. You can
        # include audio in user messages and in function and custom tool outputs. For each
        # `input_audio` part, supply exactly one of `audio_url` (a base64 data URL) or
        # `file_id` (an uploaded audio file). Remote audio URLs are not supported. For
        # video, set the same `execution` on `video_read` and each new
        # `input_video_reference`. Use `file_id` for server execution or `video_id` for
        # client execution.
        module Input
          extend OpenAI::Internal::Type::Union

          variant String

          variant -> { OpenAI::Responses::ResponseInput }

          variant -> { OpenAI::Models::Responses::ResponseCreateParams::Input::ResponseMediaInputItemArray }

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Responses::ResponseMediaUserMessage, OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput, OpenAI::Models::Responses::ResponseVideoMetadataCallInput, OpenAI::Models::Responses::ResponseVideoReadCallInput, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput>)]

          # @type [OpenAI::Internal::Type::Converter]
          ResponseMediaInputItemArray = OpenAI::Internal::Type::ArrayOf[
            union: -> { OpenAI::Responses::ResponseMediaInputItem }
          ]
        end

        class Moderation < OpenAI::Internal::Type::BaseModel
          # @!attribute model
          #   The moderation model to use for moderated completions, e.g.
          #   'omni-moderation-latest'.
          #
          #   @return [String]
          required :model, String

          # @!attribute policy
          #   The policy to apply to moderated response input and output.
          #
          #   @return [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy, nil]
          optional :policy, -> { OpenAI::Responses::ResponseCreateParams::Moderation::Policy }, nil?: true

          # @!method initialize(model:, policy: nil)
          #   Configuration for running moderation on the input and output of this response.
          #
          #   @param model [String]
          #     The moderation model to use for moderated completions, e.g.
          #     'omni-moderation-latest'.
          #
          #   @param policy [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy, nil]
          #     The policy to apply to moderated response input and output.

          # @see OpenAI::Models::Responses::ResponseCreateParams::Moderation#policy
          class Policy < OpenAI::Internal::Type::BaseModel
            # @!attribute input
            #   The moderation policy for the response input.
            #
            #   @return [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Input, nil]
            optional(
              :input,
              -> {
                OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input
              },
              nil?: true
            )

            # @!attribute output
            #   The moderation policy for the response output.
            #
            #   @return [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Output, nil]
            optional(
              :output,
              -> {
                OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output
              },
              nil?: true
            )

            # @!method initialize(input: nil, output: nil)
            #   The policy to apply to moderated response input and output.
            #
            #   @param input [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Input, nil]
            #     The moderation policy for the response input.
            #
            #   @param output [OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Output, nil]
            #     The moderation policy for the response output.

            # @see OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy#input
            class Input < OpenAI::Internal::Type::BaseModel
              # @!attribute mode
              #
              #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode]
              required :mode, enum: -> { OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode }

              # @!method initialize(mode:)
              #   The moderation policy for the response input.
              #
              #   @param mode [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode]

              # @see OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Input#mode
              module Mode
                extend OpenAI::Internal::Type::Enum

                SCORE = :score
                BLOCK = :block

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy#output
            class Output < OpenAI::Internal::Type::BaseModel
              # @!attribute mode
              #
              #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode]
              required :mode, enum: -> { OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode }

              # @!method initialize(mode:)
              #   The moderation policy for the response output.
              #
              #   @param mode [Symbol, OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode]

              # @see OpenAI::Models::Responses::ResponseCreateParams::Moderation::Policy::Output#mode
              module Mode
                extend OpenAI::Internal::Type::Enum

                SCORE = :score
                BLOCK = :block

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute comparison_response_id
          #   The ID of a response to compare when diagnosing prompt cache reuse. Supplying
          #   this field requests prompt cache diagnostics when the feature is enabled.
          #
          #   @return [String, nil]
          optional :comparison_response_id, String, nil?: true

          # @!attribute mode
          #   Controls whether OpenAI automatically creates an implicit cache breakpoint.
          #   Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          #   and writes up to the latest three explicit breakpoints in the request. With
          #   `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          #   latest four explicit breakpoints. If there are no explicit breakpoints, the
          #   request does not use prompt caching.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions::Mode, nil]
          optional :mode, enum: -> { OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode }

          # @!attribute prewarm
          #   Prepares the prompt cache without generating output. Defaults to `false`. When
          #   set to `true`, overrides the `generate` field to `false`.
          #
          #   @return [Boolean, nil]
          optional :prewarm, OpenAI::Internal::Type::Boolean

          # @!attribute ttl
          #   The minimum lifetime applied to every implicit and explicit cache breakpoint
          #   written by the request. Supported values are `30m` (the default) and `12h`. The
          #   backend may retain cache entries for longer.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl }

          # @!method initialize(comparison_response_id: nil, mode: nil, prewarm: nil, ttl: nil)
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
          #   @param comparison_response_id [String, nil]
          #     The ID of a response to compare when diagnosing prompt cache reuse. Supplying
          #     this field requests prompt cache diagnostics when the feature is enabled.
          #
          #   @param mode [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions::Mode]
          #     Controls whether OpenAI automatically creates an implicit cache breakpoint.
          #     Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          #     and writes up to the latest three explicit breakpoints in the request. With
          #     `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          #     latest four explicit breakpoints. If there are no explicit breakpoints, the
          #     request does not use prompt caching.
          #
          #   @param prewarm [Boolean]
          #     Prepares the prompt cache without generating output. Defaults to `false`. When
          #     set to `true`, overrides the `generate` field to `false`.
          #
          #   @param ttl [Symbol, OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions::Ttl]
          #     The minimum lifetime applied to every implicit and explicit cache breakpoint
          #     written by the request. Supported values are `30m` (the default) and `12h`. The
          #     backend may retain cache entries for longer.

          # Controls whether OpenAI automatically creates an implicit cache breakpoint.
          # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          # and writes up to the latest three explicit breakpoints in the request. With
          # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          # latest four explicit breakpoints. If there are no explicit breakpoints, the
          # request does not use prompt caching.
          #
          # @see OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions#mode
          module Mode
            extend OpenAI::Internal::Type::Enum

            IMPLICIT = :implicit
            EXPLICIT = :explicit

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The minimum lifetime applied to every implicit and explicit cache breakpoint
          # written by the request. Supported values are `30m` (the default) and `12h`. The
          # backend may retain cache entries for longer.
          #
          # @see OpenAI::Models::Responses::ResponseCreateParams::PromptCacheOptions#ttl
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TTL_30M = :"30m"
            TTL_12H = :"12h"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @deprecated
        #
        # Deprecated. Use `prompt_cache_options.ttl` instead.
        #
        # The retention policy for the prompt cache. Set to `24h` to enable extended
        # prompt caching, which keeps cached prefixes active for longer, up to a maximum
        # of 24 hours.
        # [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching#prompt-cache-retention).
        # This field expresses a maximum retention policy, while
        # `prompt_cache_options.ttl` expresses a minimum cache lifetime. The two fields
        # are independent and do not interact. For `gpt-5.5`, `gpt-5.5-pro`, and future
        # models, only `24h` is supported.
        #
        # For older models that support both `in_memory` and `24h`, the default depends on
        # your organization's data retention policy:
        #
        # - Organizations without ZDR enabled default to `24h`.
        # - Organizations with ZDR enabled default to `in_memory` when
        #   `prompt_cache_retention` is not specified.
        module PromptCacheRetention
          extend OpenAI::Internal::Type::Enum

          IN_MEMORY = :in_memory
          PROMPT_CACHE_RETENTION_24H = :"24h"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Specifies the processing type used for serving the request.
        #
        # - If set to 'auto', then the request will be processed with the service tier
        #   configured in the Project settings. Unless otherwise configured, the Project
        #   will use 'default'.
        # - If set to 'default', then the request will be processed with the standard
        #   pricing and performance for the selected model.
        # - If set to
        #   '[flex](https://developers.openai.com/api/docs/guides/flex-processing)', then
        #   the request will be processed with the Flex Processing service tier.
        # - To opt-in to
        #   [Fast mode](https://developers.openai.com/api/docs/guides/fast-mode) at the
        #   request level, include the `service_tier=fast` or `service_tier=priority`
        #   parameter for Responses or Chat Completions. The response will show
        #   `service_tier=priority` regardless of if you specify `service_tier=fast` or
        #   `priority` in your request.
        # - If set to 'ultrafast', then the request will be processed with the
        #   access-controlled Ultrafast Processing service tier. Check
        #   [Ultrafast mode](https://developers.openai.com/api/docs/guides/ultrafast-mode)
        #   for eligible models and access requirements. A response served through this
        #   tier shows `service_tier=ultrafast`.
        # - When not set, the default behavior is 'auto'.
        #
        # When the `service_tier` parameter is set, the response body will include the
        # `service_tier` value based on the processing mode actually used to serve the
        # request. This response value may be different from the value set in the
        # parameter.
        module ServiceTier
          extend OpenAI::Internal::Type::Enum

          AUTO = :auto
          DEFAULT = :default
          FLEX = :flex
          SCALE = :scale
          PRIORITY = :priority
          FAST = :fast
          ULTRAFAST = :ultrafast

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class StorageRouting < OpenAI::Internal::Type::BaseModel
          # @!attribute routing_key
          #   Customer-provided routing key for PSP storage.
          #
          #   @return [String, nil]
          optional :routing_key, String, nil?: true

          # @!method initialize(routing_key: nil)
          #   Routing for customer-hosted PSP storage.
          #
          #   @param routing_key [String, nil]
          #     Customer-provided routing key for PSP storage.
        end

        class StreamOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute include_obfuscation
          #   When true, stream obfuscation will be enabled. Stream obfuscation adds random
          #   characters to an `obfuscation` field on streaming delta events to normalize
          #   payload sizes as a mitigation to certain side-channel attacks. These obfuscation
          #   fields are included by default, but add a small amount of overhead to the data
          #   stream. You can set `include_obfuscation` to false to optimize for bandwidth if
          #   you trust the network links between your application and the OpenAI API.
          #
          #   @return [Boolean, nil]
          optional :include_obfuscation, OpenAI::Internal::Type::Boolean

          # @!method initialize(include_obfuscation: nil)
          #   Options for streaming responses. Only set this when you set `stream: true`.
          #
          #   @param include_obfuscation [Boolean]
          #     When true, stream obfuscation will be enabled. Stream obfuscation adds random
          #     characters to an `obfuscation` field on streaming delta events to normalize
          #     payload sizes as a mitigation to certain side-channel attacks. These obfuscation
          #     fields are included by default, but add a small amount of overhead to the data
          #     stream. You can set `include_obfuscation` to false to optimize for bandwidth if
          #     you trust the network links between your application and the OpenAI API.
        end

        # How the model should select which tool (or tools) to use when generating a
        # response. See the `tools` parameter to see how to specify which tools the model
        # can call.
        module ToolChoice
          extend OpenAI::Internal::Type::Union

          # Controls which (if any) tool is called by the model.
          #
          # `none` means the model will not call any tool and instead generates a message.
          #
          # `auto` means the model can pick between generating a message or calling one or
          # more tools.
          #
          # `required` means the model must call one or more tools.
          variant enum: -> { OpenAI::Responses::ToolChoiceOptions }

          # Constrains the tools available to the model to a pre-defined set.
          variant -> { OpenAI::Responses::ToolChoiceAllowed }

          # Indicates that the model should use a built-in tool to generate a response.
          # [Learn more about built-in tools](https://developers.openai.com/api/docs/guides/tools).
          variant -> { OpenAI::Responses::ToolChoiceTypes }

          # Use this option to force the model to call a specific function.
          variant -> { OpenAI::Responses::ToolChoiceFunction }

          # Use this option to force the model to call a specific tool on a remote MCP server.
          variant -> { OpenAI::Responses::ToolChoiceMcp }

          # Use this option to force the model to call a specific custom tool.
          variant -> { OpenAI::Responses::ToolChoiceCustom }

          variant -> { OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam }

          # Forces the model to call the apply_patch tool when executing a tool call.
          variant -> { OpenAI::Responses::ToolChoiceApplyPatch }

          # Forces the model to call the shell tool when a tool call is required.
          variant -> { OpenAI::Responses::ToolChoiceShell }

          class SpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #   The tool to call. Always `programmatic_tool_calling`.
            #
            #   @return [Symbol, :programmatic_tool_calling]
            required :type, const: :programmatic_tool_calling

            # @!method initialize(type: :programmatic_tool_calling)
            #   @param type [Symbol, :programmatic_tool_calling]
            #     The tool to call. Always `programmatic_tool_calling`.
          end

          # @!method self.variants
          #   @return [Array(Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell)]
        end

        # @deprecated
        #
        # The truncation strategy to use for the model response.
        #
        # - `auto`: If the input to this Response exceeds the model's context window size,
        #   the model will truncate the response to fit the context window by dropping
        #   items from the beginning of the conversation. On some models, trimming can
        #   begin earlier because the API subtracts the model's maximum output allowance
        #   from its input limit, even if you set a lower `max_output_tokens`.
        # - `disabled` (default): If the input size will exceed the context window size
        #   for a model, the request will fail with a 400 error.
        module Truncation
          extend OpenAI::Internal::Type::Enum

          AUTO = :auto
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
