# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # Client events accepted by the Responses WebSocket server.
      module BetaResponsesClientEvent
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Client event for creating a response over a persistent WebSocket connection.
        # This payload uses the same top-level fields as `POST /v1/responses`, plus
        # WebSocket-only envelope metadata and content buffer references in user messages.
        # A referenced buffer must belong to this connection and lane. The server consumes
        # it once when accepting the request; no separate commit event is needed.
        # Do not automatically resend a request after an error or connection loss when
        # acceptance is uncertain.
        #
        # Notes:
        # - `stream` is implicit over WebSocket and should not be sent.
        # - `background` is not supported over WebSocket.
        # - `stream_id` is WebSocket-only and is not part of `POST /v1/responses`.
        variant :"response.create", -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate }

        # Queues user input to steer a response on this WebSocket connection. Input
        # can contain text, images, and files. Steering is supported only for
        # single-agent responses on models and execution modes that support steering.
        # Responses bound to a conversation or using automatic compaction do not
        # support steering.
        #
        # A `response.steer.accepted` event acknowledges that the server owns the
        # queued input, not that it has been applied. The successor's `response.created`
        # event is the commit point. Input that cannot be committed is returned in
        # `response.steer.failed`.
        #
        # Steering may cause the active response to finish at a safe output boundary
        # with `response.incomplete` and `incomplete_details.reason` set to `steered`,
        # followed automatically by a successor `response.created`. Normal completion
        # can also be followed by an automatic successor. Automatic successors inherit
        # the previous response's settings and continue from it with the queued input.
        #
        # If the response stops for client-owned tool output or approval, accepted
        # steering input remains queued and `response.steer.pending` is emitted after
        # `response.completed`. Fill the `required_input` stubs from that event with
        # saved tool results or approval decisions, and send one explicit
        # `response.create` per parent with the same `previous_response_id` and
        # WebSocket lane. Do not rerun tools or resend accepted steering input. The
        # queued input is prepended in submission order to that request's input, and
        # the explicit request retains its own settings.
        #
        # This event accepts only `type`, `previous_response_id`, and `input`. Do not
        # send `stream_id`; the target response determines the WebSocket lane.
        variant :"response.steer", -> { OpenAI::Beta::BetaResponseSteerEvent }

        # Injects input items into an active response over a WebSocket connection.
        # The items are validated and committed atomically. Currently, the server
        # accepts client-owned tool outputs that resume a waiting agent. Function and
        # custom tool outputs can include audio.
        variant :"response.inject", -> { OpenAI::Beta::BetaResponseInjectEvent }

        # Create a temporary audio buffer on this connection and lane. Declare the actual
        # source format and wait for `content_part_buffer.created` before appending.
        # The buffer expires five minutes after creation or the last successful append.
        # At most 16 buffers may be live on one connection. Live buffers and accepted
        # in-flight buffered responses share a 64 MiB audio budget. Closing the connection
        # discards its buffers. Each control event must fit within 512 KiB of JSON.
        variant :"content_part_buffer.create", -> { OpenAI::Beta::BetaResponseContentPartBufferCreateEvent }

        # Append successive chunks of one recording in order. Encode each chunk
        # independently as standard base64, without a data URL prefix, and wait for
        # `content_part_buffer.appended` before appending again or creating a response.
        # Each append is limited to 256 KiB of decoded audio and 512 KiB of control-event
        # JSON. The complete clip must be at most 20 minutes and fit within the 50 MiB
        # data URL limit after base64 encoding, including its prefix. Do not replay an
        # append after an error or connection loss when acceptance is uncertain.
        variant :"content_part_buffer.append", -> { OpenAI::Beta::BetaResponseContentPartBufferAppendEvent }

        # Discard a live, unused audio buffer on this connection and lane.
        variant :"content_part_buffer.delete", -> { OpenAI::Beta::BetaResponseContentPartBufferDeleteEvent }

        class ResponseCreate < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the client event. Always `response.create`.
          #
          #   @return [Symbol, :"response.create"]
          required :type, const: :"response.create"

          # @!attribute access_programs
          #   Domain-specific access programs to use for this request.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms, nil]
          optional :access_programs, -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms }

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
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions, nil]
          optional(
            :background_options,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions }
          )

          # @!attribute context_management
          #   Context management configuration for this request.
          #
          #   @return [Array<OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement>, nil]
          optional(
            :context_management,
            -> {
              OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement]
            },
            nil?: true
          )

          # @!attribute conversation
          #   The conversation that this response belongs to. Items from this conversation are
          #   prepended to `input_items` for this response request. Input items and output
          #   items from this response are automatically added to this conversation after this
          #   response completes.
          #
          #   @return [String, OpenAI::Models::Beta::BetaResponseConversationParam, nil]
          optional(
            :conversation,
            union: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Conversation },
            nil?: true
          )

          # @!attribute generate
          #   Whether to generate output for this response. Defaults to true when omitted. Set
          #   to false to prepare request state without model output; the response ID can be
          #   used as previous_response_id on a later turn.
          #
          #   @return [Boolean, nil]
          optional :generate, OpenAI::Internal::Type::Boolean

          # @!attribute image
          #   Request level image options.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Image, nil]
          optional :image, -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image }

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
          #   @return [Array<Symbol, OpenAI::Models::Beta::BetaResponseIncludable>, nil]
          optional(
            :include,
            -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::BetaResponseIncludable] },
            nil?: true
          )

          # @!attribute input
          #   Input for a response over WebSocket. User messages may reference temporary
          #   content buffers on this connection and lane.
          #
          #   @return [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>, nil]
          optional :input, union: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input }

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
          #   @return [Symbol, String, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model, nil]
          optional :model, union: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model }

          # @!attribute moderation
          #   Configuration for running moderation on the input and output of this response.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation, nil]
          optional(
            :moderation,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation },
            nil?: true
          )

          # @!attribute multi_agent
          #   Configuration for server-hosted multi-agent execution.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent, nil]
          optional(
            :multi_agent,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent },
            nil?: true
          )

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
          #   @return [OpenAI::Models::Beta::BetaResponsePrompt, nil]
          optional :prompt, -> { OpenAI::Beta::BetaResponsePrompt }, nil?: true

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
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions, nil]
          optional(
            :prompt_cache_options,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions }
          )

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
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention, nil]
          optional(
            :prompt_cache_retention,
            enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention },
            nil?: true
          )

          # @!attribute reasoning
          #   Configuration options for
          #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning, nil]
          optional(
            :reasoning,
            -> {
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning
            },
            nil?: true
          )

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
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier, nil]
          optional(
            :service_tier,
            enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier },
            nil?: true
          )

          # @!attribute storage_routing
          #   Routing for customer-hosted PSP storage.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting, nil]
          optional(
            :storage_routing,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting },
            nil?: true
          )

          # @!attribute store
          #   Whether to store the generated model response for later retrieval via API.
          #   Defaults to true when omitted. If set to true, response data will be stored for
          #   at least 30 days, subject to the
          #   [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
          #
          #   @return [Boolean, nil]
          optional :store, OpenAI::Internal::Type::Boolean, nil?: true

          # @!attribute stream
          #   If set to true, the model response data will be streamed to the client as it is
          #   generated using
          #   [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events#Event_stream_format).
          #   See the
          #   [Streaming section below](https://developers.openai.com/api/reference/resources/responses/streaming-events)
          #   for more information.
          #
          #   @return [Boolean, nil]
          optional :stream, OpenAI::Internal::Type::Boolean, nil?: true

          # @!attribute stream_id
          #   The WebSocket lane for this response. Requests with the same `stream_id` are
          #   processed FIFO, and events for the response echo the same `stream_id`.
          #
          #   `stream_id` controls routing; `previous_response_id` controls conversation
          #   lineage, so a new lane can fork from a response created on another lane.
          #
          #   @return [String, nil]
          optional :stream_id, String

          # @!attribute stream_options
          #   Options for streaming responses. Only set this when you set `stream: true`.
          #
          #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions, nil]
          optional(
            :stream_options,
            -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions },
            nil?: true
          )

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
          #   @return [OpenAI::Models::Beta::BetaResponseTextConfig, nil]
          optional :text, -> { OpenAI::Beta::BetaResponseTextConfig }

          # @!attribute tool_choice
          #   How the model should select which tool (or tools) to use when generating a
          #   response. See the `tools` parameter to see how to specify which tools the model
          #   can call.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell, nil]
          optional :tool_choice, union: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice }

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
          #   @return [Array<OpenAI::Models::Beta::BetaFunctionTool, OpenAI::Models::Beta::BetaFileSearchTool, OpenAI::Models::Beta::BetaComputerTool, OpenAI::Models::Beta::BetaComputerUsePreviewTool, OpenAI::Models::Beta::BetaTool::Mcp, OpenAI::Models::Beta::BetaTool::CodeInterpreter, OpenAI::Models::Beta::BetaClockTool, OpenAI::Models::Beta::BetaTool::ProgrammaticToolCalling, OpenAI::Models::Beta::BetaTool::ImageGeneration, OpenAI::Models::Beta::BetaTool::LocalShell, OpenAI::Models::Beta::BetaFunctionShellTool, OpenAI::Models::Beta::BetaCustomTool, OpenAI::Models::Beta::BetaNamespaceTool, OpenAI::Models::Beta::BetaToolSearchTool, OpenAI::Models::Beta::BetaApplyPatchTool, OpenAI::Models::Beta::BetaResponseVideoReadTool, OpenAI::Models::Beta::BetaWebSearchTool, OpenAI::Models::Beta::BetaWebSearchPreviewTool>, nil]
          optional :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaTool] }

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
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation, nil]
          optional(
            :truncation,
            enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation },
            nil?: true
          )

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

          # @!method initialize(access_programs: nil, background: nil, background_options: nil, context_management: nil, conversation: nil, generate: nil, image: nil, include: nil, input: nil, instructions: nil, max_output_tokens: nil, max_tool_calls: nil, metadata: nil, model: nil, moderation: nil, multi_agent: nil, parallel_tool_calls: nil, previous_response_id: nil, prompt: nil, prompt_cache_key: nil, prompt_cache_options: nil, prompt_cache_retention: nil, reasoning: nil, safety_identifier: nil, service_tier: nil, storage_routing: nil, store: nil, stream: nil, stream_id: nil, stream_options: nil, temperature: nil, text: nil, tool_choice: nil, tools: nil, top_logprobs: nil, top_p: nil, truncation: nil, user: nil, type: :"response.create")
          #   Client event for creating a response over a persistent WebSocket connection.
          #   This payload uses the same top-level fields as `POST /v1/responses`, plus
          #   WebSocket-only envelope metadata and content buffer references in user messages.
          #   A referenced buffer must belong to this connection and lane. The server consumes
          #   it once when accepting the request; no separate commit event is needed. Do not
          #   automatically resend a request after an error or connection loss when acceptance
          #   is uncertain.
          #
          #   Notes:
          #
          #   - `stream` is implicit over WebSocket and should not be sent.
          #   - `background` is not supported over WebSocket.
          #   - `stream_id` is WebSocket-only and is not part of `POST /v1/responses`.
          #
          #   @param access_programs [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms]
          #     Domain-specific access programs to use for this request.
          #
          #   @param background [Boolean, nil]
          #     Whether to run the model response in the background.
          #     [Learn more](https://developers.openai.com/api/docs/guides/background).
          #
          #   @param background_options [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions]
          #     Options for background execution on HTTP requests. The `2h` and `8h` completion
          #     windows require `background: true`, Standard processing, and `stream: false` or
          #     omitted.
          #
          #   @param context_management [Array<OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement>, nil]
          #     Context management configuration for this request.
          #
          #   @param conversation [String, OpenAI::Models::Beta::BetaResponseConversationParam, nil]
          #     The conversation that this response belongs to. Items from this conversation are
          #     prepended to `input_items` for this response request. Input items and output
          #     items from this response are automatically added to this conversation after this
          #     response completes.
          #
          #   @param generate [Boolean]
          #     Whether to generate output for this response. Defaults to true when omitted. Set
          #     to false to prepare request state without model output; the response ID can be
          #     used as previous_response_id on a later turn.
          #
          #   @param image [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Image]
          #     Request level image options.
          #
          #   @param include [Array<Symbol, OpenAI::Models::Beta::BetaResponseIncludable>, nil]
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
          #   @param input [String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>]
          #     Input for a response over WebSocket. User messages may reference temporary
          #     content buffers on this connection and lane.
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
          #   @param model [Symbol, String, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model]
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
          #   @param moderation [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation, nil]
          #     Configuration for running moderation on the input and output of this response.
          #
          #   @param multi_agent [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent, nil]
          #     Configuration for server-hosted multi-agent execution.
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
          #   @param prompt [OpenAI::Models::Beta::BetaResponsePrompt, nil]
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
          #   @param prompt_cache_options [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions]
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
          #   @param prompt_cache_retention [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention, nil]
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
          #   @param reasoning [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning, nil]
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
          #   @param service_tier [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier, nil]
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
          #   @param storage_routing [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting, nil]
          #     Routing for customer-hosted PSP storage.
          #
          #   @param store [Boolean, nil]
          #     Whether to store the generated model response for later retrieval via API.
          #     Defaults to true when omitted. If set to true, response data will be stored for
          #     at least 30 days, subject to the
          #     [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
          #
          #   @param stream [Boolean, nil]
          #     If set to true, the model response data will be streamed to the client as it is
          #     generated using
          #     [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events#Event_stream_format).
          #     See the
          #     [Streaming section below](https://developers.openai.com/api/reference/resources/responses/streaming-events)
          #     for more information.
          #
          #   @param stream_id [String]
          #     The WebSocket lane for this response. Requests with the same `stream_id` are
          #     processed FIFO, and events for the response echo the same `stream_id`.
          #
          #     `stream_id` controls routing; `previous_response_id` controls conversation
          #     lineage, so a new lane can fork from a response created on another lane.
          #
          #   @param stream_options [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions, nil]
          #     Options for streaming responses. Only set this when you set `stream: true`.
          #
          #   @param temperature [Float, nil]
          #     What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
          #     make the output more random, while lower values like 0.2 will make it more
          #     focused and deterministic. We generally recommend altering this or `top_p` but
          #     not both. When creating a response or chat completion, omit `temperature` if
          #     your model and reasoning effort require the default of `1`.
          #
          #   @param text [OpenAI::Models::Beta::BetaResponseTextConfig]
          #     Configuration options for a text response from the model. Can be plain text or
          #     structured JSON data. Learn more:
          #
          #     - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
          #     - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
          #
          #   @param tool_choice [Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell]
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
          #   @param truncation [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation, nil]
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
          #   @param type [Symbol, :"response.create"]
          #     The type of the client event. Always `response.create`.

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#access_programs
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
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber, nil]
            optional(
              :cyber,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber }
            )

            # @!method initialize(cyber: nil)
            #   Domain-specific access programs to use for this request.
            #
            #   @param cyber [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber]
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms#cyber
            module Cyber
              extend OpenAI::Internal::Type::Enum

              STANDARD = :standard
              DAYBREAK_BLUE = :daybreak_blue
              DAYBREAK_RED = :daybreak_red

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#background_options
          class BackgroundOptions < OpenAI::Internal::Type::BaseModel
            # @!attribute completion_window
            #   The completion window for background execution. Defaults to `soonest`; `2h` and
            #   `8h` select discounted background execution.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow, nil]
            optional(
              :completion_window,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow }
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
            #   @param completion_window [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow]
            #     The completion window for background execution. Defaults to `soonest`; `2h` and
            #     `8h` select discounted background execution.
            #
            #   @param continuation_id [String]
            #     A customer-provided opaque identifier used to prioritize related background
            #     requests. It does not add prior history to the input.

            # The completion window for background execution. Defaults to `soonest`; `2h` and
            # `8h` select discounted background execution.
            #
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions#completion_window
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
          #
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#conversation
          module Conversation
            extend OpenAI::Internal::Type::Union

            # The unique ID of the conversation.
            variant String

            # The conversation that this response belongs to.
            variant -> { OpenAI::Beta::BetaResponseConversationParam }

            # @!method self.variants
            #   @return [Array(String, OpenAI::Models::Beta::BetaResponseConversationParam)]
          end

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#image
          class Image < OpenAI::Internal::Type::BaseModel
            # @!attribute context_compression
            #   Controls image context compression. The default, `auto`, depends on the model,
            #   transport, and input. WebSocket and HTTP requests can represent the same tool
            #   images differently, reducing prompt cache reuse. When replaying history with the
            #   same model, pass the `enabled` or `disabled` value from the earlier response's
            #   `image.context_compression` field, if present. Models that don't support
            #   compression reject `enabled`.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression, nil]
            optional(
              :context_compression,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression }
            )

            # @!method initialize(context_compression: nil)
            #   Request level image options.
            #
            #   @param context_compression [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression]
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Image#context_compression
            module ContextCompression
              extend OpenAI::Internal::Type::Enum

              AUTO = :auto
              ENABLED = :enabled
              DISABLED = :disabled

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Input for a response over WebSocket. User messages may reference temporary
          # content buffers on this connection and lane.
          #
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#input
          module Input
            extend OpenAI::Internal::Type::Union

            variant String

            variant -> { OpenAI::Beta::BetaResponseInput }

            variant(
              -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Input::BetaResponseWebsocketInputItemArray
              }
            )

            # @!method self.variants
            #   @return [Array(String, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput>, Array<OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput>)]

            # @type [OpenAI::Internal::Type::Converter]
            BetaResponseWebsocketInputItemArray = OpenAI::Internal::Type::ArrayOf[
              union: -> { OpenAI::Beta::BetaResponseWebsocketInputItem }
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
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#model
          module Model
            extend OpenAI::Internal::Type::Union

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_ASTRA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_ASTRA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_3_ASTRA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_1_SOL }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_SOL }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_1_TERRA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_SOL }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_LUNA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_6_SOL }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_6_TERRA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_6_LUNA }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_5 }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_5_2026_04_23 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_4 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_4_MINI }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_4_NANO }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_4_MINI_2026_03_17
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_4_NANO_2026_03_17
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_3_CHAT_LATEST }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2 }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2_2025_12_11 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2_CHAT_LATEST }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2_PRO }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2_PRO_2025_12_11
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1 }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1_2025_11_13 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1_CODEX }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1_MINI }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1_CHAT_LATEST }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_MINI }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_NANO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_2025_08_07 }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_MINI_2025_08_07
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_NANO_2025_08_07
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_CHAT_LATEST }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1_MINI }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1_NANO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1_2025_04_14 }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1_MINI_2025_04_14
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1_NANO_2025_04_14
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O4_MINI }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O4_MINI_2025_04_16 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_2025_04_16 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_MINI }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_MINI_2025_01_31 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_2024_12_17 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_PREVIEW }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_PREVIEW_2024_09_12
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_MINI }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_MINI_2024_09_12 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_2024_11_20 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_2024_08_06 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_2024_05_13 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_AUDIO_MINI }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_AUDIO_MINI_2025_12_15
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_AUDIO_PREVIEW }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_AUDIO_PREVIEW_2024_10_01
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_AUDIO_PREVIEW_2024_12_17
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_AUDIO_PREVIEW_2025_06_03
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI_AUDIO_PREVIEW
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_SEARCH_PREVIEW
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI_SEARCH_PREVIEW
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_SEARCH_PREVIEW_2025_03_11
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::CHATGPT_4O_LATEST }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::CODEX_MINI_LATEST }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4O_MINI_2024_07_18
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_TURBO }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_TURBO_2024_04_09
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_0125_PREVIEW }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_TURBO_PREVIEW }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_1106_PREVIEW }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_0314 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_0613 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_32K }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_32K_0314 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_4_32K_0613 }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_3_5_TURBO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_3_5_TURBO_16K }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_3_5_TURBO_0301 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_3_5_TURBO_1106 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_3_5_TURBO_0125 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_PRO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O1_PRO_2025_03_19 }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_PRO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_PRO_2025_06_10 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_DEEP_RESEARCH }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O3_DEEP_RESEARCH_2025_06_26
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O4_MINI_DEEP_RESEARCH
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::O4_MINI_DEEP_RESEARCH_2025_06_26
              }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::COMPUTER_USE_PREVIEW }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::COMPUTER_USE_PREVIEW_2025_03_11
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_5_PRO }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_5_PRO_2026_04_23
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_CODEX }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_PRO }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_PRO_2025_10_06 }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_1_CODEX_MAX }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_DAYBREAK_BLUE_LATEST
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_DAYBREAK_RED_LATEST
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_5_6_CYBER }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_CYBER }

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_CYBER }

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_ROSALIND_RESEARCH
              }
            )

            variant const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_ROSALIND }

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_ASTRA_LAW }
            )

            variant(
              const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_3_ASTRA_LAW }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_ASTRA_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_1_SOL_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_ASTRA_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_2_SOL_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_3_ASTRA_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_1_TERRA_HEALTHCARE
              }
            )

            variant(
              const: -> {
                OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Model::GPT_6_LUNA_HEALTHCARE
              }
            )

            variant String

            # @!method self.variants
            #   @return [Array(Symbol, String)]

            define_sorbet_constant!(:Variants) do
              T.type_alias {
                T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol, String)
              }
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

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#moderation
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
            #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy, nil]
            optional(
              :policy,
              -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy },
              nil?: true
            )

            # @!method initialize(model:, policy: nil)
            #   Configuration for running moderation on the input and output of this response.
            #
            #   @param model [String]
            #     The moderation model to use for moderated completions, e.g.
            #     'omni-moderation-latest'.
            #
            #   @param policy [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy, nil]
            #     The policy to apply to moderated response input and output.

            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation#policy
            class Policy < OpenAI::Internal::Type::BaseModel
              # @!attribute input
              #   The moderation policy for the response input.
              #
              #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input, nil]
              optional(
                :input,
                -> {
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input
                },
                nil?: true
              )

              # @!attribute output
              #   The moderation policy for the response output.
              #
              #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output, nil]
              optional(
                :output,
                -> {
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output
                },
                nil?: true
              )

              # @!method initialize(input: nil, output: nil)
              #   The policy to apply to moderated response input and output.
              #
              #   @param input [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input, nil]
              #     The moderation policy for the response input.
              #
              #   @param output [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output, nil]
              #     The moderation policy for the response output.

              # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy#input
              class Input < OpenAI::Internal::Type::BaseModel
                # @!attribute mode
                #
                #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode]
                required(
                  :mode,
                  enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode }
                )

                # @!method initialize(mode:)
                #   The moderation policy for the response input.
                #
                #   @param mode [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode]

                # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input#mode
                module Mode
                  extend OpenAI::Internal::Type::Enum

                  SCORE = :score
                  BLOCK = :block

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy#output
              class Output < OpenAI::Internal::Type::BaseModel
                # @!attribute mode
                #
                #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode]
                required(
                  :mode,
                  enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode }
                )

                # @!method initialize(mode:)
                #   The moderation policy for the response output.
                #
                #   @param mode [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode]

                # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output#mode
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

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#multi_agent
          class MultiAgent < OpenAI::Internal::Type::BaseModel
            # @!attribute enabled
            #   Whether to enable server-hosted multi-agent execution for this response.
            #
            #   @return [Boolean]
            required :enabled, OpenAI::Internal::Type::Boolean

            # @!attribute max_concurrent_subagents
            #   `max_concurrent_subagents` sets the maximum number of subagents that can be
            #   active simultaneously across the entire agent tree. It includes all
            #   descendants—children, grandchildren, and deeper subagents—but excludes the root
            #   agent. The API does not impose a fixed upper bound on this setting. The default
            #   is `3`, which is recommended for most workloads. Multi-agent runs also have no
            #   fixed limit on tree depth or the total number of subagents created during a run.
            #
            #   @return [Integer, nil]
            optional :max_concurrent_subagents, Integer

            # @!method initialize(enabled:, max_concurrent_subagents: nil)
            #   Configuration for server-hosted multi-agent execution.
            #
            #   @param enabled [Boolean]
            #     Whether to enable server-hosted multi-agent execution for this response.
            #
            #   @param max_concurrent_subagents [Integer]
            #     `max_concurrent_subagents` sets the maximum number of subagents that can be
            #     active simultaneously across the entire agent tree. It includes all
            #     descendants—children, grandchildren, and deeper subagents—but excludes the root
            #     agent. The API does not impose a fixed upper bound on this setting. The default
            #     is `3`, which is recommended for most workloads. Multi-agent runs also have no
            #     fixed limit on tree depth or the total number of subagents created during a run.
          end

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#prompt_cache_options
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
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode, nil]
            optional(
              :mode,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode }
            )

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
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl, nil]
            optional(
              :ttl,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl }
            )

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
            #   @param mode [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode]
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
            #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl]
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions#mode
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions#ttl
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
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#prompt_cache_retention
          module PromptCacheRetention
            extend OpenAI::Internal::Type::Enum

            IN_MEMORY = :in_memory
            PROMPT_CACHE_RETENTION_24H = :"24h"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#reasoning
          class Reasoning < OpenAI::Internal::Type::BaseModel
            # @!attribute context
            #   Controls which reasoning items are rendered back to the model on later turns. If
            #   omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
            #   model family defaults to `all_turns`; earlier models default to `current_turn`.
            #
            #   When returned on a response, this is the effective reasoning context mode used
            #   for the response.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context, nil]
            optional(
              :context,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context },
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
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort, nil]
            optional(
              :effort,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort },
              nil?: true
            )

            # @!attribute experimental
            #   Experimental reasoning capabilities.
            #
            #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental, nil]
            optional(
              :experimental,
              -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental }
            )

            # @!attribute generate_summary
            #   @deprecated
            #
            #   **Deprecated:** use `summary` instead.
            #
            #   A summary of the reasoning performed by the model. This can be useful for
            #   debugging and understanding the model's reasoning process. One of `auto`,
            #   `concise`, or `detailed`.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary, nil]
            optional(
              :generate_summary,
              enum: -> {
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary
              },
              nil?: true
            )

            # @!attribute mode
            #   Controls the reasoning execution mode for the request. Some models support only
            #   `standard`. With those models, omit `reasoning.mode` to use the default. See
            #   [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
            #
            #   When returned on a response, this is the effective execution mode.
            #
            #   @return [String, Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode, nil]
            optional :mode, union: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode }

            # @!attribute summary
            #   A summary of the reasoning performed by the model. This can be useful for
            #   debugging and understanding the model's reasoning process. One of `auto`,
            #   `concise`, or `detailed`.
            #
            #   Summary formats vary by model. Use `auto` to select the most detailed supported
            #   summary.
            #
            #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary, nil]
            optional(
              :summary,
              enum: -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary },
              nil?: true
            )

            # @!method initialize(context: nil, effort: nil, experimental: nil, generate_summary: nil, mode: nil, summary: nil)
            #   Configuration options for
            #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
            #
            #   @param context [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context, nil]
            #     Controls which reasoning items are rendered back to the model on later turns. If
            #     omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
            #     model family defaults to `all_turns`; earlier models default to `current_turn`.
            #
            #     When returned on a response, this is the effective reasoning context mode used
            #     for the response.
            #
            #   @param effort [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort, nil]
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
            #   @param experimental [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental]
            #     Experimental reasoning capabilities.
            #
            #   @param generate_summary [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary, nil]
            #     **Deprecated:** use `summary` instead.
            #
            #     A summary of the reasoning performed by the model. This can be useful for
            #     debugging and understanding the model's reasoning process. One of `auto`,
            #     `concise`, or `detailed`.
            #
            #   @param mode [String, Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode]
            #     Controls the reasoning execution mode for the request. Some models support only
            #     `standard`. With those models, omit `reasoning.mode` to use the default. See
            #     [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
            #
            #     When returned on a response, this is the effective execution mode.
            #
            #   @param summary [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary, nil]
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#context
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#effort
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

            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#experimental
            class Experimental < OpenAI::Internal::Type::BaseModel
              # @!attribute persistent
              #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              #   instructions keep the existing deadline. A new user turn after a final answer
              #   starts another 24 hours.
              #
              #   @return [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent, nil]
              optional(
                :persistent,
                -> { OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent }
              )

              # @!method initialize(persistent: nil)
              #   Experimental reasoning capabilities.
              #
              #   @param persistent [OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent]
              #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              #     instructions keep the existing deadline. A new user turn after a final answer
              #     starts another 24 hours.

              # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental#persistent
              class Persistent < OpenAI::Internal::Type::BaseModel
                # @!attribute deadline
                #   Allow up to 24 hours for the turn, including time spent waiting for tools. The
                #   `reasoning_deadline` item records the exact UTC cutoff.
                #
                #   @return [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline]
                required(
                  :deadline,
                  enum: -> {
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline
                  }
                )

                # @!method initialize(deadline:)
                #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
                #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
                #   instructions keep the existing deadline. A new user turn after a final answer
                #   starts another 24 hours.
                #
                #   @param deadline [Symbol, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline]
                #     Allow up to 24 hours for the turn, including time spent waiting for tools. The
                #     `reasoning_deadline` item records the exact UTC cutoff.

                # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                # `reasoning_deadline` item records the exact UTC cutoff.
                #
                # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent#deadline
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#generate_summary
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#mode
            module Mode
              extend OpenAI::Internal::Type::Union

              variant String

              variant(
                const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::STANDARD }
              )

              variant(
                const: -> { OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::PRO }
              )

              # @!method self.variants
              #   @return [Array(String, Symbol)]

              define_sorbet_constant!(:Variants) do
                T.type_alias {
                  T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::TaggedSymbol)
                }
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
            # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning#summary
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
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#service_tier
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

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#storage_routing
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

          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#stream_options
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
          #
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#tool_choice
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

            variant(
              -> {
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam
              }
            )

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
            #   @return [Array(Symbol, OpenAI::Models::Beta::BetaToolChoiceOptions, OpenAI::Models::Beta::BetaToolChoiceAllowed, OpenAI::Models::Beta::BetaToolChoiceTypes, OpenAI::Models::Beta::BetaToolChoiceFunction, OpenAI::Models::Beta::BetaToolChoiceMcp, OpenAI::Models::Beta::BetaToolChoiceCustom, OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam, OpenAI::Models::Beta::BetaToolChoiceApplyPatch, OpenAI::Models::Beta::BetaToolChoiceShell)]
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
          #
          # @see OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate#truncation
          module Truncation
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponsesClientEvent::ResponseCreate, OpenAI::Models::Beta::BetaResponseSteerEvent, OpenAI::Models::Beta::BetaResponseInjectEvent, OpenAI::Models::Beta::BetaResponseContentPartBufferCreateEvent, OpenAI::Models::Beta::BetaResponseContentPartBufferAppendEvent, OpenAI::Models::Beta::BetaResponseContentPartBufferDeleteEvent)]
      end
    end

    BetaResponsesClientEvent = Beta::BetaResponsesClientEvent
  end
end
