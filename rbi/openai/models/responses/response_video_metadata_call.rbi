# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoMetadataCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoMetadataCall::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The uploaded video file ID for a server read.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        sig { returns(T.nilable(String)) }
        attr_reader :video_id

        sig { params(video_id: String).void }
        attr_writer :video_id

        # A request to return the source video's metadata.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Responses::ResponseVideoMetadataCall::Execution::OrSymbol,

            file_id: String,

            video_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          # The uploaded video file ID for a server read.
          file_id: nil,

          video_id: nil,

          type: :video_metadata_call
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              execution: OpenAI::Responses::ResponseVideoMetadataCall::Execution::TaggedSymbol,
              type: Symbol,
              file_id: String,
              video_id: String
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoMetadataCall::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoMetadataCall::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoMetadataCall::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCall::Execution::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
