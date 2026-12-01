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

        # @api private
        sig { params(client: OpenAI::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end

    end

  end
end
