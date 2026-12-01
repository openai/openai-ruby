# frozen_string_literal: true

module OpenAI
  module Models
    module Webhooks
      class HealthAlertResolvedWebhookEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique ID of the event.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   The Unix timestamp (in seconds) of when the event was created.
        #
        #   @return [Integer]
        required :created_at, Integer

        # @!attribute data
        #   Event data payload.
        #
        #   @return [OpenAI::Models::Webhooks::HealthAlertResolvedWebhookEvent::Data]
        required :data, -> { OpenAI::Webhooks::HealthAlertResolvedWebhookEvent::Data }

        # @!attribute object
        #   The object of the event. Always `event`.
        #
        #   @return [Symbol, :event]
        required :object, const: :event

        # @!attribute type
        #   The type of the event. Always `health.alert.resolved`.
        #
        #   @return [Symbol, :"health.alert.resolved"]
        required :type, const: :"health.alert.resolved"

        # @!method initialize(id:, created_at:, data:, object: :event, type: :"health.alert.resolved")
        #   Sent when a health alert is resolved. Retrieve the notification using `data.id`
        #   and an organization Admin API key.
        #
        #   @param id [String]
        #     The unique ID of the event.
        #
        #   @param created_at [Integer]
        #     The Unix timestamp (in seconds) of when the event was created.
        #
        #   @param data [OpenAI::Models::Webhooks::HealthAlertResolvedWebhookEvent::Data]
        #     Event data payload.
        #
        #   @param object [Symbol, :event]
        #     The object of the event. Always `event`.
        #
        #   @param type [Symbol, :"health.alert.resolved"]
        #     The type of the event. Always `health.alert.resolved`.

        # @see OpenAI::Models::Webhooks::HealthAlertResolvedWebhookEvent#data
        class Data < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The ID of the immutable health alert notification.
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   Event data payload.
          #
          #   @param id [String]
          #     The ID of the immutable health alert notification.
        end
      end
    end
  end
end
