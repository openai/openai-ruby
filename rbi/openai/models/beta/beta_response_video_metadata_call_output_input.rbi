# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadataCallOutputInput = Beta::BetaResponseVideoMetadataCallOutputInput

    module Beta

      class BetaResponseVideoMetadataCallOutputInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :call_id

        # Properties of the source video.
        sig { returns(T.any(OpenAI::Beta::BetaResponseVideoMetadataInput, String)) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent::OrHash)).void }
        attr_writer :agent

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::OrSymbol)) }
        attr_reader :execution

        sig { params(execution: OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::OrSymbol).void }
        attr_writer :execution

        # Source video metadata or a diagnostic from a server metadata call.
        sig do
          params(

            call_id: String,

            output: T.any(OpenAI::Beta::BetaResponseVideoMetadataInput::OrHash, String),

            id: T.nilable(String),

            agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent::OrHash),

            execution: OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::OrSymbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          call_id:,

          # Properties of the source video.
          output:,

          id: nil,

          # The agent that produced this item.
          agent: nil,

          execution: nil,

          type: :video_metadata_call_output
        )
        end

        sig do
          override.returns(
            {
              call_id: String,
              output: T.any(OpenAI::Beta::BetaResponseVideoMetadataInput, String),
              type: Symbol,
              id: T.nilable(String),
              agent: T.nilable(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent),
              execution: OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::OrSymbol
            }
          )
        end
        def to_hash
        end

        # Properties of the source video.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Beta::BetaResponseVideoMetadataInput, String) }

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Output::Variants]) }
          def self.variants
          end

        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent,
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

          TaggedSymbol = T.type_alias {
            T.all(Symbol, OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution)
          }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

      end

    end

  end
end
