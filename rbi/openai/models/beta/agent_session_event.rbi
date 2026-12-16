# typed: strong

module OpenAI
  module Models

    module Beta

      # An event emitted by a Managed Agents session.
      module AgentSessionEvent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSessionErrorEvent,
            OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent,
            OpenAI::Beta::AgentSessionEnvironmentReadyEvent,
            OpenAI::Beta::AgentSessionEnvironmentSuspendedEvent,
            OpenAI::Beta::AgentSessionEnvironmentExpiredEvent,
            OpenAI::Beta::AgentSessionEnvironmentResetEvent,
            OpenAI::Beta::AgentOutputCommandExecutionOutputDeltaEvent,
            OpenAI::Beta::AgentSessionCreatedEvent,
            OpenAI::Beta::AgentSessionTurnCreatedEvent,
            OpenAI::Beta::AgentSessionTurnInProgressEvent,
            OpenAI::Beta::AgentSessionTurnCompletedEvent,
            OpenAI::Beta::AgentSessionTurnFailedEvent,
            OpenAI::Beta::AgentSessionTurnCancelledEvent,
            OpenAI::Beta::AgentSessionTurnItemAddedEvent,
            OpenAI::Beta::AgentSessionExpiredEvent,
            OpenAI::Beta::AgentSessionIdleEvent,
            OpenAI::Beta::AgentSessionBudgetReachedEvent,
            OpenAI::Beta::AgentSessionInProgressEvent,
            OpenAI::Beta::AgentSessionRequiresActionEvent,
            OpenAI::Beta::AgentSessionFailedEvent,
            OpenAI::Beta::AgentSessionEnvironmentPendingEvent,
            OpenAI::Beta::AgentSessionEnvironmentConnectedEvent,
            OpenAI::Beta::AgentSessionEnvironmentDisconnectedEvent,
            OpenAI::Beta::AgentSessionEnvironmentFailedEvent,
            OpenAI::Beta::AgentSessionSubagentCreatedEvent,
            OpenAI::Beta::AgentSessionSubagentActiveEvent,
            OpenAI::Beta::AgentSessionSubagentClosedEvent,
            OpenAI::Beta::AgentSessionTurnItemDoneEvent,
            OpenAI::Beta::AgentSessionTurnContentPartAddedEvent,
            OpenAI::Beta::AgentSessionTurnContentPartDoneEvent,
            OpenAI::Beta::AgentSessionTurnOutputTextDeltaEvent,
            OpenAI::Beta::AgentSessionTurnOutputTextDoneEvent,
            OpenAI::Beta::AgentSessionTurnReasoningSummaryPartAddedEvent,
            OpenAI::Beta::AgentSessionTurnReasoningSummaryPartDoneEvent,
            OpenAI::Beta::AgentSessionTurnReasoningSummaryTextDeltaEvent,
            OpenAI::Beta::AgentSessionTurnReasoningSummaryTextDoneEvent,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeSet,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeCleared,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationStarted,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationHeartbeat,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationCompleted,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationFailed,
            OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationInterrupted
          )
        end

        class AgentSessionOutcomeSet < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeSet,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :outcome_id

          sig { returns(String) }
          attr_accessor :session_id

          # The type of the object. Always `agent.session.outcome.set`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          # The outcome is available for evaluation lookups, even before the first turn.
          sig do
            params(

              event_id: String,

              outcome_id: String,

              session_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            event_id:,

            outcome_id:,

            session_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.set`.

            type: :"agent.session.outcome.set"
          )
          end

          sig do
            override.returns(
              {event_id: String, outcome_id: String, session_id: String, type: Symbol, obfuscation: String}
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeCleared < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeCleared,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :outcome_id

          sig { returns(String) }
          attr_accessor :session_id

          # The type of the object. Always `agent.session.outcome.cleared`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          # The outcome removed by a clear_outcome command.
          sig do
            params(

              event_id: String,

              outcome_id: String,

              session_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            event_id:,

            outcome_id:,

            session_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.cleared`.

            type: :"agent.session.outcome.cleared"
          )
          end

          sig do
            override.returns(
              {event_id: String, outcome_id: String, session_id: String, type: Symbol, obfuscation: String}
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeEvaluationStarted < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationStarted,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation) }
          attr_reader :evaluation

          sig { params(evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash).void }
          attr_writer :evaluation

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :session_id

          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.outcome.evaluation.started`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          sig do
            params(

              evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash,

              event_id: String,

              session_id: String,

              turn_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            evaluation:,

            event_id:,

            session_id:,

            turn_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.evaluation.started`.

            type: :"agent.session.outcome.evaluation.started"
          )
          end

          sig do
            override.returns(
              {
                evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                event_id: String,
                session_id: String,
                turn_id: String,
                type: Symbol,
                obfuscation: String
              }
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeEvaluationHeartbeat < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationHeartbeat,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation) }
          attr_reader :evaluation

          sig { params(evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash).void }
          attr_writer :evaluation

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :session_id

          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.outcome.evaluation.heartbeat`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          sig do
            params(

              evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash,

              event_id: String,

              session_id: String,

              turn_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            evaluation:,

            event_id:,

            session_id:,

            turn_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.evaluation.heartbeat`.

            type: :"agent.session.outcome.evaluation.heartbeat"
          )
          end

          sig do
            override.returns(
              {
                evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                event_id: String,
                session_id: String,
                turn_id: String,
                type: Symbol,
                obfuscation: String
              }
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeEvaluationCompleted < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationCompleted,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation) }
          attr_reader :evaluation

          sig { params(evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash).void }
          attr_writer :evaluation

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :session_id

          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.outcome.evaluation.completed`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          sig do
            params(

              evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash,

              event_id: String,

              session_id: String,

              turn_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            evaluation:,

            event_id:,

            session_id:,

            turn_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.evaluation.completed`.

            type: :"agent.session.outcome.evaluation.completed"
          )
          end

          sig do
            override.returns(
              {
                evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                event_id: String,
                session_id: String,
                turn_id: String,
                type: Symbol,
                obfuscation: String
              }
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeEvaluationFailed < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationFailed,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation) }
          attr_reader :evaluation

          sig { params(evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash).void }
          attr_writer :evaluation

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :session_id

          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.outcome.evaluation.failed`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          sig do
            params(

              evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash,

              event_id: String,

              session_id: String,

              turn_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            evaluation:,

            event_id:,

            session_id:,

            turn_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.evaluation.failed`.

            type: :"agent.session.outcome.evaluation.failed"
          )
          end

          sig do
            override.returns(
              {
                evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                event_id: String,
                session_id: String,
                turn_id: String,
                type: Symbol,
                obfuscation: String
              }
            )
          end
          def to_hash
          end

        end

        class AgentSessionOutcomeEvaluationInterrupted < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationInterrupted,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation) }
          attr_reader :evaluation

          sig { params(evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash).void }
          attr_writer :evaluation

          sig { returns(String) }
          attr_accessor :event_id

          sig { returns(String) }
          attr_accessor :session_id

          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.outcome.evaluation.interrupted`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Random alphanumeric padding. Present when stream obfuscation is enabled.
          sig { returns(T.nilable(String)) }
          attr_reader :obfuscation

          sig { params(obfuscation: String).void }
          attr_writer :obfuscation

          sig do
            params(

              evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::OrHash,

              event_id: String,

              session_id: String,

              turn_id: String,

              obfuscation: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            evaluation:,

            event_id:,

            session_id:,

            turn_id:,

            # Random alphanumeric padding. Present when stream obfuscation is enabled.
            obfuscation: nil,

            # The type of the object. Always `agent.session.outcome.evaluation.interrupted`.

            type: :"agent.session.outcome.evaluation.interrupted"
          )
          end

          sig do
            override.returns(
              {
                evaluation: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                event_id: String,
                session_id: String,
                turn_id: String,
                type: Symbol,
                obfuscation: String
              }
            )
          end
          def to_hash
          end

        end

        sig { override.returns(T::Array[OpenAI::Beta::AgentSessionEvent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
