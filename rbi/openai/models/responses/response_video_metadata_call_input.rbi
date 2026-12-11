# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoMetadataCallInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoMetadataCallInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::OrSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        sig { returns(T.nilable(String)) }
        attr_accessor :file_id

        # The client video ID, 1 to 64 UTF-8 bytes.
        sig { returns(T.nilable(String)) }
        attr_accessor :video_id

        # A request to return the source video's metadata.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::OrSymbol,

            file_id: T.nilable(String),

            video_id: T.nilable(String),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          # The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
          file_id: nil,

          # The client video ID, 1 to 64 UTF-8 bytes.
          video_id: nil,

          type: :video_metadata_call
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              execution: OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::OrSymbol,
              type: Symbol,
              file_id: T.nilable(String),
              video_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoMetadataCallInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCallInput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

      end

    end

  end
end
