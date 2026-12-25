# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # @see OpenAI::Resources::Responses#create
      #
      # @see OpenAI::Resources::Responses#stream_raw
      class Response < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   Unique identifier for this Response.
        #
        #   @return [String]
        required :id, String

        # @!attribute access_programs
        #
        #   @return [OpenAI::Models::Responses::Response::AccessPrograms, nil]
        required :access_programs, -> { OpenAI::Responses::Response::AccessPrograms }, nil?: true

        # @!attribute created_at
        #   Unix timestamp (in seconds) of when this Response was created.
        #
        #   @return [Float]
        required :created_at, Float

        # @!attribute error
        #   An error object returned when the model fails to generate a Response.
        #
        #   @return [OpenAI::Models::Responses::ResponseError, nil]
        required :error, -> { OpenAI::Responses::ResponseError }, nil?: true

        # @!attribute incomplete_details
        #   Details about why the response is incomplete.
        #
        #   @return [OpenAI::Models::Responses::Response::IncompleteDetails, nil]
        required :incomplete_details, -> { OpenAI::Responses::Response::IncompleteDetails }, nil?: true

        # @!attribute instructions
        #   A system (or developer) message inserted into the model's context.
        #
        #   When using along with `previous_response_id`, the instructions from a previous
        #   response will not be carried over to the next response. This makes it simple to
        #   swap out system (or developer) messages in new responses.
        #
        #   @return [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, nil]
        required :instructions, union: -> { OpenAI::Responses::Response::Instructions }, nil?: true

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
        #   @return [String, Symbol, OpenAI::Models::ChatModel, OpenAI::Models::ResponsesModel::ResponsesOnlyModel]
        required :model, union: -> { OpenAI::ResponsesModel }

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
        #   @return [Array<OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseFunctionToolCallOutputItem, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseComputerToolCallOutputItem, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadline, OpenAI::Models::Responses::ResponseCurrentTimeReminder, OpenAI::Models::Responses::ResponseClockCall, OpenAI::Models::Responses::ResponseClockCallOutput, OpenAI::Models::Responses::ResponseOutputItem::Program, OpenAI::Models::Responses::ResponseOutputItem::ProgramOutput, OpenAI::Models::Responses::ResponseToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItem, OpenAI::Models::Responses::ResponseOutputItem::AdditionalTools, OpenAI::Models::Responses::ResponseCompactionItem, OpenAI::Models::Responses::ResponseOutputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseOutputItem::LocalShellCall, OpenAI::Models::Responses::ResponseOutputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseFunctionShellToolCall, OpenAI::Models::Responses::ResponseFunctionShellToolCallOutput, OpenAI::Models::Responses::ResponseApplyPatchToolCall, OpenAI::Models::Responses::ResponseApplyPatchToolCallOutput, OpenAI::Models::Responses::ResponseOutputItem::McpCall, OpenAI::Models::Responses::ResponseOutputItem::McpListTools, OpenAI::Models::Responses::ResponseOutputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseOutputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseCustomToolCallOutputItem, OpenAI::Models::Responses::ResponseVideoMetadataCall, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput, OpenAI::Models::Responses::ResponseVideoReadCall, OpenAI::Models::Responses::ResponseVideoReadCallOutput, OpenAI::Models::Responses::ResponseConfigurationUpdateItem>]
        required :output, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseOutputItem] }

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
        #   @return [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::Response::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell]
        required :tool_choice, union: -> { OpenAI::Responses::Response::ToolChoice }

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
        #   @return [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>]
        required :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::Tool] }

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
        #   @return [OpenAI::Models::Responses::Response::Conversation, nil]
        optional :conversation, -> { OpenAI::Responses::Response::Conversation }, nil?: true

        # @!attribute image
        #
        #   @return [OpenAI::Models::Responses::Response::Image, nil]
        optional :image, -> { OpenAI::Responses::Response::Image }

        # @!attribute input_transformations
        #   Reasoning inputs withheld from the model, in input order.
        #
        #   @return [Array<OpenAI::Models::Responses::Response::InputTransformation>, nil]
        optional(
          :input_transformations,
          -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Responses::Response::InputTransformation] }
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
        #   @return [OpenAI::Models::Responses::Response::Moderation, nil]
        optional :moderation, -> { OpenAI::Responses::Response::Moderation }, nil?: true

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

        # @!attribute prompt_cache_diagnostics
        #   Prompt cache diagnostics requested for this response.
        #
        #   @return [OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::Unavailable, nil]
        optional :prompt_cache_diagnostics, union: -> { OpenAI::Responses::Response::PromptCacheDiagnostics }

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
        #   @return [OpenAI::Models::Responses::Response::PromptCacheOptions, nil]
        optional :prompt_cache_options, -> { OpenAI::Responses::Response::PromptCacheOptions }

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
        #   @return [Symbol, OpenAI::Models::Responses::Response::PromptCacheRetention, nil]
        optional(
          :prompt_cache_retention,
          enum: -> { OpenAI::Responses::Response::PromptCacheRetention },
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
        #   @return [Symbol, OpenAI::Models::Responses::Response::ServiceTier, nil]
        optional :service_tier, enum: -> { OpenAI::Responses::Response::ServiceTier }, nil?: true

        # @!attribute status
        #   The status of the response generation. One of `completed`, `failed`,
        #   `in_progress`, `cancelled`, `queued`, or `incomplete`.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseStatus, nil]
        optional :status, enum: -> { OpenAI::Responses::ResponseStatus }

        # @!attribute text
        #   Configuration options for a text response from the model. Can be plain text or
        #   structured JSON data. Learn more:
        #
        #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @return [OpenAI::Models::Responses::ResponseTextConfig, nil]
        optional :text, -> { OpenAI::Responses::ResponseTextConfig }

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
        #   @return [OpenAI::Models::Responses::Response::ToolUsage, nil]
        optional :tool_usage, -> { OpenAI::Responses::Response::ToolUsage }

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
        #   @return [Symbol, OpenAI::Models::Responses::Response::Truncation, nil]
        optional :truncation, enum: -> { OpenAI::Responses::Response::Truncation }, nil?: true

        # @!attribute usage
        #   Represents token usage details including input tokens, output tokens, a
        #   breakdown of output tokens, and the total tokens used.
        #
        #   @return [OpenAI::Models::Responses::ResponseUsage, nil]
        optional :usage, -> { OpenAI::Responses::ResponseUsage }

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
        #   @param access_programs [OpenAI::Models::Responses::Response::AccessPrograms, nil]
        #
        #   @param created_at [Float]
        #     Unix timestamp (in seconds) of when this Response was created.
        #
        #   @param error [OpenAI::Models::Responses::ResponseError, nil]
        #     An error object returned when the model fails to generate a Response.
        #
        #   @param incomplete_details [OpenAI::Models::Responses::Response::IncompleteDetails, nil]
        #     Details about why the response is incomplete.
        #
        #   @param instructions [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, nil]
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
        #   @param output [Array<OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseFunctionToolCallOutputItem, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseComputerToolCallOutputItem, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadline, OpenAI::Models::Responses::ResponseCurrentTimeReminder, OpenAI::Models::Responses::ResponseClockCall, OpenAI::Models::Responses::ResponseClockCallOutput, OpenAI::Models::Responses::ResponseOutputItem::Program, OpenAI::Models::Responses::ResponseOutputItem::ProgramOutput, OpenAI::Models::Responses::ResponseToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItem, OpenAI::Models::Responses::ResponseOutputItem::AdditionalTools, OpenAI::Models::Responses::ResponseCompactionItem, OpenAI::Models::Responses::ResponseOutputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseOutputItem::LocalShellCall, OpenAI::Models::Responses::ResponseOutputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseFunctionShellToolCall, OpenAI::Models::Responses::ResponseFunctionShellToolCallOutput, OpenAI::Models::Responses::ResponseApplyPatchToolCall, OpenAI::Models::Responses::ResponseApplyPatchToolCallOutput, OpenAI::Models::Responses::ResponseOutputItem::McpCall, OpenAI::Models::Responses::ResponseOutputItem::McpListTools, OpenAI::Models::Responses::ResponseOutputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseOutputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseCustomToolCallOutputItem, OpenAI::Models::Responses::ResponseVideoMetadataCall, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput, OpenAI::Models::Responses::ResponseVideoReadCall, OpenAI::Models::Responses::ResponseVideoReadCallOutput, OpenAI::Models::Responses::ResponseConfigurationUpdateItem>]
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
        #   @param tool_choice [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::Response::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell]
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
        #   @param conversation [OpenAI::Models::Responses::Response::Conversation, nil]
        #     The conversation that this response belonged to. Input items and output items
        #     from this response were automatically added to this conversation.
        #
        #   @param image [OpenAI::Models::Responses::Response::Image]
        #
        #   @param input_transformations [Array<OpenAI::Models::Responses::Response::InputTransformation>]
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
        #   @param moderation [OpenAI::Models::Responses::Response::Moderation, nil]
        #     Moderation results for the response input and output, if moderated completions
        #     were requested.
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
        #   @param prompt_cache_diagnostics [OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::Unavailable]
        #     Prompt cache diagnostics requested for this response.
        #
        #   @param prompt_cache_key [String, nil]
        #     Used by OpenAI to cache responses for similar requests to optimize your cache
        #     hit rates. Replaces the `user` field.
        #     [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
        #
        #   @param prompt_cache_options [OpenAI::Models::Responses::Response::PromptCacheOptions]
        #     The prompt-caching options that were applied to the response. Supported for
        #     `gpt-5.6` and later models.
        #
        #   @param prompt_cache_retention [Symbol, OpenAI::Models::Responses::Response::PromptCacheRetention, nil]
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
        #   @param service_tier [Symbol, OpenAI::Models::Responses::Response::ServiceTier, nil]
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
        #   @param status [Symbol, OpenAI::Models::Responses::ResponseStatus]
        #     The status of the response generation. One of `completed`, `failed`,
        #     `in_progress`, `cancelled`, `queued`, or `incomplete`.
        #
        #   @param text [OpenAI::Models::Responses::ResponseTextConfig]
        #     Configuration options for a text response from the model. Can be plain text or
        #     structured JSON data. Learn more:
        #
        #     - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #     - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @param tool_usage [OpenAI::Models::Responses::Response::ToolUsage]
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
        #   @param truncation [Symbol, OpenAI::Models::Responses::Response::Truncation, nil]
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
        #   @param usage [OpenAI::Models::Responses::ResponseUsage]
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

        # @see OpenAI::Models::Responses::Response#access_programs
        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          # @!attribute cyber
          #   The effective Cyber access program used for this response.
          #
          #   @return [Symbol, OpenAI::Models::Responses::Response::AccessPrograms::Cyber]
          required :cyber, enum: -> { OpenAI::Responses::Response::AccessPrograms::Cyber }

          # @!method initialize(cyber:)
          #   @param cyber [Symbol, OpenAI::Models::Responses::Response::AccessPrograms::Cyber]
          #     The effective Cyber access program used for this response.

          # The effective Cyber access program used for this response.
          #
          # @see OpenAI::Models::Responses::Response::AccessPrograms#cyber
          module Cyber
            extend OpenAI::Internal::Type::Enum

            STANDARD = :standard
            DAYBREAK_BLUE = :daybreak_blue
            DAYBREAK_RED = :daybreak_red

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see OpenAI::Models::Responses::Response#incomplete_details
        class IncompleteDetails < OpenAI::Internal::Type::BaseModel
          # @!attribute reason
          #   The reason why the response is incomplete. `steered` means the response stopped
          #   at a safe output boundary after a WebSocket `response.steer` event. The server
          #   can then create a successor response automatically with the queued input.
          #
          #   @return [Symbol, OpenAI::Models::Responses::Response::IncompleteDetails::Reason, nil]
          optional :reason, enum: -> { OpenAI::Responses::Response::IncompleteDetails::Reason }

          # @!method initialize(reason: nil)
          #   Details about why the response is incomplete.
          #
          #   @param reason [Symbol, OpenAI::Models::Responses::Response::IncompleteDetails::Reason]
          #     The reason why the response is incomplete. `steered` means the response stopped
          #     at a safe output boundary after a WebSocket `response.steer` event. The server
          #     can then create a successor response automatically with the queued input.

          # The reason why the response is incomplete. `steered` means the response stopped
          # at a safe output boundary after a WebSocket `response.steer` event. The server
          # can then create a successor response automatically with the queued input.
          #
          # @see OpenAI::Models::Responses::Response::IncompleteDetails#reason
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
        # @see OpenAI::Models::Responses::Response#instructions
        module Instructions
          extend OpenAI::Internal::Type::Union

          # A text input to the model, equivalent to a text input with the
          # `developer` role.
          variant String

          # A list of one or many input items to the model, containing
          # different content types.
          variant -> { OpenAI::Models::Responses::Response::Instructions::ResponseInputItemArray }

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>)]

          # @type [OpenAI::Internal::Type::Converter]
          ResponseInputItemArray = OpenAI::Internal::Type::ArrayOf[union: -> { OpenAI::Responses::ResponseInputItem }]
        end

        # How the model should select which tool (or tools) to use when generating a
        # response. See the `tools` parameter to see how to specify which tools the model
        # can call.
        #
        # @see OpenAI::Models::Responses::Response#tool_choice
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

          variant -> { OpenAI::Responses::Response::ToolChoice::SpecificProgrammaticToolCallingParam }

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
          #   @return [Array(Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::Response::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell)]
        end

        # @see OpenAI::Models::Responses::Response#conversation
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

        # @see OpenAI::Models::Responses::Response#image
        class Image < OpenAI::Internal::Type::BaseModel
          # @!attribute context_compression
          #   Effective image context optimization policy.
          #
          #   @return [Symbol, OpenAI::Models::Responses::Response::Image::ContextCompression]
          required :context_compression, enum: -> { OpenAI::Responses::Response::Image::ContextCompression }

          # @!method initialize(context_compression:)
          #   @param context_compression [Symbol, OpenAI::Models::Responses::Response::Image::ContextCompression]
          #     Effective image context optimization policy.

          # Effective image context optimization policy.
          #
          # @see OpenAI::Models::Responses::Response::Image#context_compression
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
          #   @return [Symbol, OpenAI::Models::Responses::Response::InputTransformation::Reason]
          required :reason, enum: -> { OpenAI::Responses::Response::InputTransformation::Reason }

          # @!attribute type
          #
          #   @return [Symbol, :reasoning]
          required :type, const: :reasoning

          # @!method initialize(id:, reason:, action: :removed, type: :reasoning)
          #   @param id [String]
          #     The original reasoning item ID.
          #
          #   @param reason [Symbol, OpenAI::Models::Responses::Response::InputTransformation::Reason]
          #
          #   @param action [Symbol, :removed]
          #
          #   @param type [Symbol, :reasoning]

          # @see OpenAI::Models::Responses::Response::InputTransformation#reason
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

        # @see OpenAI::Models::Responses::Response#moderation
        class Moderation < OpenAI::Internal::Type::BaseModel
          # @!attribute input
          #   Moderation for the response input.
          #
          #   @return [OpenAI::Models::Responses::Response::Moderation::Input::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Input::Error]
          required :input, union: -> { OpenAI::Responses::Response::Moderation::Input }

          # @!attribute output
          #   Moderation for the response output.
          #
          #   @return [OpenAI::Models::Responses::Response::Moderation::Output::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Output::Error]
          required :output, union: -> { OpenAI::Responses::Response::Moderation::Output }

          # @!method initialize(input:, output:)
          #   Moderation results for the response input and output, if moderated completions
          #   were requested.
          #
          #   @param input [OpenAI::Models::Responses::Response::Moderation::Input::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Input::Error]
          #     Moderation for the response input.
          #
          #   @param output [OpenAI::Models::Responses::Response::Moderation::Output::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Output::Error]
          #     Moderation for the response output.

          # Moderation for the response input.
          #
          # @see OpenAI::Models::Responses::Response::Moderation#input
          module Input
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # A moderation result produced for the response input or output.
            variant :moderation_result, -> { OpenAI::Responses::Response::Moderation::Input::ModerationResult }

            # An error produced while attempting moderation for the response input or output.
            variant :error, -> { OpenAI::Responses::Response::Moderation::Input::Error }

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
              #   @return [Hash{Symbol=>Array<Symbol, OpenAI::Models::Responses::Response::Moderation::Input::ModerationResult::CategoryAppliedInputType>}]
              required(
                :category_applied_input_types,
                -> do
                  OpenAI::Internal::Type::HashOf[
                    OpenAI::Internal::Type::ArrayOf[
                      enum: OpenAI::Responses::Response::Moderation::Input::ModerationResult::CategoryAppliedInputType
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
              #   @param category_applied_input_types [Hash{Symbol=>Array<Symbol, OpenAI::Models::Responses::Response::Moderation::Input::ModerationResult::CategoryAppliedInputType>}]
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
            #   @return [Array(OpenAI::Models::Responses::Response::Moderation::Input::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Input::Error)]
          end

          # Moderation for the response output.
          #
          # @see OpenAI::Models::Responses::Response::Moderation#output
          module Output
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # A moderation result produced for the response input or output.
            variant :moderation_result, -> { OpenAI::Responses::Response::Moderation::Output::ModerationResult }

            # An error produced while attempting moderation for the response input or output.
            variant :error, -> { OpenAI::Responses::Response::Moderation::Output::Error }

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
              #   @return [Hash{Symbol=>Array<Symbol, OpenAI::Models::Responses::Response::Moderation::Output::ModerationResult::CategoryAppliedInputType>}]
              required(
                :category_applied_input_types,
                -> do
                  OpenAI::Internal::Type::HashOf[
                    OpenAI::Internal::Type::ArrayOf[
                      enum: OpenAI::Responses::Response::Moderation::Output::ModerationResult::CategoryAppliedInputType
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
              #   @param category_applied_input_types [Hash{Symbol=>Array<Symbol, OpenAI::Models::Responses::Response::Moderation::Output::ModerationResult::CategoryAppliedInputType>}]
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
            #   @return [Array(OpenAI::Models::Responses::Response::Moderation::Output::ModerationResult, OpenAI::Models::Responses::Response::Moderation::Output::Error)]
          end
        end

        # Prompt cache diagnostics requested for this response.
        #
        # @see OpenAI::Models::Responses::Response#prompt_cache_diagnostics
        module PromptCacheDiagnostics
          extend OpenAI::Internal::Type::Union

          discriminator :type

          variant :cache_miss, -> { OpenAI::Responses::Response::PromptCacheDiagnostics::CacheMiss }

          variant :cache_hit, -> { OpenAI::Responses::Response::PromptCacheDiagnostics::CacheHit }

          variant(
            :comparison_response_not_found,
            -> { OpenAI::Responses::Response::PromptCacheDiagnostics::ComparisonResponseNotFound }
          )

          variant :unavailable, -> { OpenAI::Responses::Response::PromptCacheDiagnostics::Unavailable }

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
            #   @return [Symbol, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss::Reason]
            required :reason, enum: -> { OpenAI::Responses::Response::PromptCacheDiagnostics::CacheMiss::Reason }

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
            #   @param reason [Symbol, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss::Reason]
            #     The reason prompt cache reuse did not occur.
            #
            #   @param comparison_reusable_tokens [Integer]
            #     The raw token count of the reusable prefix in the compared response.
            #
            #   @param type [Symbol, :cache_miss]

            # The reason prompt cache reuse did not occur.
            #
            # @see OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss#reason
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
          #   @return [Array(OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheMiss, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::CacheHit, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::ComparisonResponseNotFound, OpenAI::Models::Responses::Response::PromptCacheDiagnostics::Unavailable)]
        end

        # @see OpenAI::Models::Responses::Response#prompt_cache_options
        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   Whether implicit prompt-cache breakpoints were enabled.
          #
          #   @return [Symbol, OpenAI::Models::Responses::Response::PromptCacheOptions::Mode]
          required :mode, enum: -> { OpenAI::Responses::Response::PromptCacheOptions::Mode }

          # @!attribute ttl
          #   The minimum lifetime applied to each cache breakpoint.
          #
          #   @return [Symbol, OpenAI::Models::Responses::Response::PromptCacheOptions::Ttl]
          required :ttl, enum: -> { OpenAI::Responses::Response::PromptCacheOptions::Ttl }

          # @!attribute comparison_response_id
          #   The response ID supplied as the prompt cache diagnostics comparison.
          #
          #   @return [String, nil]
          optional :comparison_response_id, String, nil?: true

          # @!method initialize(mode:, ttl:, comparison_response_id: nil)
          #   The prompt-caching options that were applied to the response. Supported for
          #   `gpt-5.6` and later models.
          #
          #   @param mode [Symbol, OpenAI::Models::Responses::Response::PromptCacheOptions::Mode]
          #     Whether implicit prompt-cache breakpoints were enabled.
          #
          #   @param ttl [Symbol, OpenAI::Models::Responses::Response::PromptCacheOptions::Ttl]
          #     The minimum lifetime applied to each cache breakpoint.
          #
          #   @param comparison_response_id [String, nil]
          #     The response ID supplied as the prompt cache diagnostics comparison.

          # Whether implicit prompt-cache breakpoints were enabled.
          #
          # @see OpenAI::Models::Responses::Response::PromptCacheOptions#mode
          module Mode
            extend OpenAI::Internal::Type::Enum

            IMPLICIT = :implicit
            EXPLICIT = :explicit

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The minimum lifetime applied to each cache breakpoint.
          #
          # @see OpenAI::Models::Responses::Response::PromptCacheOptions#ttl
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
        # @see OpenAI::Models::Responses::Response#prompt_cache_retention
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
        #
        # @see OpenAI::Models::Responses::Response#service_tier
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

        # @see OpenAI::Models::Responses::Response#tool_usage
        class ToolUsage < OpenAI::Internal::Type::BaseModel
          # @!attribute image_gen
          #   Aggregated usage statistics for image generation tool calls.
          #
          #   @return [OpenAI::Models::Responses::Response::ToolUsage::ImageGen]
          required :image_gen, -> { OpenAI::Responses::Response::ToolUsage::ImageGen }

          # @!attribute web_search
          #   Aggregated billable usage statistics for web search tool calls.
          #
          #   @return [OpenAI::Models::Responses::Response::ToolUsage::WebSearch]
          required :web_search, -> { OpenAI::Responses::Response::ToolUsage::WebSearch }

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
          #   @param image_gen [OpenAI::Models::Responses::Response::ToolUsage::ImageGen]
          #     Aggregated usage statistics for image generation tool calls.
          #
          #   @param web_search [OpenAI::Models::Responses::Response::ToolUsage::WebSearch]
          #     Aggregated billable usage statistics for web search tool calls.

          # @see OpenAI::Models::Responses::Response::ToolUsage#image_gen
          class ImageGen < OpenAI::Internal::Type::BaseModel
            # @!attribute input_tokens
            #   The number of tokens (images and text) in the input prompt.
            #
            #   @return [Integer]
            required :input_tokens, Integer

            # @!attribute input_tokens_details
            #   The input tokens detailed information for the image generation.
            #
            #   @return [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::InputTokensDetails]
            required(
              :input_tokens_details,
              -> { OpenAI::Responses::Response::ToolUsage::ImageGen::InputTokensDetails }
            )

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
            #   @return [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::CachedTokensDetails, nil]
            optional(
              :cached_tokens_details,
              -> { OpenAI::Responses::Response::ToolUsage::ImageGen::CachedTokensDetails }
            )

            # @!attribute output_tokens_details
            #   The output token details for the image generation.
            #
            #   @return [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::OutputTokensDetails, nil]
            optional(
              :output_tokens_details,
              -> { OpenAI::Responses::Response::ToolUsage::ImageGen::OutputTokensDetails }
            )

            # @!method initialize(input_tokens:, input_tokens_details:, output_tokens:, total_tokens:, cached_tokens: nil, cached_tokens_details: nil, output_tokens_details: nil)
            #   Aggregated usage statistics for image generation tool calls.
            #
            #   @param input_tokens [Integer]
            #     The number of tokens (images and text) in the input prompt.
            #
            #   @param input_tokens_details [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::InputTokensDetails]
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
            #   @param cached_tokens_details [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::CachedTokensDetails]
            #
            #   @param output_tokens_details [OpenAI::Models::Responses::Response::ToolUsage::ImageGen::OutputTokensDetails]
            #     The output token details for the image generation.

            # @see OpenAI::Models::Responses::Response::ToolUsage::ImageGen#input_tokens_details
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

            # @see OpenAI::Models::Responses::Response::ToolUsage::ImageGen#cached_tokens_details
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

            # @see OpenAI::Models::Responses::Response::ToolUsage::ImageGen#output_tokens_details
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

          # @see OpenAI::Models::Responses::Response::ToolUsage#web_search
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
        # @see OpenAI::Models::Responses::Response#truncation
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
