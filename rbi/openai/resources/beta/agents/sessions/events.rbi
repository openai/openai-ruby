# typed: strong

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
            sig {
              params(
                session_id: String,
                events: T::Array[
                  T.any(
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult::OrHash
                  )
                ],
                idempotency_key: String,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .void
            }
            def create(
              # Path param: The ID of the session.
              session_id,
              # Body param: The input events to submit to the session.
              events:,
              # Header param: An optional client-generated key for message submissions. Retry
              # the same message with the same key and identical input within the 24-hour replay
              # window; a retry replays the original outcome if it is available. After the
              # window expires, a key whose outcome is unavailable may return 409. After a
              # timeout or server error, inspect the session history and items before
              # resubmitting. Use a new key for a new message, or only after confirming the
              # earlier message did not execute.
              idempotency_key: nil,
              request_options: {}
            )
            end

            # Streams live events for an agent session. See
            # [session events](https://developers.openai.com/api/docs/guides/agents-api/sessions/events).
            sig {
              params(
                session_id: String,
                include_obfuscation: T::Boolean,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Internal::Stream[OpenAI::Beta::AgentSessionEvent::Variants])
            }
            def stream_streaming(
              # The ID of the session.
              session_id,
              # Whether to include obfuscation padding in events on this connection. Defaults to
              # `true`.
              include_obfuscation: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: OpenAI::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end

        end

      end

    end

  end
end
