# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoMetadataCallOutputInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoMetadataCallOutputInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :call_id

        # Properties of the source video.
        sig { returns(T.any(OpenAI::Responses::ResponseVideoMetadataInput, String)) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_accessor :id

        sig { returns(T.nilable(OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::OrSymbol)) }
        attr_reader :execution

        sig { params(execution: OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::OrSymbol).void }
        attr_writer :execution

        # Source video metadata or a diagnostic from a server metadata call.
        sig do
          params(

            call_id: String,

            output: T.any(OpenAI::Responses::ResponseVideoMetadataInput::OrHash, String),

            id: T.nilable(String),

            execution: OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::OrSymbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          call_id:,

          # Properties of the source video.
          output:,

          id: nil,

          execution: nil,

          type: :video_metadata_call_output
        )
        end

        sig do
          override.returns(
            {
              call_id: String,
              output: T.any(OpenAI::Responses::ResponseVideoMetadataInput, String),
              type: Symbol,
              id: T.nilable(String),
              execution: OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Properties of the source video.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Responses::ResponseVideoMetadataInput, String) }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Output::Variants]) }
          def self.variants
          end

        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias {
            T.all(Symbol, OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution)
          }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

      end

    end

  end
end
