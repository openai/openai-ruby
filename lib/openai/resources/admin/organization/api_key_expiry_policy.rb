# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class APIKeyExpiryPolicy
          # Retrieve the organization's API key expiry policy. A null maximum means the
          # organization does not require expiration. Individual projects can set a stricter
          # limit.
          #
          # @overload retrieve(request_options: {})
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeyExpiryPolicy]
          #
          # @see OpenAI::Models::Admin::Organization::APIKeyExpiryPolicyRetrieveParams
          def retrieve(params = {})
            @client.request(
              method: :get,
              path: "organization/api_key_expiry_policy",
              model: OpenAI::Admin::Organization::OrganizationAPIKeyExpiryPolicy,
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
