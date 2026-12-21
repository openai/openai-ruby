# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        # List user actions and configuration changes within this organization.
        # @return [OpenAI::Resources::Admin::Organization::AuditLogs]
        attr_reader :audit_logs

        # @return [OpenAI::Resources::Admin::Organization::AdminAPIKeys]
        attr_reader :admin_api_keys

        # @return [OpenAI::Resources::Admin::Organization::Usage]
        attr_reader :usage

        # @return [OpenAI::Resources::Admin::Organization::Invites]
        attr_reader :invites

        # @return [OpenAI::Resources::Admin::Organization::Users]
        attr_reader :users

        # @return [OpenAI::Resources::Admin::Organization::Groups]
        attr_reader :groups

        # @return [OpenAI::Resources::Admin::Organization::Roles]
        attr_reader :roles

        # @return [OpenAI::Resources::Admin::Organization::DataRetention]
        attr_reader :data_retention

        # @return [OpenAI::Resources::Admin::Organization::ExternalKeys]
        attr_reader :external_keys

        # @return [OpenAI::Resources::Admin::Organization::WorkloadIdentityProviders]
        attr_reader :workload_identity_providers

        # @return [OpenAI::Resources::Admin::Organization::ExternalStorage]
        attr_reader :external_storage

        # @return [OpenAI::Resources::Admin::Organization::SpendLimit]
        attr_reader :spend_limit

        # @return [OpenAI::Resources::Admin::Organization::SpendAlerts]
        attr_reader :spend_alerts

        # @return [OpenAI::Resources::Admin::Organization::Certificates]
        attr_reader :certificates

        # @return [OpenAI::Resources::Admin::Organization::Projects]
        attr_reader :projects

        # @return [OpenAI::Resources::Admin::Organization::Health]
        attr_reader :health

        # @return [OpenAI::Resources::Admin::Organization::ServiceTierSettings]
        attr_reader :service_tier_settings

        # @return [OpenAI::Resources::Admin::Organization::APIKeySettings]
        attr_reader :api_key_settings

        # @return [OpenAI::Resources::Admin::Organization::TextWatermarking]
        attr_reader :text_watermarking

        # @return [OpenAI::Resources::Admin::Organization::APIKeyExpiryPolicy]
        attr_reader :api_key_expiry_policy

        # @return [OpenAI::Resources::Admin::Organization::Webhooks]
        attr_reader :webhooks

        # Retrieve the organization bound to the Admin API key. Requires
        # organization.read.
        #
        # @overload retrieve(request_options: {})
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Admin::OrganizationProfile]
        #
        # @see OpenAI::Models::Admin::OrganizationRetrieveParams
        def retrieve(params = {})
          @client.request(
            method: :get,
            path: "organization",
            model: OpenAI::Admin::OrganizationProfile,
            security: {admin_api_key_auth: true},
            options: params[:request_options]
          )
        end

        # Update the organization bound to the Admin API key. Requires organization.write.
        #
        # @overload update(description: nil, title: nil, request_options: {})
        #
        # @param description [String]
        #   Organization description. Send an empty string to clear it.
        #
        # @param title [String]
        #   Organization display name, with at least one non-whitespace character.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Admin::OrganizationProfile]
        #
        # @see OpenAI::Models::Admin::OrganizationUpdateParams
        def update(params = {})
          parsed, options = OpenAI::Admin::OrganizationUpdateParams.dump_request(params)
          unless parsed.is_a?(Hash) &&
              (!parsed[:title].nil? || !parsed[:description].nil?)
            raise ArgumentError, "Supply non-null fields for the request body: title or description"
          end

          @client.request(
            method: :post,
            path: "organization",
            body: parsed,
            model: OpenAI::Admin::OrganizationProfile,
            security: {admin_api_key_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [OpenAI::Client]
        def initialize(client:)
          @client = client
          @audit_logs = OpenAI::Resources::Admin::Organization::AuditLogs.new(client: client)
          @admin_api_keys = OpenAI::Resources::Admin::Organization::AdminAPIKeys.new(client: client)
          @usage = OpenAI::Resources::Admin::Organization::Usage.new(client: client)
          @invites = OpenAI::Resources::Admin::Organization::Invites.new(client: client)
          @users = OpenAI::Resources::Admin::Organization::Users.new(client: client)
          @groups = OpenAI::Resources::Admin::Organization::Groups.new(client: client)
          @roles = OpenAI::Resources::Admin::Organization::Roles.new(client: client)
          @data_retention = OpenAI::Resources::Admin::Organization::DataRetention.new(client: client)
          @external_keys = OpenAI::Resources::Admin::Organization::ExternalKeys.new(client: client)
          @workload_identity_providers = OpenAI::Resources::Admin::Organization::WorkloadIdentityProviders.new(
            client: client
          )
          @external_storage = OpenAI::Resources::Admin::Organization::ExternalStorage.new(client: client)
          @spend_limit = OpenAI::Resources::Admin::Organization::SpendLimit.new(client: client)
          @spend_alerts = OpenAI::Resources::Admin::Organization::SpendAlerts.new(client: client)
          @certificates = OpenAI::Resources::Admin::Organization::Certificates.new(client: client)
          @projects = OpenAI::Resources::Admin::Organization::Projects.new(client: client)
          @health = OpenAI::Resources::Admin::Organization::Health.new(client: client)
          @service_tier_settings = OpenAI::Resources::Admin::Organization::ServiceTierSettings.new(client: client)
          @api_key_settings = OpenAI::Resources::Admin::Organization::APIKeySettings.new(client: client)
          @text_watermarking = OpenAI::Resources::Admin::Organization::TextWatermarking.new(client: client)
          @api_key_expiry_policy = OpenAI::Resources::Admin::Organization::APIKeyExpiryPolicy.new(client: client)
          @webhooks = OpenAI::Resources::Admin::Organization::Webhooks.new(client: client)
        end
      end
    end
  end
end
