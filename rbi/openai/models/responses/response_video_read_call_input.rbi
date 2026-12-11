# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoReadCallInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoReadCallInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(Float) }
        attr_accessor :end_seconds

        sig { returns(OpenAI::Responses::ResponseVideoReadCallInput::Execution::OrSymbol) }
        attr_accessor :execution

        sig { returns(T::Array[OpenAI::Responses::ResponseVideoReadCallInput::Modality::OrSymbol]) }
        attr_accessor :modalities

        sig { returns(Float) }
        attr_accessor :start_seconds

        sig { returns(Symbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(Float)) }
        attr_accessor :compression

        # The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        sig { returns(T.nilable(String)) }
        attr_accessor :file_id

        # Frame sampling, resizing, and crop options for a video read.
        sig { returns(T.nilable(OpenAI::Responses::ResponseVideoFrameOptions)) }
        attr_reader :frames

        sig { params(frames: T.nilable(OpenAI::Responses::ResponseVideoFrameOptions::OrHash)).void }
        attr_writer :frames

        # The client video ID, 1 to 64 UTF-8 bytes.
        sig { returns(T.nilable(String)) }
        attr_accessor :video_id

        # A request to read an interval of video. Only completed calls can be replayed.
        sig do
          params(

            id: String,

            call_id: String,

            end_seconds: Float,

            execution: OpenAI::Responses::ResponseVideoReadCallInput::Execution::OrSymbol,

            modalities: T::Array[OpenAI::Responses::ResponseVideoReadCallInput::Modality::OrSymbol],

            start_seconds: Float,

            compression: T.nilable(Float),

            file_id: T.nilable(String),

            frames: T.nilable(OpenAI::Responses::ResponseVideoFrameOptions::OrHash),

            video_id: T.nilable(String),

            status: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          end_seconds:,

          execution:,

          modalities:,

          start_seconds:,

          compression: nil,

          # The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
          file_id: nil,

          # Frame sampling, resizing, and crop options for a video read.
          frames: nil,

          # The client video ID, 1 to 64 UTF-8 bytes.
          video_id: nil,

          status: :completed,

          type: :video_read_call
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              end_seconds: Float,
              execution: OpenAI::Responses::ResponseVideoReadCallInput::Execution::OrSymbol,
              modalities: T::Array[OpenAI::Responses::ResponseVideoReadCallInput::Modality::OrSymbol],
              start_seconds: Float,
              status: Symbol,
              type: Symbol,
              compression: T.nilable(Float),
              file_id: T.nilable(String),
              frames: T.nilable(OpenAI::Responses::ResponseVideoFrameOptions),
              video_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCallInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoReadCallInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoReadCallInput::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallInput::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCallInput::Modality) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FRAMES = T.let(:frames, OpenAI::Responses::ResponseVideoReadCallInput::Modality::TaggedSymbol)
          AUDIO = T.let(:audio, OpenAI::Responses::ResponseVideoReadCallInput::Modality::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallInput::Modality::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
