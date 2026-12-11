# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadataCall = Beta::BetaResponseVideoMetadataCall

    module Beta

      class BetaResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadataCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCall::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseVideoMetadataCall::Agent::OrHash).void }
        attr_writer :agent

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

            execution: OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::OrSymbol,

            agent: OpenAI::Beta::BetaResponseVideoMetadataCall::Agent::OrHash,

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

          # The agent that produced this item.
          agent: nil,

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
              execution: OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::TaggedSymbol,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseVideoMetadataCall::Agent,
              file_id: String,
              video_id: String
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoMetadataCall::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCall::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMetadataCall::Agent,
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
