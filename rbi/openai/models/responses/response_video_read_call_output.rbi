# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoReadCallOutput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoReadCallOutput::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        # Timestamped frames and audio for a requested video interval.
        sig { returns(T.nilable(T.any(OpenAI::Responses::ResponseVideoMedia, String))) }
        attr_reader :output

        sig { params(output: T.any(OpenAI::Responses::ResponseVideoMedia::OrHash, String)).void }
        attr_writer :output

        # Frames, audio, or a diagnostic returned in response to a video read call.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Responses::ResponseVideoReadCallOutput::Execution::OrSymbol,

            status: OpenAI::Responses::ResponseVideoReadCallOutput::Status::OrSymbol,

            output: T.any(OpenAI::Responses::ResponseVideoMedia::OrHash, String),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          status:,

          # Timestamped frames and audio for a requested video interval.
          output: nil,

          type: :video_read_call_output
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              execution: OpenAI::Responses::ResponseVideoReadCallOutput::Execution::TaggedSymbol,
              status: OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol,
              type: Symbol,
              output: T.any(OpenAI::Responses::ResponseVideoMedia, String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCallOutput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoReadCallOutput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoReadCallOutput::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallOutput::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCallOutput::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallOutput::Status::TaggedSymbol]) }
          def self.values
          end
        end

        # Timestamped frames and audio for a requested video interval.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Responses::ResponseVideoMedia, String) }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallOutput::Output::Variants]) }
          def self.variants
          end

        end

      end

    end

  end
end
