# frozen_string_literal: true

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
            #
            # @overload retrieve(project_id, request_options: {})
            #
            # @param project_id [String]
            #   The ID of the project
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::APIKeyExpiryPolicyRetrieveParams
            def retrieve(project_id, params = {})
              @client.request(
                method: :get,
                path: ["organization/projects/%1$s/api_key_expiry_policy", project_id],
                model: OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy,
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
