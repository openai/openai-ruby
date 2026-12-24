# typed: strong

module OpenAI
  module Models

    BetaResponsesClientEvent = Beta::BetaResponsesClientEvent

    module Beta

      # Client events accepted by the Responses WebSocket server.
      module BetaResponsesClientEvent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate,
            OpenAI::Beta::BetaResponseSteerEvent,
            OpenAI::Beta::BetaResponseInjectEvent,
            OpenAI::Beta::BetaResponseContentPartBufferCreateEvent,
            OpenAI::Beta::BetaResponseContentPartBufferAppendEvent,
            OpenAI::Beta::BetaResponseContentPartBufferDeleteEvent
          )
        end

        class ResponseCreate < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the client event. Always `response.create`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Domain-specific access programs to use for this request.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms)) }
          attr_reader :access_programs

          sig {
            params(access_programs: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::OrHash).void
          }
          attr_writer :access_programs

          # Whether to run the model response in the background.
          # [Learn more](https://developers.openai.com/api/docs/guides/background).
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :background

          # Options for background execution on HTTP requests. The `2h` and `8h` completion
          # windows require `background: true`, Standard processing, and `stream: false` or
          # omitted.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions)) }
          attr_reader :background_options

          sig {
            params(
              background_options: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::OrHash
            )
              .void
          }
          attr_writer :background_options

          # Context management configuration for this request.
          sig {
            returns(T.nilable(T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement]))
          }
          attr_accessor :context_management

          # The conversation that this response belongs to. Items from this conversation are
          # prepended to `input_items` for this response request. Input items and output
          # items from this response are automatically added to this conversation after this
          # response completes.
          sig { returns(T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam))) }
          attr_accessor :conversation

          # Whether to generate output for this response. Defaults to true when omitted. Set
          # to false to prepare request state without model output; the response ID can be
          # used as previous_response_id on a later turn.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :generate

          sig { params(generate: T::Boolean).void }
          attr_writer :generate

          # Request level image options.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image)) }
          attr_reader :image

          sig { params(image: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::OrHash).void }
          attr_writer :image

          # Specify additional output data to include in the model response. Currently
          # supported values are:
          #
          # - `web_search_call.action.sources`: Include the sources of the web search tool
          #   call.
          # - `code_interpreter_call.outputs`: Includes the outputs of python code execution
          #   in code interpreter tool call items.
          # - `computer_call_output.output.image_url`: Include image urls from the computer
          #   call output.
          # - `file_search_call.results`: Include the search results of the file search tool
          #   call.
          # - `message.input_image.image_url`: Include image urls from the input message.
          # - `message.output_text.logprobs`: Include logprobs with assistant messages.
          # - `reasoning.encrypted_content`: Includes an encrypted version of reasoning
          #   tokens in reasoning item outputs. This enables reasoning items to be used in
          #   multi-turn conversations when using the Responses API statelessly (like when
          #   the `store` parameter is set to `false`, or when an organization is enrolled
          #   in the zero data retention program).
          sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseIncludable::OrSymbol])) }
          attr_accessor :include

          # Input for a response over WebSocket. User messages may reference temporary
          # content buffers on this connection and lane.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input::Variants)) }
          attr_reader :input

          sig { params(input: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input::Variants).void }
          attr_writer :input

          # A system (or developer) message inserted into the model's context.
          #
          # When using along with `previous_response_id`, the instructions from a previous
          # response will not be carried over to the next response. This makes it simple to
          # swap out system (or developer) messages in new responses.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # An upper bound for the number of tokens that can be generated for a response,
          # including visible output tokens and
          # [reasoning tokens](https://developers.openai.com/api/docs/guides/reasoning).
          sig { returns(T.nilable(Integer)) }
          attr_accessor :max_output_tokens

          # The maximum number of total calls to built-in tools that can be processed in a
          # response. This maximum number applies across all built-in tool calls, not per
          # individual tool. Any further attempts to call a tool by the model will be
          # ignored.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :max_tool_calls

          # Set of 16 key-value pairs that can be attached to an object. This can be useful
          # for storing additional information about the object in a structured format.
          #
          # Keys are strings with a maximum length of 64 characters. Values are strings with
          # a maximum length of 512 characters.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_accessor :metadata

          # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
          # wide range of models with different capabilities, performance characteristics,
          # and price points. Refer to the
          # [model guide](https://developers.openai.com/api/docs/models) to browse and
          # compare available models.
          #
          # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
          # explicit model ID approved for your project. Set `access_programs.cyber` to
          # match your approved access.
          sig {
            returns(T.nilable(T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::OrSymbol, String)))
          }
          attr_reader :model

          sig {
            params(model: T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::OrSymbol, String)).void
          }
          attr_writer :model

          # Configuration for running moderation on the input and output of this response.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation)) }
          attr_reader :moderation

          sig {
            params(moderation: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::OrHash))
              .void
          }
          attr_writer :moderation

          # Configuration for server-hosted multi-agent execution.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent)) }
          attr_reader :multi_agent

          sig {
            params(multi_agent: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent::OrHash))
              .void
          }
          attr_writer :multi_agent

          # Whether to allow the model to run tool calls in parallel.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :parallel_tool_calls

          # The unique ID of the previous response to the model. Use this to create
          # multi-turn conversations. Learn more about
          # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
          # Cannot be used in conjunction with `conversation`.
          sig { returns(T.nilable(String)) }
          attr_accessor :previous_response_id

          # You can no longer use a saved prompt to create a response. If the API returns
          # HTTP 400 with `error.code` set to `saved_prompts_deprecated` and `error.param`
          # set to `prompt`,
          # [move the prompt into your application](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object).
          # Remove `prompt`, fill in the template variables, and send `model` and `input`
          # explicitly. Preserve the message roles, instructions, tools, and other settings.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsePrompt)) }
          attr_reader :prompt

          sig { params(prompt: T.nilable(OpenAI::Beta::BetaResponsePrompt::OrHash)).void }
          attr_writer :prompt

          # Used by OpenAI to cache responses for similar requests to optimize your cache
          # hit rates. Replaces the `user` field.
          # [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
          sig { returns(T.nilable(String)) }
          attr_accessor :prompt_cache_key

          # Options for prompt caching. Supported for `gpt-5.6` and later models. By
          # default, OpenAI automatically chooses one implicit cache breakpoint. You can add
          # explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
          # request can write up to four breakpoints. For cache matching, OpenAI considers
          # up to the latest 80 breakpoints in the conversation, without a content-block
          # lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
          # `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
          # [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
          # for current details.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions)) }
          attr_reader :prompt_cache_options

          sig {
            params(
              prompt_cache_options: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::OrHash
            )
              .void
          }
          attr_writer :prompt_cache_options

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
          sig {
            returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::OrSymbol))
          }
          attr_accessor :prompt_cache_retention

          # Configuration options for
          # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning)) }
          attr_reader :reasoning

          sig {
            params(reasoning: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::OrHash)).void
          }
          attr_writer :reasoning

          # A stable identifier used to help detect users of your application that may be
          # violating OpenAI's usage policies. The IDs should be a string that uniquely
          # identifies each user, with a maximum length of 128 characters. We recommend
          # hashing their username or email address, in order to avoid sending us any
          # identifying information.
          # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
          sig { returns(T.nilable(String)) }
          attr_accessor :safety_identifier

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
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::OrSymbol)) }
          attr_accessor :service_tier

          # Routing for customer-hosted PSP storage.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting)) }
          attr_reader :storage_routing

          sig {
            params(
              storage_routing: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting::OrHash)
            )
              .void
          }
          attr_writer :storage_routing

          # Whether to store the generated model response for later retrieval via API.
          # Defaults to true when omitted. If set to true, response data will be stored for
          # at least 30 days, subject to the
          # [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :store

          # If set to true, the model response data will be streamed to the client as it is
          # generated using
          # [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events#Event_stream_format).
          # See the
          # [Streaming section below](https://developers.openai.com/api/reference/resources/responses/streaming-events)
          # for more information.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :stream

          # The WebSocket lane for this response. Requests with the same `stream_id` are
          # processed FIFO, and events for the response echo the same `stream_id`.
          #
          # `stream_id` controls routing; `previous_response_id` controls conversation
          # lineage, so a new lane can fork from a response created on another lane.
          sig { returns(T.nilable(String)) }
          attr_reader :stream_id

          sig { params(stream_id: String).void }
          attr_writer :stream_id

          # Options for streaming responses. Only set this when you set `stream: true`.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions)) }
          attr_reader :stream_options

          sig {
            params(
              stream_options: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions::OrHash)
            )
              .void
          }
          attr_writer :stream_options

          # What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
          # make the output more random, while lower values like 0.2 will make it more
          # focused and deterministic. We generally recommend altering this or `top_p` but
          # not both. When creating a response or chat completion, omit `temperature` if
          # your model and reasoning effort require the default of `1`.
          sig { returns(T.nilable(Float)) }
          attr_accessor :temperature

          # Configuration options for a text response from the model. Can be plain text or
          # structured JSON data. Learn more:
          #
          # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
          # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
          sig { returns(T.nilable(OpenAI::Beta::BetaResponseTextConfig)) }
          attr_reader :text

          sig { params(text: OpenAI::Beta::BetaResponseTextConfig::OrHash).void }
          attr_writer :text

          # How the model should select which tool (or tools) to use when generating a
          # response. See the `tools` parameter to see how to specify which tools the model
          # can call.
          sig {
            returns(
              T.nilable(
                T.any(
                  OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                  OpenAI::Beta::BetaToolChoiceAllowed,
                  OpenAI::Beta::BetaToolChoiceTypes,
                  OpenAI::Beta::BetaToolChoiceFunction,
                  OpenAI::Beta::BetaToolChoiceMcp,
                  OpenAI::Beta::BetaToolChoiceCustom,
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                  OpenAI::Beta::BetaToolChoiceApplyPatch,
                  OpenAI::Beta::BetaToolChoiceShell
                )
              )
            )
          }
          attr_reader :tool_choice

          sig {
            params(
              tool_choice: T.any(
                OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                OpenAI::Beta::BetaToolChoiceAllowed::OrHash,
                OpenAI::Beta::BetaToolChoiceTypes::OrHash,
                OpenAI::Beta::BetaToolChoiceFunction::OrHash,
                OpenAI::Beta::BetaToolChoiceMcp::OrHash,
                OpenAI::Beta::BetaToolChoiceCustom::OrHash,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam::OrHash,
                OpenAI::Beta::BetaToolChoiceApplyPatch::OrHash,
                OpenAI::Beta::BetaToolChoiceShell::OrHash
              )
            )
              .void
          }
          attr_writer :tool_choice

          # An array of tools the model may call while generating a response. You can
          # specify which tool to use by setting the `tool_choice` parameter.
          #
          # We support the following categories of tools:
          #
          # - **Built-in tools**: Tools that are provided by OpenAI that extend the model's
          #   capabilities, like
          #   [web search](https://developers.openai.com/api/docs/guides/tools-web-search)
          #   or
          #   [file search](https://developers.openai.com/api/docs/guides/tools-file-search).
          #   Learn more about
          #   [built-in tools](https://developers.openai.com/api/docs/guides/tools).
          # - **MCP Tools**: Integrations with third-party systems via custom MCP servers or
          #   predefined connectors such as Google Drive and SharePoint. Learn more about
          #   [MCP Tools](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
          # - **Function calls (custom tools)**: Functions that are defined by you, enabling
          #   the model to call your own code with strongly typed arguments and outputs.
          #   Learn more about
          #   [function calling](https://developers.openai.com/api/docs/guides/function-calling).
          #   You can also use custom tools to call your own code.
          sig {
            returns(
              T.nilable(
                T::Array[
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
                    OpenAI::Beta::BetaResponseVideoReadTool,
                    OpenAI::Beta::BetaWebSearchTool,
                    OpenAI::Beta::BetaWebSearchPreviewTool
                  )
                ]
              )
            )
          }
          attr_reader :tools

          sig {
            params(
              tools: T::Array[
                T.any(
                  OpenAI::Beta::BetaFunctionTool::OrHash,
                  OpenAI::Beta::BetaFileSearchTool::OrHash,
                  OpenAI::Beta::BetaComputerTool::OrHash,
                  OpenAI::Beta::BetaComputerUsePreviewTool::OrHash,
                  OpenAI::Beta::BetaTool::Mcp::OrHash,
                  OpenAI::Beta::BetaTool::CodeInterpreter::OrHash,
                  OpenAI::Beta::BetaClockTool::OrHash,
                  OpenAI::Beta::BetaTool::ProgrammaticToolCalling::OrHash,
                  OpenAI::Beta::BetaTool::ImageGeneration::OrHash,
                  OpenAI::Beta::BetaTool::LocalShell::OrHash,
                  OpenAI::Beta::BetaFunctionShellTool::OrHash,
                  OpenAI::Beta::BetaCustomTool::OrHash,
                  OpenAI::Beta::BetaNamespaceTool::OrHash,
                  OpenAI::Beta::BetaToolSearchTool::OrHash,
                  OpenAI::Beta::BetaApplyPatchTool::OrHash,
                  OpenAI::Beta::BetaResponseVideoReadTool::OrHash,
                  OpenAI::Beta::BetaWebSearchTool::OrHash,
                  OpenAI::Beta::BetaWebSearchPreviewTool::OrHash
                )
              ]
            )
              .void
          }
          attr_writer :tools

          # An integer between 0 and 20 specifying the maximum number of most likely tokens
          # to return at each token position, each with an associated log probability. In
          # some cases, the number of returned tokens may be fewer than requested.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :top_logprobs

          # An alternative to sampling with temperature, called nucleus sampling, where the
          # model considers the results of the tokens with top_p probability mass. So 0.1
          # means only the tokens comprising the top 10% probability mass are considered.
          #
          # We generally recommend altering this or `temperature` but not both. The schema
          # lists `1` as the default. When creating a response or chat completion, omit
          # `top_p` to use the default for your model and API. Responses can reject an
          # explicit `1` with reasoning enabled. Chat Completions can reject `0` even with
          # reasoning disabled. See the
          # [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
          sig { returns(T.nilable(Float)) }
          attr_accessor :top_p

          # The truncation strategy to use for the model response.
          #
          # - `auto`: If the input to this Response exceeds the model's context window size,
          #   the model will truncate the response to fit the context window by dropping
          #   items from the beginning of the conversation. On some models, trimming can
          #   begin earlier because the API subtracts the model's maximum output allowance
          #   from its input limit, even if you set a lower `max_output_tokens`.
          # - `disabled` (default): If the input size will exceed the context window size
          #   for a model, the request will fail with a 400 error.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::OrSymbol)) }
          attr_accessor :truncation

          # This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use
          # `prompt_cache_key` instead to maintain caching optimizations. A stable
          # identifier for your end-users. Used to boost cache hit rates by better bucketing
          # similar requests and to help OpenAI detect and prevent abuse.
          # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
          sig { returns(T.nilable(String)) }
          attr_reader :user

          sig { params(user: String).void }
          attr_writer :user

          # Client event for creating a response over a persistent WebSocket connection.
          # This payload uses the same top-level fields as `POST /v1/responses`, plus
          # WebSocket-only envelope metadata and content buffer references in user messages.
          # A referenced buffer must belong to this connection and lane. The server consumes
          # it once when accepting the request; no separate commit event is needed. Do not
          # automatically resend a request after an error or connection loss when acceptance
          # is uncertain.
          #
          # Notes:
          #
          # - `stream` is implicit over WebSocket and should not be sent.
          # - `background` is not supported over WebSocket.
          # - `stream_id` is WebSocket-only and is not part of `POST /v1/responses`.
          sig do
            params(

              access_programs: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::OrHash,

              background: T.nilable(T::Boolean),

              background_options: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::OrHash,

              context_management: T.nilable(
                T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement::OrHash]
              ),

              conversation: T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam::OrHash)),

              generate: T::Boolean,

              image: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::OrHash,

              include: T.nilable(T::Array[OpenAI::Beta::BetaResponseIncludable::OrSymbol]),

              input: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input::Variants,

              instructions: T.nilable(String),

              max_output_tokens: T.nilable(Integer),

              max_tool_calls: T.nilable(Integer),

              metadata: T.nilable(T::Hash[Symbol, String]),

              model: T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::OrSymbol, String),

              moderation: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::OrHash),

              multi_agent: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent::OrHash),

              parallel_tool_calls: T.nilable(T::Boolean),

              previous_response_id: T.nilable(String),

              prompt: T.nilable(OpenAI::Beta::BetaResponsePrompt::OrHash),

              prompt_cache_key: T.nilable(String),

              prompt_cache_options: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::OrHash,

              prompt_cache_retention: T.nilable(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::OrSymbol
              ),

              reasoning: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::OrHash),

              safety_identifier: T.nilable(String),

              service_tier: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::OrSymbol),

              storage_routing: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting::OrHash),

              store: T.nilable(T::Boolean),

              stream: T.nilable(T::Boolean),

              stream_id: String,

              stream_options: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions::OrHash),

              temperature: T.nilable(Float),

              text: OpenAI::Beta::BetaResponseTextConfig::OrHash,

              tool_choice: T.any(
                OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                OpenAI::Beta::BetaToolChoiceAllowed::OrHash,
                OpenAI::Beta::BetaToolChoiceTypes::OrHash,
                OpenAI::Beta::BetaToolChoiceFunction::OrHash,
                OpenAI::Beta::BetaToolChoiceMcp::OrHash,
                OpenAI::Beta::BetaToolChoiceCustom::OrHash,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam::OrHash,
                OpenAI::Beta::BetaToolChoiceApplyPatch::OrHash,
                OpenAI::Beta::BetaToolChoiceShell::OrHash
              ),

              tools: T::Array[
                T.any(
                  OpenAI::Beta::BetaFunctionTool::OrHash,
                  OpenAI::Beta::BetaFileSearchTool::OrHash,
                  OpenAI::Beta::BetaComputerTool::OrHash,
                  OpenAI::Beta::BetaComputerUsePreviewTool::OrHash,
                  OpenAI::Beta::BetaTool::Mcp::OrHash,
                  OpenAI::Beta::BetaTool::CodeInterpreter::OrHash,
                  OpenAI::Beta::BetaClockTool::OrHash,
                  OpenAI::Beta::BetaTool::ProgrammaticToolCalling::OrHash,
                  OpenAI::Beta::BetaTool::ImageGeneration::OrHash,
                  OpenAI::Beta::BetaTool::LocalShell::OrHash,
                  OpenAI::Beta::BetaFunctionShellTool::OrHash,
                  OpenAI::Beta::BetaCustomTool::OrHash,
                  OpenAI::Beta::BetaNamespaceTool::OrHash,
                  OpenAI::Beta::BetaToolSearchTool::OrHash,
                  OpenAI::Beta::BetaApplyPatchTool::OrHash,
                  OpenAI::Beta::BetaResponseVideoReadTool::OrHash,
                  OpenAI::Beta::BetaWebSearchTool::OrHash,
                  OpenAI::Beta::BetaWebSearchPreviewTool::OrHash
                )
              ],

              top_logprobs: T.nilable(Integer),

              top_p: T.nilable(Float),

              truncation: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::OrSymbol),

              user: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Domain-specific access programs to use for this request.
            access_programs: nil,

            # Whether to run the model response in the background.
            # [Learn more](https://developers.openai.com/api/docs/guides/background).
            background: nil,

            # Options for background execution on HTTP requests. The `2h` and `8h` completion
            # windows require `background: true`, Standard processing, and `stream: false` or
            # omitted.
            background_options: nil,

            # Context management configuration for this request.
            context_management: nil,

            # The conversation that this response belongs to. Items from this conversation are
            # prepended to `input_items` for this response request. Input items and output
            # items from this response are automatically added to this conversation after this
            # response completes.
            conversation: nil,

            # Whether to generate output for this response. Defaults to true when omitted. Set
            # to false to prepare request state without model output; the response ID can be
            # used as previous_response_id on a later turn.
            generate: nil,

            # Request level image options.
            image: nil,

            # Specify additional output data to include in the model response. Currently
            # supported values are:
            #
            # - `web_search_call.action.sources`: Include the sources of the web search tool
            #   call.
            # - `code_interpreter_call.outputs`: Includes the outputs of python code execution
            #   in code interpreter tool call items.
            # - `computer_call_output.output.image_url`: Include image urls from the computer
            #   call output.
            # - `file_search_call.results`: Include the search results of the file search tool
            #   call.
            # - `message.input_image.image_url`: Include image urls from the input message.
            # - `message.output_text.logprobs`: Include logprobs with assistant messages.
            # - `reasoning.encrypted_content`: Includes an encrypted version of reasoning
            #   tokens in reasoning item outputs. This enables reasoning items to be used in
            #   multi-turn conversations when using the Responses API statelessly (like when
            #   the `store` parameter is set to `false`, or when an organization is enrolled
            #   in the zero data retention program).
            include: nil,

            # Input for a response over WebSocket. User messages may reference temporary
            # content buffers on this connection and lane.
            input: nil,

            # A system (or developer) message inserted into the model's context.
            #
            # When using along with `previous_response_id`, the instructions from a previous
            # response will not be carried over to the next response. This makes it simple to
            # swap out system (or developer) messages in new responses.
            instructions: nil,

            # An upper bound for the number of tokens that can be generated for a response,
            # including visible output tokens and
            # [reasoning tokens](https://developers.openai.com/api/docs/guides/reasoning).
            max_output_tokens: nil,

            # The maximum number of total calls to built-in tools that can be processed in a
            # response. This maximum number applies across all built-in tool calls, not per
            # individual tool. Any further attempts to call a tool by the model will be
            # ignored.
            max_tool_calls: nil,

            # Set of 16 key-value pairs that can be attached to an object. This can be useful
            # for storing additional information about the object in a structured format.
            #
            # Keys are strings with a maximum length of 64 characters. Values are strings with
            # a maximum length of 512 characters.
            metadata: nil,

            # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
            # wide range of models with different capabilities, performance characteristics,
            # and price points. Refer to the
            # [model guide](https://developers.openai.com/api/docs/models) to browse and
            # compare available models.
            #
            # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
            # explicit model ID approved for your project. Set `access_programs.cyber` to
            # match your approved access.
            model: nil,

            # Configuration for running moderation on the input and output of this response.
            moderation: nil,

            # Configuration for server-hosted multi-agent execution.
            multi_agent: nil,

            # Whether to allow the model to run tool calls in parallel.
            parallel_tool_calls: nil,

            # The unique ID of the previous response to the model. Use this to create
            # multi-turn conversations. Learn more about
            # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
            # Cannot be used in conjunction with `conversation`.
            previous_response_id: nil,

            # You can no longer use a saved prompt to create a response. If the API returns
            # HTTP 400 with `error.code` set to `saved_prompts_deprecated` and `error.param`
            # set to `prompt`,
            # [move the prompt into your application](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object).
            # Remove `prompt`, fill in the template variables, and send `model` and `input`
            # explicitly. Preserve the message roles, instructions, tools, and other settings.
            prompt: nil,

            # Used by OpenAI to cache responses for similar requests to optimize your cache
            # hit rates. Replaces the `user` field.
            # [Learn more](https://developers.openai.com/api/docs/guides/prompt-caching).
            prompt_cache_key: nil,

            # Options for prompt caching. Supported for `gpt-5.6` and later models. By
            # default, OpenAI automatically chooses one implicit cache breakpoint. You can add
            # explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
            # request can write up to four breakpoints. For cache matching, OpenAI considers
            # up to the latest 80 breakpoints in the conversation, without a content-block
            # lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
            # `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
            # [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
            # for current details.
            prompt_cache_options: nil,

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
            prompt_cache_retention: nil,

            # Configuration options for
            # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
            reasoning: nil,

            # A stable identifier used to help detect users of your application that may be
            # violating OpenAI's usage policies. The IDs should be a string that uniquely
            # identifies each user, with a maximum length of 128 characters. We recommend
            # hashing their username or email address, in order to avoid sending us any
            # identifying information.
            # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
            safety_identifier: nil,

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
            service_tier: nil,

            # Routing for customer-hosted PSP storage.
            storage_routing: nil,

            # Whether to store the generated model response for later retrieval via API.
            # Defaults to true when omitted. If set to true, response data will be stored for
            # at least 30 days, subject to the
            # [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
            store: nil,

            # If set to true, the model response data will be streamed to the client as it is
            # generated using
            # [server-sent events](https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events#Event_stream_format).
            # See the
            # [Streaming section below](https://developers.openai.com/api/reference/resources/responses/streaming-events)
            # for more information.
            stream: nil,

            # The WebSocket lane for this response. Requests with the same `stream_id` are
            # processed FIFO, and events for the response echo the same `stream_id`.
            #
            # `stream_id` controls routing; `previous_response_id` controls conversation
            # lineage, so a new lane can fork from a response created on another lane.
            stream_id: nil,

            # Options for streaming responses. Only set this when you set `stream: true`.
            stream_options: nil,

            # What sampling temperature to use, between 0 and 2. Higher values like 0.8 will
            # make the output more random, while lower values like 0.2 will make it more
            # focused and deterministic. We generally recommend altering this or `top_p` but
            # not both. When creating a response or chat completion, omit `temperature` if
            # your model and reasoning effort require the default of `1`.
            temperature: nil,

            # Configuration options for a text response from the model. Can be plain text or
            # structured JSON data. Learn more:
            #
            # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
            # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
            text: nil,

            # How the model should select which tool (or tools) to use when generating a
            # response. See the `tools` parameter to see how to specify which tools the model
            # can call.
            tool_choice: nil,

            # An array of tools the model may call while generating a response. You can
            # specify which tool to use by setting the `tool_choice` parameter.
            #
            # We support the following categories of tools:
            #
            # - **Built-in tools**: Tools that are provided by OpenAI that extend the model's
            #   capabilities, like
            #   [web search](https://developers.openai.com/api/docs/guides/tools-web-search)
            #   or
            #   [file search](https://developers.openai.com/api/docs/guides/tools-file-search).
            #   Learn more about
            #   [built-in tools](https://developers.openai.com/api/docs/guides/tools).
            # - **MCP Tools**: Integrations with third-party systems via custom MCP servers or
            #   predefined connectors such as Google Drive and SharePoint. Learn more about
            #   [MCP Tools](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
            # - **Function calls (custom tools)**: Functions that are defined by you, enabling
            #   the model to call your own code with strongly typed arguments and outputs.
            #   Learn more about
            #   [function calling](https://developers.openai.com/api/docs/guides/function-calling).
            #   You can also use custom tools to call your own code.
            tools: nil,

            # An integer between 0 and 20 specifying the maximum number of most likely tokens
            # to return at each token position, each with an associated log probability. In
            # some cases, the number of returned tokens may be fewer than requested.
            top_logprobs: nil,

            # An alternative to sampling with temperature, called nucleus sampling, where the
            # model considers the results of the tokens with top_p probability mass. So 0.1
            # means only the tokens comprising the top 10% probability mass are considered.
            #
            # We generally recommend altering this or `temperature` but not both. The schema
            # lists `1` as the default. When creating a response or chat completion, omit
            # `top_p` to use the default for your model and API. Responses can reject an
            # explicit `1` with reasoning enabled. Chat Completions can reject `0` even with
            # reasoning disabled. See the
            # [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
            top_p: nil,

            # The truncation strategy to use for the model response.
            #
            # - `auto`: If the input to this Response exceeds the model's context window size,
            #   the model will truncate the response to fit the context window by dropping
            #   items from the beginning of the conversation. On some models, trimming can
            #   begin earlier because the API subtracts the model's maximum output allowance
            #   from its input limit, even if you set a lower `max_output_tokens`.
            # - `disabled` (default): If the input size will exceed the context window size
            #   for a model, the request will fail with a 400 error.
            truncation: nil,

            # This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use
            # `prompt_cache_key` instead to maintain caching optimizations. A stable
            # identifier for your end-users. Used to boost cache hit rates by better bucketing
            # similar requests and to help OpenAI detect and prevent abuse.
            # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
            user: nil,

            # The type of the client event. Always `response.create`.

            type: :"response.create"
          )
          end

          sig do
            override.returns(
              {
                type: Symbol,
                access_programs: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms),
                background: T.nilable(T::Boolean),
                background_options: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions),
                context_management: T.nilable(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement]
                ),
                conversation: T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam)),
                generate: T.nilable(T::Boolean),
                image: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image),
                include: T.nilable(T::Array[OpenAI::Beta::BetaResponseIncludable::OrSymbol]),
                input: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input::Variants),
                instructions: T.nilable(String),
                max_output_tokens: T.nilable(Integer),
                max_tool_calls: T.nilable(Integer),
                metadata: T.nilable(T::Hash[Symbol, String]),
                model: T.nilable(T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::OrSymbol, String)),
                moderation: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation),
                multi_agent: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent),
                parallel_tool_calls: T.nilable(T::Boolean),
                previous_response_id: T.nilable(String),
                prompt: T.nilable(OpenAI::Beta::BetaResponsePrompt),
                prompt_cache_key: T.nilable(String),
                prompt_cache_options: T.nilable(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions
                ),
                prompt_cache_retention: T.nilable(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::OrSymbol
                ),
                reasoning: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning),
                safety_identifier: T.nilable(String),
                service_tier: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::OrSymbol),
                storage_routing: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting),
                store: T.nilable(T::Boolean),
                stream: T.nilable(T::Boolean),
                stream_id: T.nilable(String),
                stream_options: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions),
                temperature: T.nilable(Float),
                text: T.nilable(OpenAI::Beta::BetaResponseTextConfig),
                tool_choice: T.nilable(
                  T.any(
                    OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                    OpenAI::Beta::BetaToolChoiceAllowed,
                    OpenAI::Beta::BetaToolChoiceTypes,
                    OpenAI::Beta::BetaToolChoiceFunction,
                    OpenAI::Beta::BetaToolChoiceMcp,
                    OpenAI::Beta::BetaToolChoiceCustom,
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                    OpenAI::Beta::BetaToolChoiceApplyPatch,
                    OpenAI::Beta::BetaToolChoiceShell
                  )
                ),
                tools: T.nilable(
                  T::Array[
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
                      OpenAI::Beta::BetaResponseVideoReadTool,
                      OpenAI::Beta::BetaWebSearchTool,
                      OpenAI::Beta::BetaWebSearchPreviewTool
                    )
                  ]
                ),
                top_logprobs: T.nilable(Integer),
                top_p: T.nilable(Float),
                truncation: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::OrSymbol),
                user: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms,
                OpenAI::Internal::AnyHash
              )
            end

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
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::OrSymbol)
              )
            }
            attr_reader :cyber

            sig {
              params(cyber: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::OrSymbol)
                .void
            }
            attr_writer :cyber

            # Domain-specific access programs to use for this request.
            sig do
              params(

                cyber: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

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

              cyber: nil
            )
            end

            sig do
              override.returns(
                {
                  cyber: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::OrSymbol
                  )
                }
              )
            end
            def to_hash
            end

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
            module Cyber
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(
                :standard,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_BLUE = T.let(
                :daybreak_blue,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_RED = T.let(
                :daybreak_red,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::AccessPrograms::Cyber::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          class BackgroundOptions < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions,
                OpenAI::Internal::AnyHash
              )
            end

            # The completion window for background execution. Defaults to `soonest`; `2h` and
            # `8h` select discounted background execution.
            sig {
              returns(
                T.nilable(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::OrSymbol
                )
              )
            }
            attr_reader :completion_window

            sig {
              params(
                completion_window: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::OrSymbol
              )
                .void
            }
            attr_writer :completion_window

            # A customer-provided opaque identifier used to prioritize related background
            # requests. It does not add prior history to the input.
            sig { returns(T.nilable(String)) }
            attr_reader :continuation_id

            sig { params(continuation_id: String).void }
            attr_writer :continuation_id

            # Options for background execution on HTTP requests. The `2h` and `8h` completion
            # windows require `background: true`, Standard processing, and `stream: false` or
            # omitted.
            sig do
              params(

                completion_window: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::OrSymbol,

                continuation_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The completion window for background execution. Defaults to `soonest`; `2h` and
              # `8h` select discounted background execution.
              completion_window: nil,

              # A customer-provided opaque identifier used to prioritize related background
              # requests. It does not add prior history to the input.

              continuation_id: nil
            )
            end

            sig do
              override.returns(
                {
                  completion_window: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::OrSymbol
                  ),
                  continuation_id: T.nilable(String)
                }
              )
            end
            def to_hash
            end

            # The completion window for background execution. Defaults to `soonest`; `2h` and
            # `8h` select discounted background execution.
            module CompletionWindow
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(
                  Symbol,
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow
                )
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SOONEST = T.let(
                :soonest,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::TaggedSymbol
              )
              COMPLETION_WINDOW_2H = T.let(
                :"2h",
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::TaggedSymbol
              )
              COMPLETION_WINDOW_8H = T.let(
                :"8h",
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::BackgroundOptions::CompletionWindow::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end

          class ContextManagement < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ContextManagement,
                OpenAI::Internal::AnyHash
              )
            end

            # The context management entry type. Currently only 'compaction' is supported.
            sig { returns(String) }
            attr_accessor :type

            # Token threshold at which compaction should be triggered for this entry.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :compact_threshold

            sig do
              params(

                type: String,

                compact_threshold: T.nilable(Integer)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The context management entry type. Currently only 'compaction' is supported.
              type:,

              # Token threshold at which compaction should be triggered for this entry.

              compact_threshold: nil
            )
            end

            sig do
              override.returns(
                {type: String, compact_threshold: T.nilable(Integer)}
              )
            end
            def to_hash
            end

          end

          # The conversation that this response belongs to. Items from this conversation are
          # prepended to `input_items` for this response request. Input items and output
          # items from this response are automatically added to this conversation after this
          # response completes.
          module Conversation
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias { T.any(String, OpenAI::Beta::BetaResponseConversationParam) }

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Conversation::Variants])
            }
            def self.variants
            end

          end

          class Image < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image,
                OpenAI::Internal::AnyHash
              )
            end

            # Controls image context compression. The default, `auto`, depends on the model,
            # transport, and input. WebSocket and HTTP requests can represent the same tool
            # images differently, reducing prompt cache reuse. When replaying history with the
            # same model, pass the `enabled` or `disabled` value from the earlier response's
            # `image.context_compression` field, if present. Models that don't support
            # compression reject `enabled`.
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::OrSymbol)
              )
            }
            attr_reader :context_compression

            sig {
              params(
                context_compression: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::OrSymbol
              )
                .void
            }
            attr_writer :context_compression

            # Request level image options.
            sig do
              params(

                context_compression: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Controls image context compression. The default, `auto`, depends on the model,
              # transport, and input. WebSocket and HTTP requests can represent the same tool
              # images differently, reducing prompt cache reuse. When replaying history with the
              # same model, pass the `enabled` or `disabled` value from the earlier response's
              # `image.context_compression` field, if present. Models that don't support
              # compression reject `enabled`.

              context_compression: nil
            )
            end

            sig do
              override.returns(
                {
                  context_compression: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::OrSymbol
                  )
                }
              )
            end
            def to_hash
            end

            # Controls image context compression. The default, `auto`, depends on the model,
            # transport, and input. WebSocket and HTTP requests can represent the same tool
            # images differently, reducing prompt cache reuse. When replaying history with the
            # same model, pass the `enabled` or `disabled` value from the earlier response's
            # `image.context_compression` field, if present. Models that don't support
            # compression reject `enabled`.
            module ContextCompression
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(
                :auto,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::TaggedSymbol
              )
              ENABLED = T.let(
                :enabled,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::TaggedSymbol
              )
              DISABLED = T.let(
                :disabled,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Image::ContextCompression::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end

          # Input for a response over WebSocket. User messages may reference temporary
          # content buffers on this connection and lane.
          module Input
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                String,
                T::Array[OpenAI::Beta::BetaResponseInputItem::Variants],
                T::Array[OpenAI::Beta::BetaResponseWebsocketInputItem::Variants]
              )
            }

            sig { override.returns(T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Input::Variants]) }
            def self.variants
            end

            BetaResponseWebsocketInputItemArray = T.let(
              OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseWebsocketInputItem],
              OpenAI::Internal::Type::Converter
            )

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
          module Model
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol, String)
            }

            sig { override.returns(T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GPT_6_ASTRA = T.let(
              :"gpt-6-astra",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_ASTRA = T.let(
              :"gpt-6.2-astra",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_3_ASTRA = T.let(
              :"gpt-6.3-astra",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_1_SOL = T.let(
              :"gpt-6.1-sol",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_SOL = T.let(
              :"gpt-6.2-sol",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_1_TERRA = T.let(
              :"gpt-6.1-terra",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_SOL = T.let(:"gpt-6-sol", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_6_LUNA = T.let(
              :"gpt-6-luna",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_6_SOL = T.let(
              :"gpt-5.6-sol",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_6_TERRA = T.let(
              :"gpt-5.6-terra",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_6_LUNA = T.let(
              :"gpt-5.6-luna",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_5 = T.let(:"gpt-5.5", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_5_2026_04_23 = T.let(
              :"gpt-5.5-2026-04-23",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_4 = T.let(:"gpt-5.4", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_4_MINI = T.let(
              :"gpt-5.4-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_4_NANO = T.let(
              :"gpt-5.4-nano",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_4_MINI_2026_03_17 = T.let(
              :"gpt-5.4-mini-2026-03-17",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_4_NANO_2026_03_17 = T.let(
              :"gpt-5.4-nano-2026-03-17",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_3_CHAT_LATEST = T.let(
              :"gpt-5.3-chat-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_2 = T.let(:"gpt-5.2", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_2_2025_12_11 = T.let(
              :"gpt-5.2-2025-12-11",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_2_CHAT_LATEST = T.let(
              :"gpt-5.2-chat-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_2_PRO = T.let(
              :"gpt-5.2-pro",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_2_PRO_2025_12_11 = T.let(
              :"gpt-5.2-pro-2025-12-11",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_1 = T.let(:"gpt-5.1", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_1_2025_11_13 = T.let(
              :"gpt-5.1-2025-11-13",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_1_CODEX = T.let(
              :"gpt-5.1-codex",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_1_MINI = T.let(
              :"gpt-5.1-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_1_CHAT_LATEST = T.let(
              :"gpt-5.1-chat-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5 = T.let(:"gpt-5", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_MINI = T.let(
              :"gpt-5-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_NANO = T.let(
              :"gpt-5-nano",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_2025_08_07 = T.let(
              :"gpt-5-2025-08-07",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_MINI_2025_08_07 = T.let(
              :"gpt-5-mini-2025-08-07",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_NANO_2025_08_07 = T.let(
              :"gpt-5-nano-2025-08-07",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_CHAT_LATEST = T.let(
              :"gpt-5-chat-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1 = T.let(:"gpt-4.1", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_4_1_MINI = T.let(
              :"gpt-4.1-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1_NANO = T.let(
              :"gpt-4.1-nano",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1_2025_04_14 = T.let(
              :"gpt-4.1-2025-04-14",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1_MINI_2025_04_14 = T.let(
              :"gpt-4.1-mini-2025-04-14",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1_NANO_2025_04_14 = T.let(
              :"gpt-4.1-nano-2025-04-14",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O4_MINI = T.let(:"o4-mini", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O4_MINI_2025_04_16 = T.let(
              :"o4-mini-2025-04-16",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O3 = T.let(:o3, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O3_2025_04_16 = T.let(
              :"o3-2025-04-16",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O3_MINI = T.let(:"o3-mini", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O3_MINI_2025_01_31 = T.let(
              :"o3-mini-2025-01-31",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O1 = T.let(:o1, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O1_2024_12_17 = T.let(
              :"o1-2024-12-17",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O1_PREVIEW = T.let(
              :"o1-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O1_PREVIEW_2024_09_12 = T.let(
              :"o1-preview-2024-09-12",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O1_MINI = T.let(:"o1-mini", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O1_MINI_2024_09_12 = T.let(
              :"o1-mini-2024-09-12",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O = T.let(:"gpt-4o", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_4O_2024_11_20 = T.let(
              :"gpt-4o-2024-11-20",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_2024_08_06 = T.let(
              :"gpt-4o-2024-08-06",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_2024_05_13 = T.let(
              :"gpt-4o-2024-05-13",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_AUDIO_MINI = T.let(
              :"gpt-audio-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_AUDIO_MINI_2025_12_15 = T.let(
              :"gpt-audio-mini-2025-12-15",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_AUDIO_PREVIEW = T.let(
              :"gpt-4o-audio-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_AUDIO_PREVIEW_2024_10_01 = T.let(
              :"gpt-4o-audio-preview-2024-10-01",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_AUDIO_PREVIEW_2024_12_17 = T.let(
              :"gpt-4o-audio-preview-2024-12-17",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_AUDIO_PREVIEW_2025_06_03 = T.let(
              :"gpt-4o-audio-preview-2025-06-03",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI_AUDIO_PREVIEW = T.let(
              :"gpt-4o-mini-audio-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17 = T.let(
              :"gpt-4o-mini-audio-preview-2024-12-17",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_SEARCH_PREVIEW = T.let(
              :"gpt-4o-search-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI_SEARCH_PREVIEW = T.let(
              :"gpt-4o-mini-search-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_SEARCH_PREVIEW_2025_03_11 = T.let(
              :"gpt-4o-search-preview-2025-03-11",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11 = T.let(
              :"gpt-4o-mini-search-preview-2025-03-11",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            CHATGPT_4O_LATEST = T.let(
              :"chatgpt-4o-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            CODEX_MINI_LATEST = T.let(
              :"codex-mini-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI = T.let(
              :"gpt-4o-mini",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4O_MINI_2024_07_18 = T.let(
              :"gpt-4o-mini-2024-07-18",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_TURBO = T.let(
              :"gpt-4-turbo",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_TURBO_2024_04_09 = T.let(
              :"gpt-4-turbo-2024-04-09",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_0125_PREVIEW = T.let(
              :"gpt-4-0125-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_TURBO_PREVIEW = T.let(
              :"gpt-4-turbo-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_1106_PREVIEW = T.let(
              :"gpt-4-1106-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4 = T.let(:"gpt-4", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_4_0314 = T.let(
              :"gpt-4-0314",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_0613 = T.let(
              :"gpt-4-0613",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_32K = T.let(:"gpt-4-32k", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_4_32K_0314 = T.let(
              :"gpt-4-32k-0314",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_4_32K_0613 = T.let(
              :"gpt-4-32k-0613",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_3_5_TURBO = T.let(
              :"gpt-3.5-turbo",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_3_5_TURBO_16K = T.let(
              :"gpt-3.5-turbo-16k",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_3_5_TURBO_0301 = T.let(
              :"gpt-3.5-turbo-0301",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_3_5_TURBO_1106 = T.let(
              :"gpt-3.5-turbo-1106",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_3_5_TURBO_0125 = T.let(
              :"gpt-3.5-turbo-0125",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O1_PRO = T.let(:"o1-pro", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O1_PRO_2025_03_19 = T.let(
              :"o1-pro-2025-03-19",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O3_PRO = T.let(:"o3-pro", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            O3_PRO_2025_06_10 = T.let(
              :"o3-pro-2025-06-10",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O3_DEEP_RESEARCH = T.let(
              :"o3-deep-research",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O3_DEEP_RESEARCH_2025_06_26 = T.let(
              :"o3-deep-research-2025-06-26",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O4_MINI_DEEP_RESEARCH = T.let(
              :"o4-mini-deep-research",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            O4_MINI_DEEP_RESEARCH_2025_06_26 = T.let(
              :"o4-mini-deep-research-2025-06-26",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            COMPUTER_USE_PREVIEW = T.let(
              :"computer-use-preview",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            COMPUTER_USE_PREVIEW_2025_03_11 = T.let(
              :"computer-use-preview-2025-03-11",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_5_PRO = T.let(
              :"gpt-5.5-pro",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_5_PRO_2026_04_23 = T.let(
              :"gpt-5.5-pro-2026-04-23",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_CODEX = T.let(
              :"gpt-5-codex",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_PRO = T.let(:"gpt-5-pro", OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol)
            GPT_5_PRO_2025_10_06 = T.let(
              :"gpt-5-pro-2025-10-06",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_1_CODEX_MAX = T.let(
              :"gpt-5.1-codex-max",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_DAYBREAK_BLUE_LATEST = T.let(
              :"gpt-daybreak-blue-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_DAYBREAK_RED_LATEST = T.let(
              :"gpt-daybreak-red-latest",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_5_6_CYBER = T.let(
              :"gpt-5.6-cyber",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_CYBER = T.let(
              :"gpt-6-cyber",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_CYBER = T.let(
              :"gpt-6.2-cyber",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_ROSALIND_RESEARCH = T.let(
              :"gpt-rosalind-research",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_ROSALIND = T.let(
              :"gpt-6-rosalind",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_ASTRA_LAW = T.let(
              :"gpt-6.2-astra-law",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_3_ASTRA_LAW = T.let(
              :"gpt-6.3-astra-law",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_ASTRA_HEALTHCARE = T.let(
              :"gpt-6-astra-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_1_SOL_HEALTHCARE = T.let(
              :"gpt-6.1-sol-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_ASTRA_HEALTHCARE = T.let(
              :"gpt-6.2-astra-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_2_SOL_HEALTHCARE = T.let(
              :"gpt-6.2-sol-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_3_ASTRA_HEALTHCARE = T.let(
              :"gpt-6.3-astra-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_1_TERRA_HEALTHCARE = T.let(
              :"gpt-6.1-terra-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )
            GPT_6_LUNA_HEALTHCARE = T.let(
              :"gpt-6-luna-healthcare",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Model::TaggedSymbol
            )

          end

          class Moderation < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation,
                OpenAI::Internal::AnyHash
              )
            end

            # The moderation model to use for moderated completions, e.g.
            # 'omni-moderation-latest'.
            sig { returns(String) }
            attr_accessor :model

            # The policy to apply to moderated response input and output.
            sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy)) }
            attr_reader :policy

            sig {
              params(
                policy: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::OrHash)
              )
                .void
            }
            attr_writer :policy

            # Configuration for running moderation on the input and output of this response.
            sig do
              params(

                model: String,

                policy: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::OrHash)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The moderation model to use for moderated completions, e.g.
              # 'omni-moderation-latest'.
              model:,

              # The policy to apply to moderated response input and output.

              policy: nil
            )
            end

            sig do
              override.returns(
                {
                  model: String,
                  policy: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy)
                }
              )
            end
            def to_hash
            end

            class Policy < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy,
                  OpenAI::Internal::AnyHash
                )
              end

              # The moderation policy for the response input.
              sig {
                returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input))
              }
              attr_reader :input

              sig {
                params(
                  input: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::OrHash
                  )
                )
                  .void
              }
              attr_writer :input

              # The moderation policy for the response output.
              sig {
                returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output))
              }
              attr_reader :output

              sig {
                params(
                  output: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::OrHash
                  )
                )
                  .void
              }
              attr_writer :output

              # The policy to apply to moderated response input and output.
              sig do
                params(

                  input: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::OrHash
                  ),

                  output: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::OrHash
                  )
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The moderation policy for the response input.
                input: nil,

                # The moderation policy for the response output.

                output: nil
              )
              end

              sig do
                override.returns(
                  {
                    input: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input),
                    output: T.nilable(
                      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output
                    )
                  }
                )
              end
              def to_hash
              end

              class Input < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::OrSymbol
                  )
                }
                attr_accessor :mode

                # The moderation policy for the response input.
                sig do
                  params(

                    mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::OrSymbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  mode:
                )
                end

                sig do
                  override.returns(
                    {
                      mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                module Mode
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  SCORE = T.let(
                    :score,
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::TaggedSymbol
                  )
                  BLOCK = T.let(
                    :block,
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Input::Mode::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class Output < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::OrSymbol
                  )
                }
                attr_accessor :mode

                # The moderation policy for the response output.
                sig do
                  params(

                    mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::OrSymbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  mode:
                )
                end

                sig do
                  override.returns(
                    {
                      mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                module Mode
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  SCORE = T.let(
                    :score,
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::TaggedSymbol
                  )
                  BLOCK = T.let(
                    :block,
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Moderation::Policy::Output::Mode::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end
            end
          end

          class MultiAgent < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::MultiAgent,
                OpenAI::Internal::AnyHash
              )
            end

            # Whether to enable server-hosted multi-agent execution for this response.
            sig { returns(T::Boolean) }
            attr_accessor :enabled

            # `max_concurrent_subagents` sets the maximum number of subagents that can be
            # active simultaneously across the entire agent tree. It includes all
            # descendants—children, grandchildren, and deeper subagents—but excludes the root
            # agent. The API does not impose a fixed upper bound on this setting. The default
            # is `3`, which is recommended for most workloads. Multi-agent runs also have no
            # fixed limit on tree depth or the total number of subagents created during a run.
            sig { returns(T.nilable(Integer)) }
            attr_reader :max_concurrent_subagents

            sig { params(max_concurrent_subagents: Integer).void }
            attr_writer :max_concurrent_subagents

            # Configuration for server-hosted multi-agent execution.
            sig do
              params(

                enabled: T::Boolean,

                max_concurrent_subagents: Integer
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Whether to enable server-hosted multi-agent execution for this response.
              enabled:,

              # `max_concurrent_subagents` sets the maximum number of subagents that can be
              # active simultaneously across the entire agent tree. It includes all
              # descendants—children, grandchildren, and deeper subagents—but excludes the root
              # agent. The API does not impose a fixed upper bound on this setting. The default
              # is `3`, which is recommended for most workloads. Multi-agent runs also have no
              # fixed limit on tree depth or the total number of subagents created during a run.

              max_concurrent_subagents: nil
            )
            end

            sig do
              override.returns(
                {enabled: T::Boolean, max_concurrent_subagents: T.nilable(Integer)}
              )
            end
            def to_hash
            end

          end

          class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of a response to compare when diagnosing prompt cache reuse. Supplying
            # this field requests prompt cache diagnostics when the feature is enabled.
            sig { returns(T.nilable(String)) }
            attr_accessor :comparison_response_id

            # Controls whether OpenAI automatically creates an implicit cache breakpoint.
            # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
            # and writes up to the latest three explicit breakpoints in the request. With
            # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
            # latest four explicit breakpoints. If there are no explicit breakpoints, the
            # request does not use prompt caching.
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::OrSymbol)
              )
            }
            attr_reader :mode

            sig {
              params(mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::OrSymbol)
                .void
            }
            attr_writer :mode

            # Prepares the prompt cache without generating output. Defaults to `false`. When
            # set to `true`, overrides the `generate` field to `false`.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :prewarm

            sig { params(prewarm: T::Boolean).void }
            attr_writer :prewarm

            # The minimum lifetime applied to every implicit and explicit cache breakpoint
            # written by the request. Supported values are `30m` (the default) and `12h`. The
            # backend may retain cache entries for longer.
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::OrSymbol)
              )
            }
            attr_reader :ttl

            sig {
              params(ttl: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::OrSymbol)
                .void
            }
            attr_writer :ttl

            # Options for prompt caching. Supported for `gpt-5.6` and later models. By
            # default, OpenAI automatically chooses one implicit cache breakpoint. You can add
            # explicit breakpoints to content blocks with `prompt_cache_breakpoint`. Each
            # request can write up to four breakpoints. For cache matching, OpenAI considers
            # up to the latest 80 breakpoints in the conversation, without a content-block
            # lookback limit. Set `mode` to `explicit` to disable the implicit breakpoint. The
            # `ttl` defaults to `30m`. Supported lifetimes depend on the API. See the
            # [prompt caching guide](https://developers.openai.com/api/docs/guides/prompt-caching)
            # for current details.
            sig do
              params(

                comparison_response_id: T.nilable(String),

                mode: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::OrSymbol,

                prewarm: T::Boolean,

                ttl: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of a response to compare when diagnosing prompt cache reuse. Supplying
              # this field requests prompt cache diagnostics when the feature is enabled.
              comparison_response_id: nil,

              # Controls whether OpenAI automatically creates an implicit cache breakpoint.
              # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
              # and writes up to the latest three explicit breakpoints in the request. With
              # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
              # latest four explicit breakpoints. If there are no explicit breakpoints, the
              # request does not use prompt caching.
              mode: nil,

              # Prepares the prompt cache without generating output. Defaults to `false`. When
              # set to `true`, overrides the `generate` field to `false`.
              prewarm: nil,

              # The minimum lifetime applied to every implicit and explicit cache breakpoint
              # written by the request. Supported values are `30m` (the default) and `12h`. The
              # backend may retain cache entries for longer.

              ttl: nil
            )
            end

            sig do
              override.returns(
                {
                  comparison_response_id: T.nilable(String),
                  mode: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::OrSymbol
                  ),
                  prewarm: T.nilable(T::Boolean),
                  ttl: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::OrSymbol
                  )
                }
              )
            end
            def to_hash
            end

            # Controls whether OpenAI automatically creates an implicit cache breakpoint.
            # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
            # and writes up to the latest three explicit breakpoints in the request. With
            # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
            # latest four explicit breakpoints. If there are no explicit breakpoints, the
            # request does not use prompt caching.
            module Mode
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              IMPLICIT = T.let(
                :implicit,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::TaggedSymbol
              )
              EXPLICIT = T.let(
                :explicit,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Mode::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end

            # The minimum lifetime applied to every implicit and explicit cache breakpoint
            # written by the request. Supported values are `30m` (the default) and `12h`. The
            # backend may retain cache entries for longer.
            module Ttl
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TTL_30M = T.let(
                :"30m",
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::TaggedSymbol
              )
              TTL_12H = T.let(
                :"12h",
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheOptions::Ttl::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end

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

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IN_MEMORY = T.let(
              :in_memory,
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::TaggedSymbol
            )
            PROMPT_CACHE_RETENTION_24H = T.let(
              :"24h",
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::PromptCacheRetention::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          class Reasoning < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning,
                OpenAI::Internal::AnyHash
              )
            end

            # Controls which reasoning items are rendered back to the model on later turns. If
            # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
            # model family defaults to `all_turns`; earlier models default to `current_turn`.
            #
            # When returned on a response, this is the effective reasoning context mode used
            # for the response.
            sig {
              returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::OrSymbol))
            }
            attr_accessor :context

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
            sig {
              returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::OrSymbol))
            }
            attr_accessor :effort

            # Experimental reasoning capabilities.
            sig { returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental)) }
            attr_reader :experimental

            sig {
              params(
                experimental: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::OrHash
              )
                .void
            }
            attr_writer :experimental

            # **Deprecated:** use `summary` instead.
            #
            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::OrSymbol)
              )
            }
            attr_accessor :generate_summary

            # Controls the reasoning execution mode for the request. Some models support only
            # `standard`. With those models, omit `reasoning.mode` to use the default. See
            # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
            #
            # When returned on a response, this is the effective execution mode.
            sig {
              returns(
                T.nilable(
                  T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::OrSymbol)
                )
              )
            }
            attr_reader :mode

            sig {
              params(
                mode: T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::OrSymbol)
              )
                .void
            }
            attr_writer :mode

            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            #
            # Summary formats vary by model. Use `auto` to select the most detailed supported
            # summary.
            sig {
              returns(T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::OrSymbol))
            }
            attr_accessor :summary

            # Configuration options for
            # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
            sig do
              params(

                context: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::OrSymbol),

                effort: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::OrSymbol),

                experimental: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::OrHash,

                generate_summary: T.nilable(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::OrSymbol
                ),

                mode: T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::OrSymbol),

                summary: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::OrSymbol)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Controls which reasoning items are rendered back to the model on later turns. If
              # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
              # model family defaults to `all_turns`; earlier models default to `current_turn`.
              #
              # When returned on a response, this is the effective reasoning context mode used
              # for the response.
              context: nil,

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
              effort: nil,

              # Experimental reasoning capabilities.
              experimental: nil,

              # **Deprecated:** use `summary` instead.
              #
              # A summary of the reasoning performed by the model. This can be useful for
              # debugging and understanding the model's reasoning process. One of `auto`,
              # `concise`, or `detailed`.
              generate_summary: nil,

              # Controls the reasoning execution mode for the request. Some models support only
              # `standard`. With those models, omit `reasoning.mode` to use the default. See
              # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
              #
              # When returned on a response, this is the effective execution mode.
              mode: nil,

              # A summary of the reasoning performed by the model. This can be useful for
              # debugging and understanding the model's reasoning process. One of `auto`,
              # `concise`, or `detailed`.
              #
              # Summary formats vary by model. Use `auto` to select the most detailed supported
              # summary.

              summary: nil
            )
            end

            sig do
              override.returns(
                {
                  context: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::OrSymbol
                  ),
                  effort: T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::OrSymbol),
                  experimental: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental
                  ),
                  generate_summary: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::OrSymbol
                  ),
                  mode: T.nilable(
                    T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::OrSymbol)
                  ),
                  summary: T.nilable(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::OrSymbol
                  )
                }
              )
            end
            def to_hash
            end

            # Controls which reasoning items are rendered back to the model on later turns. If
            # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
            # model family defaults to `all_turns`; earlier models default to `current_turn`.
            #
            # When returned on a response, this is the effective reasoning context mode used
            # for the response.
            module Context
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(
                :auto,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::TaggedSymbol
              )
              CURRENT_TURN = T.let(
                :current_turn,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::TaggedSymbol
              )
              ALL_TURNS = T.let(
                :all_turns,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Context::TaggedSymbol]
                )
              }
              def self.values
              end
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
            module Effort
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE = T.let(
                :none,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol
              )
              MINIMAL = T.let(
                :minimal,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol
              )
              LOW = T.let(:low, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol)
              MEDIUM = T.let(
                :medium,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol
              )
              HIGH = T.let(
                :high,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol
              )
              XHIGH = T.let(
                :xhigh,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol
              )
              MAX = T.let(:max, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol)

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Effort::TaggedSymbol]
                )
              }
              def self.values
              end
            end

            class Experimental < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental,
                  OpenAI::Internal::AnyHash
                )
              end

              # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              # instructions keep the existing deadline. A new user turn after a final answer
              # starts another 24 hours.
              sig {
                returns(
                  T.nilable(OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent)
                )
              }
              attr_reader :persistent

              sig {
                params(
                  persistent: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::OrHash
                )
                  .void
              }
              attr_writer :persistent

              # Experimental reasoning capabilities.
              sig do
                params(

                  persistent: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
                # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
                # instructions keep the existing deadline. A new user turn after a final answer
                # starts another 24 hours.

                persistent: nil
              )
              end

              sig do
                override.returns(
                  {
                    persistent: T.nilable(
                      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent
                    )
                  }
                )
              end
              def to_hash
              end

              class Persistent < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                # `reasoning_deadline` item records the exact UTC cutoff.
                sig {
                  returns(
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline::OrSymbol
                  )
                }
                attr_accessor :deadline

                # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
                # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
                # instructions keep the existing deadline. A new user turn after a final answer
                # starts another 24 hours.
                sig do
                  params(

                    deadline: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline::OrSymbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                  # `reasoning_deadline` item records the exact UTC cutoff.

                  deadline:
                )
                end

                sig do
                  override.returns(
                    {
                      deadline: OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                # `reasoning_deadline` item records the exact UTC cutoff.
                module Deadline
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DEADLINE_24H = T.let(
                    :"24h",
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end
            end

            # **Deprecated:** use `summary` instead.
            #
            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            module GenerateSummary
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(
                :auto,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::TaggedSymbol
              )
              CONCISE = T.let(
                :concise,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::TaggedSymbol
              )
              DETAILED = T.let(
                :detailed,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::GenerateSummary::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end

            # Controls the reasoning execution mode for the request. Some models support only
            # `standard`. With those models, omit `reasoning.mode` to use the default. See
            # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
            #
            # When returned on a response, this is the effective execution mode.
            module Mode
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(String, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::TaggedSymbol)
              }

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::Variants]
                )
              }
              def self.variants
              end

              TaggedSymbol = T.type_alias do
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode)
              end

              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(
                :standard,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::TaggedSymbol
              )
              PRO = T.let(:pro, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Mode::TaggedSymbol)

            end

            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            #
            # Summary formats vary by model. Use `auto` to select the most detailed supported
            # summary.
            module Summary
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(
                :auto,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::TaggedSymbol
              )
              CONCISE = T.let(
                :concise,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::TaggedSymbol
              )
              DETAILED = T.let(
                :detailed,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Reasoning::Summary::TaggedSymbol]
                )
              }
              def self.values
              end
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
          module ServiceTier
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol)
            DEFAULT = T.let(:default, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol)
            FLEX = T.let(:flex, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol)
            SCALE = T.let(:scale, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol)
            PRIORITY = T.let(
              :priority,
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol
            )
            FAST = T.let(:fast, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol)
            ULTRAFAST = T.let(
              :ultrafast,
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ServiceTier::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          class StorageRouting < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StorageRouting,
                OpenAI::Internal::AnyHash
              )
            end

            # Customer-provided routing key for PSP storage.
            sig { returns(T.nilable(String)) }
            attr_accessor :routing_key

            # Routing for customer-hosted PSP storage.
            sig do
              params(

                routing_key: T.nilable(String)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Customer-provided routing key for PSP storage.

              routing_key: nil
            )
            end

            sig do
              override.returns(
                {routing_key: T.nilable(String)}
              )
            end
            def to_hash
            end

          end

          class StreamOptions < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::StreamOptions,
                OpenAI::Internal::AnyHash
              )
            end

            # When true, stream obfuscation will be enabled. Stream obfuscation adds random
            # characters to an `obfuscation` field on streaming delta events to normalize
            # payload sizes as a mitigation to certain side-channel attacks. These obfuscation
            # fields are included by default, but add a small amount of overhead to the data
            # stream. You can set `include_obfuscation` to false to optimize for bandwidth if
            # you trust the network links between your application and the OpenAI API.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :include_obfuscation

            sig { params(include_obfuscation: T::Boolean).void }
            attr_writer :include_obfuscation

            # Options for streaming responses. Only set this when you set `stream: true`.
            sig do
              params(

                include_obfuscation: T::Boolean
              )
                .returns(T.attached_class)
            end
            def self.new(

              # When true, stream obfuscation will be enabled. Stream obfuscation adds random
              # characters to an `obfuscation` field on streaming delta events to normalize
              # payload sizes as a mitigation to certain side-channel attacks. These obfuscation
              # fields are included by default, but add a small amount of overhead to the data
              # stream. You can set `include_obfuscation` to false to optimize for bandwidth if
              # you trust the network links between your application and the OpenAI API.

              include_obfuscation: nil
            )
            end

            sig do
              override.returns(
                {include_obfuscation: T.nilable(T::Boolean)}
              )
            end
            def to_hash
            end

          end

          # How the model should select which tool (or tools) to use when generating a
          # response. See the `tools` parameter to see how to specify which tools the model
          # can call.
          module ToolChoice
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Beta::BetaToolChoiceOptions::TaggedSymbol,
                OpenAI::Beta::BetaToolChoiceAllowed,
                OpenAI::Beta::BetaToolChoiceTypes,
                OpenAI::Beta::BetaToolChoiceFunction,
                OpenAI::Beta::BetaToolChoiceMcp,
                OpenAI::Beta::BetaToolChoiceCustom,
                OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                OpenAI::Beta::BetaToolChoiceApplyPatch,
                OpenAI::Beta::BetaToolChoiceShell
              )
            }

            class BetaSpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                  OpenAI::Internal::AnyHash
                )
              end

              # The tool to call. Always `programmatic_tool_calling`.
              sig { returns(Symbol) }
              attr_accessor :type

              sig do
                params(

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The tool to call. Always `programmatic_tool_calling`.

                type: :programmatic_tool_calling
              )
              end

              sig do
                override.returns(
                  {type: Symbol}
                )
              end
              def to_hash
              end

            end

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::ToolChoice::Variants])
            }
            def self.variants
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
          module Truncation
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::TaggedSymbol)
            DISABLED = T.let(
              :disabled,
              OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate::Truncation::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponsesClientEvent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
