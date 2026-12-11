# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadataCallInput = Beta::BetaResponseVideoMetadataCallInput

    module Beta

      class BetaResponseVideoMetadataCallInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadataCallInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::OrSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent::OrHash)).void }
        attr_writer :agent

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

            execution: OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::OrSymbol,

            agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent::OrHash),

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

          # The agent that produced this item.
          agent: nil,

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
              execution: OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::OrSymbol,
              type: Symbol,
              agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent),
              file_id: T.nilable(String),
              video_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCallInput::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent,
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
