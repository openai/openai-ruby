# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Projects

          class Health

            class Alerts

              # Retrieve a retained notification owned by this project using an organization
              # Admin API key.
              sig {
                params(alert_id: String, project_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                  OpenAI::Admin::Organization::Health::HealthAlert
                )
              }
              def retrieve(
                # The notification ID from the webhook's data.id.
                alert_id,
                # The notification ID from the webhook's data.id.
                project_id:,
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
end
