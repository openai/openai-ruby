# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseCreateParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseCreateParams,
            OpenAI::Internal::AnyHash
          )
        end

        # Domain-specific access programs to use for this request.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::AccessPrograms)) }
        attr_reader :access_programs

        sig { params(access_programs: OpenAI::Responses::ResponseCreateParams::AccessPrograms::OrHash).void }
        attr_writer :access_programs

        # Whether to run the model response in the background.
        # [Learn more](https://developers.openai.com/api/docs/guides/background).
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :background

        # Options for background execution on HTTP requests. The `2h` and `8h` completion
        # windows require `background: true`, Standard processing, and `stream: false` or
        # omitted.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::BackgroundOptions)) }
        attr_reader :background_options

        sig { params(background_options: OpenAI::Responses::ResponseCreateParams::BackgroundOptions::OrHash).void }
        attr_writer :background_options

        # Context management configuration for this request.
        sig { returns(T.nilable(T::Array[OpenAI::Responses::ResponseCreateParams::ContextManagement])) }
        attr_accessor :context_management

        # The conversation that this response belongs to. Items from this conversation are
        # prepended to `input_items` for this response request. Input items and output
        # items from this response are automatically added to this conversation after this
        # response completes.
        sig { returns(T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam))) }
        attr_accessor :conversation

        # Request level image options.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Image)) }
        attr_reader :image

        sig { params(image: OpenAI::Responses::ResponseCreateParams::Image::OrHash).void }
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
        sig { returns(T.nilable(T::Array[OpenAI::Responses::ResponseIncludable::OrSymbol])) }
        attr_accessor :include

        # Text, image, file, audio, or video inputs used to generate a response. You can
        # include audio in user messages and in function and custom tool outputs. For each
        # `input_audio` part, supply exactly one of `audio_url` (a base64 data URL) or
        # `file_id` (an uploaded audio file). Remote audio URLs are not supported. For
        # video, set the same `execution` on `video_read` and each new
        # `input_video_reference`. Use `file_id` for server execution or `video_id` for
        # client execution.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Input::Variants)) }
        attr_reader :input

        sig { params(input: OpenAI::Responses::ResponseCreateParams::Input::Variants).void }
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
          returns(
            T.nilable(T.any(String, OpenAI::ChatModel::OrSymbol, OpenAI::ResponsesModel::ResponsesOnlyModel::OrSymbol))
          )
        }
        attr_reader :model

        sig {
          params(
            model: T.any(String, OpenAI::ChatModel::OrSymbol, OpenAI::ResponsesModel::ResponsesOnlyModel::OrSymbol)
          )
            .void
        }
        attr_writer :model

        # Configuration for running moderation on the input and output of this response.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation)) }
        attr_reader :moderation

        sig { params(moderation: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::OrHash)).void }
        attr_writer :moderation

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
        sig { returns(T.nilable(OpenAI::Responses::ResponsePrompt)) }
        attr_reader :prompt

        sig { params(prompt: T.nilable(OpenAI::Responses::ResponsePrompt::OrHash)).void }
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
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheOptions)) }
        attr_reader :prompt_cache_options

        sig { params(prompt_cache_options: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::OrHash).void }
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
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::OrSymbol)) }
        attr_accessor :prompt_cache_retention

        # Configuration options for
        # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        sig { returns(T.nilable(OpenAI::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: T.nilable(OpenAI::Reasoning::OrHash)).void }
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
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::ServiceTier::OrSymbol)) }
        attr_accessor :service_tier

        # Routing for customer-hosted PSP storage.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::StorageRouting)) }
        attr_reader :storage_routing

        sig {
          params(storage_routing: T.nilable(OpenAI::Responses::ResponseCreateParams::StorageRouting::OrHash)).void
        }
        attr_writer :storage_routing

        # Whether to store the generated model response for later retrieval via API.
        # Defaults to true when omitted. If set to true, response data will be stored for
        # at least 30 days, subject to the
        # [data retention exceptions](https://developers.openai.com/api/docs/guides/your-data#v1responses).
        sig { returns(T.nilable(T::Boolean)) }
        attr_accessor :store

        # Options for streaming responses. Only set this when you set `stream: true`.
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::StreamOptions)) }
        attr_reader :stream_options

        sig { params(stream_options: T.nilable(OpenAI::Responses::ResponseCreateParams::StreamOptions::OrHash)).void }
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
        sig { returns(T.nilable(OpenAI::Responses::ResponseTextConfig)) }
        attr_reader :text

        sig {
          params(
            text: T.any(OpenAI::Responses::ResponseTextConfig::OrHash, OpenAI::StructuredOutput::JsonSchemaConverter)
          )
            .void
        }
        attr_writer :text

        # How the model should select which tool (or tools) to use when generating a
        # response. See the `tools` parameter to see how to specify which tools the model
        # can call.
        sig {
          returns(
            T.nilable(
              T.any(
                OpenAI::Responses::ToolChoiceOptions::OrSymbol,
                OpenAI::Responses::ToolChoiceAllowed,
                OpenAI::Responses::ToolChoiceTypes,
                OpenAI::Responses::ToolChoiceFunction,
                OpenAI::Responses::ToolChoiceMcp,
                OpenAI::Responses::ToolChoiceCustom,
                OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam,
                OpenAI::Responses::ToolChoiceApplyPatch,
                OpenAI::Responses::ToolChoiceShell
              )
            )
          )
        }
        attr_reader :tool_choice

        sig {
          params(
            tool_choice: T.any(
              OpenAI::Responses::ToolChoiceOptions::OrSymbol,
              OpenAI::Responses::ToolChoiceAllowed::OrHash,
              OpenAI::Responses::ToolChoiceTypes::OrHash,
              OpenAI::Responses::ToolChoiceFunction::OrHash,
              OpenAI::Responses::ToolChoiceMcp::OrHash,
              OpenAI::Responses::ToolChoiceCustom::OrHash,
              OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam::OrHash,
              OpenAI::Responses::ToolChoiceApplyPatch::OrHash,
              OpenAI::Responses::ToolChoiceShell::OrHash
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
                  OpenAI::Responses::FunctionTool,
                  OpenAI::Responses::FileSearchTool,
                  OpenAI::Responses::ComputerTool,
                  OpenAI::Responses::ComputerUsePreviewTool,
                  OpenAI::Responses::Tool::Mcp,
                  OpenAI::Responses::Tool::CodeInterpreter,
                  OpenAI::Responses::ClockTool,
                  OpenAI::Responses::Tool::ProgrammaticToolCalling,
                  OpenAI::Responses::Tool::ImageGeneration,
                  OpenAI::Responses::Tool::LocalShell,
                  OpenAI::Responses::FunctionShellTool,
                  OpenAI::Responses::CustomTool,
                  OpenAI::Responses::NamespaceTool,
                  OpenAI::Responses::ToolSearchTool,
                  OpenAI::Responses::ApplyPatchTool,
                  OpenAI::Responses::ResponseVideoReadTool,
                  OpenAI::Responses::WebSearchTool,
                  OpenAI::Responses::WebSearchPreviewTool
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
                OpenAI::Responses::FunctionTool::OrHash,
                OpenAI::Responses::FileSearchTool::OrHash,
                OpenAI::Responses::ComputerTool::OrHash,
                OpenAI::Responses::ComputerUsePreviewTool::OrHash,
                OpenAI::Responses::Tool::Mcp::OrHash,
                OpenAI::Responses::Tool::CodeInterpreter::OrHash,
                OpenAI::Responses::ClockTool::OrHash,
                OpenAI::Responses::Tool::ProgrammaticToolCalling::OrHash,
                OpenAI::Responses::Tool::ImageGeneration::OrHash,
                OpenAI::Responses::Tool::LocalShell::OrHash,
                OpenAI::Responses::FunctionShellTool::OrHash,
                OpenAI::Responses::CustomTool::OrHash,
                OpenAI::Responses::NamespaceTool::OrHash,
                OpenAI::Responses::ToolSearchTool::OrHash,
                OpenAI::Responses::ApplyPatchTool::OrHash,
                OpenAI::Responses::ResponseVideoReadTool::OrHash,
                OpenAI::Responses::WebSearchTool::OrHash,
                OpenAI::Responses::WebSearchPreviewTool::OrHash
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
        sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Truncation::OrSymbol)) }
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

        sig do
          params(

            access_programs: OpenAI::Responses::ResponseCreateParams::AccessPrograms::OrHash,

            background: T.nilable(T::Boolean),

            background_options: OpenAI::Responses::ResponseCreateParams::BackgroundOptions::OrHash,

            context_management: T.nilable(T::Array[OpenAI::Responses::ResponseCreateParams::ContextManagement::OrHash]),

            conversation: T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam::OrHash)),

            image: OpenAI::Responses::ResponseCreateParams::Image::OrHash,

            include: T.nilable(T::Array[OpenAI::Responses::ResponseIncludable::OrSymbol]),

            input: OpenAI::Responses::ResponseCreateParams::Input::Variants,

            instructions: T.nilable(String),

            max_output_tokens: T.nilable(Integer),

            max_tool_calls: T.nilable(Integer),

            metadata: T.nilable(T::Hash[Symbol, String]),

            model: T.any(String, OpenAI::ChatModel::OrSymbol, OpenAI::ResponsesModel::ResponsesOnlyModel::OrSymbol),

            moderation: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::OrHash),

            parallel_tool_calls: T.nilable(T::Boolean),

            previous_response_id: T.nilable(String),

            prompt: T.nilable(OpenAI::Responses::ResponsePrompt::OrHash),

            prompt_cache_key: T.nilable(String),

            prompt_cache_options: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::OrHash,

            prompt_cache_retention: T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::OrSymbol),

            reasoning: T.nilable(OpenAI::Reasoning::OrHash),

            safety_identifier: T.nilable(String),

            service_tier: T.nilable(OpenAI::Responses::ResponseCreateParams::ServiceTier::OrSymbol),

            storage_routing: T.nilable(OpenAI::Responses::ResponseCreateParams::StorageRouting::OrHash),

            store: T.nilable(T::Boolean),

            stream_options: T.nilable(OpenAI::Responses::ResponseCreateParams::StreamOptions::OrHash),

            temperature: T.nilable(Float),

            text: OpenAI::Responses::ResponseTextConfig::OrHash,

            tool_choice: T.any(
              OpenAI::Responses::ToolChoiceOptions::OrSymbol,
              OpenAI::Responses::ToolChoiceAllowed::OrHash,
              OpenAI::Responses::ToolChoiceTypes::OrHash,
              OpenAI::Responses::ToolChoiceFunction::OrHash,
              OpenAI::Responses::ToolChoiceMcp::OrHash,
              OpenAI::Responses::ToolChoiceCustom::OrHash,
              OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam::OrHash,
              OpenAI::Responses::ToolChoiceApplyPatch::OrHash,
              OpenAI::Responses::ToolChoiceShell::OrHash
            ),

            tools: T::Array[
              T.any(
                OpenAI::Responses::FunctionTool::OrHash,
                OpenAI::Responses::FileSearchTool::OrHash,
                OpenAI::Responses::ComputerTool::OrHash,
                OpenAI::Responses::ComputerUsePreviewTool::OrHash,
                OpenAI::Responses::Tool::Mcp::OrHash,
                OpenAI::Responses::Tool::CodeInterpreter::OrHash,
                OpenAI::Responses::ClockTool::OrHash,
                OpenAI::Responses::Tool::ProgrammaticToolCalling::OrHash,
                OpenAI::Responses::Tool::ImageGeneration::OrHash,
                OpenAI::Responses::Tool::LocalShell::OrHash,
                OpenAI::Responses::FunctionShellTool::OrHash,
                OpenAI::Responses::CustomTool::OrHash,
                OpenAI::Responses::NamespaceTool::OrHash,
                OpenAI::Responses::ToolSearchTool::OrHash,
                OpenAI::Responses::ApplyPatchTool::OrHash,
                OpenAI::Responses::ResponseVideoReadTool::OrHash,
                OpenAI::Responses::WebSearchTool::OrHash,
                OpenAI::Responses::WebSearchPreviewTool::OrHash
              )
            ],

            top_logprobs: T.nilable(Integer),

            top_p: T.nilable(Float),

            truncation: T.nilable(OpenAI::Responses::ResponseCreateParams::Truncation::OrSymbol),

            user: String,

            request_options: OpenAI::RequestOptions::OrHash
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

          # Text, image, file, audio, or video inputs used to generate a response. You can
          # include audio in user messages and in function and custom tool outputs. For each
          # `input_audio` part, supply exactly one of `audio_url` (a base64 data URL) or
          # `file_id` (an uploaded audio file). Remote audio URLs are not supported. For
          # video, set the same `execution` on `video_read` and each new
          # `input_video_reference`. Use `file_id` for server execution or `video_id` for
          # client execution.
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

          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              access_programs: OpenAI::Responses::ResponseCreateParams::AccessPrograms,
              background: T.nilable(T::Boolean),
              background_options: OpenAI::Responses::ResponseCreateParams::BackgroundOptions,
              context_management: T.nilable(T::Array[OpenAI::Responses::ResponseCreateParams::ContextManagement]),
              conversation: T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam)),
              image: OpenAI::Responses::ResponseCreateParams::Image,
              include: T.nilable(T::Array[OpenAI::Responses::ResponseIncludable::OrSymbol]),
              input: OpenAI::Responses::ResponseCreateParams::Input::Variants,
              instructions: T.nilable(String),
              max_output_tokens: T.nilable(Integer),
              max_tool_calls: T.nilable(Integer),
              metadata: T.nilable(T::Hash[Symbol, String]),
              model: T.any(String, OpenAI::ChatModel::OrSymbol, OpenAI::ResponsesModel::ResponsesOnlyModel::OrSymbol),
              moderation: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation),
              parallel_tool_calls: T.nilable(T::Boolean),
              previous_response_id: T.nilable(String),
              prompt: T.nilable(OpenAI::Responses::ResponsePrompt),
              prompt_cache_key: T.nilable(String),
              prompt_cache_options: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions,
              prompt_cache_retention: T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::OrSymbol),
              reasoning: T.nilable(OpenAI::Reasoning),
              safety_identifier: T.nilable(String),
              service_tier: T.nilable(OpenAI::Responses::ResponseCreateParams::ServiceTier::OrSymbol),
              storage_routing: T.nilable(OpenAI::Responses::ResponseCreateParams::StorageRouting),
              store: T.nilable(T::Boolean),
              stream_options: T.nilable(OpenAI::Responses::ResponseCreateParams::StreamOptions),
              temperature: T.nilable(Float),
              text: OpenAI::Responses::ResponseTextConfig,
              tool_choice: T.any(
                OpenAI::Responses::ToolChoiceOptions::OrSymbol,
                OpenAI::Responses::ToolChoiceAllowed,
                OpenAI::Responses::ToolChoiceTypes,
                OpenAI::Responses::ToolChoiceFunction,
                OpenAI::Responses::ToolChoiceMcp,
                OpenAI::Responses::ToolChoiceCustom,
                OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam,
                OpenAI::Responses::ToolChoiceApplyPatch,
                OpenAI::Responses::ToolChoiceShell
              ),
              tools: T::Array[
                T.any(
                  OpenAI::Responses::FunctionTool,
                  OpenAI::Responses::FileSearchTool,
                  OpenAI::Responses::ComputerTool,
                  OpenAI::Responses::ComputerUsePreviewTool,
                  OpenAI::Responses::Tool::Mcp,
                  OpenAI::Responses::Tool::CodeInterpreter,
                  OpenAI::Responses::ClockTool,
                  OpenAI::Responses::Tool::ProgrammaticToolCalling,
                  OpenAI::Responses::Tool::ImageGeneration,
                  OpenAI::Responses::Tool::LocalShell,
                  OpenAI::Responses::FunctionShellTool,
                  OpenAI::Responses::CustomTool,
                  OpenAI::Responses::NamespaceTool,
                  OpenAI::Responses::ToolSearchTool,
                  OpenAI::Responses::ApplyPatchTool,
                  OpenAI::Responses::ResponseVideoReadTool,
                  OpenAI::Responses::WebSearchTool,
                  OpenAI::Responses::WebSearchPreviewTool
                )
              ],
              top_logprobs: T.nilable(Integer),
              top_p: T.nilable(Float),
              truncation: T.nilable(OpenAI::Responses::ResponseCreateParams::Truncation::OrSymbol),
              user: String,
              request_options: OpenAI::RequestOptions
            }
          )
        end
        def to_hash
        end

        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::AccessPrograms,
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
          sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::OrSymbol)) }
          attr_reader :cyber

          sig { params(cyber: OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::OrSymbol).void }
          attr_writer :cyber

          # Domain-specific access programs to use for this request.
          sig do
            params(

              cyber: OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::OrSymbol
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
              {cyber: OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::OrSymbol}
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
              T.all(Symbol, OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STANDARD = T.let(:standard, OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::TaggedSymbol)
            DAYBREAK_BLUE = T.let(
              :daybreak_blue,
              OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::TaggedSymbol
            )
            DAYBREAK_RED = T.let(
              :daybreak_red,
              OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::AccessPrograms::Cyber::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        class BackgroundOptions < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::BackgroundOptions,
              OpenAI::Internal::AnyHash
            )
          end

          # The completion window for background execution. Defaults to `soonest`; `2h` and
          # `8h` select discounted background execution.
          sig {
            returns(T.nilable(OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::OrSymbol))
          }
          attr_reader :completion_window

          sig {
            params(
              completion_window: OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::OrSymbol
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

              completion_window: OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::OrSymbol,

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
                completion_window: OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::OrSymbol,
                continuation_id: String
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
              T.all(Symbol, OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SOONEST = T.let(
              :soonest,
              OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::TaggedSymbol
            )
            COMPLETION_WINDOW_2H = T.let(
              :"2h",
              OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::TaggedSymbol
            )
            COMPLETION_WINDOW_8H = T.let(
              :"8h",
              OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseCreateParams::BackgroundOptions::CompletionWindow::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

        class ContextManagement < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::ContextManagement,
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

          Variants = T.type_alias { T.any(String, OpenAI::Responses::ResponseConversationParam) }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::Conversation::Variants]) }
          def self.variants
          end

        end

        class Image < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::Image,
              OpenAI::Internal::AnyHash
            )
          end

          # Controls image context compression. The default, `auto`, depends on the model,
          # transport, and input. WebSocket and HTTP requests can represent the same tool
          # images differently, reducing prompt cache reuse. When replaying history with the
          # same model, pass the `enabled` or `disabled` value from the earlier response's
          # `image.context_compression` field, if present. Models that don't support
          # compression reject `enabled`.
          sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::OrSymbol)) }
          attr_reader :context_compression

          sig {
            params(context_compression: OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::OrSymbol)
              .void
          }
          attr_writer :context_compression

          # Request level image options.
          sig do
            params(

              context_compression: OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::OrSymbol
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
              {context_compression: OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::OrSymbol}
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
              T.all(Symbol, OpenAI::Responses::ResponseCreateParams::Image::ContextCompression)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::TaggedSymbol)
            ENABLED = T.let(:enabled, OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::TaggedSymbol)
            DISABLED = T.let(
              :disabled,
              OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseCreateParams::Image::ContextCompression::TaggedSymbol]
              )
            }
            def self.values
            end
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

          Variants = T.type_alias {
            T.any(
              String,
              T::Array[OpenAI::Responses::ResponseInputItem::Variants],
              T::Array[OpenAI::Responses::ResponseMediaInputItem::Variants]
            )
          }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::Input::Variants]) }
          def self.variants
          end

          ResponseMediaInputItemArray = T.let(
            OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseMediaInputItem],
            OpenAI::Internal::Type::Converter
          )

        end

        class Moderation < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::Moderation,
              OpenAI::Internal::AnyHash
            )
          end

          # The moderation model to use for moderated completions, e.g.
          # 'omni-moderation-latest'.
          sig { returns(String) }
          attr_accessor :model

          # The policy to apply to moderated response input and output.
          sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy)) }
          attr_reader :policy

          sig { params(policy: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::OrHash)).void }
          attr_writer :policy

          # Configuration for running moderation on the input and output of this response.
          sig do
            params(

              model: String,

              policy: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::OrHash)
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
              {model: String, policy: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy)}
            )
          end
          def to_hash
          end

          class Policy < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseCreateParams::Moderation::Policy,
                OpenAI::Internal::AnyHash
              )
            end

            # The moderation policy for the response input.
            sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input)) }
            attr_reader :input

            sig {
              params(input: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::OrHash)).void
            }
            attr_writer :input

            # The moderation policy for the response output.
            sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output)) }
            attr_reader :output

            sig {
              params(output: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::OrHash))
                .void
            }
            attr_writer :output

            # The policy to apply to moderated response input and output.
            sig do
              params(

                input: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::OrHash),

                output: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::OrHash)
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
                  input: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input),
                  output: T.nilable(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output)
                }
              )
            end
            def to_hash
            end

            class Input < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::OrSymbol) }
              attr_accessor :mode

              # The moderation policy for the response input.
              sig do
                params(

                  mode: OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::OrSymbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                mode:
              )
              end

              sig do
                override.returns(
                  {mode: OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::OrSymbol}
                )
              end
              def to_hash
              end

              module Mode
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SCORE = T.let(
                  :score,
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::TaggedSymbol
                )
                BLOCK = T.let(
                  :block,
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Input::Mode::TaggedSymbol]
                  )
                }
                def self.values
                end
              end
            end

            class Output < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::OrSymbol) }
              attr_accessor :mode

              # The moderation policy for the response output.
              sig do
                params(

                  mode: OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::OrSymbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                mode:
              )
              end

              sig do
                override.returns(
                  {mode: OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::OrSymbol}
                )
              end
              def to_hash
              end

              module Mode
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SCORE = T.let(
                  :score,
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::TaggedSymbol
                )
                BLOCK = T.let(
                  :block,
                  OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[OpenAI::Responses::ResponseCreateParams::Moderation::Policy::Output::Mode::TaggedSymbol]
                  )
                }
                def self.values
                end
              end
            end
          end
        end

        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::PromptCacheOptions,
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
          sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::OrSymbol)) }
          attr_reader :mode

          sig { params(mode: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::OrSymbol).void }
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
          sig { returns(T.nilable(OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::OrSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::OrSymbol).void }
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

              mode: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::OrSymbol,

              prewarm: T::Boolean,

              ttl: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::OrSymbol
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
                mode: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::OrSymbol,
                prewarm: T::Boolean,
                ttl: OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::OrSymbol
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
              T.all(Symbol, OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IMPLICIT = T.let(:implicit, OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::TaggedSymbol)
            EXPLICIT = T.let(:explicit, OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Mode::TaggedSymbol]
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
              T.all(Symbol, OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::PromptCacheOptions::Ttl::TaggedSymbol])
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseCreateParams::PromptCacheRetention) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_MEMORY = T.let(:in_memory, OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::TaggedSymbol)
          PROMPT_CACHE_RETENTION_24H = T.let(
            :"24h",
            OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::TaggedSymbol
          )

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::PromptCacheRetention::TaggedSymbol])
          }
          def self.values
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseCreateParams::ServiceTier) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO = T.let(:auto, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          DEFAULT = T.let(:default, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          FLEX = T.let(:flex, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          SCALE = T.let(:scale, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          PRIORITY = T.let(:priority, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          FAST = T.let(:fast, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)
          ULTRAFAST = T.let(:ultrafast, OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::ServiceTier::TaggedSymbol]) }
          def self.values
          end
        end

        class StorageRouting < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseCreateParams::StorageRouting,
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
              OpenAI::Responses::ResponseCreateParams::StreamOptions,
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
              {include_obfuscation: T::Boolean}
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
              OpenAI::Responses::ToolChoiceOptions::TaggedSymbol,
              OpenAI::Responses::ToolChoiceAllowed,
              OpenAI::Responses::ToolChoiceTypes,
              OpenAI::Responses::ToolChoiceFunction,
              OpenAI::Responses::ToolChoiceMcp,
              OpenAI::Responses::ToolChoiceCustom,
              OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam,
              OpenAI::Responses::ToolChoiceApplyPatch,
              OpenAI::Responses::ToolChoiceShell
            )
          }

          class SpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseCreateParams::ToolChoice::SpecificProgrammaticToolCallingParam,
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

          sig { override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::ToolChoice::Variants]) }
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseCreateParams::Truncation) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO = T.let(:auto, OpenAI::Responses::ResponseCreateParams::Truncation::TaggedSymbol)
          DISABLED = T.let(:disabled, OpenAI::Responses::ResponseCreateParams::Truncation::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseCreateParams::Truncation::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
