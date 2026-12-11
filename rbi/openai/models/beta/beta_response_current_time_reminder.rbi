# typed: strong

module OpenAI
  module Models

    BetaResponseCurrentTimeReminder = Beta::BetaResponseCurrentTimeReminder

    module Beta

      class BetaResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseCurrentTimeReminder,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :current_time

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent::OrHash).void }
        attr_writer :agent

        # A reminder of the current UTC time that the server supplied to the model.
        sig do
          params(

            id: String,

            current_time: String,

            agent: OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent::OrHash,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          # RFC 3339 timestamp in UTC.
          current_time:,

          # The agent that produced this item.
          agent: nil,

          type: :current_time_reminder
        )
        end

        sig do
          override.returns(
            {
              id: String,
              current_time: String,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent
            }
          )
        end
        def to_hash
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent,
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
