# typed: strong

module OpenAI
  module Models

    BetaResponseVideoReadCallOutputInput = Beta::BetaResponseVideoReadCallOutputInput

    module Beta

      class BetaResponseVideoReadCallOutputInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoReadCallOutputInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::OrSymbol) }
        attr_accessor :execution

        # Return a diagnostic string if the requested media could not be read.
        sig { returns(T.any(OpenAI::Beta::BetaResponseVideoMediaInput, String)) }
        attr_accessor :output

        # The tool finished processing the call and returned media or a diagnostic.
        sig { returns(Symbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent::OrHash)).void }
        attr_writer :agent

        # Media or a diagnostic supplied in response to a video read call.
        sig do
          params(

            call_id: String,

            execution: OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::OrSymbol,

            output: T.any(OpenAI::Beta::BetaResponseVideoMediaInput::OrHash, String),

            id: T.nilable(String),

            agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent::OrHash),

            status: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          call_id:,

          execution:,

          # Return a diagnostic string if the requested media could not be read.
          output:,

          id: nil,

          # The agent that produced this item.
          agent: nil,

          # The tool finished processing the call and returned media or a diagnostic.
          status: :completed,

          type: :video_read_call_output
        )
        end

        sig do
          override.returns(
            {
              call_id: String,
              execution: OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::OrSymbol,
              output: T.any(OpenAI::Beta::BetaResponseVideoMediaInput, String),
              status: Symbol,
              type: Symbol,
              id: T.nilable(String),
              agent: T.nilable(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

        # Return a diagnostic string if the requested media could not be read.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Beta::BetaResponseVideoMediaInput, String) }

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Output::Variants]) }
          def self.variants
          end

        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent,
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
