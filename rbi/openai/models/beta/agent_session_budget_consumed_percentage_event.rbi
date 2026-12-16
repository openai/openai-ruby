# typed: strong

module OpenAI
  module Models

    module Beta

      class AgentSessionBudgetConsumedPercentageEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique event ID. Retries of this crossing retain the same ID.
        sig { returns(String) }
        attr_accessor :event_id

        # The session whose spending crossed the threshold.
        sig { returns(String) }
        attr_accessor :session_id

        # The limit used for this crossing, unaffected by later budget edits.
        sig { returns(OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl) }
        attr_reader :spend_control

        sig {
          params(spend_control: OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl::OrHash).void
        }
        attr_writer :spend_control

        # The highest newly crossed integer percentage. Additional values may be enabled.
        sig { returns(Integer) }
        attr_accessor :threshold_percentage

        # The type of the object. Always `agent.session.budget_consumed_percentage`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Random alphanumeric padding. Present when stream obfuscation is enabled.
        sig { returns(T.nilable(String)) }
        attr_reader :obfuscation

        sig { params(obfuscation: String).void }
        attr_writer :obfuscation

        # Emitted when recorded spend crosses an OpenAI-defined percentage of the session
        # limit. A jump across several thresholds emits only the highest newly crossed
        # threshold.
        sig do
          params(

            event_id: String,

            session_id: String,

            spend_control: OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl::OrHash,

            threshold_percentage: Integer,

            obfuscation: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique event ID. Retries of this crossing retain the same ID.
          event_id:,

          # The session whose spending crossed the threshold.
          session_id:,

          # The limit used for this crossing, unaffected by later budget edits.
          spend_control:,

          # The highest newly crossed integer percentage. Additional values may be enabled.
          threshold_percentage:,

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          obfuscation: nil,

          # The type of the object. Always `agent.session.budget_consumed_percentage`.

          type: :"agent.session.budget_consumed_percentage"
        )
        end

        sig do
          override.returns(
            {
              event_id: String,
              session_id: String,
              spend_control: OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl,
              threshold_percentage: Integer,
              type: Symbol,
              obfuscation: String
            }
          )
        end
        def to_hash
        end

        class SpendControl < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl,
              OpenAI::Internal::AnyHash
            )
          end

          # The currency of the limit, always USD.
          sig { returns(Symbol) }
          attr_accessor :currency

          # The positive limit in USD cents at the time of this event.
          sig { returns(Integer) }
          attr_accessor :limit

          # The limit used for this crossing, unaffected by later budget edits.
          sig do
            params(

              limit: Integer,

              currency: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The positive limit in USD cents at the time of this event.
            limit:,

            # The currency of the limit, always USD.

            currency: :usd
          )
          end

          sig do
            override.returns(
              {currency: Symbol, limit: Integer}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
