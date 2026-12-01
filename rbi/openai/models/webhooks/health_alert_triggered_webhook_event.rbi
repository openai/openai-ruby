# typed: strong

module OpenAI
  module Models

    module Webhooks

      class HealthAlertTriggeredWebhookEvent < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique ID of the event.
        sig { returns(String) }
        attr_accessor :id

        # The Unix timestamp (in seconds) of when the event was created.
        sig { returns(Integer) }
        attr_accessor :created_at

        # Event data payload.
        sig { returns(OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent::Data) }
        attr_reader :data

        sig { params(data: OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent::Data::OrHash).void }
        attr_writer :data

        # The object of the event. Always `event`.
        sig { returns(Symbol) }
        attr_accessor :object

        # The type of the event. Always `health.alert.triggered`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Sent when a health alert is triggered. Retrieve the notification using `data.id`
        # and an organization Admin API key.
        sig do
          params(

            id: String,

            created_at: Integer,

            data: OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent::Data::OrHash,

            object: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the event.
          id:,

          # The Unix timestamp (in seconds) of when the event was created.
          created_at:,

          # Event data payload.
          data:,

          # The object of the event. Always `event`.
          object: :event,

          # The type of the event. Always `health.alert.triggered`.

          type: :"health.alert.triggered"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Integer,
              data: OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent::Data,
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
              OpenAI::Webhooks::HealthAlertTriggeredWebhookEvent::Data,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of the immutable health alert notification.
          sig { returns(String) }
          attr_accessor :id

          # Event data payload.
          sig do
            params(

              id: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of the immutable health alert notification.

            id:
          )
          end

          sig do
            override.returns(
              {id: String}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
