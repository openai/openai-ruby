# typed: strong

module OpenAI
  module Models

    BetaResponseVideoReadCallOutput = Beta::BetaResponseVideoReadCallOutput

    module Beta

      class BetaResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoReadCallOutput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent::OrHash).void }
        attr_writer :agent

        # Timestamped frames and audio for a requested video interval.
        sig { returns(T.nilable(T.any(OpenAI::Beta::BetaResponseVideoMedia, String))) }
        attr_reader :output

        sig { params(output: T.any(OpenAI::Beta::BetaResponseVideoMedia::OrHash, String)).void }
        attr_writer :output

        # Frames, audio, or a diagnostic returned in response to a video read call.
        sig do
          params(

            id: String,

            call_id: String,

            execution: OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::OrSymbol,

            status: OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::OrSymbol,

            agent: OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent::OrHash,

            output: T.any(OpenAI::Beta::BetaResponseVideoMedia::OrHash, String),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          execution:,

          status:,

          # The agent that produced this item.
          agent: nil,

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
              execution: OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::TaggedSymbol,
              status: OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent,
              output: T.any(OpenAI::Beta::BetaResponseVideoMedia, String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCallOutput::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallOutput::Status::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent,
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

        # Timestamped frames and audio for a requested video interval.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Beta::BetaResponseVideoMedia, String) }

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallOutput::Output::Variants]) }
          def self.variants
          end

        end

      end

    end

  end
end
