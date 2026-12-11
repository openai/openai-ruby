# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseReturnedVideoReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseReturnedVideoReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Responses::ResponseReturnedVideoReference::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The uploaded file ID returned for server execution.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        # The local identifier returned for client execution.
        sig { returns(T.nilable(String)) }
        attr_reader :video_id

        sig { params(video_id: String).void }
        attr_writer :video_id

        # A stored video reference with its resolved execution mode and source ID.
        sig do
          params(

            execution: OpenAI::Responses::ResponseReturnedVideoReference::Execution::OrSymbol,

            file_id: String,

            video_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          execution:,

          # The uploaded file ID returned for server execution.
          file_id: nil,

          # The local identifier returned for client execution.
          video_id: nil,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {
              execution: OpenAI::Responses::ResponseReturnedVideoReference::Execution::TaggedSymbol,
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

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseReturnedVideoReference::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseReturnedVideoReference::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseReturnedVideoReference::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseReturnedVideoReference::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

      end

    end

  end
end
