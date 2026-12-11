# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadataCallOutput = Beta::BetaResponseVideoMetadataCallOutput

    module Beta

      class BetaResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadataCallOutput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::TaggedSymbol) }
        attr_accessor :execution

        # Properties of the source video.
        sig { returns(T.any(OpenAI::Beta::BetaResponseVideoMetadata, String)) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent::OrHash).void }
        attr_writer :agent

        # Metadata returned in response to a video call.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::OrSymbol,

            output: T.any(OpenAI::Beta::BetaResponseVideoMetadata::OrHash, String),

            agent: OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent::OrHash,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          # Properties of the source video.
          output:,

          # The agent that produced this item.
          agent: nil,

          type: :video_metadata_call_output
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              execution: OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::TaggedSymbol,
              output: T.any(OpenAI::Beta::BetaResponseVideoMetadata, String),
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

        # Properties of the source video.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Beta::BetaResponseVideoMetadata, String) }

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Output::Variants]) }
          def self.variants
          end

        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent,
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
