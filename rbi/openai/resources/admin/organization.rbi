# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        # List user actions and configuration changes within this organization.
        sig { returns(OpenAI::Resources::Admin::Organization::AuditLogs) }
        attr_reader :audit_logs

        sig { returns(OpenAI::Resources::Admin::Organization::AdminAPIKeys) }
        attr_reader :admin_api_keys

        sig { returns(OpenAI::Resources::Admin::Organization::Usage) }
        attr_reader :usage

        sig { returns(OpenAI::Resources::Admin::Organization::Invites) }
        attr_reader :invites

        sig { returns(OpenAI::Resources::Admin::Organization::Users) }
        attr_reader :users

        sig { returns(OpenAI::Resources::Admin::Organization::Groups) }
        attr_reader :groups

        sig { returns(OpenAI::Resources::Admin::Organization::Roles) }
        attr_reader :roles

        sig { returns(OpenAI::Resources::Admin::Organization::DataRetention) }
        attr_reader :data_retention

        sig { returns(OpenAI::Resources::Admin::Organization::ExternalKeys) }
        attr_reader :external_keys

        sig { returns(OpenAI::Resources::Admin::Organization::WorkloadIdentityProviders) }
        attr_reader :workload_identity_providers

        sig { returns(OpenAI::Resources::Admin::Organization::ExternalStorage) }
        attr_reader :external_storage

        sig { returns(OpenAI::Resources::Admin::Organization::SpendLimit) }
        attr_reader :spend_limit

        sig { returns(OpenAI::Resources::Admin::Organization::SpendAlerts) }
        attr_reader :spend_alerts

        sig { returns(OpenAI::Resources::Admin::Organization::Certificates) }
        attr_reader :certificates

        sig { returns(OpenAI::Resources::Admin::Organization::Projects) }
        attr_reader :projects

        sig { returns(OpenAI::Resources::Admin::Organization::Health) }
        attr_reader :health

        sig { returns(OpenAI::Resources::Admin::Organization::ServiceTierSettings) }
        attr_reader :service_tier_settings

        sig { returns(OpenAI::Resources::Admin::Organization::APIKeySettings) }
        attr_reader :api_key_settings

        sig { returns(OpenAI::Resources::Admin::Organization::TextWatermarking) }
        attr_reader :text_watermarking

        sig { returns(OpenAI::Resources::Admin::Organization::APIKeyExpiryPolicy) }
        attr_reader :api_key_expiry_policy

        sig { returns(OpenAI::Resources::Admin::Organization::Webhooks) }
        attr_reader :webhooks

        # Retrieve the organization bound to the Admin API key. Requires
        # organization.read.
        sig { params(request_options: OpenAI::RequestOptions::OrHash).returns(OpenAI::Admin::OrganizationProfile) }
        def retrieve(request_options: {})
        end

        # Update the organization bound to the Admin API key. Requires organization.write.
        sig {
          params(description: String, title: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::Admin::OrganizationProfile
          )
        }
        def update(
          # Organization description. Send an empty string to clear it.
          description: nil,
          # Organization display name, with at least one non-whitespace character.
          title: nil,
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
