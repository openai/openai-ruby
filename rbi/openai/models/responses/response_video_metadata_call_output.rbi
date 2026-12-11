# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoMetadataCallOutput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::TaggedSymbol) }
        attr_accessor :execution

        # Properties of the source video.
        sig { returns(T.any(OpenAI::Responses::ResponseVideoMetadata, String)) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        # Metadata returned in response to a video call.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::OrSymbol,

            output: T.any(OpenAI::Responses::ResponseVideoMetadata::OrHash, String),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          # Properties of the source video.
          output:,

          type: :video_metadata_call_output
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              execution: OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::TaggedSymbol,
              output: T.any(OpenAI::Responses::ResponseVideoMetadata, String),
              type: Symbol
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

        # Properties of the source video.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Responses::ResponseVideoMetadata, String) }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCallOutput::Output::Variants]) }
          def self.variants
          end

        end

      end

    end

  end
end
