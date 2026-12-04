# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class APIKeySettings
          # Retrieve the organization policy for creating new project-attached keys.
          #
          # @overload retrieve(request_options: {})
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings]
          #
          # @see OpenAI::Models::Admin::Organization::APIKeySettingRetrieveParams
          def retrieve(params = {})
            @client.request(
              method: :get,
              path: "organization/api_key_settings",
              model: OpenAI::Admin::Organization::OrganizationAPIKeySettings,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Update which project-attached keys can be created. Requires organization.read
          # and organization.write. Omitted key types retain their current policy.
          #
          # @overload update(creation:, request_options: {})
          #
          # @param creation [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings]
          #
          # @see OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams
          def update(params)
            parsed, options = OpenAI::Admin::Organization::APIKeySettingUpdateParams.dump_request(params)
            required_body_object = parsed
            required_body_object = required_body_object[:creation] if required_body_object.is_a?(Hash)
            unless required_body_object.is_a?(Hash) &&
                (!required_body_object[:user_owned_project_keys].nil? ||
                  !required_body_object[:service_account_keys].nil?)
              raise(
                ArgumentError,
                "Supply non-null fields for creation: user_owned_project_keys or service_account_keys"
              )
            end

            @client.request(
              method: :post,
              path: "organization/api_key_settings",
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationAPIKeySettings,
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
