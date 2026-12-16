# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Webhooks

          sig { returns(OpenAI::Resources::Admin::Organization::Webhooks::EventTypes) }
          attr_reader :event_types

          # Creates a webhook endpoint and returns its signing secret once. If a retry
          # reports that the URL already exists after a lost response, list the endpoints
          # and rotate the matching endpoint's secret.
          sig {
            params(
              event_types: T::Array[String],
              name: String,
              url: String,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret)
          }
          def create(
            # The event types that trigger deliveries to this endpoint.
            event_types:,
            # A human-readable name for the webhook endpoint.
            name:,
            # The HTTPS URL that receives webhook deliveries.
            url:,
            request_options: {}
          )
          end

          # Retrieves a webhook endpoint for the authenticated organization.
          sig {
            params(webhook_endpoint_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationWebhookEndpoint
            )
          }
          def retrieve(
            # The ID of the webhook endpoint.
            webhook_endpoint_id,
            request_options: {}
          )
          end

          # Updates a webhook endpoint for the authenticated organization.
          sig {
            params(
              webhook_endpoint_id: String,
              event_types: T::Array[String],
              name: String,
              url: String,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Admin::Organization::OrganizationWebhookEndpoint)
          }
          def update(
            # The ID of the webhook endpoint.
            webhook_endpoint_id,
            # The complete set of event types that should trigger deliveries.
            event_types: nil,
            # A new human-readable name for the webhook endpoint.
            name: nil,
            # A new HTTPS URL that receives webhook deliveries.
            url: nil,
            request_options: {}
          )
          end

          # Returns webhook endpoints for the authenticated organization in creation order.
          sig {
            params(
              after: T.nilable(String),
              limit: Integer,
              order: OpenAI::Admin::Organization::WebhookListParams::Order::OrSymbol,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Internal::CursorPage[OpenAI::Admin::Organization::OrganizationWebhookEndpoint])
          }
          def list(
            # ID of the last webhook endpoint from the previous page.
            after: nil,
            # Maximum number of webhook endpoints to return. Defaults to 20.
            limit: nil,
            # Creation order, with ID as the tie-breaker.
            order: nil,
            request_options: {}
          )
          end

          # Deletes a webhook endpoint for the authenticated organization.
          sig {
            params(webhook_endpoint_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationWebhookDeletion
            )
          }
          def delete(
            # The ID of the webhook endpoint.
            webhook_endpoint_id,
            request_options: {}
          )
          end

          # Rotates the signing secret for a webhook endpoint in the authenticated
          # organization.
          sig {
            params(
              webhook_endpoint_id: String,
              keep_old_secret_active_for_24_hours: T::Boolean,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret)
          }
          def rotate_secret(
            # The ID of the webhook endpoint.
            webhook_endpoint_id,
            # Whether to keep the previous signing secret valid for 24 hours after rotation.
            # Defaults to true for workspace safety alerts and false for other organization
            # webhooks. Set to false to invalidate the previous secret immediately.
            keep_old_secret_active_for_24_hours: nil,
            request_options: {}
          )
          end

          # Sends a sample event to a webhook endpoint for the authenticated organization.
          sig {
            params(webhook_endpoint_id: String, event_type: String, request_options: OpenAI::RequestOptions::OrHash)
              .returns(OpenAI::Admin::Organization::OrganizationWebhookTestResult)
          }
          def test_(
            # The ID of the webhook endpoint.
            webhook_endpoint_id,
            # The event type to send as a sample delivery.
            event_type:,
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
