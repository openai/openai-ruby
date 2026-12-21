# typed: strong

module OpenAI
  module Models

    module Responses

      class InputTokenCountParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::InputTokenCountParams,
            OpenAI::Internal::AnyHash
          )
        end

        # Access-program settings to use when counting input tokens.
        sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::AccessPrograms::OrHash)) }
        attr_reader :access_programs

        sig { params(access_programs: OpenAI::Responses::InputTokenCountParams::AccessPrograms::OrHash).void }
        attr_writer :access_programs

        # The conversation that this response belongs to. Items from this conversation are
        # prepended to `input_items` for this response request. Input items and output
        # items from this response are automatically added to this conversation after this
        # response completes.
        sig { returns(T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam))) }
        attr_accessor :conversation

        # The input items to count.
        sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::Input::Variants)) }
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
        sig { returns(T.nilable(T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::OrSymbol))) }
        attr_reader :personality

        sig {
          params(personality: T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::OrSymbol)).void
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
        sig { returns(T.nilable(OpenAI::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: T.nilable(OpenAI::Reasoning::OrHash)).void }
        attr_writer :reasoning

        # Configuration options for a text response from the model. Can be plain text or
        # structured JSON data. Learn more:
        #
        # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::Text)) }
        attr_reader :text

        sig { params(text: T.nilable(OpenAI::Responses::InputTokenCountParams::Text::OrHash)).void }
        attr_writer :text

        # Controls which tool the model should use, if any.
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
                OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam,
                OpenAI::Responses::ToolChoiceApplyPatch,
                OpenAI::Responses::ToolChoiceShell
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
                  OpenAI::Responses::WebSearchTool,
                  OpenAI::Responses::WebSearchPreviewTool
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
        sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::Truncation::OrSymbol)) }
        attr_reader :truncation

        sig { params(truncation: OpenAI::Responses::InputTokenCountParams::Truncation::OrSymbol).void }
        attr_writer :truncation

        sig do
          params(

            access_programs: OpenAI::Responses::InputTokenCountParams::AccessPrograms::OrHash,

            conversation: T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam::OrHash)),

            input: T.nilable(OpenAI::Responses::InputTokenCountParams::Input::Variants),

            instructions: T.nilable(String),

            model: T.nilable(String),

            parallel_tool_calls: T.nilable(T::Boolean),

            personality: T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::OrSymbol),

            previous_response_id: T.nilable(String),

            reasoning: T.nilable(OpenAI::Reasoning::OrHash),

            text: T.nilable(OpenAI::Responses::InputTokenCountParams::Text::OrHash),

            tool_choice: T.nilable(
              T.any(
                OpenAI::Responses::ToolChoiceOptions::OrSymbol,
                OpenAI::Responses::ToolChoiceAllowed::OrHash,
                OpenAI::Responses::ToolChoiceTypes::OrHash,
                OpenAI::Responses::ToolChoiceFunction::OrHash,
                OpenAI::Responses::ToolChoiceMcp::OrHash,
                OpenAI::Responses::ToolChoiceCustom::OrHash,
                OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam::OrHash,
                OpenAI::Responses::ToolChoiceApplyPatch::OrHash,
                OpenAI::Responses::ToolChoiceShell::OrHash
              )
            ),

            tools: T.nilable(
              T::Array[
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
                  OpenAI::Responses::WebSearchTool::OrHash,
                  OpenAI::Responses::WebSearchPreviewTool::OrHash
                )
              ]
            ),

            truncation: OpenAI::Responses::InputTokenCountParams::Truncation::OrSymbol,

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

          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              access_programs: OpenAI::Responses::InputTokenCountParams::AccessPrograms::OrHash,
              conversation: T.nilable(T.any(String, OpenAI::Responses::ResponseConversationParam)),
              input: T.nilable(OpenAI::Responses::InputTokenCountParams::Input::Variants),
              instructions: T.nilable(String),
              model: T.nilable(String),
              parallel_tool_calls: T.nilable(T::Boolean),
              personality: T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::OrSymbol),
              previous_response_id: T.nilable(String),
              reasoning: T.nilable(OpenAI::Reasoning),
              text: T.nilable(OpenAI::Responses::InputTokenCountParams::Text),
              tool_choice: T.nilable(
                T.any(
                  OpenAI::Responses::ToolChoiceOptions::OrSymbol,
                  OpenAI::Responses::ToolChoiceAllowed,
                  OpenAI::Responses::ToolChoiceTypes,
                  OpenAI::Responses::ToolChoiceFunction,
                  OpenAI::Responses::ToolChoiceMcp,
                  OpenAI::Responses::ToolChoiceCustom,
                  OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam,
                  OpenAI::Responses::ToolChoiceApplyPatch,
                  OpenAI::Responses::ToolChoiceShell
                )
              ),
              tools: T.nilable(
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
                    OpenAI::Responses::WebSearchTool,
                    OpenAI::Responses::WebSearchPreviewTool
                  )
                ]
              ),
              truncation: OpenAI::Responses::InputTokenCountParams::Truncation::OrSymbol,
              request_options: OpenAI::RequestOptions
            }
          )
        end
        def to_hash
        end

        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::InputTokenCountParams::AccessPrograms,
              OpenAI::Internal::AnyHash
            )
          end

          # The Cyber mode to use when counting input tokens. Use the same mode as your
          # generation request. Supported values are `standard`, `daybreak_blue`, and
          # `daybreak_red`. If omitted, counting uses Standard and does not automatically
          # select a Daybreak mode from the model or workspace access. Selecting a mode for
          # counting does not authorize generation or grant access to that mode. A
          # generation request independently applies its model and access requirements.
          sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol)) }
          attr_reader :cyber

          sig { params(cyber: OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol).void }
          attr_writer :cyber

          # Access-program settings to use when counting input tokens.
          sig do
            params(

              cyber: OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol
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
              {cyber: OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::OrSymbol}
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
              T.all(Symbol, OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STANDARD = T.let(:standard, OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol)
            DAYBREAK_BLUE = T.let(
              :daybreak_blue,
              OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol
            )
            DAYBREAK_RED = T.let(
              :daybreak_red,
              OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber::TaggedSymbol])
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

          Variants = T.type_alias { T.any(String, OpenAI::Responses::ResponseConversationParam) }

          sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::Conversation::Variants]) }
          def self.variants
          end

        end

        # The input items to count.
        module Input
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(String, T::Array[OpenAI::Responses::ResponseInputItem::Variants]) }

          sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::Input::Variants]) }
          def self.variants
          end

          ResponseInputItemArray = T.let(
            OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseInputItem],
            OpenAI::Internal::Type::Converter
          )

        end

        # A model-owned style preset to apply to this request. Omit this parameter to use
        # the model's default style. Supported values may expand over time. Values must be
        # at most 64 characters.
        module Personality
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::TaggedSymbol)
          }

          sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::Personality::Variants]) }
          def self.variants
          end

          TaggedSymbol = T.type_alias do
            T.all(Symbol, OpenAI::Responses::InputTokenCountParams::Personality)
          end

          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FRIENDLY = T.let(:friendly, OpenAI::Responses::InputTokenCountParams::Personality::TaggedSymbol)
          PRAGMATIC = T.let(:pragmatic, OpenAI::Responses::InputTokenCountParams::Personality::TaggedSymbol)

        end

        class Text < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::InputTokenCountParams::Text,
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
                  OpenAI::ResponseFormatText,
                  OpenAI::Responses::ResponseFormatTextJSONSchemaConfig,
                  OpenAI::ResponseFormatJSONObject
                )
              )
            )
          }
          attr_reader :format_

          sig {
            params(
              format_: T.any(
                OpenAI::ResponseFormatText::OrHash,
                OpenAI::Responses::ResponseFormatTextJSONSchemaConfig::OrHash,
                OpenAI::ResponseFormatJSONObject::OrHash
              )
            )
              .void
          }
          attr_writer :format_

          # Constrains the verbosity of the model's response. Lower values will result in
          # more concise responses, while higher values will result in more verbose
          # responses. Currently supported values are `low`, `medium`, and `high`. The
          # default is `medium`.
          sig { returns(T.nilable(OpenAI::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)) }
          attr_accessor :verbosity

          # Configuration options for a text response from the model. Can be plain text or
          # structured JSON data. Learn more:
          #
          # - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
          # - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
          sig do
            params(

              format_: T.any(
                OpenAI::ResponseFormatText::OrHash,
                OpenAI::Responses::ResponseFormatTextJSONSchemaConfig::OrHash,
                OpenAI::ResponseFormatJSONObject::OrHash
              ),

              verbosity: T.nilable(OpenAI::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)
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
                  OpenAI::ResponseFormatText,
                  OpenAI::Responses::ResponseFormatTextJSONSchemaConfig,
                  OpenAI::ResponseFormatJSONObject
                ),
                verbosity: T.nilable(OpenAI::Responses::InputTokenCountParams::Text::Verbosity::OrSymbol)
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

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::InputTokenCountParams::Text::Verbosity) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOW = T.let(:low, OpenAI::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::Text::Verbosity::TaggedSymbol]) }
            def self.values
            end
          end
        end

        # Controls which tool the model should use, if any.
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
              OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam,
              OpenAI::Responses::ToolChoiceApplyPatch,
              OpenAI::Responses::ToolChoiceShell
            )
          }

          class SpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam,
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

          sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::ToolChoice::Variants]) }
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::InputTokenCountParams::Truncation) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          AUTO = T.let(:auto, OpenAI::Responses::InputTokenCountParams::Truncation::TaggedSymbol)
          DISABLED = T.let(:disabled, OpenAI::Responses::InputTokenCountParams::Truncation::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::InputTokenCountParams::Truncation::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
