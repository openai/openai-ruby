# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Projects

          class APIKeyExpiryPolicy

            # Retrieve the project's saved API key expiry limit and the effective limit. The
            # shorter limit applies. If only one limit is set, it applies. When the limits are
            # equal, `effective_max_expiry_seconds.source` is `project`. If
            # `effective_max_expiry_seconds` is null, expiration is optional.
            sig {
              params(project_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy
              )
            }
            def retrieve(
              # The ID of the project
              project_id,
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
