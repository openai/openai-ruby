# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoReadCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoReadCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(Float)) }
        attr_reader :compression

        sig { params(compression: Float).void }
        attr_writer :compression

        sig { returns(T.nilable(Float)) }
        attr_reader :end_seconds

        sig { params(end_seconds: Float).void }
        attr_writer :end_seconds

        sig { returns(T.nilable(OpenAI::Responses::ResponseVideoReadCall::Execution::TaggedSymbol)) }
        attr_reader :execution

        sig { params(execution: OpenAI::Responses::ResponseVideoReadCall::Execution::OrSymbol).void }
        attr_writer :execution

        # The uploaded video file ID for a server read.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        # Frame sampling, resizing, and crop options for a video read.
        sig { returns(T.nilable(OpenAI::Responses::ResponseVideoFrameOptions)) }
        attr_reader :frames

        sig { params(frames: OpenAI::Responses::ResponseVideoFrameOptions::OrHash).void }
        attr_writer :frames

        sig { returns(T.nilable(T::Array[OpenAI::Responses::ResponseVideoReadCall::Modality::TaggedSymbol])) }
        attr_reader :modalities

        sig { params(modalities: T::Array[OpenAI::Responses::ResponseVideoReadCall::Modality::OrSymbol]).void }
        attr_writer :modalities

        sig { returns(T.nilable(Float)) }
        attr_reader :start_seconds

        sig { params(start_seconds: Float).void }
        attr_writer :start_seconds

        sig { returns(T.nilable(String)) }
        attr_reader :video_id

        sig { params(video_id: String).void }
        attr_writer :video_id

        # A request to read an interval of video.
        sig do
          params(

            id: String,

            call_id: String,

            status: OpenAI::Responses::ResponseVideoReadCall::Status::OrSymbol,

            compression: Float,

            end_seconds: Float,

            execution: OpenAI::Responses::ResponseVideoReadCall::Execution::OrSymbol,

            file_id: String,

            frames: OpenAI::Responses::ResponseVideoFrameOptions::OrHash,

            modalities: T::Array[OpenAI::Responses::ResponseVideoReadCall::Modality::OrSymbol],

            start_seconds: Float,

            video_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          status:,

          compression: nil,

          end_seconds: nil,

          execution: nil,

          # The uploaded video file ID for a server read.
          file_id: nil,

          # Frame sampling, resizing, and crop options for a video read.
          frames: nil,

          modalities: nil,

          start_seconds: nil,

          video_id: nil,

          type: :video_read_call
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              status: OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol,
              type: Symbol,
              compression: Float,
              end_seconds: Float,
              execution: OpenAI::Responses::ResponseVideoReadCall::Execution::TaggedSymbol,
              file_id: String,
              frames: OpenAI::Responses::ResponseVideoFrameOptions,
              modalities: T::Array[OpenAI::Responses::ResponseVideoReadCall::Modality::TaggedSymbol],
              start_seconds: Float,
              video_id: String
            }
          )
        end
        def to_hash
        end

        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCall::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCall::Status::TaggedSymbol]) }
          def self.values
          end
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCall::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoReadCall::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoReadCall::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCall::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCall::Modality) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FRAMES = T.let(:frames, OpenAI::Responses::ResponseVideoReadCall::Modality::TaggedSymbol)
          AUDIO = T.let(:audio, OpenAI::Responses::ResponseVideoReadCall::Modality::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCall::Modality::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
