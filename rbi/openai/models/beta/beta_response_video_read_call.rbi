# typed: strong

module OpenAI
  module Models

    BetaResponseVideoReadCall = Beta::BetaResponseVideoReadCall

    module Beta

      class BetaResponseVideoReadCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoReadCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoReadCall::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseVideoReadCall::Agent::OrHash).void }
        attr_writer :agent

        sig { returns(T.nilable(Float)) }
        attr_reader :compression

        sig { params(compression: Float).void }
        attr_writer :compression

        sig { returns(T.nilable(Float)) }
        attr_reader :end_seconds

        sig { params(end_seconds: Float).void }
        attr_writer :end_seconds

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoReadCall::Execution::TaggedSymbol)) }
        attr_reader :execution

        sig { params(execution: OpenAI::Beta::BetaResponseVideoReadCall::Execution::OrSymbol).void }
        attr_writer :execution

        # The uploaded video file ID for a server read.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        # Frame sampling, resizing, and crop options for a video read.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions)) }
        attr_reader :frames

        sig { params(frames: OpenAI::Beta::BetaResponseVideoFrameOptions::OrHash).void }
        attr_writer :frames

        sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Modality::TaggedSymbol])) }
        attr_reader :modalities

        sig { params(modalities: T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Modality::OrSymbol]).void }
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

            status: OpenAI::Beta::BetaResponseVideoReadCall::Status::OrSymbol,

            agent: OpenAI::Beta::BetaResponseVideoReadCall::Agent::OrHash,

            compression: Float,

            end_seconds: Float,

            execution: OpenAI::Beta::BetaResponseVideoReadCall::Execution::OrSymbol,

            file_id: String,

            frames: OpenAI::Beta::BetaResponseVideoFrameOptions::OrHash,

            modalities: T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Modality::OrSymbol],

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

          # The agent that produced this item.
          agent: nil,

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
              status: OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseVideoReadCall::Agent,
              compression: Float,
              end_seconds: Float,
              execution: OpenAI::Beta::BetaResponseVideoReadCall::Execution::TaggedSymbol,
              file_id: String,
              frames: OpenAI::Beta::BetaResponseVideoFrameOptions,
              modalities: T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Modality::TaggedSymbol],
              start_seconds: Float,
              video_id: String
            }
          )
        end
        def to_hash
        end

        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCall::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Status::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoReadCall::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The canonical name of the agent that produced this item.
          sig { returns(String) }
          attr_accessor :agent_name

          # The agent that produced this item.
          sig do
            params(

              agent_name: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The canonical name of the agent that produced this item.

            agent_name:
          )
          end

          sig do
            override.returns(
              {agent_name: String}
            )
          end
          def to_hash
          end

        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCall::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoReadCall::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoReadCall::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCall::Modality) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FRAMES = T.let(:frames, OpenAI::Beta::BetaResponseVideoReadCall::Modality::TaggedSymbol)
          AUDIO = T.let(:audio, OpenAI::Beta::BetaResponseVideoReadCall::Modality::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCall::Modality::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
