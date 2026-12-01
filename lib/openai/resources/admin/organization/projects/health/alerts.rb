# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          class Health
            class Alerts
              # Retrieve a retained notification owned by this project using an organization
              # Admin API key.
              #
              # @overload retrieve(alert_id, project_id:, request_options: {})
              #
              # @param alert_id [String]
              #   The notification ID from the webhook's data.id.
              #
              # @param project_id [String]
              #   The notification ID from the webhook's data.id.
              #
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Models::Admin::Organization::Health::HealthAlert]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRetrieveParams
              def retrieve(alert_id, params)
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRetrieveParams.dump_request(
                  params
                )
                project_id = parsed.delete(:project_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end

                @client.request(
                  method: :get,
                  path: ["organization/projects/%1$s/health/alerts/%2$s", project_id, alert_id],
                  model: OpenAI::Admin::Organization::Health::HealthAlert,
                  security: {admin_api_key_auth: true},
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
end
