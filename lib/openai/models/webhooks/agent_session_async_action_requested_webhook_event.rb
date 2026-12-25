# frozen_string_literal: true

module OpenAI
  module Models
    module Webhooks
      class AgentSessionAsyncActionRequestedWebhookEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique ID of the event.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   The Unix timestamp, in seconds, when the event was created.
        #
        #   @return [Integer]
        required :created_at, Integer

        # @!attribute data
        #
        #   @return [OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data]
        required :data, -> { OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data }

        # @!attribute object
        #   The object type. Always `event`.
        #
        #   @return [Symbol, :event]
        required :object, const: :event

        # @!attribute type
        #   The event type. Always `agent.session.async_action_requested`.
        #
        #   @return [Symbol, :"agent.session.async_action_requested"]
        required :type, const: :"agent.session.async_action_requested"

        # @!method initialize(id:, created_at:, data:, object: :event, type: :"agent.session.async_action_requested")
        #   Sent when an agent requests an asynchronous action. The session continues
        #   running. For a function call, use the turn and call IDs in
        #   `data.requested_action` to retrieve the function name and arguments.
        #
        #   @param id [String]
        #     The unique ID of the event.
        #
        #   @param created_at [Integer]
        #     The Unix timestamp, in seconds, when the event was created.
        #
        #   @param data [OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data]
        #
        #   @param object [Symbol, :event]
        #     The object type. Always `event`.
        #
        #   @param type [Symbol, :"agent.session.async_action_requested"]
        #     The event type. Always `agent.session.async_action_requested`.

        # @see OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent#data
        class Data < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The ID of the session.
          #
          #   @return [String]
          required :id, String

          # @!attribute requested_action
          #
          #   @return [OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction]
          required(
            :requested_action,
            -> { OpenAI::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction }
          )

          # @!method initialize(id:, requested_action:)
          #   @param id [String]
          #     The ID of the session.
          #
          #   @param requested_action [OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data::RequestedAction]

          # @see OpenAI::Models::Webhooks::AgentSessionAsyncActionRequestedWebhookEvent::Data#requested_action
          class RequestedAction < OpenAI::Internal::Type::BaseModel
            # @!attribute call_id
            #   The ID of the async function call. Match it against the function calls in the
            #   turn items.
            #
            #   @return [String]
            required :call_id, String

            # @!attribute turn_id
            #   The ID of the turn that issued the async function call.
            #
            #   @return [String]
            required :turn_id, String

            # @!attribute type
            #
            #   @return [Symbol, :function_call]
            required :type, const: :function_call

            # @!method initialize(call_id:, turn_id:, type: :function_call)
            #   @param call_id [String]
            #     The ID of the async function call. Match it against the function calls in the
            #     turn items.
            #
            #   @param turn_id [String]
            #     The ID of the turn that issued the async function call.
            #
            #   @param type [Symbol, :function_call]
          end
        end
      end
    end
  end
end
