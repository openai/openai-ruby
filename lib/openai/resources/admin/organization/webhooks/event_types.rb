# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Webhooks
          class EventTypes
            # Returns webhook event types visible to the authenticated organization.
            #
            # @overload list(request_options: {})
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::OrganizationWebhookEventTypeList]
            #
            # @see OpenAI::Models::Admin::Organization::Webhooks::EventTypeListParams
            def list(params = {})
              @client.request(
                method: :get,
                path: "organization/webhook_event_types",
                model: OpenAI::Admin::Organization::OrganizationWebhookEventTypeList,
                security: {admin_api_key_auth: true},
                options: params[:request_options]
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
