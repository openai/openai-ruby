# typed: strong

module OpenAI
  module Models

    module Responses

      class CompactedResponse < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::CompactedResponse,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique identifier for the compacted response.
        sig { returns(String) }
        attr_accessor :id

        # Unix timestamp (in seconds) when the compacted conversation was created.
        sig { returns(Integer) }
        attr_accessor :created_at

        # The object type. Always `response.compaction`.
        sig { returns(Symbol) }
        attr_accessor :object

        # The compacted history can include retained messages, tool calls, other output
        # items, and compaction records. To continue the conversation, pass the entire
        # array as input in its original order.
        sig { returns(T::Array[OpenAI::Responses::ResponseItem::Variants]) }
        attr_accessor :output

        # Token accounting for the compaction pass, including cached, reasoning, and total
        # tokens.
        sig { returns(OpenAI::Responses::ResponseUsage) }
        attr_reader :usage

        sig { params(usage: OpenAI::Responses::ResponseUsage::OrHash).void }
        attr_writer :usage

        sig { returns(T.nilable(OpenAI::Responses::CompactedResponse::Image)) }
        attr_reader :image

        sig { params(image: OpenAI::Responses::CompactedResponse::Image::OrHash).void }
        attr_writer :image

        # A stable identifier that was used for safety monitoring and abuse detection.
        sig { returns(T.nilable(String)) }
        attr_accessor :safety_identifier

        # The service tier used for compaction, when reported.
        sig { returns(T.nilable(String)) }
        attr_reader :service_tier

        sig { params(service_tier: String).void }
        attr_writer :service_tier

        sig do
          params(

            id: String,

            created_at: Integer,

            output: T::Array[
              T.any(
                OpenAI::Responses::ResponseInputMessageItem::OrHash,
                OpenAI::Responses::ResponseOutputMessage::OrHash,
                OpenAI::Responses::ResponseFileSearchToolCall::OrHash,
                OpenAI::Responses::ResponseComputerToolCall::OrHash,
                OpenAI::Responses::ResponseComputerToolCallOutputItem::OrHash,
                OpenAI::Responses::ResponseFunctionWebSearch::OrHash,
                OpenAI::Responses::ResponseFunctionToolCallItem::OrHash,
                OpenAI::Responses::ResponseFunctionToolCallOutputItem::OrHash,
                OpenAI::Responses::ResponseToolSearchCall::OrHash,
                OpenAI::Responses::ResponseToolSearchOutputItem::OrHash,
                OpenAI::Responses::ResponseItem::AdditionalTools::OrHash,
                OpenAI::Responses::ResponseConfigurationUpdateItem::OrHash,
                OpenAI::Responses::ResponseReasoningItem::OrHash,
                OpenAI::Responses::ResponseReasoningDeadline::OrHash,
                OpenAI::Responses::ResponseCurrentTimeReminder::OrHash,
                OpenAI::Responses::ResponseClockCall::OrHash,
                OpenAI::Responses::ResponseClockCallOutput::OrHash,
                OpenAI::Responses::ResponseItem::Program::OrHash,
                OpenAI::Responses::ResponseItem::ProgramOutput::OrHash,
                OpenAI::Responses::ResponseCompactionItem::OrHash,
                OpenAI::Responses::ResponseItem::ImageGenerationCall::OrHash,
                OpenAI::Responses::ResponseCodeInterpreterToolCall::OrHash,
                OpenAI::Responses::ResponseItem::LocalShellCall::OrHash,
                OpenAI::Responses::ResponseItem::LocalShellCallOutput::OrHash,
                OpenAI::Responses::ResponseFunctionShellToolCall::OrHash,
                OpenAI::Responses::ResponseFunctionShellToolCallOutput::OrHash,
                OpenAI::Responses::ResponseApplyPatchToolCall::OrHash,
                OpenAI::Responses::ResponseApplyPatchToolCallOutput::OrHash,
                OpenAI::Responses::ResponseItem::McpListTools::OrHash,
                OpenAI::Responses::ResponseItem::McpApprovalRequest::OrHash,
                OpenAI::Responses::ResponseItem::McpApprovalResponse::OrHash,
                OpenAI::Responses::ResponseItem::McpCall::OrHash,
                OpenAI::Responses::ResponseCustomToolCallItem::OrHash,
                OpenAI::Responses::ResponseCustomToolCallOutputItem::OrHash,
                OpenAI::Responses::ResponseVideoMetadataCall::OrHash,
                OpenAI::Responses::ResponseVideoReadCall::OrHash,
                OpenAI::Responses::ResponseVideoMetadataCallOutput::OrHash,
                OpenAI::Responses::ResponseVideoReadCallOutput::OrHash
              )
            ],

            usage: OpenAI::Responses::ResponseUsage::OrHash,

            image: OpenAI::Responses::CompactedResponse::Image::OrHash,

            safety_identifier: T.nilable(String),

            service_tier: String,

            object: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique identifier for the compacted response.
          id:,

          # Unix timestamp (in seconds) when the compacted conversation was created.
          created_at:,

          # The compacted history can include retained messages, tool calls, other output
          # items, and compaction records. To continue the conversation, pass the entire
          # array as input in its original order.
          output:,

          # Token accounting for the compaction pass, including cached, reasoning, and total
          # tokens.
          usage:,

          image: nil,

          # A stable identifier that was used for safety monitoring and abuse detection.
          safety_identifier: nil,

          # The service tier used for compaction, when reported.
          service_tier: nil,

          # The object type. Always `response.compaction`.

          object: :"response.compaction"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Integer,
              object: Symbol,
              output: T::Array[OpenAI::Responses::ResponseItem::Variants],
              usage: OpenAI::Responses::ResponseUsage,
              image: OpenAI::Responses::CompactedResponse::Image,
              safety_identifier: T.nilable(String),
              service_tier: String
            }
          )
        end
        def to_hash
        end

        class Image < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::CompactedResponse::Image,
              OpenAI::Internal::AnyHash
            )
          end

          # Effective image context optimization policy.
          sig { returns(OpenAI::Responses::CompactedResponse::Image::ContextCompression::TaggedSymbol) }
          attr_accessor :context_compression

          sig do
            params(

              context_compression: OpenAI::Responses::CompactedResponse::Image::ContextCompression::OrSymbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Effective image context optimization policy.

            context_compression:
          )
          end

          sig do
            override.returns(
              {context_compression: OpenAI::Responses::CompactedResponse::Image::ContextCompression::TaggedSymbol}
            )
          end
          def to_hash
          end

          # Effective image context optimization policy.
          module ContextCompression
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::CompactedResponse::Image::ContextCompression)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ENABLED = T.let(:enabled, OpenAI::Responses::CompactedResponse::Image::ContextCompression::TaggedSymbol)
            DISABLED = T.let(:disabled, OpenAI::Responses::CompactedResponse::Image::ContextCompression::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::CompactedResponse::Image::ContextCompression::TaggedSymbol])
            }
            def self.values
            end
          end
        end

      end

    end

  end
end
