# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Health
          class Alerts
            # Retrieve an immutable trigger or recovery snapshot, retained for 30 days.
            #
            # @overload retrieve(alert_id, request_options: {})
            #
            # @param alert_id [String]
            #   The notification ID from the webhook's data.id.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Health::HealthAlert]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRetrieveParams
            def retrieve(alert_id, params = {})
              @client.request(
                method: :get,
                path: ["organization/health/alerts/%1$s", alert_id],
                model: OpenAI::Admin::Organization::Health::HealthAlert,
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
