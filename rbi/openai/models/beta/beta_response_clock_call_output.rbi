# typed: strong

module OpenAI
  module Models

    BetaResponseClockCallOutput = Beta::BetaResponseClockCallOutput

    module Beta

      class BetaResponseClockCallOutput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseClockCallOutput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseClockCallOutput::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseClockCallOutput::Agent::OrHash).void }
        attr_writer :agent

        # The UTC time returned by the hosted clock for the matching `call_id`.
        sig do
          params(

            id: String,

            call_id: String,

            output: String,

            agent: OpenAI::Beta::BetaResponseClockCallOutput::Agent::OrHash,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          # RFC 3339 timestamp in UTC.
          output:,

          # The agent that produced this item.
          agent: nil,

          type: :clock_call_output
        )
        end

        sig do
          override.returns(
            {
              id: String,
              call_id: String,
              output: String,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseClockCallOutput::Agent
            }
          )
        end
        def to_hash
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseClockCallOutput::Agent,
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
