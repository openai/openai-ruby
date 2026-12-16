# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class Sessions
          class Events
            # Submits message, cancellation, tool-result, or computer-use approval-response
            # events to a managed agent session. Cancellation can recover a still-open turn
            # whose backend execution has ended by marking it cancelled and abandoning
            # unpublished outputs. Saved results, published files, and existing terminal
            # outcomes are preserved. HTTP 202 confirms acceptance, not durable completion.
            # See
            # [session events](https://developers.openai.com/api/docs/guides/agents-api/sessions/events).
            #
            # @overload create(session_id, events:, idempotency_key: nil, request_options: {})
            #
            # @param session_id [String]
            #   Path param: The ID of the session.
            #
            # @param events [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>]
            #   Body param: The input events to submit to the session.
            #
            # @param idempotency_key [String]
            #   Header param: An optional client-generated key for message submissions. Retry
            #   the same message with the same key and identical input within the 24-hour replay
            #   window; a retry replays the original outcome if it is available. After the
            #   window expires, a key whose outcome is unavailable may return 409. After a
            #   timeout or server error, inspect the session history and items before
            #   resubmitting. Use a new key for a new message, or only after confirming the
            #   earlier message did not execute.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [nil]
            #
            # @see OpenAI::Models::Beta::Agents::Sessions::EventCreateParams
            def create(session_id, params)
              parsed, options = OpenAI::Beta::Agents::Sessions::EventCreateParams.dump_request(params)
              header_params = {idempotency_key: "idempotency-key"}
              @client.request(
                method: :post,
                path: ["agents/sessions/%1$s/events", session_id],
                headers: {"openai-beta" => "agents=v1"}.merge(
                  parsed.slice(*header_params.keys).transform_keys(header_params)
                ),
                body: parsed.except(*header_params.keys),
                model: NilClass,
                security: {bearer_auth: true},
                options: options
              )
            end

            # Streams live events for an agent session. See
            # [session events](https://developers.openai.com/api/docs/guides/agents-api/sessions/events).
            #
            # @overload stream_streaming(session_id, include_obfuscation: nil, request_options: {})
            #
            # @param session_id [String]
            #   The ID of the session.
            #
            # @param include_obfuscation [Boolean]
            #   Whether to include obfuscation padding in events on this connection. Defaults to
            #   `true`.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::Stream<OpenAI::Models::Beta::AgentSessionErrorEvent, OpenAI::Models::Beta::AgentSessionBudgetConsumedPercentageEvent, OpenAI::Models::Beta::AgentSessionEnvironmentReadyEvent, OpenAI::Models::Beta::AgentSessionEnvironmentSuspendedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentExpiredEvent, OpenAI::Models::Beta::AgentSessionEnvironmentResetEvent, OpenAI::Models::Beta::AgentOutputCommandExecutionOutputDeltaEvent, OpenAI::Models::Beta::AgentSessionCreatedEvent, OpenAI::Models::Beta::AgentSessionTurnCreatedEvent, OpenAI::Models::Beta::AgentSessionTurnInProgressEvent, OpenAI::Models::Beta::AgentSessionTurnCompletedEvent, OpenAI::Models::Beta::AgentSessionTurnFailedEvent, OpenAI::Models::Beta::AgentSessionTurnCancelledEvent, OpenAI::Models::Beta::AgentSessionTurnItemAddedEvent, OpenAI::Models::Beta::AgentSessionExpiredEvent, OpenAI::Models::Beta::AgentSessionIdleEvent, OpenAI::Models::Beta::AgentSessionBudgetReachedEvent, OpenAI::Models::Beta::AgentSessionInProgressEvent, OpenAI::Models::Beta::AgentSessionRequiresActionEvent, OpenAI::Models::Beta::AgentSessionFailedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentPendingEvent, OpenAI::Models::Beta::AgentSessionEnvironmentConnectedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentDisconnectedEvent, OpenAI::Models::Beta::AgentSessionEnvironmentFailedEvent, OpenAI::Models::Beta::AgentSessionSubagentCreatedEvent, OpenAI::Models::Beta::AgentSessionSubagentActiveEvent, OpenAI::Models::Beta::AgentSessionSubagentClosedEvent, OpenAI::Models::Beta::AgentSessionTurnItemDoneEvent, OpenAI::Models::Beta::AgentSessionTurnContentPartAddedEvent, OpenAI::Models::Beta::AgentSessionTurnContentPartDoneEvent, OpenAI::Models::Beta::AgentSessionTurnOutputTextDeltaEvent, OpenAI::Models::Beta::AgentSessionTurnOutputTextDoneEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryPartAddedEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryPartDoneEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryTextDeltaEvent, OpenAI::Models::Beta::AgentSessionTurnReasoningSummaryTextDoneEvent, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeSet, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeCleared, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationStarted, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationHeartbeat, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationCompleted, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationFailed, OpenAI::Models::Beta::AgentSessionEvent::AgentSessionOutcomeEvaluationInterrupted>]
            #
            # @see OpenAI::Models::Beta::Agents::Sessions::EventStreamParams
            def stream_streaming(session_id, params = {})
              parsed, options = OpenAI::Beta::Agents::Sessions::EventStreamParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["agents/sessions/%1$s/events", session_id],
                query: query,
                headers: {
                  "openai-beta" => "agents=v1",
                  "accept" => "text/event-stream",
                  "accept-encoding" => "identity"
                },
                stream_mode: :events,
                stream: OpenAI::Internal::Stream,
                model: OpenAI::Beta::AgentSessionEvent,
                security: {bearer_auth: true},
                options: options
              )
            end

            # @api private
            #
            # @param client [OpenAI::Client]
            def initialize(client:)
              @client = client
            end
          end
        end
      end
    end
  end
end
