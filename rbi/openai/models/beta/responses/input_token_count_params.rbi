# typed: strong

module OpenAI
  module Models

    module Beta

      module Responses

        class InputTokenCountParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::Responses::InputTokenCountParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Access-program settings to use when counting input tokens.
          sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::OrHash)) }
          attr_reader :access_programs

          sig { params(access_programs: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::OrHash).void }
          attr_writer :access_programs

          # The conversation that this response belongs to. Items from this conversation are
          # prepended to `input_items` for this response request. Input items and output
          # items from this response are automatically added to this conversation after this
          # response completes.
          sig { returns(T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam))) }
          attr_accessor :conversation

          # The input items to count.
          sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Input::Variants)) }
          attr_accessor :input

          # A system (or developer) message inserted into the model's context. When used
          # along with `previous_response_id`, the instructions from a previous response
          # will not be carried over to the next response. This makes it simple to swap out
          # system (or developer) messages in new responses.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Use the same model ID as in your Responses request. OpenAI offers a wide range
          # of models with different capabilities, performance characteristics, and price
          # points. Refer to the
          # [model guide](https://developers.openai.com/api/docs/models) to browse and
          # compare available models.
          sig { returns(T.nilable(String)) }
          attr_accessor :model

          # Whether to allow the model to run tool calls in parallel.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :parallel_tool_calls

          # A model-owned style preset to apply to this request. Omit this parameter to use
          # the model's default style. Supported values may expand over time. Values must be
          # at most 64 characters.
          sig {
            returns(T.nilable(T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Personality::OrSymbol)))
          }
          attr_reader :personality

          sig {
            params(personality: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Personality::OrSymbol))
              .void
          }
          attr_writer :personality

          # The unique ID of the previous response to the model. Use this to create
          # multi-turn conversations. Learn more about
          # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
          # Cannot be used in conjunction with `conversation`.
          sig { returns(T.nilable(String)) }
          attr_accessor :previous_response_id

          # Configuration options for
          # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
          sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning)) }
          attr_reader :reasoning

          sig { params(reasoning: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::OrHash)).void }
          attr_writer :reasoning

          # Configuration options for a text response from the model. Can be plain text or
          # structured JSON data. Learn more:
          #
          # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
          # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
          sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text)) }
          attr_reader :text

          sig { params(text: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text::OrHash)).void }
          attr_writer :text

          # Controls which tool the model should use, if any.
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
                  OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                  OpenAI::Beta::BetaToolChoiceApplyPatch,
                  OpenAI::Beta::BetaToolChoiceShell
                )
              )
            )
          }
          attr_accessor :tool_choice

          # An array of tools the model may call while generating a response. You can
          # specify which tool to use by setting the `tool_choice` parameter.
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
                    OpenAI::Beta::BetaWebSearchTool,
                    OpenAI::Beta::BetaWebSearchPreviewTool
                  )
                ]
              )
            )
          }
          attr_accessor :tools

          # The truncation strategy to use for the model response.
          #
          # - `auto`: If the input to this Response exceeds the model's context window size,
          #   the model will truncate the response to fit the context window by dropping
          #   items from the beginning of the conversation. On some models, trimming can
          #   begin earlier because the API subtracts the model's maximum output allowance
          #   from its input limit before counting tokens.
          # - `disabled` (default): If the input size will exceed the context window size
          #   for a model, the request will fail with a 400 error.
          sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Truncation::OrSymbol)) }
          attr_reader :truncation

          sig { params(truncation: OpenAI::Beta::Responses::InputTokenCountParams::Truncation::OrSymbol).void }
          attr_writer :truncation

          sig { returns(T.nilable(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Beta::OrSymbol])) }
          attr_reader :betas

          sig { params(betas: T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Beta::OrSymbol]).void }
          attr_writer :betas

          sig do
            params(

              access_programs: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::OrHash,

              conversation: T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam::OrHash)),

              input: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Input::Variants),

              instructions: T.nilable(String),

              model: T.nilable(String),

              parallel_tool_calls: T.nilable(T::Boolean),

              personality: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Personality::OrSymbol),

              previous_response_id: T.nilable(String),

              reasoning: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::OrHash),

              text: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text::OrHash),

              tool_choice: T.nilable(
                T.any(
                  OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                  OpenAI::Beta::BetaToolChoiceAllowed::OrHash,
                  OpenAI::Beta::BetaToolChoiceTypes::OrHash,
                  OpenAI::Beta::BetaToolChoiceFunction::OrHash,
                  OpenAI::Beta::BetaToolChoiceMcp::OrHash,
                  OpenAI::Beta::BetaToolChoiceCustom::OrHash,
                  OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::BetaSpecificProgrammaticToolCallingParam::OrHash,
                  OpenAI::Beta::BetaToolChoiceApplyPatch::OrHash,
                  OpenAI::Beta::BetaToolChoiceShell::OrHash
                )
              ),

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
                    OpenAI::Beta::BetaWebSearchTool::OrHash,
                    OpenAI::Beta::BetaWebSearchPreviewTool::OrHash
                  )
                ]
              ),

              truncation: OpenAI::Beta::Responses::InputTokenCountParams::Truncation::OrSymbol,

              betas: T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Beta::OrSymbol],

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Access-program settings to use when counting input tokens.
            access_programs: nil,

            # The conversation that this response belongs to. Items from this conversation are
            # prepended to `input_items` for this response request. Input items and output
            # items from this response are automatically added to this conversation after this
            # response completes.
            conversation: nil,

            # The input items to count.
            input: nil,

            # A system (or developer) message inserted into the model's context. When used
            # along with `previous_response_id`, the instructions from a previous response
            # will not be carried over to the next response. This makes it simple to swap out
            # system (or developer) messages in new responses.
            instructions: nil,

            # Use the same model ID as in your Responses request. OpenAI offers a wide range
            # of models with different capabilities, performance characteristics, and price
            # points. Refer to the
            # [model guide](https://developers.openai.com/api/docs/models) to browse and
            # compare available models.
            model: nil,

            # Whether to allow the model to run tool calls in parallel.
            parallel_tool_calls: nil,

            # A model-owned style preset to apply to this request. Omit this parameter to use
            # the model's default style. Supported values may expand over time. Values must be
            # at most 64 characters.
            personality: nil,

            # The unique ID of the previous response to the model. Use this to create
            # multi-turn conversations. Learn more about
            # [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
            # Cannot be used in conjunction with `conversation`.
            previous_response_id: nil,

            # Configuration options for
            # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
            reasoning: nil,

            # Configuration options for a text response from the model. Can be plain text or
            # structured JSON data. Learn more:
            #
            # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
            # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
            text: nil,

            # Controls which tool the model should use, if any.
            tool_choice: nil,

            # An array of tools the model may call while generating a response. You can
            # specify which tool to use by setting the `tool_choice` parameter.
            tools: nil,

            # The truncation strategy to use for the model response.
            #
            # - `auto`: If the input to this Response exceeds the model's context window size,
            #   the model will truncate the response to fit the context window by dropping
            #   items from the beginning of the conversation. On some models, trimming can
            #   begin earlier because the API subtracts the model's maximum output allowance
            #   from its input limit before counting tokens.
            # - `disabled` (default): If the input size will exceed the context window size
            #   for a model, the request will fail with a 400 error.
            truncation: nil,

            betas: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                access_programs: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::OrHash,
                conversation: T.nilable(T.any(String, OpenAI::Beta::BetaResponseConversationParam)),
                input: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Input::Variants),
                instructions: T.nilable(String),
                model: T.nilable(String),
                parallel_tool_calls: T.nilable(T::Boolean),
                personality: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Personality::OrSymbol),
                previous_response_id: T.nilable(String),
                reasoning: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning),
                text: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text),
                tool_choice: T.nilable(
                  T.any(
                    OpenAI::Beta::BetaToolChoiceOptions::OrSymbol,
                    OpenAI::Beta::BetaToolChoiceAllowed,
                    OpenAI::Beta::BetaToolChoiceTypes,
                    OpenAI::Beta::BetaToolChoiceFunction,
                    OpenAI::Beta::BetaToolChoiceMcp,
                    OpenAI::Beta::BetaToolChoiceCustom,
                    OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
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
                      OpenAI::Beta::BetaWebSearchTool,
                      OpenAI::Beta::BetaWebSearchPreviewTool
                    )
                  ]
                ),
                truncation: OpenAI::Beta::Responses::InputTokenCountParams::Truncation::OrSymbol,
                betas: T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Beta::OrSymbol],
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms,
                OpenAI::Internal::AnyHash
              )
            end

            # The Cyber mode to use when counting input tokens. Use the same mode as your
            # generation request. Supported values are `standard`, `daybreak_blue`, and
            # `daybreak_red`. If omitted, counting uses Standard and does not automatically
            # select a Daybreak mode from the model or workspace access. Selecting a mode for
            # counting does not authorize generation or grant access to that mode. A
            # generation request independently applies its model and access requirements.
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol)) }
            attr_reader :cyber

            sig { params(cyber: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol).void }
            attr_writer :cyber

            # Access-program settings to use when counting input tokens.
            sig do
              params(

                cyber: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The Cyber mode to use when counting input tokens. Use the same mode as your
              # generation request. Supported values are `standard`, `daybreak_blue`, and
              # `daybreak_red`. If omitted, counting uses Standard and does not automatically
              # select a Daybreak mode from the model or workspace access. Selecting a mode for
              # counting does not authorize generation or grant access to that mode. A
              # generation request independently applies its model and access requirements.

              cyber: nil
            )
            end

            sig do
              override.returns(
                {cyber: OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol}
              )
            end
            def to_hash
            end

            # The Cyber mode to use when counting input tokens. Use the same mode as your
            # generation request. Supported values are `standard`, `daybreak_blue`, and
            # `daybreak_red`. If omitted, counting uses Standard and does not automatically
            # select a Daybreak mode from the model or workspace access. Selecting a mode for
            # counting does not authorize generation or grant access to that mode. A
            # generation request independently applies its model and access requirements.
            module Cyber
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(
                :standard,
                OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_BLUE = T.let(
                :daybreak_blue,
                OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_RED = T.let(
                :daybreak_red,
                OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          # The conversation that this response belongs to. Items from this conversation are
          # prepended to `input_items` for this response request. Input items and output
          # items from this response are automatically added to this conversation after this
          # response completes.
          module Conversation
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias { T.any(String, OpenAI::Beta::BetaResponseConversationParam) }

            sig { override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Conversation::Variants]) }
            def self.variants
            end

          end

          # The input items to count.
          module Input
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias { T.any(String, T::Array[OpenAI::Beta::BetaResponseInputItem::Variants]) }

            sig { override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Input::Variants]) }
            def self.variants
            end

            BetaResponseInputItemArray = T.let(
              OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseInputItem],
              OpenAI::Internal::Type::Converter
            )

          end

          # A model-owned style preset to apply to this request. Omit this parameter to use
          # the model's default style. Supported values may expand over time. Values must be
          # at most 64 characters.
          module Personality
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Personality::TaggedSymbol)
            }

            sig { override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Personality::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Personality)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FRIENDLY = T.let(:friendly, OpenAI::Beta::Responses::InputTokenCountParams::Personality::TaggedSymbol)
            PRAGMATIC = T.let(:pragmatic, OpenAI::Beta::Responses::InputTokenCountParams::Personality::TaggedSymbol)

          end

          class Reasoning < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning,
                OpenAI::Internal::AnyHash
              )
            end

            # Controls which reasoning items are rendered back to the model on later turns. If
            # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
            # model family defaults to `all_turns`; earlier models default to `current_turn`.
            #
            # When returned on a response, this is the effective reasoning context mode used
            # for the response.
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::OrSymbol)) }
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
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::OrSymbol)) }
            attr_accessor :effort

            # Experimental reasoning capabilities.
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental)) }
            attr_reader :experimental

            sig {
              params(experimental: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::OrHash).void
            }
            attr_writer :experimental

            # **Deprecated:** use `summary` instead.
            #
            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            sig {
              returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::OrSymbol))
            }
            attr_accessor :generate_summary

            # Controls the reasoning execution mode for the request. Some models support only
            # `standard`. With those models, omit `reasoning.mode` to use the default. See
            # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
            #
            # When returned on a response, this is the effective execution mode.
            sig {
              returns(
                T.nilable(T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::OrSymbol))
              )
            }
            attr_reader :mode

            sig {
              params(mode: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::OrSymbol))
                .void
            }
            attr_writer :mode

            # A summary of the reasoning performed by the model. This can be useful for
            # debugging and understanding the model's reasoning process. One of `auto`,
            # `concise`, or `detailed`.
            #
            # Summary formats vary by model. Use `auto` to select the most detailed supported
            # summary.
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::OrSymbol)) }
            attr_accessor :summary

            # Configuration options for
            # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
            sig do
              params(

                context: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::OrSymbol),

                effort: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::OrSymbol),

                experimental: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::OrHash,

                generate_summary: T.nilable(
                  OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::OrSymbol
                ),

                mode: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::OrSymbol),

                summary: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::OrSymbol)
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
                  context: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::OrSymbol),
                  effort: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::OrSymbol),
                  experimental: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental,
                  generate_summary: T.nilable(
                    OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::OrSymbol
                  ),
                  mode: T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::OrSymbol),
                  summary: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::OrSymbol)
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
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(:auto, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::TaggedSymbol)
              CURRENT_TURN = T.let(
                :current_turn,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::TaggedSymbol
              )
              ALL_TURNS = T.let(
                :all_turns,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Context::TaggedSymbol]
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
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NONE = T.let(:none, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              MINIMAL = T.let(:minimal, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              LOW = T.let(:low, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              MEDIUM = T.let(:medium, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              HIGH = T.let(:high, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              XHIGH = T.let(:xhigh, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)
              MAX = T.let(:max, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol)

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Effort::TaggedSymbol]
                )
              }
              def self.values
              end
            end

            class Experimental < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental,
                  OpenAI::Internal::AnyHash
                )
              end

              # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              # instructions keep the existing deadline. A new user turn after a final answer
              # starts another 24 hours.
              sig {
                returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent))
              }
              attr_reader :persistent

              sig {
                params(
                  persistent: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::OrHash
                )
                  .void
              }
              attr_writer :persistent

              # Experimental reasoning capabilities.
              sig do
                params(

                  persistent: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::OrHash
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
                  {persistent: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent}
                )
              end
              def to_hash
              end

              class Persistent < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                # `reasoning_deadline` item records the exact UTC cutoff.
                sig {
                  returns(
                    OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol
                  )
                }
                attr_accessor :deadline

                # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
                # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
                # instructions keep the existing deadline. A new user turn after a final answer
                # starts another 24 hours.
                sig do
                  params(

                    deadline: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol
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
                      deadline: OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline::OrSymbol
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
                      OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DEADLINE_24H = T.let(
                    :"24h",
                    OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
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
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(
                :auto,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::TaggedSymbol
              )
              CONCISE = T.let(
                :concise,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::TaggedSymbol
              )
              DETAILED = T.let(
                :detailed,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::GenerateSummary::TaggedSymbol]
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
                T.any(String, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::TaggedSymbol)
              }

              sig {
                override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::Variants])
              }
              def self.variants
              end

              TaggedSymbol = T.type_alias do
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode)
              end

              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(:standard, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::TaggedSymbol)
              PRO = T.let(:pro, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Mode::TaggedSymbol)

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
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AUTO = T.let(:auto, OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::TaggedSymbol)
              CONCISE = T.let(
                :concise,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::TaggedSymbol
              )
              DETAILED = T.let(
                :detailed,
                OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Reasoning::Summary::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          class Text < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Responses::InputTokenCountParams::Text,
                OpenAI::Internal::AnyHash
              )
            end

            # An object specifying the format that the model must output.
            #
            # Configuring `{ "type": "json_schema" }` enables Structured Outputs, which
            # ensures the model will match your supplied JSON schema. Learn more in the
            # [Structured Outputs guide](https://developers.openai.com/api/docs/guides/structured-outputs).
            #
            # The default format is `{ "type": "text" }` with no additional options.
            #
            # Setting to `{ "type": "json_object" }` enables the older JSON mode, which
            # ensures the message the model generates is valid JSON. Using `json_schema` is
            # preferred for models that support it.
            sig {
              returns(
                T.nilable(
                  T.any(
                    OpenAI::Beta::BetaResponseFormatTextConfig::Text,
                    OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig,
                    OpenAI::Beta::BetaResponseFormatTextConfig::JSONObject
                  )
                )
              )
            }
            attr_reader :format_

            sig {
              params(
                format_: T.any(
                  OpenAI::Beta::BetaResponseFormatTextConfig::Text::OrHash,
                  OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig::OrHash,
                  OpenAI::Beta::BetaResponseFormatTextConfig::JSONObject::OrHash
                )
              )
                .void
            }
            attr_writer :format_

            # Constrains the verbosity of the model's response. Lower values will result in
            # more concise responses, while higher values will result in more verbose
            # responses. Currently supported values are `low`, `medium`, and `high`. The
            # default is `medium`.
            sig { returns(T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)) }
            attr_accessor :verbosity

            # Configuration options for a text response from the model. Can be plain text or
            # structured JSON data. Learn more:
            #
            # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
            # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
            sig do
              params(

                format_: T.any(
                  OpenAI::Beta::BetaResponseFormatTextConfig::Text::OrHash,
                  OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig::OrHash,
                  OpenAI::Beta::BetaResponseFormatTextConfig::JSONObject::OrHash
                ),

                verbosity: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # An object specifying the format that the model must output.
              #
              # Configuring `{ "type": "json_schema" }` enables Structured Outputs, which
              # ensures the model will match your supplied JSON schema. Learn more in the
              # [Structured Outputs guide](https://developers.openai.com/api/docs/guides/structured-outputs).
              #
              # The default format is `{ "type": "text" }` with no additional options.
              #
              # Setting to `{ "type": "json_object" }` enables the older JSON mode, which
              # ensures the message the model generates is valid JSON. Using `json_schema` is
              # preferred for models that support it.
              format_: nil,

              # Constrains the verbosity of the model's response. Lower values will result in
              # more concise responses, while higher values will result in more verbose
              # responses. Currently supported values are `low`, `medium`, and `high`. The
              # default is `medium`.

              verbosity: nil
            )
            end

            sig do
              override.returns(
                {
                  format_: T.any(
                    OpenAI::Beta::BetaResponseFormatTextConfig::Text,
                    OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig,
                    OpenAI::Beta::BetaResponseFormatTextConfig::JSONObject
                  ),
                  verbosity: T.nilable(OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)
                }
              )
            end
            def to_hash
            end

            # Constrains the verbosity of the model's response. Lower values will result in
            # more concise responses, while higher values will result in more verbose
            # responses. Currently supported values are `low`, `medium`, and `high`. The
            # default is `medium`.
            module Verbosity
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              LOW = T.let(:low, OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)
              MEDIUM = T.let(:medium, OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)
              HIGH = T.let(:high, OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          # Controls which tool the model should use, if any.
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
                OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
                OpenAI::Beta::BetaToolChoiceApplyPatch,
                OpenAI::Beta::BetaToolChoiceShell
              )
            }

            class BetaSpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::BetaSpecificProgrammaticToolCallingParam,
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

            sig { override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::ToolChoice::Variants]) }
            def self.variants
            end

          end

          # The truncation strategy to use for the model response.
          #
          # - `auto`: If the input to this Response exceeds the model's context window size,
          #   the model will truncate the response to fit the context window by dropping
          #   items from the beginning of the conversation. On some models, trimming can
          #   begin earlier because the API subtracts the model's maximum output allowance
          #   from its input limit before counting tokens.
          # - `disabled` (default): If the input size will exceed the context window size
          #   for a model, the request will fail with a 400 error.
          module Truncation
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Truncation) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::Responses::InputTokenCountParams::Truncation::TaggedSymbol)
            DISABLED = T.let(:disabled, OpenAI::Beta::Responses::InputTokenCountParams::Truncation::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Truncation::TaggedSymbol])
            }
            def self.values
            end
          end

          module Beta
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Responses::InputTokenCountParams::Beta) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            RESPONSES_MULTI_AGENT_V1 = T.let(
              :"responses_multi_agent=v1",
              OpenAI::Beta::Responses::InputTokenCountParams::Beta::TaggedSymbol
            )

            sig { override.returns(T::Array[OpenAI::Beta::Responses::InputTokenCountParams::Beta::TaggedSymbol]) }
            def self.values
            end
          end

        end

      end

    end

  end
end
