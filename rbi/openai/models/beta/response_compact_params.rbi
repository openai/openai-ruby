# typed: strong

module OpenAI
  module Models

    module Beta

      class ResponseCompactParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::ResponseCompactParams,
            OpenAI::Internal::AnyHash
          )
        end

        # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
        # wide range of models with different capabilities, performance characteristics,
        # and price points. Refer to the
        # [model guide](https://developers.openai.com/api/docs/models) to browse and
        # compare available models.
        #
        # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
        # explicit model ID approved for your project.
        sig { returns(T.nilable(T.any(OpenAI::Beta::ResponseCompactParams::Model::OrSymbol, String))) }
        attr_accessor :model

        # Request level image options.
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Image)) }
        attr_reader :image

        sig { params(image: OpenAI::Beta::ResponseCompactParams::Image::OrHash).void }
        attr_writer :image

        # The input items to compact.
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Input::Variants)) }
        attr_accessor :input

        # A system (or developer) message inserted into the model's context. When used
        # along with `previous_response_id`, the instructions from a previous response
        # will not be carried over to the next response. This makes it simple to swap out
        # system (or developer) messages in new responses.
        sig { returns(T.nilable(String)) }
        attr_accessor :instructions

        # The unique ID of the previous response to the model. Use this to create
        # multi-turn conversations. Learn more about
        # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        # Cannot be used in conjunction with `conversation`.
        sig { returns(T.nilable(String)) }
        attr_accessor :previous_response_id

        # A key to use when reading from or writing to the prompt cache.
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
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions)) }
        attr_reader :prompt_cache_options

        sig {
          params(prompt_cache_options: T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::OrHash)).void
        }
        attr_writer :prompt_cache_options

        # How long to retain a prompt cache entry created by this request.
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::OrSymbol)) }
        attr_accessor :prompt_cache_retention

        # Configuration options for reasoning behavior.
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::OrHash)).void }
        attr_writer :reasoning

        # A stable identifier used for safety monitoring and abuse detection.
        sig { returns(T.nilable(String)) }
        attr_accessor :safety_identifier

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
        sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::ServiceTier::OrSymbol)) }
        attr_accessor :service_tier

        # A list of tools that the model may call while generating the response.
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
        attr_accessor :tools

        sig { returns(T.nilable(T::Array[OpenAI::Beta::ResponseCompactParams::Beta::OrSymbol])) }
        attr_reader :betas

        sig { params(betas: T::Array[OpenAI::Beta::ResponseCompactParams::Beta::OrSymbol]).void }
        attr_writer :betas

        sig do
          params(

            model: T.nilable(T.any(OpenAI::Beta::ResponseCompactParams::Model::OrSymbol, String)),

            image: OpenAI::Beta::ResponseCompactParams::Image::OrHash,

            input: T.nilable(OpenAI::Beta::ResponseCompactParams::Input::Variants),

            instructions: T.nilable(String),

            previous_response_id: T.nilable(String),

            prompt_cache_key: T.nilable(String),

            prompt_cache_options: T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::OrHash),

            prompt_cache_retention: T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::OrSymbol),

            reasoning: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::OrHash),

            safety_identifier: T.nilable(String),

            service_tier: T.nilable(OpenAI::Beta::ResponseCompactParams::ServiceTier::OrSymbol),

            tools: T.nilable(
              T::Array[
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
            ),

            betas: T::Array[OpenAI::Beta::ResponseCompactParams::Beta::OrSymbol],

            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Model ID used to generate the response, like `gpt-6.3-astra`. OpenAI offers a
          # wide range of models with different capabilities, performance characteristics,
          # and price points. Refer to the
          # [model guide](https://developers.openai.com/api/docs/models) to browse and
          # compare available models.
          #
          # For [Daybreak](https://developers.openai.com/api/docs/guides/daybreak), use an
          # explicit model ID approved for your project.
          model:,

          # Request level image options.
          image: nil,

          # The input items to compact.
          input: nil,

          # A system (or developer) message inserted into the model's context. When used
          # along with `previous_response_id`, the instructions from a previous response
          # will not be carried over to the next response. This makes it simple to swap out
          # system (or developer) messages in new responses.
          instructions: nil,

          # The unique ID of the previous response to the model. Use this to create
          # multi-turn conversations. Learn more about
          # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
          # Cannot be used in conjunction with `conversation`.
          previous_response_id: nil,

          # A key to use when reading from or writing to the prompt cache.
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

          # How long to retain a prompt cache entry created by this request.
          prompt_cache_retention: nil,

          # Configuration options for reasoning behavior.
          reasoning: nil,

          # A stable identifier used for safety monitoring and abuse detection.
          safety_identifier: nil,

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
          service_tier: nil,

          # A list of tools that the model may call while generating the response.
          tools: nil,

          betas: nil,

          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              model: T.nilable(T.any(OpenAI::Beta::ResponseCompactParams::Model::OrSymbol, String)),
              image: OpenAI::Beta::ResponseCompactParams::Image,
              input: T.nilable(OpenAI::Beta::ResponseCompactParams::Input::Variants),
              instructions: T.nilable(String),
              previous_response_id: T.nilable(String),
              prompt_cache_key: T.nilable(String),
              prompt_cache_options: T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions),
              prompt_cache_retention: T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::OrSymbol),
              reasoning: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning),
              safety_identifier: T.nilable(String),
              service_tier: T.nilable(OpenAI::Beta::ResponseCompactParams::ServiceTier::OrSymbol),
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
              betas: T::Array[OpenAI::Beta::ResponseCompactParams::Beta::OrSymbol],
              request_options: OpenAI::RequestOptions
            }
          )
        end
        def to_hash
        end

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

          Variants = T.type_alias { T.any(OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol, String) }

          sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Model::Variants]) }
          def self.variants
          end

          TaggedSymbol = T.type_alias do
            T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Model)
          end

          OrSymbol = T.type_alias { T.any(Symbol, String) }

          GPT_6_ASTRA = T.let(:"gpt-6-astra", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_2_ASTRA = T.let(:"gpt-6.2-astra", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_3_ASTRA = T.let(:"gpt-6.3-astra", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_1_SOL = T.let(:"gpt-6.1-sol", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_2_SOL = T.let(:"gpt-6.2-sol", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_1_TERRA = T.let(:"gpt-6.1-terra", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_SOL = T.let(:"gpt-6-sol", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_LUNA = T.let(:"gpt-6-luna", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_6_SOL = T.let(:"gpt-5.6-sol", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_6_TERRA = T.let(:"gpt-5.6-terra", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_6_LUNA = T.let(:"gpt-5.6-luna", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_5 = T.let(:"gpt-5.5", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_5_2026_04_23 = T.let(:"gpt-5.5-2026-04-23", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_4 = T.let(:"gpt-5.4", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_4_MINI = T.let(:"gpt-5.4-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_4_NANO = T.let(:"gpt-5.4-nano", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_4_MINI_2026_03_17 = T.let(
            :"gpt-5.4-mini-2026-03-17",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_4_NANO_2026_03_17 = T.let(
            :"gpt-5.4-nano-2026-03-17",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_3_CHAT_LATEST = T.let(:"gpt-5.3-chat-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2 = T.let(:"gpt-5.2", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2_2025_12_11 = T.let(:"gpt-5.2-2025-12-11", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2_CHAT_LATEST = T.let(:"gpt-5.2-chat-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2_PRO = T.let(:"gpt-5.2-pro", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2_PRO_2025_12_11 = T.let(
            :"gpt-5.2-pro-2025-12-11",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_1 = T.let(:"gpt-5.1", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_1_2025_11_13 = T.let(:"gpt-5.1-2025-11-13", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_1_CODEX = T.let(:"gpt-5.1-codex", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_1_MINI = T.let(:"gpt-5.1-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_1_CHAT_LATEST = T.let(:"gpt-5.1-chat-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5 = T.let(:"gpt-5", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_MINI = T.let(:"gpt-5-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_NANO = T.let(:"gpt-5-nano", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_2025_08_07 = T.let(:"gpt-5-2025-08-07", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_MINI_2025_08_07 = T.let(
            :"gpt-5-mini-2025-08-07",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_NANO_2025_08_07 = T.let(
            :"gpt-5-nano-2025-08-07",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_CHAT_LATEST = T.let(:"gpt-5-chat-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1 = T.let(:"gpt-4.1", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1_MINI = T.let(:"gpt-4.1-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1_NANO = T.let(:"gpt-4.1-nano", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1_2025_04_14 = T.let(:"gpt-4.1-2025-04-14", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1_MINI_2025_04_14 = T.let(
            :"gpt-4.1-mini-2025-04-14",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4_1_NANO_2025_04_14 = T.let(
            :"gpt-4.1-nano-2025-04-14",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          O4_MINI = T.let(:"o4-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O4_MINI_2025_04_16 = T.let(:"o4-mini-2025-04-16", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3 = T.let(:o3, OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_2025_04_16 = T.let(:"o3-2025-04-16", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_MINI = T.let(:"o3-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_MINI_2025_01_31 = T.let(:"o3-mini-2025-01-31", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1 = T.let(:o1, OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_2024_12_17 = T.let(:"o1-2024-12-17", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_PREVIEW = T.let(:"o1-preview", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_PREVIEW_2024_09_12 = T.let(
            :"o1-preview-2024-09-12",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          O1_MINI = T.let(:"o1-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_MINI_2024_09_12 = T.let(:"o1-mini-2024-09-12", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O = T.let(:"gpt-4o", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O_2024_11_20 = T.let(:"gpt-4o-2024-11-20", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O_2024_08_06 = T.let(:"gpt-4o-2024-08-06", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O_2024_05_13 = T.let(:"gpt-4o-2024-05-13", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_AUDIO_MINI = T.let(:"gpt-audio-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_AUDIO_MINI_2025_12_15 = T.let(
            :"gpt-audio-mini-2025-12-15",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_AUDIO_PREVIEW = T.let(
            :"gpt-4o-audio-preview",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_AUDIO_PREVIEW_2024_10_01 = T.let(
            :"gpt-4o-audio-preview-2024-10-01",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_AUDIO_PREVIEW_2024_12_17 = T.let(
            :"gpt-4o-audio-preview-2024-12-17",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_AUDIO_PREVIEW_2025_06_03 = T.let(
            :"gpt-4o-audio-preview-2025-06-03",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_MINI_AUDIO_PREVIEW = T.let(
            :"gpt-4o-mini-audio-preview",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_MINI_AUDIO_PREVIEW_2024_12_17 = T.let(
            :"gpt-4o-mini-audio-preview-2024-12-17",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_SEARCH_PREVIEW = T.let(
            :"gpt-4o-search-preview",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_MINI_SEARCH_PREVIEW = T.let(
            :"gpt-4o-mini-search-preview",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_SEARCH_PREVIEW_2025_03_11 = T.let(
            :"gpt-4o-search-preview-2025-03-11",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4O_MINI_SEARCH_PREVIEW_2025_03_11 = T.let(
            :"gpt-4o-mini-search-preview-2025-03-11",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          CHATGPT_4O_LATEST = T.let(:"chatgpt-4o-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          CODEX_MINI_LATEST = T.let(:"codex-mini-latest", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O_MINI = T.let(:"gpt-4o-mini", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4O_MINI_2024_07_18 = T.let(
            :"gpt-4o-mini-2024-07-18",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4_TURBO = T.let(:"gpt-4-turbo", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_TURBO_2024_04_09 = T.let(
            :"gpt-4-turbo-2024-04-09",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_4_0125_PREVIEW = T.let(:"gpt-4-0125-preview", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_TURBO_PREVIEW = T.let(:"gpt-4-turbo-preview", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_1106_PREVIEW = T.let(:"gpt-4-1106-preview", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4 = T.let(:"gpt-4", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_0314 = T.let(:"gpt-4-0314", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_0613 = T.let(:"gpt-4-0613", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_32K = T.let(:"gpt-4-32k", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_32K_0314 = T.let(:"gpt-4-32k-0314", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_4_32K_0613 = T.let(:"gpt-4-32k-0613", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_3_5_TURBO = T.let(:"gpt-3.5-turbo", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_3_5_TURBO_16K = T.let(:"gpt-3.5-turbo-16k", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_3_5_TURBO_0301 = T.let(:"gpt-3.5-turbo-0301", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_3_5_TURBO_1106 = T.let(:"gpt-3.5-turbo-1106", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_3_5_TURBO_0125 = T.let(:"gpt-3.5-turbo-0125", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_PRO = T.let(:"o1-pro", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O1_PRO_2025_03_19 = T.let(:"o1-pro-2025-03-19", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_PRO = T.let(:"o3-pro", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_PRO_2025_06_10 = T.let(:"o3-pro-2025-06-10", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_DEEP_RESEARCH = T.let(:"o3-deep-research", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          O3_DEEP_RESEARCH_2025_06_26 = T.let(
            :"o3-deep-research-2025-06-26",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          O4_MINI_DEEP_RESEARCH = T.let(
            :"o4-mini-deep-research",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          O4_MINI_DEEP_RESEARCH_2025_06_26 = T.let(
            :"o4-mini-deep-research-2025-06-26",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          COMPUTER_USE_PREVIEW = T.let(
            :"computer-use-preview",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          COMPUTER_USE_PREVIEW_2025_03_11 = T.let(
            :"computer-use-preview-2025-03-11",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_5_PRO = T.let(:"gpt-5.5-pro", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_5_PRO_2026_04_23 = T.let(
            :"gpt-5.5-pro-2026-04-23",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_CODEX = T.let(:"gpt-5-codex", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_PRO = T.let(:"gpt-5-pro", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_5_PRO_2025_10_06 = T.let(
            :"gpt-5-pro-2025-10-06",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_1_CODEX_MAX = T.let(:"gpt-5.1-codex-max", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_DAYBREAK_BLUE_LATEST = T.let(
            :"gpt-daybreak-blue-latest",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_DAYBREAK_RED_LATEST = T.let(
            :"gpt-daybreak-red-latest",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_5_6_CYBER = T.let(:"gpt-5.6-cyber", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_CYBER = T.let(:"gpt-6-cyber", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_2_CYBER = T.let(:"gpt-6.2-cyber", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_ROSALIND_RESEARCH = T.let(
            :"gpt-rosalind-research",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_ROSALIND = T.let(:"gpt-6-rosalind", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_2_ASTRA_LAW = T.let(:"gpt-6.2-astra-law", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_3_ASTRA_LAW = T.let(:"gpt-6.3-astra-law", OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol)
          GPT_6_ASTRA_HEALTHCARE = T.let(
            :"gpt-6-astra-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_1_SOL_HEALTHCARE = T.let(
            :"gpt-6.1-sol-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_2_ASTRA_HEALTHCARE = T.let(
            :"gpt-6.2-astra-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_2_SOL_HEALTHCARE = T.let(
            :"gpt-6.2-sol-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_3_ASTRA_HEALTHCARE = T.let(
            :"gpt-6.3-astra-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_1_TERRA_HEALTHCARE = T.let(
            :"gpt-6.1-terra-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )
          GPT_6_LUNA_HEALTHCARE = T.let(
            :"gpt-6-luna-healthcare",
            OpenAI::Beta::ResponseCompactParams::Model::TaggedSymbol
          )

        end

        class Image < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::ResponseCompactParams::Image,
              OpenAI::Internal::AnyHash
            )
          end

          # Controls image context compression. The default, `auto`, depends on the model,
          # transport, and input. WebSocket and HTTP requests can represent the same tool
          # images differently, reducing prompt cache reuse. When replaying history with the
          # same model, pass the `enabled` or `disabled` value from the earlier response's
          # `image.context_compression` field, if present. Models that don't support
          # compression reject `enabled`.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::OrSymbol)) }
          attr_reader :context_compression

          sig {
            params(context_compression: OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::OrSymbol).void
          }
          attr_writer :context_compression

          # Request level image options.
          sig do
            params(

              context_compression: OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::OrSymbol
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
              {context_compression: OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::OrSymbol}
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
              T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Image::ContextCompression)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::TaggedSymbol)
            ENABLED = T.let(:enabled, OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::TaggedSymbol)
            DISABLED = T.let(:disabled, OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Image::ContextCompression::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        # The input items to compact.
        module Input
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(
              String,
              T::Array[OpenAI::Beta::BetaResponseInputItem::Variants],
              T::Array[OpenAI::Beta::BetaResponseMediaInputItem::Variants]
            )
          }

          sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Input::Variants]) }
          def self.variants
          end

          BetaResponseMediaInputItemArray = T.let(
            OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseMediaInputItem],
            OpenAI::Internal::Type::Converter
          )

        end

        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::ResponseCompactParams::PromptCacheOptions,
              OpenAI::Internal::AnyHash
            )
          end

          # Controls whether OpenAI automatically creates an implicit cache breakpoint.
          # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
          # and writes up to the latest three explicit breakpoints in the request. With
          # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
          # latest four explicit breakpoints. If there are no explicit breakpoints, the
          # request does not use prompt caching.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::OrSymbol)) }
          attr_reader :mode

          sig { params(mode: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::OrSymbol).void }
          attr_writer :mode

          # The minimum lifetime applied to every implicit and explicit cache breakpoint
          # written by the request. Defaults to `30m`, which is currently the only supported
          # value. The backend may retain cache entries for longer.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::OrSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::OrSymbol).void }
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

              mode: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::OrSymbol,

              ttl: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::OrSymbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Controls whether OpenAI automatically creates an implicit cache breakpoint.
            # Defaults to `implicit`. With `implicit`, OpenAI creates one implicit breakpoint
            # and writes up to the latest three explicit breakpoints in the request. With
            # `explicit`, OpenAI does not create an implicit breakpoint and writes up to the
            # latest four explicit breakpoints. If there are no explicit breakpoints, the
            # request does not use prompt caching.
            mode: nil,

            # The minimum lifetime applied to every implicit and explicit cache breakpoint
            # written by the request. Defaults to `30m`, which is currently the only supported
            # value. The backend may retain cache entries for longer.

            ttl: nil
          )
          end

          sig do
            override.returns(
              {
                mode: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::OrSymbol,
                ttl: OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::OrSymbol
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
              T.all(Symbol, OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IMPLICIT = T.let(:implicit, OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::TaggedSymbol)
            EXPLICIT = T.let(:explicit, OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Mode::TaggedSymbol])
            }
            def self.values
            end
          end

          # The minimum lifetime applied to every implicit and explicit cache breakpoint
          # written by the request. Defaults to `30m`, which is currently the only supported
          # value. The backend may retain cache entries for longer.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::PromptCacheOptions::Ttl::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        # How long to retain a prompt cache entry created by this request.
        module PromptCacheRetention
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::PromptCacheRetention) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_MEMORY = T.let(:in_memory, OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::TaggedSymbol)
          PROMPT_CACHE_RETENTION_24H = T.let(
            :"24h",
            OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::TaggedSymbol
          )

          sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::PromptCacheRetention::TaggedSymbol]) }
          def self.values
          end
        end

        class Reasoning < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::ResponseCompactParams::Reasoning,
              OpenAI::Internal::AnyHash
            )
          end

          # Controls which reasoning items are rendered back to the model on later turns. If
          # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
          # model family defaults to `all_turns`; earlier models default to `current_turn`.
          #
          # When returned on a response, this is the effective reasoning context mode used
          # for the response.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Context::OrSymbol)) }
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
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::OrSymbol)) }
          attr_accessor :effort

          # Experimental reasoning capabilities.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental)) }
          attr_reader :experimental

          sig { params(experimental: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::OrHash).void }
          attr_writer :experimental

          # **Deprecated:** use `summary` instead.
          #
          # A summary of the reasoning performed by the model. This can be useful for
          # debugging and understanding the model's reasoning process. One of `auto`,
          # `concise`, or `detailed`.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::OrSymbol)) }
          attr_accessor :generate_summary

          # Controls the reasoning execution mode for the request. Some models support only
          # `standard`. With those models, omit `reasoning.mode` to use the default. See
          # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
          #
          # When returned on a response, this is the effective execution mode.
          sig { returns(T.nilable(T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::OrSymbol))) }
          attr_reader :mode

          sig { params(mode: T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::OrSymbol)).void }
          attr_writer :mode

          # A summary of the reasoning performed by the model. This can be useful for
          # debugging and understanding the model's reasoning process. One of `auto`,
          # `concise`, or `detailed`.
          #
          # Summary formats vary by model. Use `auto` to select the most detailed supported
          # summary.
          sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::OrSymbol)) }
          attr_accessor :summary

          # Configuration options for reasoning behavior.
          sig do
            params(

              context: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Context::OrSymbol),

              effort: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::OrSymbol),

              experimental: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::OrHash,

              generate_summary: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::OrSymbol),

              mode: T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::OrSymbol),

              summary: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::OrSymbol)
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
                context: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Context::OrSymbol),
                effort: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::OrSymbol),
                experimental: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental,
                generate_summary: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::OrSymbol),
                mode: T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::OrSymbol),
                summary: T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::OrSymbol)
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

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::Context) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::ResponseCompactParams::Reasoning::Context::TaggedSymbol)
            CURRENT_TURN = T.let(:current_turn, OpenAI::Beta::ResponseCompactParams::Reasoning::Context::TaggedSymbol)
            ALL_TURNS = T.let(:all_turns, OpenAI::Beta::ResponseCompactParams::Reasoning::Context::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Reasoning::Context::TaggedSymbol]) }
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

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE = T.let(:none, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            MINIMAL = T.let(:minimal, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            LOW = T.let(:low, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            XHIGH = T.let(:xhigh, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)
            MAX = T.let(:max, OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Reasoning::Effort::TaggedSymbol]) }
            def self.values
            end
          end

          class Experimental < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental,
                OpenAI::Internal::AnyHash
              )
            end

            # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            # instructions keep the existing deadline. A new user turn after a final answer
            # starts another 24 hours.
            sig { returns(T.nilable(OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent)) }
            attr_reader :persistent

            sig {
              params(persistent: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::OrHash).void
            }
            attr_writer :persistent

            # Experimental reasoning capabilities.
            sig do
              params(

                persistent: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::OrHash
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
                {persistent: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent}
              )
            end
            def to_hash
            end

            class Persistent < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent,
                  OpenAI::Internal::AnyHash
                )
              end

              # Allow up to 24 hours for the turn, including time spent waiting for tools. The
              # `reasoning_deadline` item records the exact UTC cutoff.
              sig {
                returns(OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol)
              }
              attr_accessor :deadline

              # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              # instructions keep the existing deadline. A new user turn after a final answer
              # starts another 24 hours.
              sig do
                params(

                  deadline: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol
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
                    deadline: OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol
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
                  T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DEADLINE_24H = T.let(
                  :"24h",
                  OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Beta::ResponseCompactParams::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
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
              T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::TaggedSymbol)
            CONCISE = T.let(:concise, OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::TaggedSymbol)
            DETAILED = T.let(:detailed, OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Reasoning::GenerateSummary::TaggedSymbol])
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
              T.any(String, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::TaggedSymbol)
            }

            sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STANDARD = T.let(:standard, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::TaggedSymbol)
            PRO = T.let(:pro, OpenAI::Beta::ResponseCompactParams::Reasoning::Mode::TaggedSymbol)

          end

          # A summary of the reasoning performed by the model. This can be useful for
          # debugging and understanding the model's reasoning process. One of `auto`,
          # `concise`, or `detailed`.
          #
          # Summary formats vary by model. Use `auto` to select the most detailed supported
          # summary.
          module Summary
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Reasoning::Summary) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::TaggedSymbol)
            CONCISE = T.let(:concise, OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::TaggedSymbol)
            DETAILED = T.let(:detailed, OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Reasoning::Summary::TaggedSymbol]) }
            def self.values
            end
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::ServiceTier) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO = T.let(:auto, OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol)
          DEFAULT = T.let(:default, OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol)
          FAST = T.let(:fast, OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol)
          FLEX = T.let(:flex, OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol)
          PRIORITY = T.let(:priority, OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::ServiceTier::TaggedSymbol]) }
          def self.values
          end
        end

        module Beta
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::ResponseCompactParams::Beta) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          RESPONSES_MULTI_AGENT_V1 = T.let(
            :"responses_multi_agent=v1",
            OpenAI::Beta::ResponseCompactParams::Beta::TaggedSymbol
          )

          sig { override.returns(T::Array[OpenAI::Beta::ResponseCompactParams::Beta::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
