# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Webhooks
          # @return [OpenAI::Resources::Admin::Organization::Webhooks::EventTypes]
          attr_reader :event_types

          # Creates a webhook endpoint and returns its signing secret once. If a retry
          # reports that the URL already exists after a lost response, list the endpoints
          # and rotate the matching endpoint's secret.
          #
          # @overload create(event_types:, name:, url:, request_options: {})
          #
          # @param event_types [Array<String>]
          #   The event types that trigger deliveries to this endpoint.
          #
          # @param name [String]
          #   A human-readable name for the webhook endpoint.
          #
          # @param url [String]
          #   The HTTPS URL that receives webhook deliveries.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookEndpointWithSecret]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookCreateParams
          def create(params)
            parsed, options = OpenAI::Admin::Organization::WebhookCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "organization/webhook_endpoints",
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret,
              security: {admin_api_key_auth: true},
              options: {max_retries: 0, **options}
            )
          end

          # Retrieves a webhook endpoint for the authenticated organization.
          #
          # @overload retrieve(webhook_endpoint_id, request_options: {})
          #
          # @param webhook_endpoint_id [String]
          #   The ID of the webhook endpoint.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookEndpoint]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookRetrieveParams
          def retrieve(webhook_endpoint_id, params = {})
            @client.request(
              method: :get,
              path: ["organization/webhook_endpoints/%1$s", webhook_endpoint_id],
              model: OpenAI::Admin::Organization::OrganizationWebhookEndpoint,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Updates a webhook endpoint for the authenticated organization.
          #
          # @overload update(webhook_endpoint_id, event_types: nil, name: nil, url: nil, request_options: {})
          #
          # @param webhook_endpoint_id [String]
          #   The ID of the webhook endpoint.
          #
          # @param event_types [Array<String>]
          #   The complete set of event types that should trigger deliveries.
          #
          # @param name [String]
          #   A new human-readable name for the webhook endpoint.
          #
          # @param url [String]
          #   A new HTTPS URL that receives webhook deliveries.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookEndpoint]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookUpdateParams
          def update(webhook_endpoint_id, params = {})
            parsed, options = OpenAI::Admin::Organization::WebhookUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["organization/webhook_endpoints/%1$s", webhook_endpoint_id],
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationWebhookEndpoint,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Returns webhook endpoints for the authenticated organization in creation order.
          #
          # @overload list(after: nil, limit: nil, order: nil, request_options: {})
          #
          # @param after [String, nil]
          #   ID of the last webhook endpoint from the previous page.
          #
          # @param limit [Integer]
          #   Maximum number of webhook endpoints to return. Defaults to 20.
          #
          # @param order [Symbol, OpenAI::Models::Admin::Organization::WebhookListParams::Order]
          #   Creation order, with ID as the tie-breaker.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Admin::Organization::OrganizationWebhookEndpoint>]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookListParams
          def list(params = {})
            parsed, options = OpenAI::Admin::Organization::WebhookListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/webhook_endpoints",
              query: query,
              page: OpenAI::Internal::CursorPage,
              model: OpenAI::Admin::Organization::OrganizationWebhookEndpoint,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Deletes a webhook endpoint for the authenticated organization.
          #
          # @overload delete(webhook_endpoint_id, request_options: {})
          #
          # @param webhook_endpoint_id [String]
          #   The ID of the webhook endpoint.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookDeletion]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookDeleteParams
          def delete(webhook_endpoint_id, params = {})
            @client.request(
              method: :delete,
              path: ["organization/webhook_endpoints/%1$s", webhook_endpoint_id],
              model: OpenAI::Admin::Organization::OrganizationWebhookDeletion,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Rotates the signing secret for a webhook endpoint in the authenticated
          # organization.
          #
          # @overload rotate_secret(webhook_endpoint_id, keep_old_secret_active_for_24_hours: nil, request_options: {})
          #
          # @param webhook_endpoint_id [String]
          #   The ID of the webhook endpoint.
          #
          # @param keep_old_secret_active_for_24_hours [Boolean]
          #   Whether to keep the previous signing secret valid for 24 hours after rotation.
          #   Defaults to true for workspace safety alerts and false for other organization
          #   webhooks. Set to false to invalidate the previous secret immediately.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookEndpointWithSecret]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookRotateSecretParams
          def rotate_secret(webhook_endpoint_id, params = {})
            parsed, options = OpenAI::Admin::Organization::WebhookRotateSecretParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["organization/webhook_endpoints/%1$s/rotate_secret", webhook_endpoint_id],
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret,
              security: {admin_api_key_auth: true},
              options: {max_retries: 0, **options}
            )
          end

          # Sends a sample event to a webhook endpoint for the authenticated organization.
          #
          # @overload test_(webhook_endpoint_id, event_type:, request_options: {})
          #
          # @param webhook_endpoint_id [String]
          #   The ID of the webhook endpoint.
          #
          # @param event_type [String]
          #   The event type to send as a sample delivery.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookTestResult]
          #
          # @see OpenAI::Models::Admin::Organization::WebhookTestParams
          def test_(webhook_endpoint_id, params)
            parsed, options = OpenAI::Admin::Organization::WebhookTestParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["organization/webhook_endpoints/%1$s/test", webhook_endpoint_id],
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationWebhookTestResult,
              security: {admin_api_key_auth: true},
              options: {max_retries: 0, **options}
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
            @event_types = OpenAI::Resources::Admin::Organization::Webhooks::EventTypes.new(client: client)
          end
        end
      end
    end
  end
end
