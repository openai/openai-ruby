# typed: strong

module OpenAI
  module Models

    BetaResponseVideoReadCallInput = Beta::BetaResponseVideoReadCallInput

    module Beta

      class BetaResponseVideoReadCallInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoReadCallInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(Float) }
        attr_accessor :end_seconds

        sig { returns(OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::OrSymbol) }
        attr_accessor :execution

        sig { returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::OrSymbol]) }
        attr_accessor :modalities

        sig { returns(Float) }
        attr_accessor :start_seconds

        sig { returns(Symbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoReadCallInput::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallInput::Agent::OrHash)).void }
        attr_writer :agent

        sig { returns(T.nilable(Float)) }
        attr_accessor :compression

        # The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        sig { returns(T.nilable(String)) }
        attr_accessor :file_id

        # Frame sampling, resizing, and crop options for a video read.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions)) }
        attr_reader :frames

        sig { params(frames: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::OrHash)).void }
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

            execution: OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::OrSymbol,

            modalities: T::Array[OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::OrSymbol],

            start_seconds: Float,

            agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallInput::Agent::OrHash),

            compression: T.nilable(Float),

            file_id: T.nilable(String),

            frames: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::OrHash),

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

          # The agent that produced this item.
          agent: nil,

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
              execution: OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::OrSymbol,
              modalities: T::Array[OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::OrSymbol],
              start_seconds: Float,
              status: Symbol,
              type: Symbol,
              agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallInput::Agent),
              compression: T.nilable(Float),
              file_id: T.nilable(String),
              frames: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions),
              video_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCallInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallInput::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCallInput::Modality) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FRAMES = T.let(:frames, OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::TaggedSymbol)
          AUDIO = T.let(:audio, OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallInput::Modality::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoReadCallInput::Agent,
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

      end

    end

  end
end
