# typed: strong

module OpenAI
  module Models

    module Responses

      # An output message from the model.
      module ResponseOutputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseOutputMessage,
            OpenAI::Responses::ResponseFileSearchToolCall,
            OpenAI::Responses::ResponseFunctionToolCall,
            OpenAI::Responses::ResponseFunctionToolCallOutputItem,
            OpenAI::Responses::ResponseFunctionWebSearch,
            OpenAI::Responses::ResponseComputerToolCall,
            OpenAI::Responses::ResponseComputerToolCallOutputItem,
            OpenAI::Responses::ResponseReasoningItem,
            OpenAI::Responses::ResponseReasoningDeadline,
            OpenAI::Responses::ResponseCurrentTimeReminder,
            OpenAI::Responses::ResponseClockCall,
            OpenAI::Responses::ResponseClockCallOutput,
            OpenAI::Responses::ResponseOutputItem::Program,
            OpenAI::Responses::ResponseOutputItem::ProgramOutput,
            OpenAI::Responses::ResponseToolSearchCall,
            OpenAI::Responses::ResponseToolSearchOutputItem,
            OpenAI::Responses::ResponseOutputItem::AdditionalTools,
            OpenAI::Responses::ResponseCompactionItem,
            OpenAI::Responses::ResponseOutputItem::ImageGenerationCall,
            OpenAI::Responses::ResponseCodeInterpreterToolCall,
            OpenAI::Responses::ResponseOutputItem::LocalShellCall,
            OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput,
            OpenAI::Responses::ResponseFunctionShellToolCall,
            OpenAI::Responses::ResponseFunctionShellToolCallOutput,
            OpenAI::Responses::ResponseApplyPatchToolCall,
            OpenAI::Responses::ResponseApplyPatchToolCallOutput,
            OpenAI::Responses::ResponseOutputItem::McpCall,
            OpenAI::Responses::ResponseOutputItem::McpListTools,
            OpenAI::Responses::ResponseOutputItem::McpApprovalRequest,
            OpenAI::Responses::ResponseOutputItem::McpApprovalResponse,
            OpenAI::Responses::ResponseCustomToolCall,
            OpenAI::Responses::ResponseCustomToolCallOutputItem,
            OpenAI::Responses::ResponseVideoMetadataCall,
            OpenAI::Responses::ResponseVideoMetadataCallOutput,
            OpenAI::Responses::ResponseVideoReadCall,
            OpenAI::Responses::ResponseVideoReadCallOutput,
            OpenAI::Responses::ResponseConfigurationUpdateItem
          )
        end

        class Program < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::Program,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the program item.
          sig { returns(String) }
          attr_accessor :id

          # The stable call ID of the program item.
          sig { returns(String) }
          attr_accessor :call_id

          # The JavaScript source executed by programmatic tool calling.
          sig { returns(String) }
          attr_accessor :code

          # Opaque program replay fingerprint that must be round-tripped.
          sig { returns(String) }
          attr_accessor :fingerprint

          # The type of the item. Always `program`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(

              id: String,

              call_id: String,

              code: String,

              fingerprint: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the program item.
            id:,

            # The stable call ID of the program item.
            call_id:,

            # The JavaScript source executed by programmatic tool calling.
            code:,

            # Opaque program replay fingerprint that must be round-tripped.
            fingerprint:,

            # The type of the item. Always `program`.

            type: :program
          )
          end

          sig do
            override.returns(
              {id: String, call_id: String, code: String, fingerprint: String, type: Symbol}
            )
          end
          def to_hash
          end

        end

        class ProgramOutput < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::ProgramOutput,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the program output item.
          sig { returns(String) }
          attr_accessor :id

          # The call ID of the program item.
          sig { returns(String) }
          attr_accessor :call_id

          # The result produced by the program item.
          sig { returns(String) }
          attr_accessor :result

          # The terminal status of the program output item.
          sig { returns(OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::TaggedSymbol) }
          attr_accessor :status

          # The type of the item. Always `program_output`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(

              id: String,

              call_id: String,

              result: String,

              status: OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::OrSymbol,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the program output item.
            id:,

            # The call ID of the program item.
            call_id:,

            # The result produced by the program item.
            result:,

            # The terminal status of the program output item.
            status:,

            # The type of the item. Always `program_output`.

            type: :program_output
          )
          end

          sig do
            override.returns(
              {
                id: String,
                call_id: String,
                result: String,
                status: OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::TaggedSymbol,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # The terminal status of the program output item.
          module Status
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            COMPLETED = T.let(:completed, OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::TaggedSymbol)
            INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::ProgramOutput::Status::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        class AdditionalTools < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::AdditionalTools,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the additional tools item.
          sig { returns(String) }
          attr_accessor :id

          # The role that provided the additional tools.
          sig { returns(OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol) }
          attr_accessor :role

          # The additional tool definitions made available at this item.
          sig { returns(T::Array[OpenAI::Responses::ReplayTool::Variants]) }
          attr_accessor :tools

          # The type of the item. Always `additional_tools`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(

              id: String,

              role: OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::OrSymbol,

              tools: T::Array[
                T.any(
                  OpenAI::Responses::FunctionTool::OrHash,
                  OpenAI::Responses::FileSearchTool::OrHash,
                  OpenAI::Responses::ComputerTool::OrHash,
                  OpenAI::Responses::ComputerUsePreviewTool::OrHash,
                  OpenAI::Responses::Tool::Mcp::OrHash,
                  OpenAI::Responses::Tool::CodeInterpreter::OrHash,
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
              ],

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the additional tools item.
            id:,

            # The role that provided the additional tools.
            role:,

            # The additional tool definitions made available at this item.
            tools:,

            # The type of the item. Always `additional_tools`.

            type: :additional_tools
          )
          end

          sig do
            override.returns(
              {
                id: String,
                role: OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol,
                tools: T::Array[OpenAI::Responses::ReplayTool::Variants],
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # The role that provided the additional tools.
          module Role
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            UNKNOWN = T.let(:unknown, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            USER = T.let(:user, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            ASSISTANT = T.let(:assistant, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            SYSTEM = T.let(:system, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            CRITIC = T.let(:critic, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            DISCRIMINATOR = T.let(
              :discriminator,
              OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol
            )
            DEVELOPER = T.let(:developer, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)
            TOOL = T.let(:tool, OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::AdditionalTools::Role::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        class ImageGenerationCall < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the image generation call.
          sig { returns(String) }
          attr_accessor :id

          # The generated image encoded in base64.
          sig { returns(T.nilable(String)) }
          attr_accessor :result

          # The status of the image generation call.
          sig { returns(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol) }
          attr_accessor :status

          # The type of the image generation call. Always `image_generation_call`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The action used for image generation.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol)) }
          attr_accessor :action

          # The background setting used for generation.
          sig {
            returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol))
          }
          attr_accessor :background

          # Details of a moderation failure, when available.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error)) }
          attr_reader :error

          sig { params(error: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::OrHash).void }
          attr_writer :error

          # The output format used for generation.
          sig {
            returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol))
          }
          attr_accessor :output_format

          # The quality of the image generated by the image generation tool call. One of
          # `low`, `medium`, `high`, `xhigh`, `max`, or `auto`.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)) }
          attr_accessor :quality

          # The prompt that was used after any model prompt rewriting.
          sig { returns(T.nilable(String)) }
          attr_accessor :revised_prompt

          # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::Variants)) }
          attr_accessor :size

          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::SvgUsage)) }
          attr_reader :svg_usage

          sig { params(svg_usage: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::SvgUsage::OrHash).void }
          attr_writer :svg_usage

          # An image generation request made by the model.
          sig do
            params(

              id: String,

              result: T.nilable(String),

              status: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::OrSymbol,

              action: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::OrSymbol),

              background: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::OrSymbol),

              error: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::OrHash,

              output_format: T.nilable(
                OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::OrSymbol
              ),

              quality: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::OrSymbol),

              revised_prompt: T.nilable(String),

              size: T.nilable(T.any(String, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::OrSymbol)),

              svg_usage: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::SvgUsage::OrHash,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the image generation call.
            id:,

            # The generated image encoded in base64.
            result:,

            # The status of the image generation call.
            status:,

            # The action used for image generation.
            action: nil,

            # The background setting used for generation.
            background: nil,

            # Details of a moderation failure, when available.
            error: nil,

            # The output format used for generation.
            output_format: nil,

            # The quality of the image generated by the image generation tool call. One of
            # `low`, `medium`, `high`, `xhigh`, `max`, or `auto`.
            quality: nil,

            # The prompt that was used after any model prompt rewriting.
            revised_prompt: nil,

            # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
            size: nil,

            svg_usage: nil,

            # The type of the image generation call. Always `image_generation_call`.

            type: :image_generation_call
          )
          end

          sig do
            override.returns(
              {
                id: String,
                result: T.nilable(String),
                status: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol,
                type: Symbol,
                action: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol),
                background: T.nilable(
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol
                ),
                error: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error,
                output_format: T.nilable(
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol
                ),
                quality: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol),
                revised_prompt: T.nilable(String),
                size: T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::Variants),
                svg_usage: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::SvgUsage
              }
            )
          end
          def to_hash
          end

          # The status of the image generation call.
          module Status
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IN_PROGRESS = T.let(
              :in_progress,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol
            )
            COMPLETED = T.let(
              :completed,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol
            )
            GENERATING = T.let(
              :generating,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol
            )
            FAILED = T.let(:failed, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Status::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          # The action used for image generation.
          module Action
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GENERATE = T.let(
              :generate,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol
            )
            EDIT = T.let(:edit, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Action::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          # The background setting used for generation.
          module Background
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TRANSPARENT = T.let(
              :transparent,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol
            )
            OPAQUE = T.let(
              :opaque,
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol
            )
            AUTO = T.let(:auto, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Background::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          class Error < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error,
                OpenAI::Internal::AnyHash
              )
            end

            # The error code.
            sig { returns(T.nilable(String)) }
            attr_accessor :code

            # A description of the error.
            sig { returns(String) }
            attr_accessor :message

            # The related request parameter.
            sig { returns(T.nilable(String)) }
            attr_accessor :param

            # The error type.
            sig { returns(String) }
            attr_accessor :type

            # Public details for a `moderation_blocked` error, when available.
            sig {
              returns(T.nilable(OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails))
            }
            attr_reader :moderation_details

            sig {
              params(
                moderation_details: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::OrHash
              )
                .void
            }
            attr_writer :moderation_details

            # Details of a moderation failure, when available.
            sig do
              params(

                code: T.nilable(String),

                message: String,

                param: T.nilable(String),

                type: String,

                moderation_details: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The error code.
              code:,

              # A description of the error.
              message:,

              # The related request parameter.
              param:,

              # The error type.
              type:,

              # Public details for a `moderation_blocked` error, when available.

              moderation_details: nil
            )
            end

            sig do
              override.returns(
                {
                  code: T.nilable(String),
                  message: String,
                  param: T.nilable(String),
                  type: String,
                  moderation_details: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails
                }
              )
            end
            def to_hash
            end

            class ModerationDetails < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails,
                  OpenAI::Internal::AnyHash
                )
              end

              # Public moderation categories. New category values may be added over time.
              sig { returns(T::Array[String]) }
              attr_accessor :categories

              # The stage where moderation blocked the image generation call.
              sig {
                returns(
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                )
              }
              attr_accessor :moderation_stage

              # Public details for a `moderation_blocked` error, when available.
              sig do
                params(

                  categories: T::Array[String],

                  moderation_stage: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::OrSymbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Public moderation categories. New category values may be added over time.
                categories:,

                # The stage where moderation blocked the image generation call.

                moderation_stage:
              )
              end

              sig do
                override.returns(
                  {
                    categories: T::Array[String],
                    moderation_stage: OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              # The stage where moderation blocked the image generation call.
              module ModerationStage
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(
                    Symbol,
                    OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage
                  )
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                INPUT = T.let(
                  :input,
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                )
                OUTPUT = T.let(
                  :output,
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                )
                UNKNOWN = T.let(
                  :unknown,
                  OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Error::ModerationDetails::ModerationStage::TaggedSymbol
                    ]
                  )
                }
                def self.values
                end
              end
            end
          end

          # The output format used for generation.
          module OutputFormat
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PNG = T.let(:png, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol)
            WEBP = T.let(:webp, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol)
            JPEG = T.let(:jpeg, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol)
            GIF = T.let(:gif, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol)
            SVG = T.let(:svg, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::OutputFormat::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          # The quality of the image generated by the image generation tool call. One of
          # `low`, `medium`, `high`, `xhigh`, `max`, or `auto`.
          module Quality
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOW = T.let(:low, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)
            XHIGH = T.let(:xhigh, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)
            MAX = T.let(:max, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Quality::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
          module Size
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::TaggedSymbol)
            }

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::Variants])
            }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SIZE_1024X1024 = T.let(
              :"1024x1024",
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::TaggedSymbol
            )
            SIZE_1024X1536 = T.let(
              :"1024x1536",
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::TaggedSymbol
            )
            SIZE_1536X1024 = T.let(
              :"1536x1024",
              OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::Size::TaggedSymbol
            )

          end

          class SvgUsage < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseOutputItem::ImageGenerationCall::SvgUsage,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(Integer) }
            attr_accessor :input_tokens

            sig { returns(String) }
            attr_accessor :model

            sig { returns(Integer) }
            attr_accessor :output_tokens

            sig { returns(Integer) }
            attr_accessor :reasoning_tokens

            sig { returns(Integer) }
            attr_accessor :total_tokens

            sig do
              params(

                input_tokens: Integer,

                model: String,

                output_tokens: Integer,

                reasoning_tokens: Integer,

                total_tokens: Integer
              )
                .returns(T.attached_class)
            end
            def self.new(

              input_tokens:,

              model:,

              output_tokens:,

              reasoning_tokens:,

              total_tokens:
            )
            end

            sig do
              override.returns(
                {
                  input_tokens: Integer,
                  model: String,
                  output_tokens: Integer,
                  reasoning_tokens: Integer,
                  total_tokens: Integer
                }
              )
            end
            def to_hash
            end

          end
        end

        class LocalShellCall < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::LocalShellCall,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the local shell call.
          sig { returns(String) }
          attr_accessor :id

          # Execute a shell command on the server.
          sig { returns(OpenAI::Responses::ResponseOutputItem::LocalShellCall::Action) }
          attr_reader :action

          sig { params(action: OpenAI::Responses::ResponseOutputItem::LocalShellCall::Action::OrHash).void }
          attr_writer :action

          # The unique ID of the local shell tool call generated by the model.
          sig { returns(String) }
          attr_accessor :call_id

          # The status of the local shell call.
          sig { returns(OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol) }
          attr_accessor :status

          # The type of the local shell call. Always `local_shell_call`.
          sig { returns(Symbol) }
          attr_accessor :type

          # A tool call to run a command on the local shell.
          sig do
            params(

              id: String,

              action: OpenAI::Responses::ResponseOutputItem::LocalShellCall::Action::OrHash,

              call_id: String,

              status: OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::OrSymbol,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the local shell call.
            id:,

            # Execute a shell command on the server.
            action:,

            # The unique ID of the local shell tool call generated by the model.
            call_id:,

            # The status of the local shell call.
            status:,

            # The type of the local shell call. Always `local_shell_call`.

            type: :local_shell_call
          )
          end

          sig do
            override.returns(
              {
                id: String,
                action: OpenAI::Responses::ResponseOutputItem::LocalShellCall::Action,
                call_id: String,
                status: OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          class Action < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseOutputItem::LocalShellCall::Action,
                OpenAI::Internal::AnyHash
              )
            end

            # The command to run.
            sig { returns(T::Array[String]) }
            attr_accessor :command

            # Environment variables to set for the command.
            sig { returns(T::Hash[Symbol, String]) }
            attr_accessor :env

            # The type of the local shell action. Always `exec`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Optional timeout in milliseconds for the command.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :timeout_ms

            # Optional user to run the command as.
            sig { returns(T.nilable(String)) }
            attr_accessor :user

            # Optional working directory to run the command in.
            sig { returns(T.nilable(String)) }
            attr_accessor :working_directory

            # Execute a shell command on the server.
            sig do
              params(

                command: T::Array[String],

                env: T::Hash[Symbol, String],

                timeout_ms: T.nilable(Integer),

                user: T.nilable(String),

                working_directory: T.nilable(String),

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The command to run.
              command:,

              # Environment variables to set for the command.
              env:,

              # Optional timeout in milliseconds for the command.
              timeout_ms: nil,

              # Optional user to run the command as.
              user: nil,

              # Optional working directory to run the command in.
              working_directory: nil,

              # The type of the local shell action. Always `exec`.

              type: :exec
            )
            end

            sig do
              override.returns(
                {
                  command: T::Array[String],
                  env: T::Hash[Symbol, String],
                  type: Symbol,
                  timeout_ms: T.nilable(Integer),
                  user: T.nilable(String),
                  working_directory: T.nilable(String)
                }
              )
            end
            def to_hash
            end

          end

          # The status of the local shell call.
          module Status
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IN_PROGRESS = T.let(
              :in_progress,
              OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol
            )
            COMPLETED = T.let(:completed, OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol)
            INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::LocalShellCall::Status::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        class LocalShellCallOutput < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the local shell tool call generated by the model.
          sig { returns(String) }
          attr_accessor :id

          # A JSON string of the output of the local shell tool call.
          sig { returns(String) }
          attr_accessor :output

          # The type of the local shell tool call output. Always `local_shell_call_output`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The status of the item. One of `in_progress`, `completed`, or `incomplete`.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol)) }
          attr_accessor :status

          # The output of a local shell tool call.
          sig do
            params(

              id: String,

              output: String,

              status: T.nilable(OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::OrSymbol),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the local shell tool call generated by the model.
            id:,

            # A JSON string of the output of the local shell tool call.
            output:,

            # The status of the item. One of `in_progress`, `completed`, or `incomplete`.
            status: nil,

            # The type of the local shell tool call output. Always `local_shell_call_output`.

            type: :local_shell_call_output
          )
          end

          sig do
            override.returns(
              {
                id: String,
                output: String,
                type: Symbol,
                status: T.nilable(OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol)
              }
            )
          end
          def to_hash
          end

          # The status of the item. One of `in_progress`, `completed`, or `incomplete`.
          module Status
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IN_PROGRESS = T.let(
              :in_progress,
              OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol
            )
            COMPLETED = T.let(
              :completed,
              OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol
            )
            INCOMPLETE = T.let(
              :incomplete,
              OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseOutputItem::LocalShellCallOutput::Status::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

        class McpCall < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::McpCall,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the tool call.
          sig { returns(String) }
          attr_accessor :id

          # A JSON string of the arguments passed to the tool.
          sig { returns(String) }
          attr_accessor :arguments

          # The name of the tool that was run.
          sig { returns(String) }
          attr_accessor :name

          # The label of the MCP server running the tool.
          sig { returns(String) }
          attr_accessor :server_label

          # The type of the item. Always `mcp_call`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Unique identifier for the MCP tool call approval request. Include this value in
          # a subsequent `mcp_approval_response` input to approve or reject the
          # corresponding tool call.
          sig { returns(T.nilable(String)) }
          attr_accessor :approval_request_id

          # The error from the tool call, if any.
          sig {
            returns(
              T.nilable(
                T.any(
                  OpenAI::Responses::McpToolCallError::McpProtocolError,
                  OpenAI::Responses::McpToolCallError::McpToolExecutionError,
                  OpenAI::Responses::McpToolCallError::HTTPError
                )
              )
            )
          }
          attr_accessor :error

          # The output from the tool call.
          sig { returns(T.nilable(String)) }
          attr_accessor :output

          # The status of the tool call. One of `in_progress`, `completed`, `incomplete`,
          # `calling`, or `failed`.
          sig { returns(T.nilable(OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)) }
          attr_reader :status

          sig { params(status: OpenAI::Responses::ResponseOutputItem::McpCall::Status::OrSymbol).void }
          attr_writer :status

          # An invocation of a tool on an MCP server.
          sig do
            params(

              id: String,

              arguments: String,

              name: String,

              server_label: String,

              approval_request_id: T.nilable(String),

              error: T.nilable(
                T.any(
                  OpenAI::Responses::McpToolCallError::McpProtocolError::OrHash,
                  OpenAI::Responses::McpToolCallError::McpToolExecutionError::OrHash,
                  OpenAI::Responses::McpToolCallError::HTTPError::OrHash
                )
              ),

              output: T.nilable(String),

              status: OpenAI::Responses::ResponseOutputItem::McpCall::Status::OrSymbol,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the tool call.
            id:,

            # A JSON string of the arguments passed to the tool.
            arguments:,

            # The name of the tool that was run.
            name:,

            # The label of the MCP server running the tool.
            server_label:,

            # Unique identifier for the MCP tool call approval request. Include this value in
            # a subsequent `mcp_approval_response` input to approve or reject the
            # corresponding tool call.
            approval_request_id: nil,

            # The error from the tool call, if any.
            error: nil,

            # The output from the tool call.
            output: nil,

            # The status of the tool call. One of `in_progress`, `completed`, `incomplete`,
            # `calling`, or `failed`.
            status: nil,

            # The type of the item. Always `mcp_call`.

            type: :mcp_call
          )
          end

          sig do
            override.returns(
              {
                id: String,
                arguments: String,
                name: String,
                server_label: String,
                type: Symbol,
                approval_request_id: T.nilable(String),
                error: T.nilable(
                  T.any(
                    OpenAI::Responses::McpToolCallError::McpProtocolError,
                    OpenAI::Responses::McpToolCallError::McpToolExecutionError,
                    OpenAI::Responses::McpToolCallError::HTTPError
                  )
                ),
                output: T.nilable(String),
                status: OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The status of the tool call. One of `in_progress`, `completed`, `incomplete`,
          # `calling`, or `failed`.
          module Status
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseOutputItem::McpCall::Status) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IN_PROGRESS = T.let(:in_progress, OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)
            COMPLETED = T.let(:completed, OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)
            INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)
            CALLING = T.let(:calling, OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)
            FAILED = T.let(:failed, OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::McpCall::Status::TaggedSymbol]) }
            def self.values
            end
          end
        end

        class McpListTools < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::McpListTools,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the list.
          sig { returns(String) }
          attr_accessor :id

          # The label of the MCP server.
          sig { returns(String) }
          attr_accessor :server_label

          # The tools available on the server.
          sig { returns(T::Array[OpenAI::Responses::ResponseOutputItem::McpListTools::Tool]) }
          attr_accessor :tools

          # The type of the item. Always `mcp_list_tools`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Error message if the server could not list tools.
          sig { returns(T.nilable(String)) }
          attr_accessor :error

          # A list of tools available on an MCP server.
          sig do
            params(

              id: String,

              server_label: String,

              tools: T::Array[OpenAI::Responses::ResponseOutputItem::McpListTools::Tool::OrHash],

              error: T.nilable(String),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the list.
            id:,

            # The label of the MCP server.
            server_label:,

            # The tools available on the server.
            tools:,

            # Error message if the server could not list tools.
            error: nil,

            # The type of the item. Always `mcp_list_tools`.

            type: :mcp_list_tools
          )
          end

          sig do
            override.returns(
              {
                id: String,
                server_label: String,
                tools: T::Array[OpenAI::Responses::ResponseOutputItem::McpListTools::Tool],
                type: Symbol,
                error: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class Tool < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseOutputItem::McpListTools::Tool,
                OpenAI::Internal::AnyHash
              )
            end

            # The JSON schema describing the tool's input.
            sig { returns(T.anything) }
            attr_accessor :input_schema

            # The name of the tool.
            sig { returns(String) }
            attr_accessor :name

            # Additional annotations about the tool.
            sig { returns(T.nilable(T.anything)) }
            attr_accessor :annotations

            # The description of the tool.
            sig { returns(T.nilable(String)) }
            attr_accessor :description

            # A tool available on an MCP server.
            sig do
              params(

                input_schema: T.anything,

                name: String,

                annotations: T.nilable(T.anything),

                description: T.nilable(String)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The JSON schema describing the tool's input.
              input_schema:,

              # The name of the tool.
              name:,

              # Additional annotations about the tool.
              annotations: nil,

              # The description of the tool.

              description: nil
            )
            end

            sig do
              override.returns(
                {
                  input_schema: T.anything,
                  name: String,
                  annotations: T.nilable(T.anything),
                  description: T.nilable(String)
                }
              )
            end
            def to_hash
            end

          end
        end

        class McpApprovalRequest < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::McpApprovalRequest,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the approval request.
          sig { returns(String) }
          attr_accessor :id

          # A JSON string of arguments for the tool.
          sig { returns(String) }
          attr_accessor :arguments

          # The name of the tool to run.
          sig { returns(String) }
          attr_accessor :name

          # The label of the MCP server making the request.
          sig { returns(String) }
          attr_accessor :server_label

          # The type of the item. Always `mcp_approval_request`.
          sig { returns(Symbol) }
          attr_accessor :type

          # A request for human approval of a tool invocation.
          sig do
            params(

              id: String,

              arguments: String,

              name: String,

              server_label: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the approval request.
            id:,

            # A JSON string of arguments for the tool.
            arguments:,

            # The name of the tool to run.
            name:,

            # The label of the MCP server making the request.
            server_label:,

            # The type of the item. Always `mcp_approval_request`.

            type: :mcp_approval_request
          )
          end

          sig do
            override.returns(
              {id: String, arguments: String, name: String, server_label: String, type: Symbol}
            )
          end
          def to_hash
          end

        end

        class McpApprovalResponse < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseOutputItem::McpApprovalResponse,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the approval response
          sig { returns(String) }
          attr_accessor :id

          # The ID of the approval request being answered.
          sig { returns(String) }
          attr_accessor :approval_request_id

          # Whether the request was approved.
          sig { returns(T::Boolean) }
          attr_accessor :approve

          # The type of the item. Always `mcp_approval_response`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Optional reason for the decision.
          sig { returns(T.nilable(String)) }
          attr_accessor :reason

          # A response to an MCP approval request.
          sig do
            params(

              id: String,

              approval_request_id: String,

              approve: T::Boolean,

              reason: T.nilable(String),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the approval response
            id:,

            # The ID of the approval request being answered.
            approval_request_id:,

            # Whether the request was approved.
            approve:,

            # Optional reason for the decision.
            reason: nil,

            # The type of the item. Always `mcp_approval_response`.

            type: :mcp_approval_response
          )
          end

          sig do
            override.returns(
              {id: String, approval_request_id: String, approve: T::Boolean, type: Symbol, reason: T.nilable(String)}
            )
          end
          def to_hash
          end

        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseOutputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
