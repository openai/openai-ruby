# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class ServiceTierSettings
          # Retrieve the enabled tiers for the organization bound to the Admin API key.
          #
          # @overload retrieve(request_options: {})
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationServiceTierSettings]
          #
          # @see OpenAI::Models::Admin::Organization::ServiceTierSettingRetrieveParams
          def retrieve(params = {})
            @client.request(
              method: :get,
              path: "organization/service_tier_settings",
              model: OpenAI::Admin::Organization::OrganizationServiceTierSettings,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Choose which service tiers requests in this organization can use. Requires
          # organization.read and organization.write. See
          # [`service_tier` in the Responses API](https://developers.openai.com/api/reference/resources/responses/methods/create).
          #
          # @overload update(enabled_tiers:, request_options: {})
          #
          # @param enabled_tiers [Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>]
          #   Additional service tiers that requests in this organization can use. Use `"all"`
          #   to allow current and future tiers, or `[]` to allow only Standard. Project
          #   settings and tier eligibility still apply.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationServiceTierSettings]
          #
          # @see OpenAI::Models::Admin::Organization::ServiceTierSettingUpdateParams
          def update(params)
            parsed, options = OpenAI::Admin::Organization::ServiceTierSettingUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "organization/service_tier_settings",
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationServiceTierSettings,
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
