# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Health

          class Alerts

            # Retrieve an immutable trigger or recovery snapshot, retained for 30 days.
            sig {
              params(alert_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                OpenAI::Admin::Organization::Health::HealthAlert
              )
            }
            def retrieve(
              # The notification ID from the webhook's data.id.
              alert_id,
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
