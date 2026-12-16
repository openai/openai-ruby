# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # An event emitted by a Managed Agents session.
      module AgentSessionEvent
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Emitted when a turn or session fails.
        variant :error, -> { OpenAI::Beta::AgentSessionErrorEvent }

        # Emitted when recorded spend crosses an OpenAI-defined percentage of the session limit. A jump across several thresholds emits only the highest newly crossed threshold.
        variant(
          :"agent.session.budget_consumed_percentage",
          -> { OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent }
        )

        # Emitted when a hosted session environment is ready to connect.
        variant :"agent.session.environment.ready", -> { OpenAI::Beta::AgentSessionEnvironmentReadyEvent }

        # Emitted after an idle hosted session environment is checkpointed and stopped.
        variant :"agent.session.environment.suspended", -> { OpenAI::Beta::AgentSessionEnvironmentSuspendedEvent }

        # Emitted after a suspended hosted session environment and its checkpoint expire.
        variant :"agent.session.environment.expired", -> { OpenAI::Beta::AgentSessionEnvironmentExpiredEvent }

        # Emitted after a hosted sandbox is replaced. Conversation history survives; changes to the previous sandbox's files and processes do not.
        variant :"agent.session.environment.reset", -> { OpenAI::Beta::AgentSessionEnvironmentResetEvent }

        # Emitted when command execution produces an output delta.
        variant(
          :"agent.output.command_execution_output.delta",
          -> { OpenAI::Beta::AgentOutputCommandExecutionOutputDeltaEvent }
        )

        # Emitted when a session is created.
        variant :"agent.session.created", -> { OpenAI::Beta::AgentSessionCreatedEvent }

        # Emitted when a turn is created.
        variant :"agent.session.turn.created", -> { OpenAI::Beta::AgentSessionTurnCreatedEvent }

        # Emitted when a turn starts running.
        variant :"agent.session.turn.in_progress", -> { OpenAI::Beta::AgentSessionTurnInProgressEvent }

        # Emitted when a turn completes.
        variant :"agent.session.turn.completed", -> { OpenAI::Beta::AgentSessionTurnCompletedEvent }

        # Emitted when a turn fails.
        variant :"agent.session.turn.failed", -> { OpenAI::Beta::AgentSessionTurnFailedEvent }

        # Emitted when a turn is cancelled.
        variant :"agent.session.turn.cancelled", -> { OpenAI::Beta::AgentSessionTurnCancelledEvent }

        # Emitted when an item is added to a turn.
        variant :"agent.session.turn.item.added", -> { OpenAI::Beta::AgentSessionTurnItemAddedEvent }

        # Emitted before the stream closes when the session expires.
        variant :"agent.session.expired", -> { OpenAI::Beta::AgentSessionExpiredEvent }

        # Emitted when a session becomes idle.
        variant :"agent.session.idle", -> { OpenAI::Beta::AgentSessionIdleEvent }

        # Emitted when a session pauses because its spending limit was reached.
        variant :"agent.session.budget_reached", -> { OpenAI::Beta::AgentSessionBudgetReachedEvent }

        # Emitted when a session starts processing a turn.
        variant :"agent.session.in_progress", -> { OpenAI::Beta::AgentSessionInProgressEvent }

        # Emitted when a session is waiting for one or more required actions.
        variant :"agent.session.requires_action", -> { OpenAI::Beta::AgentSessionRequiresActionEvent }

        # Emitted when a session fails.
        variant :"agent.session.failed", -> { OpenAI::Beta::AgentSessionFailedEvent }

        # Emitted while a session environment is being prepared.
        variant :"agent.session.environment.pending", -> { OpenAI::Beta::AgentSessionEnvironmentPendingEvent }

        # Emitted when a session environment connects.
        variant :"agent.session.environment.connected", -> { OpenAI::Beta::AgentSessionEnvironmentConnectedEvent }

        # Emitted when a session environment disconnects.
        variant(
          :"agent.session.environment.disconnected",
          -> { OpenAI::Beta::AgentSessionEnvironmentDisconnectedEvent }
        )

        # Emitted when a session environment fails.
        variant :"agent.session.environment.failed", -> { OpenAI::Beta::AgentSessionEnvironmentFailedEvent }

        # Emitted when a subagent is created.
        variant :"agent.session.subagent.created", -> { OpenAI::Beta::AgentSessionSubagentCreatedEvent }

        # Emitted when a closed subagent successfully resumes.
        variant :"agent.session.subagent.active", -> { OpenAI::Beta::AgentSessionSubagentActiveEvent }

        # Emitted when a subagent is closed.
        variant :"agent.session.subagent.closed", -> { OpenAI::Beta::AgentSessionSubagentClosedEvent }

        # Emitted when an output item is complete.
        variant :"agent.session.turn.item.done", -> { OpenAI::Beta::AgentSessionTurnItemDoneEvent }

        # Emitted when an output text content part is added.
        variant(
          :"agent.session.turn.content_part.added",
          -> { OpenAI::Beta::AgentSessionTurnContentPartAddedEvent }
        )

        # Emitted when an output content part is complete.
        variant :"agent.session.turn.content_part.done", -> { OpenAI::Beta::AgentSessionTurnContentPartDoneEvent }

        # Emitted when text is appended to an output text content part.
        variant :"agent.session.turn.output_text.delta", -> { OpenAI::Beta::AgentSessionTurnOutputTextDeltaEvent }

        # Emitted when an output text content part is complete.
        variant :"agent.session.turn.output_text.done", -> { OpenAI::Beta::AgentSessionTurnOutputTextDoneEvent }

        # Emitted when a reasoning summary content part is added.
        variant(
          :"agent.session.turn.reasoning_summary_part.added",
          -> { OpenAI::Beta::AgentSessionTurnReasoningSummaryPartAddedEvent }
        )

        # Emitted when a reasoning summary part is complete.
        variant(
          :"agent.session.turn.reasoning_summary_part.done",
          -> { OpenAI::Beta::AgentSessionTurnReasoningSummaryPartDoneEvent }
        )

        # Emitted when text is appended to a reasoning summary.
        variant(
          :"agent.session.turn.reasoning_summary_text.delta",
          -> { OpenAI::Beta::AgentSessionTurnReasoningSummaryTextDeltaEvent }
        )

        # Emitted when a reasoning summary content part is complete.
        variant(
          :"agent.session.turn.reasoning_summary_text.done",
          -> { OpenAI::Beta::AgentSessionTurnReasoningSummaryTextDoneEvent }
        )

        # The outcome is available for evaluation lookups, even before the first turn.
        variant :"agent.session.outcome.set", -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeSet }

        # The outcome removed by a clear_outcome command.
        variant(
          :"agent.session.outcome.cleared",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeCleared }
        )

        variant(
          :"agent.session.outcome.evaluation.started",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationStarted }
        )

        variant(
          :"agent.session.outcome.evaluation.heartbeat",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationHeartbeat }
        )

        variant(
          :"agent.session.outcome.evaluation.completed",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationCompleted }
        )

        variant(
          :"agent.session.outcome.evaluation.failed",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationFailed }
        )

        variant(
          :"agent.session.outcome.evaluation.interrupted",
          -> { OpenAI::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationInterrupted }
        )

        class AgentSessionOutcomeSet < OpenAI::Internal::Type::BaseModel
          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute outcome_id
          #
          #   @return [String]
          required :outcome_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.set`.
          #
          #   @return [Symbol, :"agent.session.outcome.set"]
          required :type, const: :"agent.session.outcome.set"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(event_id:, outcome_id:, session_id:, obfuscation: nil, type: :"agent.session.outcome.set")
          #   The outcome is available for evaluation lookups, even before the first turn.
          #
          #   @param event_id [String]
          #
          #   @param outcome_id [String]
          #
          #   @param session_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.set"]
          #     The type of the object. Always `agent.session.outcome.set`.
        end

        class AgentSessionOutcomeCleared < OpenAI::Internal::Type::BaseModel
          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute outcome_id
          #
          #   @return [String]
          required :outcome_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.cleared`.
          #
          #   @return [Symbol, :"agent.session.outcome.cleared"]
          required :type, const: :"agent.session.outcome.cleared"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(event_id:, outcome_id:, session_id:, obfuscation: nil, type: :"agent.session.outcome.cleared")
          #   The outcome removed by a clear_outcome command.
          #
          #   @param event_id [String]
          #
          #   @param outcome_id [String]
          #
          #   @param session_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.cleared"]
          #     The type of the object. Always `agent.session.outcome.cleared`.
        end

        class AgentSessionOutcomeEvaluationStarted < OpenAI::Internal::Type::BaseModel
          # @!attribute evaluation
          #
          #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          required :evaluation, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation }

          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute turn_id
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.evaluation.started`.
          #
          #   @return [Symbol, :"agent.session.outcome.evaluation.started"]
          required :type, const: :"agent.session.outcome.evaluation.started"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(evaluation:, event_id:, session_id:, turn_id:, obfuscation: nil, type: :"agent.session.outcome.evaluation.started")
          #   @param evaluation [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          #
          #   @param event_id [String]
          #
          #   @param session_id [String]
          #
          #   @param turn_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.evaluation.started"]
          #     The type of the object. Always `agent.session.outcome.evaluation.started`.
        end

        class AgentSessionOutcomeEvaluationHeartbeat < OpenAI::Internal::Type::BaseModel
          # @!attribute evaluation
          #
          #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          required :evaluation, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation }

          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute turn_id
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.evaluation.heartbeat`.
          #
          #   @return [Symbol, :"agent.session.outcome.evaluation.heartbeat"]
          required :type, const: :"agent.session.outcome.evaluation.heartbeat"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(evaluation:, event_id:, session_id:, turn_id:, obfuscation: nil, type: :"agent.session.outcome.evaluation.heartbeat")
          #   @param evaluation [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          #
          #   @param event_id [String]
          #
          #   @param session_id [String]
          #
          #   @param turn_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.evaluation.heartbeat"]
          #     The type of the object. Always `agent.session.outcome.evaluation.heartbeat`.
        end

        class AgentSessionOutcomeEvaluationCompleted < OpenAI::Internal::Type::BaseModel
          # @!attribute evaluation
          #
          #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          required :evaluation, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation }

          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute turn_id
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.evaluation.completed`.
          #
          #   @return [Symbol, :"agent.session.outcome.evaluation.completed"]
          required :type, const: :"agent.session.outcome.evaluation.completed"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(evaluation:, event_id:, session_id:, turn_id:, obfuscation: nil, type: :"agent.session.outcome.evaluation.completed")
          #   @param evaluation [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          #
          #   @param event_id [String]
          #
          #   @param session_id [String]
          #
          #   @param turn_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.evaluation.completed"]
          #     The type of the object. Always `agent.session.outcome.evaluation.completed`.
        end

        class AgentSessionOutcomeEvaluationFailed < OpenAI::Internal::Type::BaseModel
          # @!attribute evaluation
          #
          #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          required :evaluation, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation }

          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute turn_id
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.evaluation.failed`.
          #
          #   @return [Symbol, :"agent.session.outcome.evaluation.failed"]
          required :type, const: :"agent.session.outcome.evaluation.failed"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(evaluation:, event_id:, session_id:, turn_id:, obfuscation: nil, type: :"agent.session.outcome.evaluation.failed")
          #   @param evaluation [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          #
          #   @param event_id [String]
          #
          #   @param session_id [String]
          #
          #   @param turn_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.evaluation.failed"]
          #     The type of the object. Always `agent.session.outcome.evaluation.failed`.
        end

        class AgentSessionOutcomeEvaluationInterrupted < OpenAI::Internal::Type::BaseModel
          # @!attribute evaluation
          #
          #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          required :evaluation, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation }

          # @!attribute event_id
          #
          #   @return [String]
          required :event_id, String

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute turn_id
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.outcome.evaluation.interrupted`.
          #
          #   @return [Symbol, :"agent.session.outcome.evaluation.interrupted"]
          required :type, const: :"agent.session.outcome.evaluation.interrupted"

          # @!attribute obfuscation
          #   Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @return [String, nil]
          optional :obfuscation, String

          # @!method initialize(evaluation:, event_id:, session_id:, turn_id:, obfuscation: nil, type: :"agent.session.outcome.evaluation.interrupted")
          #   @param evaluation [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
          #
          #   @param event_id [String]
          #
          #   @param session_id [String]
          #
          #   @param turn_id [String]
          #
          #   @param obfuscation [String]
          #     Random alphanumeric padding. Present when stream obfuscation is enabled.
          #
          #   @param type [Symbol, :"agent.session.outcome.evaluation.interrupted"]
          #     The type of the object. Always `agent.session.outcome.evaluation.interrupted`.
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::AgentSessionErrorEvent, OpenAI::Models::Beta::AgentSessionBudgetConsumedPercentageEvent, OpenAI::Models::Beta::AgentSessionEnvironmentReadyEvent, OpenAI::Models::Beta::AgentSessionEnvironmentSuspendedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentExpiredEvent, OpenAI::Models::Beta::AgentSessionEnvironmentResetEvent, OpenAI::Models::Beta::AgentOutputCommandExecutionOutputDeltaEvent, OpenAI::Models::Beta::AgentSessionCreatedEvent, OpenAI::Models::Beta::AgentSessionTurnCreatedEvent, OpenAI::Models::Beta::AgentSessionTurnInProgressEvent, OpenAI::Models::Beta::AgentSessionTurnCompletedEvent, OpenAI::Models::Beta::AgentSessionTurnFailedEvent, OpenAI::Models::Beta::AgentSessionTurnCancelledEvent, OpenAI::Models::Beta::AgentSessionTurnItemAddedEvent, OpenAI::Models::Beta::AgentSessionExpiredEvent, OpenAI::Models::Beta::AgentSessionIdleEvent, OpenAI::Models::Beta::AgentSessionBudgetReachedEvent, OpenAI::Models::Beta::AgentSessionInProgressEvent, OpenAI::Models::Beta::AgentSessionRequiresActionEvent, OpenAI::Models::Beta::AgentSessionFailedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentPendingEvent, OpenAI::Models::Beta::AgentSessionEnvironmentConnectedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentDisconnectedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentFailedEvent, OpenAI::Models::Beta::AgentSessionSubagentCreatedEvent, OpenAI::Models::Beta::AgentSessionSubagentActiveEvent, OpenAI::Models::Beta::AgentSessionSubagentClosedEvent, OpenAI::Models::Beta::AgentSessionTurnItemDoneEvent, OpenAI::Models::Beta::AgentSessionTurnContentPartAddedEvent, OpenAI::Models::Beta::AgentSessionTurnContentPartDoneEvent, OpenAI::Models::Beta::AgentSessionTurnOutputTextDeltaEvent, OpenAI::Models::Beta::AgentSessionTurnOutputTextDoneEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryPartAddedEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryPartDoneEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryTextDeltaEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryTextDoneEvent, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeSet, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeCleared, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationStarted, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationHeartbeat, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationCompleted, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationFailed, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationInterrupted)]
      end
    end
  end
end
