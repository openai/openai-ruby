# typed: strong

module OpenAI
  module Models

    module Webhooks

      class AgentSessionAsyncActionRequestedWebhookEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique ID of the event.
        sig { returns(String) }
        attr_accessor :id

        # The Unix timestamp, in seconds, when the event was created.
        sig { returns(Integer) }
        attr_accessor :created_at

        sig { returns(OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::OrHash) }
        attr_accessor :data

        # The object type. Always `event`.
        sig { returns(Symbol) }
        attr_accessor :object

        # The event type. Always `agent.session.async_action_requested`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Sent when an agent requests an asynchronous action. The session continues
        # running. For a function call, use the turn and call IDs in
        # `data.requested_action` to retrieve the function name and arguments.
        sig do
          params(

            id: String,

            created_at: Integer,

            data: OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::OrHash,

            object: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the event.
          id:,

          # The Unix timestamp, in seconds, when the event was created.
          created_at:,

          data:,

          # The object type. Always `event`.
          object: :event,

          # The event type. Always `agent.session.async_action_requested`.

          type: :"agent.session.async_action_requested"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Integer,
              data: OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::OrHash,
              object: Symbol,
              type: Symbol
            }
          )
        end
        def to_hash
        end

        class Data < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of the session.
          sig { returns(String) }
          attr_accessor :id

          sig {
            returns(OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction::OrHash)
          }
          attr_accessor :requested_action

          sig do
            params(

              id: String,

              requested_action: OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of the session.
            id:,

            requested_action:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                requested_action: OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction::OrHash
              }
            )
          end
          def to_hash
          end

          class RequestedAction < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the async function call. Match it against the function calls in the
            # turn items.
            sig { returns(String) }
            attr_accessor :call_id

            # The ID of the turn that issued the async function call.
            sig { returns(String) }
            attr_accessor :turn_id

            sig { returns(Symbol) }
            attr_accessor :type

            sig do
              params(

                call_id: String,

                turn_id: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the async function call. Match it against the function calls in the
              # turn items.
              call_id:,

              # The ID of the turn that issued the async function call.
              turn_id:,

              type: :function_call
            )
            end

            sig do
              override.returns(
                {call_id: String, turn_id: String, type: Symbol}
              )
            end
            def to_hash
            end

          end
        end

      end

    end

  end
end
