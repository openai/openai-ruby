# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # @see OpenAI::Resources::Beta::Responses#create
      #
      # @see OpenAI::Resources::Beta::Responses#stream_raw
      class BetaResponse < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for this Response.
        #
        #   @return [String]
        required :id, String

        # @!attribute access_programs
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::AccessPrograms, nil]
        required :access_programs, -> { OpenAI::Beta::BetaResponse::AccessPrograms }, nil?: true

        # @!attribute created_at
        #   Unix timestamp (in seconds) of when this Response was created.
        #
        #   @return [Float]
        required :created_at, Float

        # @!attribute error
        #   An error object returned when the model fails to generate a Response.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseError, nil]
        required :error, -> { OpenAI::Beta::BetaResponseError }, nil?: true

        # @!attribute incomplete_details
        #   Details about why the response is incomplete.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::IncompleteDetails, nil]
        required :incomplete_details, -> { OpenAI::Beta::BetaResponse::IncompleteDetails }, nil?: true

        # @!attribute instructions
        #   A system (or developer) message inserted into the model's context.
        #
        #   When using along with `previous_response_id`, the instructions from a previous
        #   response will not be carried over to the next response. This makes it simple to
        #   swap out system (or developer) messages in new responses.
        #
        #   @return [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, nil]
        required :instructions, union: -> { OpenAI::Beta::BetaResponse::Instructions }, nil?: true

        # @!attribute metadata
        #   Set of 16 key-value pairs that can be attached to an object. This can be useful
        #   for storing additional information about the object in a structured format.
        #
        #   Keys are strings with a maximum length of 64 characters. Values are strings with
        #   a maximum length of 512 characters.
        #
        #   @return [Hash{Symbol=>String}, nil]
        required :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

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
        #   @return [Symbol, String, OpenAI::Models::Beta::BetaResponse::Model]
        required :model, union: -> { OpenAI::Beta::BetaResponse::Model }

        # @!attribute object
        #   The object type of this resource - always set to `response`.
        #
        #   @return [Symbol, :response]
        required :object, const: :response

        # @!attribute output
        #   An array of content items generated by the model.
        #
        #   - The length and order of items in the `output` array is dependent on the
        #     model's response.
        #   - Rather than accessing the first item in the `output` array and assuming it's
        #     an `assistant` message with the content generated by the model, you might
        #     consider using the `output_text` property where supported in SDKs.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseFunctionToolCallOutputItem, OpenAI::Models::Beta::BetaResponseOutputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseOutputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseOutputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCallOutputItem, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadline, OpenAI::Models::Beta::BetaResponseCurrentTimeReminder, OpenAI::Models::Beta::BetaResponseClockCall, OpenAI::Models::Beta::BetaResponseClockCallOutput, OpenAI::Models::Beta::BetaResponseOutputItem::Program, OpenAI::Models::Beta::BetaResponseOutputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItem, OpenAI::Models::Beta::BetaResponseOutputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseCompactionItem, OpenAI::Models::Beta::BetaResponseOutputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseOutputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseOutputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseFunctionShellToolCall, OpenAI::Models::Beta::BetaResponseFunctionShellToolCallOutput, OpenAI::Models::Beta::BetaResponseApplyPatchToolCall, OpenAI::Models::Beta::BetaResponseApplyPatchToolCallOutput, OpenAI::Models::Beta::BetaResponseOutputItem::McpCall, OpenAI::Models::Beta::BetaResponseOutputItem::McpListTools, OpenAI::Models::Beta::BetaResponseOutputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseOutputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutputItem, OpenAI::Models::Beta::BetaResponseVideoMetadataCall, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput, OpenAI::Models::Beta::BetaResponseVideoReadCall, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem>]
        required :output, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseOutputItem] }

        # @!attribute parallel_tool_calls
        #   Whether to allow the model to run tool calls in parallel.
        #
        #   @return [Boolean]
        required :parallel_tool_calls, OpenAI::Internal::Type::Boolean

        # @!attribute temperature
        #   What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
        #   make the output more random, while lower values like 0.2 will make it more
        #   focused and deterministic. We generally recommend altering this or `top_p` but
        #   not both. When creating a response or chat completion, omit `temperature` if
        #   your model and reasoning effort require the default of `1`.
        #
        #   @return [Float, nil]
        required :temperature, Float, nil?: true

        # @!attribute tool_choice
        #   How the model should select which tool (or tools) to use when generating a
        #   response. See the `tools` parameter to see how to specify which tools the model
        #   can call.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponse::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell]
        required :tool_choice, union: -> { OpenAI::Beta::BetaResponse::ToolChoice }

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
        #   @return [Array<OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool>]
        required :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaTool] }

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
        required :top_p, Float, nil?: true

        # @!attribute background
        #   Whether to run the model response in the background.
        #   [Learn more](https://developers.openai.com/api/docs/guides/background).
        #
        #   @return [Boolean, nil]
        optional :background, OpenAI::Internal::Type::Boolean, nil?: true

        # @!attribute completed_at
        #   Unix timestamp (in seconds) of when this Response was completed. Only present
        #   when the status is `completed`.
        #
        #   @return [Float, nil]
        optional :completed_at, Float, nil?: true

        # @!attribute conversation
        #   The conversation that this response belonged to. Input items and output items
        #   from this response were automatically added to this conversation.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::Conversation, nil]
        optional :conversation, -> { OpenAI::Beta::BetaResponse::Conversation }, nil?: true

        # @!attribute image
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::Image, nil]
        optional :image, -> { OpenAI::Beta::BetaResponse::Image }

        # @!attribute input_transformations
        #   Reasoning inputs withheld from the model, in input order.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponse::InputTransformation>, nil]
        optional(
          :input_transformations,
          -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::BetaResponse::InputTransformation] }
        )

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

        # @!attribute moderation
        #   Moderation results for the response input and output, if moderated completions
        #   were requested.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::Moderation, nil]
        optional :moderation, -> { OpenAI::Beta::BetaResponse::Moderation }, nil?: true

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
        #   @return [OpenAI::Models::Beta::BetaResponsePrompt, nil]
        optional :prompt, -> { OpenAI::Beta::BetaResponsePrompt }, nil?: true

        # @!attribute prompt_cache_diagnostics
        #   Prompt cache diagnostics requested for this response.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::Unavailable, nil]
        optional :prompt_cache_diagnostics, union: -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics }

        # @!attribute prompt_cache_key
        #   Used by OpenAI to cache responses for similar requests to optimize your cache
        #   hit rates. Replaces the `user` field.
        #   [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
        #
        #   @return [String, nil]
        optional :prompt_cache_key, String, nil?: true

        # @!attribute prompt_cache_options
        #   The prompt-caching options that were applied to the response. Supported for
        #   `gpt-5.6` and later models.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::PromptCacheOptions, nil]
        optional :prompt_cache_options, -> { OpenAI::Beta::BetaResponse::PromptCacheOptions }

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
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheRetention, nil]
        optional(
          :prompt_cache_retention,
          enum: -> { OpenAI::Beta::BetaResponse::PromptCacheRetention },
          nil?: true
        )

        # @!attribute reasoning
        #   Configuration options for
        #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Beta::BetaResponse::Reasoning }, nil?: true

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
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::ServiceTier, nil]
        optional :service_tier, enum: -> { OpenAI::Beta::BetaResponse::ServiceTier }, nil?: true

        # @!attribute status
        #   The status of the response generation. One of `completed`, `failed`,
        #   `in_progress`, `cancelled`, `queued`, or `incomplete`.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseStatus, nil]
        optional :status, enum: -> { OpenAI::Beta::BetaResponseStatus }

        # @!attribute text
        #   Configuration options for a text response from the model. Can be plain text or
        #   structured JSON data. Learn more:
        #
        #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @return [OpenAI::Models::Beta::BetaResponseTextConfig, nil]
        optional :text, -> { OpenAI::Beta::BetaResponseTextConfig }

        # @!attribute tool_usage
        #   Usage reported by hosted tools, separate from base model `usage`. The field can
        #   be omitted when tool usage is unavailable. When present, tool families with no
        #   recorded usage have zero counts.
        #
        #   `image_gen` sums available token counts across image generation calls. Calls
        #   with missing or incomplete usage records may be skipped. Output token details
        #   and cached input counts can be omitted. An omitted cache count means cache usage
        #   is unknown.
        #
        #   `web_search.num_requests` counts billable searches. Discounted searches and
        #   actions such as opening a page are excluded. Use billing records to reconcile
        #   final charges.
        #
        #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage, nil]
        optional :tool_usage, -> { OpenAI::Beta::BetaResponse::ToolUsage }

        # @!attribute top_logprobs
        #   An integer between 0 and 20 specifying the maximum number of most likely tokens
        #   to return at each token position, each with an associated log probability. In
        #   some cases, the number of returned tokens may be fewer than requested.
        #
        #   @return [Integer, nil]
        optional :top_logprobs, Integer, nil?: true

        # @!attribute truncation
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
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Truncation, nil]
        optional :truncation, enum: -> { OpenAI::Beta::BetaResponse::Truncation }, nil?: true

        # @!attribute usage
        #   Represents token usage details including input tokens, output tokens, a
        #   breakdown of output tokens, and the total tokens used.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseUsage, nil]
        optional :usage, -> { OpenAI::Beta::BetaResponseUsage }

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

        # @!method initialize(id:, access_programs:, created_at:, error:, incomplete_details:, instructions:, metadata:, model:, output:, parallel_tool_calls:, temperature:, tool_choice:, tools:, top_p:, background: nil, completed_at: nil, conversation: nil, image: nil, input_transformations: nil, max_output_tokens: nil, max_tool_calls: nil, moderation: nil, previous_response_id: nil, prompt: nil, prompt_cache_diagnostics: nil, prompt_cache_key: nil, prompt_cache_options: nil, prompt_cache_retention: nil, reasoning: nil, safety_identifier: nil, service_tier: nil, status: nil, text: nil, tool_usage: nil, top_logprobs: nil, truncation: nil, usage: nil, user: nil, object: :response)
        #   @param id [String]
        #     Unique identifier for this Response.
        #
        #   @param access_programs [OpenAI::Models::Beta::BetaResponse::AccessPrograms, nil]
        #
        #   @param created_at [Float]
        #     Unix timestamp (in seconds) of when this Response was created.
        #
        #   @param error [OpenAI::Models::Beta::BetaResponseError, nil]
        #     An error object returned when the model fails to generate a Response.
        #
        #   @param incomplete_details [OpenAI::Models::Beta::BetaResponse::IncompleteDetails, nil]
        #     Details about why the response is incomplete.
        #
        #   @param instructions [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, nil]
        #     A system (or developer) message inserted into the model's context.
        #
        #     When using along with `previous_response_id`, the instructions from a previous
        #     response will not be carried over to the next response. This makes it simple to
        #     swap out system (or developer) messages in new responses.
        #
        #   @param metadata [Hash{Symbol=>String}, nil]
        #     Set of 16 key-value pairs that can be attached to an object. This can be useful
        #     for storing additional information about the object in a structured format.
        #
        #     Keys are strings with a maximum length of 64 characters. Values are strings with
        #     a maximum length of 512 characters.
        #
        #   @param model [Symbol, String, OpenAI::Models::Beta::BetaResponse::Model]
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
        #   @param output [Array<OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseFunctionToolCallOutputItem, OpenAI::Models::Beta::BetaResponseOutputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseOutputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseOutputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCallOutputItem, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadline, OpenAI::Models::Beta::BetaResponseCurrentTimeReminder, OpenAI::Models::Beta::BetaResponseClockCall, OpenAI::Models::Beta::BetaResponseClockCallOutput, OpenAI::Models::Beta::BetaResponseOutputItem::Program, OpenAI::Models::Beta::BetaResponseOutputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItem, OpenAI::Models::Beta::BetaResponseOutputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseCompactionItem, OpenAI::Models::Beta::BetaResponseOutputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseOutputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseOutputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseFunctionShellToolCall, OpenAI::Models::Beta::BetaResponseFunctionShellToolCallOutput, OpenAI::Models::Beta::BetaResponseApplyPatchToolCall, OpenAI::Models::Beta::BetaResponseApplyPatchToolCallOutput, OpenAI::Models::Beta::BetaResponseOutputItem::McpCall, OpenAI::Models::Beta::BetaResponseOutputItem::McpListTools, OpenAI::Models::Beta::BetaResponseOutputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseOutputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutputItem, OpenAI::Models::Beta::BetaResponseVideoMetadataCall, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput, OpenAI::Models::Beta::BetaResponseVideoReadCall, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem>]
        #     An array of content items generated by the model.
        #
        #     - The length and order of items in the `output` array is dependent on the
        #       model's response.
        #     - Rather than accessing the first item in the `output` array and assuming it's
        #       an `assistant` message with the content generated by the model, you might
        #       consider using the `output_text` property where supported in SDKs.
        #
        #   @param parallel_tool_calls [Boolean]
        #     Whether to allow the model to run tool calls in parallel.
        #
        #   @param temperature [Float, nil]
        #     What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
        #     make the output more random, while lower values like 0.2 will make it more
        #     focused and deterministic. We generally recommend altering this or `top_p` but
        #     not both. When creating a response or chat completion, omit `temperature` if
        #     your model and reasoning effort require the default of `1`.
        #
        #   @param tool_choice [Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponse::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell]
        #     How the model should select which tool (or tools) to use when generating a
        #     response. See the `tools` parameter to see how to specify which tools the model
        #     can call.
        #
        #   @param tools [Array<OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool>]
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
        #   @param background [Boolean, nil]
        #     Whether to run the model response in the background.
        #     [Learn more](https://developers.openai.com/api/docs/guides/background).
        #
        #   @param completed_at [Float, nil]
        #     Unix timestamp (in seconds) of when this Response was completed. Only present
        #     when the status is `completed`.
        #
        #   @param conversation [OpenAI::Models::Beta::BetaResponse::Conversation, nil]
        #     The conversation that this response belonged to. Input items and output items
        #     from this response were automatically added to this conversation.
        #
        #   @param image [OpenAI::Models::Beta::BetaResponse::Image]
        #
        #   @param input_transformations [Array<OpenAI::Models::Beta::BetaResponse::InputTransformation>]
        #     Reasoning inputs withheld from the model, in input order.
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
        #   @param moderation [OpenAI::Models::Beta::BetaResponse::Moderation, nil]
        #     Moderation results for the response input and output, if moderated completions
        #     were requested.
        #
        #   @param previous_response_id [String, nil]
        #     The unique ID of the previous response to the model. Use this to create
        #     multi-turn conversations. Learn more about
        #     [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #     Cannot be used in conjunction with `conversation`.
        #
        #   @param prompt [OpenAI::Models::Beta::BetaResponsePrompt, nil]
        #     You can no longer use a saved prompt to create a response. If the API returns
        #     HTTP 400 with `error.code` set to `saved_prompts_deprecated` and `error.param`
        #     set to `prompt`,
        #     [move the prompt into your application](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object).
        #     Remove `prompt`, fill in the template variables, and send `model` and `input`
        #     explicitly. Preserve the message roles, instructions, tools, and other settings.
        #
        #   @param prompt_cache_diagnostics [OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::Unavailable]
        #     Prompt cache diagnostics requested for this response.
        #
        #   @param prompt_cache_key [String, nil]
        #     Used by OpenAI to cache responses for similar requests to optimize your cache
        #     hit rates. Replaces the `user` field.
        #     [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
        #
        #   @param prompt_cache_options [OpenAI::Models::Beta::BetaResponse::PromptCacheOptions]
        #     The prompt-caching options that were applied to the response. Supported for
        #     `gpt-5.6` and later models.
        #
        #   @param prompt_cache_retention [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheRetention, nil]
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
        #   @param reasoning [OpenAI::Models::Beta::BetaResponse::Reasoning, nil]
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
        #   @param service_tier [Symbol, OpenAI::Models::Beta::BetaResponse::ServiceTier, nil]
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
        #   @param status [Symbol, OpenAI::Models::Beta::BetaResponseStatus]
        #     The status of the response generation. One of `completed`, `failed`,
        #     `in_progress`, `cancelled`, `queued`, or `incomplete`.
        #
        #   @param text [OpenAI::Models::Beta::BetaResponseTextConfig]
        #     Configuration options for a text response from the model. Can be plain text or
        #     structured JSON data. Learn more:
        #
        #     - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #     - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @param tool_usage [OpenAI::Models::Beta::BetaResponse::ToolUsage]
        #     Usage reported by hosted tools, separate from base model `usage`. The field can
        #     be omitted when tool usage is unavailable. When present, tool families with no
        #     recorded usage have zero counts.
        #
        #     `image_gen` sums available token counts across image generation calls. Calls
        #     with missing or incomplete usage records may be skipped. Output token details
        #     and cached input counts can be omitted. An omitted cache count means cache usage
        #     is unknown.
        #
        #     `web_search.num_requests` counts billable searches. Discounted searches and
        #     actions such as opening a page are excluded. Use billing records to reconcile
        #     final charges.
        #
        #   @param top_logprobs [Integer, nil]
        #     An integer between 0 and 20 specifying the maximum number of most likely tokens
        #     to return at each token position, each with an associated log probability. In
        #     some cases, the number of returned tokens may be fewer than requested.
        #
        #   @param truncation [Symbol, OpenAI::Models::Beta::BetaResponse::Truncation, nil]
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
        #   @param usage [OpenAI::Models::Beta::BetaResponseUsage]
        #     Represents token usage details including input tokens, output tokens, a
        #     breakdown of output tokens, and the total tokens used.
        #
        #   @param user [String]
        #     This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use
        #     `prompt_cache_key` instead to maintain caching optimizations. A stable
        #     identifier for your end-users. Used to boost cache hit rates by better bucketing
        #     similar requests and to help OpenAI detect and prevent abuse.
        #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        #
        #   @param object [Symbol, :response]
        #     The object type of this resource - always set to `response`.

        # @see OpenAI::Models::Beta::BetaResponse#access_programs
        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          # @!attribute cyber
          #   The effective Cyber access program used for this response.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::AccessPrograms::Cyber]
          required :cyber, enum: -> { OpenAI::Beta::BetaResponse::AccessPrograms::Cyber }

          # @!method initialize(cyber:)
          #   @param cyber [Symbol, OpenAI::Models::Beta::BetaResponse::AccessPrograms::Cyber]
          #     The effective Cyber access program used for this response.

          # The effective Cyber access program used for this response.
          #
          # @see OpenAI::Models::Beta::BetaResponse::AccessPrograms#cyber
          module Cyber
            extend OpenAI::Internal::Type::Enum

            STANDARD = :standard
            DAYBREAK_BLUE = :daybreak_blue
            DAYBREAK_RED = :daybreak_red

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see OpenAI::Models::Beta::BetaResponse#incomplete_details
        class IncompleteDetails < OpenAI::Internal::Type::BaseModel
          # @!attribute reason
          #   The reason why the response is incomplete. `steered` means the response stopped
          #   at a safe output boundary after a WebSocket `response.steer` event. The server
          #   can then create a successor response automatically with the queued input.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::IncompleteDetails::Reason, nil]
          optional :reason, enum: -> { OpenAI::Beta::BetaResponse::IncompleteDetails::Reason }

          # @!method initialize(reason: nil)
          #   Details about why the response is incomplete.
          #
          #   @param reason [Symbol, OpenAI::Models::Beta::BetaResponse::IncompleteDetails::Reason]
          #     The reason why the response is incomplete. `steered` means the response stopped
          #     at a safe output boundary after a WebSocket `response.steer` event. The server
          #     can then create a successor response automatically with the queued input.

          # The reason why the response is incomplete. `steered` means the response stopped
          # at a safe output boundary after a WebSocket `response.steer` event. The server
          # can then create a successor response automatically with the queued input.
          #
          # @see OpenAI::Models::Beta::BetaResponse::IncompleteDetails#reason
          module Reason
            extend OpenAI::Internal::Type::Enum

            MAX_OUTPUT_TOKENS = :max_output_tokens
            MAX_MESSAGES = :max_messages
            CONTENT_FILTER = :content_filter
            STEERED = :steered
            REASONING_DEADLINE_EXCEEDED = :reasoning_deadline_exceeded

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # A system (or developer) message inserted into the model's context.
        #
        # When using along with `previous_response_id`, the instructions from a previous
        # response will not be carried over to the next response. This makes it simple to
        # swap out system (or developer) messages in new responses.
        #
        # @see OpenAI::Models::Beta::BetaResponse#instructions
        module Instructions
          extend OpenAI::Internal::Type::Union

          # A text input to the model, equivalent to a text input with the
          # `developer` role.
          variant String

          # A list of one or many input items to the model, containing
          # different content types.
          variant -> { OpenAI::Models::Beta::BetaResponse::Instructions::BetaResponseInputItemArray }

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>)]

          # @type [OpenAI::Internal::Type::Converter]
          BetaResponseInputItemArray = OpenAI::Internal::Type::ArrayOf[
            union: -> { OpenAI::Beta::BetaResponseInputItem }
          ]
        end

        # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        # wide range of models with different capabilities, performance characteristics,
        # and price points. Refer to the
        # [model guide](https://developers.openai.com/api/docs/models) to browse and
        # compare available models.
        #
        # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        # explicit model ID approved for your project. Set `access_programs.cyber` to
        # match your approved access.
        #
        # @see OpenAI::Models::Beta::BetaResponse#model
        module Model
          extend OpenAI::Internal::Type::Union

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_ASTRA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_ASTRA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_3_ASTRA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_1_SOL }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_SOL }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_1_TERRA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_SOL }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_LUNA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_6_SOL }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_6_TERRA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_6_LUNA }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_5 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_5_2026_04_23 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_4 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_4_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_4_NANO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_4_MINI_2026_03_17 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_4_NANO_2026_03_17 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_3_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2_2025_12_11 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2_PRO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2_PRO_2025_12_11 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1_2025_11_13 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1_CODEX }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_NANO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_MINI_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_NANO_2025_08_07 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_CHAT_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1_NANO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1_MINI_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1_NANO_2025_04_14 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O4_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O4_MINI_2025_04_16 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_2025_04_16 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_MINI_2025_01_31 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_2024_12_17 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_PREVIEW_2024_09_12 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_MINI_2024_09_12 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_2024_11_20 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_2024_08_06 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_2024_05_13 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_AUDIO_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_AUDIO_MINI_2025_12_15 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_AUDIO_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_AUDIO_PREVIEW_2024_10_01 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_AUDIO_PREVIEW_2024_12_17 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_AUDIO_PREVIEW_2025_06_03 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI_AUDIO_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_SEARCH_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI_SEARCH_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_SEARCH_PREVIEW_2025_03_11 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::CHATGPT_4O_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::CODEX_MINI_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4O_MINI_2024_07_18 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_TURBO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_TURBO_2024_04_09 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_0125_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_TURBO_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_1106_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_0314 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_0613 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_32K }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_32K_0314 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_4_32K_0613 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_3_5_TURBO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_3_5_TURBO_16K }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_3_5_TURBO_0301 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_3_5_TURBO_1106 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_3_5_TURBO_0125 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_PRO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O1_PRO_2025_03_19 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_PRO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_PRO_2025_06_10 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_DEEP_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O3_DEEP_RESEARCH_2025_06_26 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O4_MINI_DEEP_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::O4_MINI_DEEP_RESEARCH_2025_06_26 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::COMPUTER_USE_PREVIEW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::COMPUTER_USE_PREVIEW_2025_03_11 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_5_PRO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_5_PRO_2026_04_23 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_CODEX }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_PRO }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_PRO_2025_10_06 }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_1_CODEX_MAX }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_DAYBREAK_BLUE_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_DAYBREAK_RED_LATEST }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_5_6_CYBER }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_CYBER }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_CYBER }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_ROSALIND_RESEARCH }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_ASTRA_LAW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_3_ASTRA_LAW }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_1_SOL_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_2_SOL_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_3_ASTRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_1_TERRA_HEALTHCARE }

          variant const: -> { OpenAI::Models::Beta::BetaResponse::Model::GPT_6_LUNA_HEALTHCARE }

          variant String

          # @!method self.variants
          #   @return [Array(Symbol, String)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(OpenAI::Beta::BetaResponse::Model::TaggedSymbol, String) }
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

        # How the model should select which tool (or tools) to use when generating a
        # response. See the `tools` parameter to see how to specify which tools the model
        # can call.
        #
        # @see OpenAI::Models::Beta::BetaResponse#tool_choice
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
          variant enum: -> { OpenAI::Beta::BetaToolChoiceOptions }

          # Constrains the tools available to the model to a pre-defined set.
          variant -> { OpenAI::Beta::BetaToolChoiceAllowed }

          # Indicates that the model should use a built-in tool to generate a response.
          # [Learn more about built-in tools](https://developers.openai.com/api/docs/guides/tools).
          variant -> { OpenAI::Beta::BetaToolChoiceTypes }

          # Use this option to force the model to call a specific function.
          variant -> { OpenAI::Beta::BetaToolChoiceFunction }

          # Use this option to force the model to call a specific tool on a remote MCP server.
          variant -> { OpenAI::Beta::BetaToolChoiceMcp }

          # Use this option to force the model to call a specific custom tool.
          variant -> { OpenAI::Beta::BetaToolChoiceCustom }

          variant -> { OpenAI::Beta::BetaResponse::ToolChoice::BetaSpecificProgrammaticToolCallingParam }

          # Forces the model to call the apply_patch tool when executing a tool call.
          variant -> { OpenAI::Beta::BetaToolChoiceApplyPatch }

          # Forces the model to call the shell tool when a tool call is required.
          variant -> { OpenAI::Beta::BetaToolChoiceShell }

          class BetaSpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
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
          #   @return [Array(Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponse::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell)]
        end

        # @see OpenAI::Models::Beta::BetaResponse#conversation
        class Conversation < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The unique ID of the conversation that this response was associated with.
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   The conversation that this response belonged to. Input items and output items
          #   from this response were automatically added to this conversation.
          #
          #   @param id [String]
          #     The unique ID of the conversation that this response was associated with.
        end

        # @see OpenAI::Models::Beta::BetaResponse#image
        class Image < OpenAI::Internal::Type::BaseModel
          # @!attribute context_compression
          #   Effective image context optimization policy.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Image::ContextCompression]
          required :context_compression, enum: -> { OpenAI::Beta::BetaResponse::Image::ContextCompression }

          # @!method initialize(context_compression:)
          #   @param context_compression [Symbol, OpenAI::Models::Beta::BetaResponse::Image::ContextCompression]
          #     Effective image context optimization policy.

          # Effective image context optimization policy.
          #
          # @see OpenAI::Models::Beta::BetaResponse::Image#context_compression
          module ContextCompression
            extend OpenAI::Internal::Type::Enum

            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class InputTransformation < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The original reasoning item ID.
          #
          #   @return [String]
          required :id, String

          # @!attribute action
          #
          #   @return [Symbol, :removed]
          required :action, const: :removed

          # @!attribute reason
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::InputTransformation::Reason]
          required :reason, enum: -> { OpenAI::Beta::BetaResponse::InputTransformation::Reason }

          # @!attribute type
          #
          #   @return [Symbol, :reasoning]
          required :type, const: :reasoning

          # @!method initialize(id:, reason:, action: :removed, type: :reasoning)
          #   @param id [String]
          #     The original reasoning item ID.
          #
          #   @param reason [Symbol, OpenAI::Models::Beta::BetaResponse::InputTransformation::Reason]
          #
          #   @param action [Symbol, :removed]
          #
          #   @param type [Symbol, :reasoning]

          # @see OpenAI::Models::Beta::BetaResponse::InputTransformation#reason
          module Reason
            extend OpenAI::Internal::Type::Enum

            ORGANIZATION_MISMATCH = :organization_mismatch
            END_USER_MISMATCH = :end_user_mismatch
            MODEL_MISMATCH = :model_mismatch
            PREFIX_MISMATCH = :prefix_mismatch
            TURN_BOUNDARY = :turn_boundary

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see OpenAI::Models::Beta::BetaResponse#moderation
        class Moderation < OpenAI::Internal::Type::BaseModel
          # @!attribute input
          #   Moderation for the response input.
          #
          #   @return [OpenAI::Models::Beta::BetaResponse::Moderation::Input::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Input::Error]
          required :input, union: -> { OpenAI::Beta::BetaResponse::Moderation::Input }

          # @!attribute output
          #   Moderation for the response output.
          #
          #   @return [OpenAI::Models::Beta::BetaResponse::Moderation::Output::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Output::Error]
          required :output, union: -> { OpenAI::Beta::BetaResponse::Moderation::Output }

          # @!method initialize(input:, output:)
          #   Moderation results for the response input and output, if moderated completions
          #   were requested.
          #
          #   @param input [OpenAI::Models::Beta::BetaResponse::Moderation::Input::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Input::Error]
          #     Moderation for the response input.
          #
          #   @param output [OpenAI::Models::Beta::BetaResponse::Moderation::Output::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Output::Error]
          #     Moderation for the response output.

          # Moderation for the response input.
          #
          # @see OpenAI::Models::Beta::BetaResponse::Moderation#input
          module Input
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # A moderation result produced for the response input or output.
            variant :moderation_result, -> { OpenAI::Beta::BetaResponse::Moderation::Input::ModerationResult }

            # An error produced while attempting moderation for the response input or output.
            variant :error, -> { OpenAI::Beta::BetaResponse::Moderation::Input::Error }

            class ModerationResult < OpenAI::Internal::Type::BaseModel
              # @!attribute categories
              #   A dictionary of moderation categories to booleans, True if the input is flagged
              #   under this category.
              #
              #   @return [Hash{Symbol=>Boolean}]
              required :categories, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Boolean]

              # @!attribute category_applied_input_types
              #   Which modalities of input are reflected by the score for each category.
              #
              #   @return [Hash{Symbol=>Array<Symbol, OpenAI::Models::Beta::BetaResponse::Moderation::Input::ModerationResult::CategoryAppliedInputType>}]
              required(
                :category_applied_input_types,
                -> do
                  OpenAI::Internal::Type::HashOf[
                    OpenAI::Internal::Type::ArrayOf[
                      enum: OpenAI::Beta::BetaResponse::Moderation::Input::ModerationResult::CategoryAppliedInputType
                    ]
                  ]
                end
              )

              # @!attribute category_scores
              #   A dictionary of moderation categories to scores.
              #
              #   @return [Hash{Symbol=>Float}]
              required :category_scores, OpenAI::Internal::Type::HashOf[Float]

              # @!attribute flagged
              #   A boolean indicating whether the content was flagged by any category.
              #
              #   @return [Boolean]
              required :flagged, OpenAI::Internal::Type::Boolean

              # @!attribute model
              #   The moderation model that produced this result.
              #
              #   @return [String]
              required :model, String

              # @!attribute type
              #   The object type, which was always `moderation_result` for successful moderation
              #   results.
              #
              #   @return [Symbol, :moderation_result]
              required :type, const: :moderation_result

              # @!method initialize(categories:, category_applied_input_types:, category_scores:, flagged:, model:, type: :moderation_result)
              #   A moderation result produced for the response input or output.
              #
              #   @param categories [Hash{Symbol=>Boolean}]
              #     A dictionary of moderation categories to booleans, True if the input is flagged
              #     under this category.
              #
              #   @param category_applied_input_types [Hash{Symbol=>Array<Symbol, OpenAI::Models::Beta::BetaResponse::Moderation::Input::ModerationResult::CategoryAppliedInputType>}]
              #     Which modalities of input are reflected by the score for each category.
              #
              #   @param category_scores [Hash{Symbol=>Float}]
              #     A dictionary of moderation categories to scores.
              #
              #   @param flagged [Boolean]
              #     A boolean indicating whether the content was flagged by any category.
              #
              #   @param model [String]
              #     The moderation model that produced this result.
              #
              #   @param type [Symbol, :moderation_result]
              #     The object type, which was always `moderation_result` for successful moderation
              #     results.
              module CategoryAppliedInputType
                extend OpenAI::Internal::Type::Enum

                TEXT = :text
                IMAGE = :image

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class Error < OpenAI::Internal::Type::BaseModel
              # @!attribute code
              #   The error code.
              #
              #   @return [String]
              required :code, String

              # @!attribute message
              #   The error message.
              #
              #   @return [String]
              required :message, String

              # @!attribute type
              #   The object type, which was always `error` for moderation failures.
              #
              #   @return [Symbol, :error]
              required :type, const: :error

              # @!method initialize(code:, message:, type: :error)
              #   An error produced while attempting moderation for the response input or output.
              #
              #   @param code [String]
              #     The error code.
              #
              #   @param message [String]
              #     The error message.
              #
              #   @param type [Symbol, :error]
              #     The object type, which was always `error` for moderation failures.
            end

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Beta::BetaResponse::Moderation::Input::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Input::Error)]
          end

          # Moderation for the response output.
          #
          # @see OpenAI::Models::Beta::BetaResponse::Moderation#output
          module Output
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # A moderation result produced for the response input or output.
            variant :moderation_result, -> { OpenAI::Beta::BetaResponse::Moderation::Output::ModerationResult }

            # An error produced while attempting moderation for the response input or output.
            variant :error, -> { OpenAI::Beta::BetaResponse::Moderation::Output::Error }

            class ModerationResult < OpenAI::Internal::Type::BaseModel
              # @!attribute categories
              #   A dictionary of moderation categories to booleans, True if the input is flagged
              #   under this category.
              #
              #   @return [Hash{Symbol=>Boolean}]
              required :categories, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Boolean]

              # @!attribute category_applied_input_types
              #   Which modalities of input are reflected by the score for each category.
              #
              #   @return [Hash{Symbol=>Array<Symbol, OpenAI::Models::Beta::BetaResponse::Moderation::Output::ModerationResult::CategoryAppliedInputType>}]
              required(
                :category_applied_input_types,
                -> do
                  OpenAI::Internal::Type::HashOf[
                    OpenAI::Internal::Type::ArrayOf[
                      enum: OpenAI::Beta::BetaResponse::Moderation::Output::ModerationResult::CategoryAppliedInputType
                    ]
                  ]
                end
              )

              # @!attribute category_scores
              #   A dictionary of moderation categories to scores.
              #
              #   @return [Hash{Symbol=>Float}]
              required :category_scores, OpenAI::Internal::Type::HashOf[Float]

              # @!attribute flagged
              #   A boolean indicating whether the content was flagged by any category.
              #
              #   @return [Boolean]
              required :flagged, OpenAI::Internal::Type::Boolean

              # @!attribute model
              #   The moderation model that produced this result.
              #
              #   @return [String]
              required :model, String

              # @!attribute type
              #   The object type, which was always `moderation_result` for successful moderation
              #   results.
              #
              #   @return [Symbol, :moderation_result]
              required :type, const: :moderation_result

              # @!method initialize(categories:, category_applied_input_types:, category_scores:, flagged:, model:, type: :moderation_result)
              #   A moderation result produced for the response input or output.
              #
              #   @param categories [Hash{Symbol=>Boolean}]
              #     A dictionary of moderation categories to booleans, True if the input is flagged
              #     under this category.
              #
              #   @param category_applied_input_types [Hash{Symbol=>Array<Symbol, OpenAI::Models::Beta::BetaResponse::Moderation::Output::ModerationResult::CategoryAppliedInputType>}]
              #     Which modalities of input are reflected by the score for each category.
              #
              #   @param category_scores [Hash{Symbol=>Float}]
              #     A dictionary of moderation categories to scores.
              #
              #   @param flagged [Boolean]
              #     A boolean indicating whether the content was flagged by any category.
              #
              #   @param model [String]
              #     The moderation model that produced this result.
              #
              #   @param type [Symbol, :moderation_result]
              #     The object type, which was always `moderation_result` for successful moderation
              #     results.
              module CategoryAppliedInputType
                extend OpenAI::Internal::Type::Enum

                TEXT = :text
                IMAGE = :image

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            class Error < OpenAI::Internal::Type::BaseModel
              # @!attribute code
              #   The error code.
              #
              #   @return [String]
              required :code, String

              # @!attribute message
              #   The error message.
              #
              #   @return [String]
              required :message, String

              # @!attribute type
              #   The object type, which was always `error` for moderation failures.
              #
              #   @return [Symbol, :error]
              required :type, const: :error

              # @!method initialize(code:, message:, type: :error)
              #   An error produced while attempting moderation for the response input or output.
              #
              #   @param code [String]
              #     The error code.
              #
              #   @param message [String]
              #     The error message.
              #
              #   @param type [Symbol, :error]
              #     The object type, which was always `error` for moderation failures.
            end

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Beta::BetaResponse::Moderation::Output::ModerationResult, OpenAI::Models::Beta::BetaResponse::Moderation::Output::Error)]
          end
        end

        # Prompt cache diagnostics requested for this response.
        #
        # @see OpenAI::Models::Beta::BetaResponse#prompt_cache_diagnostics
        module PromptCacheDiagnostics
          extend OpenAI::Internal::Type::Union

          discriminator :type

          variant :cache_miss, -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss }

          variant :cache_hit, -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics::CacheHit }

          variant(
            :comparison_response_not_found,
            -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics::ComparisonResponseNotFound }
          )

          variant :unavailable, -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics::Unavailable }

          class CacheMiss < OpenAI::Internal::Type::BaseModel
            # @!attribute cache_missed_tokens
            #   The estimated number of input tokens affected after the first detected
            #   divergence.
            #
            #   @return [Integer]
            required :cache_missed_tokens, Integer

            # @!attribute reason
            #   The reason prompt cache reuse did not occur.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss::Reason]
            required :reason, enum: -> { OpenAI::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss::Reason }

            # @!attribute type
            #
            #   @return [Symbol, :cache_miss]
            required :type, const: :cache_miss

            # @!attribute comparison_reusable_tokens
            #   The raw token count of the reusable prefix in the compared response.
            #
            #   @return [Integer, nil]
            optional :comparison_reusable_tokens, Integer

            # @!method initialize(cache_missed_tokens:, reason:, comparison_reusable_tokens: nil, type: :cache_miss)
            #   @param cache_missed_tokens [Integer]
            #     The estimated number of input tokens affected after the first detected
            #     divergence.
            #
            #   @param reason [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss::Reason]
            #     The reason prompt cache reuse did not occur.
            #
            #   @param comparison_reusable_tokens [Integer]
            #     The raw token count of the reusable prefix in the compared response.
            #
            #   @param type [Symbol, :cache_miss]

            # The reason prompt cache reuse did not occur.
            #
            # @see OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss#reason
            module Reason
              extend OpenAI::Internal::Type::Enum

              MODEL_CHANGED = :model_changed
              PROMPT_CACHE_KEY_CHANGED = :prompt_cache_key_changed
              TOOLS_CHANGED = :tools_changed
              TEXT_FORMAT_CHANGED = :text_format_changed
              REASONING_EFFORT_CHANGED = :reasoning_effort_changed
              VERBOSITY_CHANGED = :verbosity_changed
              CONTEXT_COMPACTED = :context_compacted
              INPUT_CHANGED = :input_changed
              SERVICE_TIER_CHANGED = :service_tier_changed

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class CacheHit < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :cache_hit]
            required :type, const: :cache_hit

            # @!method initialize(type: :cache_hit)
            #   @param type [Symbol, :cache_hit]
          end

          class ComparisonResponseNotFound < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :comparison_response_not_found]
            required :type, const: :comparison_response_not_found

            # @!method initialize(type: :comparison_response_not_found)
            #   @param type [Symbol, :comparison_response_not_found]
          end

          class Unavailable < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #
            #   @return [Symbol, :unavailable]
            required :type, const: :unavailable

            # @!method initialize(type: :unavailable)
            #   @param type [Symbol, :unavailable]
          end

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Beta::BetaResponse::PromptCacheDiagnostics::Unavailable)]
        end

        # @see OpenAI::Models::Beta::BetaResponse#prompt_cache_options
        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   Whether implicit prompt-cache breakpoints were enabled.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheOptions::Mode]
          required :mode, enum: -> { OpenAI::Beta::BetaResponse::PromptCacheOptions::Mode }

          # @!attribute ttl
          #   The minimum lifetime applied to each cache breakpoint.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheOptions::Ttl]
          required :ttl, enum: -> { OpenAI::Beta::BetaResponse::PromptCacheOptions::Ttl }

          # @!attribute comparison_response_id
          #   The response ID supplied as the prompt cache diagnostics comparison.
          #
          #   @return [String, nil]
          optional :comparison_response_id, String, nil?: true

          # @!method initialize(mode:, ttl:, comparison_response_id: nil)
          #   The prompt-caching options that were applied to the response. Supported for
          #   `gpt-5.6` and later models.
          #
          #   @param mode [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheOptions::Mode]
          #     Whether implicit prompt-cache breakpoints were enabled.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponse::PromptCacheOptions::Ttl]
          #     The minimum lifetime applied to each cache breakpoint.
          #
          #   @param comparison_response_id [String, nil]
          #     The response ID supplied as the prompt cache diagnostics comparison.

          # Whether implicit prompt-cache breakpoints were enabled.
          #
          # @see OpenAI::Models::Beta::BetaResponse::PromptCacheOptions#mode
          module Mode
            extend OpenAI::Internal::Type::Enum

            IMPLICIT = :implicit
            EXPLICIT = :explicit

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The minimum lifetime applied to each cache breakpoint.
          #
          # @see OpenAI::Models::Beta::BetaResponse::PromptCacheOptions#ttl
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
        #
        # @see OpenAI::Models::Beta::BetaResponse#prompt_cache_retention
        module PromptCacheRetention
          extend OpenAI::Internal::Type::Enum

          IN_MEMORY = :in_memory
          PROMPT_CACHE_RETENTION_24H = :"24h"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponse#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute context
          #   Controls which reasoning items are rendered back to the model on later turns. If
          #   omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          #   model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          #   When returned on a response, this is the effective reasoning context mode used
          #   for the response.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Context, nil]
          optional :context, enum: -> { OpenAI::Beta::BetaResponse::Reasoning::Context }, nil?: true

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
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Effort, nil]
          optional :effort, enum: -> { OpenAI::Beta::BetaResponse::Reasoning::Effort }, nil?: true

          # @!attribute experimental
          #   Experimental reasoning capabilities.
          #
          #   @return [OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental, nil]
          optional :experimental, -> { OpenAI::Beta::BetaResponse::Reasoning::Experimental }

          # @!attribute generate_summary
          #   @deprecated
          #
          #   **Deprecated:** use `summary` instead.
          #
          #   A summary of the reasoning performed by the model. This can be useful for
          #   debugging and understanding the model's reasoning process. One of `auto`,
          #   `concise`, or `detailed`.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::GenerateSummary, nil]
          optional(
            :generate_summary,
            enum: -> { OpenAI::Beta::BetaResponse::Reasoning::GenerateSummary },
            nil?: true
          )

          # @!attribute mode
          #   Controls the reasoning execution mode for the request. Some models support only
          #   `standard`. With those models, omit `reasoning.mode` to use the default. See
          #   [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          #   When returned on a response, this is the effective execution mode.
          #
          #   @return [String, Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Mode, nil]
          optional :mode, union: -> { OpenAI::Beta::BetaResponse::Reasoning::Mode }

          # @!attribute summary
          #   A summary of the reasoning performed by the model. This can be useful for
          #   debugging and understanding the model's reasoning process. One of `auto`,
          #   `concise`, or `detailed`.
          #
          #   Summary formats vary by model. Use `auto` to select the most detailed supported
          #   summary.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Summary, nil]
          optional :summary, enum: -> { OpenAI::Beta::BetaResponse::Reasoning::Summary }, nil?: true

          # @!method initialize(context: nil, effort: nil, experimental: nil, generate_summary: nil, mode: nil, summary: nil)
          #   Configuration options for
          #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
          #
          #   @param context [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Context, nil]
          #     Controls which reasoning items are rendered back to the model on later turns. If
          #     omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          #     model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          #     When returned on a response, this is the effective reasoning context mode used
          #     for the response.
          #
          #   @param effort [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Effort, nil]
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
          #   @param experimental [OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental]
          #     Experimental reasoning capabilities.
          #
          #   @param generate_summary [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::GenerateSummary, nil]
          #     **Deprecated:** use `summary` instead.
          #
          #     A summary of the reasoning performed by the model. This can be useful for
          #     debugging and understanding the model's reasoning process. One of `auto`,
          #     `concise`, or `detailed`.
          #
          #   @param mode [String, Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Mode]
          #     Controls the reasoning execution mode for the request. Some models support only
          #     `standard`. With those models, omit `reasoning.mode` to use the default. See
          #     [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          #     When returned on a response, this is the effective execution mode.
          #
          #   @param summary [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Summary, nil]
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
          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#context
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
          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#effort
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

          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #   instructions keep the existing deadline. A new user turn after a final answer
            #   starts another 24 hours.
            #
            #   @return [OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental::Persistent, nil]
            optional :persistent, -> { OpenAI::Beta::BetaResponse::Reasoning::Experimental::Persistent }

            # @!method initialize(persistent: nil)
            #   Experimental reasoning capabilities.
            #
            #   @param persistent [OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental::Persistent]
            #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #     instructions keep the existing deadline. A new user turn after a final answer
            #     starts another 24 hours.

            # @see OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental#persistent
            class Persistent < OpenAI::Internal::Type::BaseModel
              # @!attribute deadline
              #   Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #   `reasoning_deadline` item records the exact UTC cutoff.
              #
              #   @return [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental::Persistent::Deadline]
              required(
                :deadline,
                enum: -> { OpenAI::Beta::BetaResponse::Reasoning::Experimental::Persistent::Deadline }
              )

              # @!method initialize(deadline:)
              #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              #   instructions keep the existing deadline. A new user turn after a final answer
              #   starts another 24 hours.
              #
              #   @param deadline [Symbol, OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental::Persistent::Deadline]
              #     Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #     `reasoning_deadline` item records the exact UTC cutoff.

              # Allow up to 24 hours for the turn, including time spent waiting for tools. The
              # `reasoning_deadline` item records the exact UTC cutoff.
              #
              # @see OpenAI::Models::Beta::BetaResponse::Reasoning::Experimental::Persistent#deadline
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
          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#generate_summary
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
          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#mode
          module Mode
            extend OpenAI::Internal::Type::Union

            variant String

            variant const: -> { OpenAI::Models::Beta::BetaResponse::Reasoning::Mode::STANDARD }

            variant const: -> { OpenAI::Models::Beta::BetaResponse::Reasoning::Mode::PRO }

            # @!method self.variants
            #   @return [Array(String, Symbol)]

            define_sorbet_constant!(:Variants) do
              T.type_alias { T.any(String, OpenAI::Beta::BetaResponse::Reasoning::Mode::TaggedSymbol) }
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
          # @see OpenAI::Models::Beta::BetaResponse::Reasoning#summary
          module Summary
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            CONCISE = :concise
            DETAILED = :detailed

            # @!method self.values
            #   @return [Array<Symbol>]
          end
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
        #
        # @see OpenAI::Models::Beta::BetaResponse#service_tier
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

        # @see OpenAI::Models::Beta::BetaResponse#tool_usage
        class ToolUsage < OpenAI::Internal::Type::BaseModel
          # @!attribute image_gen
          #   Aggregated usage statistics for image generation tool calls.
          #
          #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen]
          required :image_gen, -> { OpenAI::Beta::BetaResponse::ToolUsage::ImageGen }

          # @!attribute web_search
          #   Aggregated billable usage statistics for web search tool calls.
          #
          #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage::WebSearch]
          required :web_search, -> { OpenAI::Beta::BetaResponse::ToolUsage::WebSearch }

          # @!method initialize(image_gen:, web_search:)
          #   Usage reported by hosted tools, separate from base model `usage`. The field can
          #   be omitted when tool usage is unavailable. When present, tool families with no
          #   recorded usage have zero counts.
          #
          #   `image_gen` sums available token counts across image generation calls. Calls
          #   with missing or incomplete usage records may be skipped. Output token details
          #   and cached input counts can be omitted. An omitted cache count means cache usage
          #   is unknown.
          #
          #   `web_search.num_requests` counts billable searches. Discounted searches and
          #   actions such as opening a page are excluded. Use billing records to reconcile
          #   final charges.
          #
          #   @param image_gen [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen]
          #     Aggregated usage statistics for image generation tool calls.
          #
          #   @param web_search [OpenAI::Models::Beta::BetaResponse::ToolUsage::WebSearch]
          #     Aggregated billable usage statistics for web search tool calls.

          # @see OpenAI::Models::Beta::BetaResponse::ToolUsage#image_gen
          class ImageGen < OpenAI::Internal::Type::BaseModel
            # @!attribute input_tokens
            #   The number of tokens (images and text) in the input prompt.
            #
            #   @return [Integer]
            required :input_tokens, Integer

            # @!attribute input_tokens_details
            #   The input tokens detailed information for the image generation.
            #
            #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::InputTokensDetails]
            required :input_tokens_details, -> { OpenAI::Beta::BetaResponse::ToolUsage::ImageGen::InputTokensDetails }

            # @!attribute output_tokens
            #   The number of output tokens generated by the model.
            #
            #   @return [Integer]
            required :output_tokens, Integer

            # @!attribute total_tokens
            #   The total number of tokens (images and text) used for the image generation.
            #
            #   @return [Integer]
            required :total_tokens, Integer

            # @!attribute cached_tokens
            #
            #   @return [Integer, nil]
            optional :cached_tokens, Integer

            # @!attribute cached_tokens_details
            #
            #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::CachedTokensDetails, nil]
            optional(
              :cached_tokens_details,
              -> { OpenAI::Beta::BetaResponse::ToolUsage::ImageGen::CachedTokensDetails }
            )

            # @!attribute output_tokens_details
            #   The output token details for the image generation.
            #
            #   @return [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::OutputTokensDetails, nil]
            optional(
              :output_tokens_details,
              -> { OpenAI::Beta::BetaResponse::ToolUsage::ImageGen::OutputTokensDetails }
            )

            # @!method initialize(input_tokens:, input_tokens_details:, output_tokens:, total_tokens:, cached_tokens: nil, cached_tokens_details: nil, output_tokens_details: nil)
            #   Aggregated usage statistics for image generation tool calls.
            #
            #   @param input_tokens [Integer]
            #     The number of tokens (images and text) in the input prompt.
            #
            #   @param input_tokens_details [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::InputTokensDetails]
            #     The input tokens detailed information for the image generation.
            #
            #   @param output_tokens [Integer]
            #     The number of output tokens generated by the model.
            #
            #   @param total_tokens [Integer]
            #     The total number of tokens (images and text) used for the image generation.
            #
            #   @param cached_tokens [Integer]
            #
            #   @param cached_tokens_details [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::CachedTokensDetails]
            #
            #   @param output_tokens_details [OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen::OutputTokensDetails]
            #     The output token details for the image generation.

            # @see OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen#input_tokens_details
            class InputTokensDetails < OpenAI::Internal::Type::BaseModel
              # @!attribute image_tokens
              #   The number of image tokens in the input prompt.
              #
              #   @return [Integer]
              required :image_tokens, Integer

              # @!attribute text_tokens
              #   The number of text tokens in the input prompt.
              #
              #   @return [Integer]
              required :text_tokens, Integer

              # @!method initialize(image_tokens:, text_tokens:)
              #   The input tokens detailed information for the image generation.
              #
              #   @param image_tokens [Integer]
              #     The number of image tokens in the input prompt.
              #
              #   @param text_tokens [Integer]
              #     The number of text tokens in the input prompt.
            end

            # @see OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen#cached_tokens_details
            class CachedTokensDetails < OpenAI::Internal::Type::BaseModel
              # @!attribute cached_image_tokens
              #
              #   @return [Integer]
              required :cached_image_tokens, Integer

              # @!attribute cached_text_tokens
              #
              #   @return [Integer]
              required :cached_text_tokens, Integer

              # @!method initialize(cached_image_tokens:, cached_text_tokens:)
              #   @param cached_image_tokens [Integer]
              #   @param cached_text_tokens [Integer]
            end

            # @see OpenAI::Models::Beta::BetaResponse::ToolUsage::ImageGen#output_tokens_details
            class OutputTokensDetails < OpenAI::Internal::Type::BaseModel
              # @!attribute image_tokens
              #   The number of image output tokens generated by the model.
              #
              #   @return [Integer]
              required :image_tokens, Integer

              # @!attribute text_tokens
              #   The number of text output tokens generated by the model.
              #
              #   @return [Integer]
              required :text_tokens, Integer

              # @!method initialize(image_tokens:, text_tokens:)
              #   The output token details for the image generation.
              #
              #   @param image_tokens [Integer]
              #     The number of image output tokens generated by the model.
              #
              #   @param text_tokens [Integer]
              #     The number of text output tokens generated by the model.
            end
          end

          # @see OpenAI::Models::Beta::BetaResponse::ToolUsage#web_search
          class WebSearch < OpenAI::Internal::Type::BaseModel
            # @!attribute num_requests
            #   The number of billable web search requests issued.
            #
            #   @return [Integer]
            required :num_requests, Integer

            # @!method initialize(num_requests:)
            #   Aggregated billable usage statistics for web search tool calls.
            #
            #   @param num_requests [Integer]
            #     The number of billable web search requests issued.
          end
        end

        # The truncation strategy to use for the model response.
        #
        # - `auto`: If the input to this Response exceeds the model's context window size,
        #   the model will truncate the response to fit the context window by dropping
        #   items from the beginning of the conversation. On some models, trimming can
        #   begin earlier because the API subtracts the model's maximum output allowance
        #   from its input limit, even if you set a lower `max_output_tokens`.
        # - `disabled` (default): If the input size will exceed the context window size
        #   for a model, the request will fail with a 400 error.
        #
        # @see OpenAI::Models::Beta::BetaResponse#truncation
        module Truncation
          extend OpenAI::Internal::Type::Enum

          AUTO = :auto
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponse = Beta::BetaResponse
  end
end
