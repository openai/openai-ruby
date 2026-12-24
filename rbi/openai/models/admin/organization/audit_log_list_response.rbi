# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class AuditLogListResponse < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Models::Admin::Organization::AuditLogListResponse,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of this log.
          sig { returns(String) }
          attr_accessor :id

          # The Unix timestamp (in seconds) of the event.
          sig { returns(Integer) }
          attr_accessor :effective_at

          # The event type.
          sig { returns(OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol) }
          attr_accessor :type

          # The actor who performed the audit logged action.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor)) }
          attr_reader :actor

          sig {
            params(actor: T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::OrHash)).void
          }
          attr_writer :actor

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated)) }
          attr_reader :api_key_created

          sig {
            params(api_key_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::OrHash)
              .void
          }
          attr_writer :api_key_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted)) }
          attr_reader :api_key_deleted

          sig {
            params(api_key_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted::OrHash)
              .void
          }
          attr_writer :api_key_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated)) }
          attr_reader :api_key_updated

          sig {
            params(api_key_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::OrHash)
              .void
          }
          attr_writer :api_key_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated)) }
          attr_reader :certificate_created

          sig {
            params(
              certificate_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated::OrHash
            )
              .void
          }
          attr_writer :certificate_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted)) }
          attr_reader :certificate_deleted

          sig {
            params(
              certificate_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted::OrHash
            )
              .void
          }
          attr_writer :certificate_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated)) }
          attr_reader :certificate_updated

          sig {
            params(
              certificate_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated::OrHash
            )
              .void
          }
          attr_writer :certificate_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated)) }
          attr_reader :certificates_activated

          sig {
            params(
              certificates_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::OrHash
            )
              .void
          }
          attr_writer :certificates_activated

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated))
          }
          attr_reader :certificates_deactivated

          sig {
            params(
              certificates_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::OrHash
            )
              .void
          }
          attr_writer :certificates_deactivated

          # The project and fine-tuned model checkpoint that the checkpoint permission was
          # created for.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated))
          }
          attr_reader :checkpoint_permission_created

          sig {
            params(
              checkpoint_permission_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::OrHash
            )
              .void
          }
          attr_writer :checkpoint_permission_created

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted))
          }
          attr_reader :checkpoint_permission_deleted

          sig {
            params(
              checkpoint_permission_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted::OrHash
            )
              .void
          }
          attr_writer :checkpoint_permission_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered)) }
          attr_reader :external_key_registered

          sig {
            params(
              external_key_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered::OrHash
            )
              .void
          }
          attr_writer :external_key_registered

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved)) }
          attr_reader :external_key_removed

          sig {
            params(
              external_key_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved::OrHash
            )
              .void
          }
          attr_writer :external_key_removed

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered))
          }
          attr_reader :external_storage_registered

          sig {
            params(
              external_storage_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::OrHash
            )
              .void
          }
          attr_writer :external_storage_registered

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved)) }
          attr_reader :external_storage_removed

          sig {
            params(
              external_storage_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved::OrHash
            )
              .void
          }
          attr_writer :external_storage_removed

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated)) }
          attr_reader :group_created

          sig {
            params(group_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::OrHash).void
          }
          attr_writer :group_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted)) }
          attr_reader :group_deleted

          sig {
            params(group_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted::OrHash).void
          }
          attr_writer :group_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated)) }
          attr_reader :group_updated

          sig {
            params(group_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::OrHash).void
          }
          attr_writer :group_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted)) }
          attr_reader :invite_accepted

          sig {
            params(invite_accepted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted::OrHash)
              .void
          }
          attr_writer :invite_accepted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted)) }
          attr_reader :invite_deleted

          sig {
            params(invite_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted::OrHash)
              .void
          }
          attr_writer :invite_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent)) }
          attr_reader :invite_sent

          sig {
            params(invite_sent: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::OrHash).void
          }
          attr_writer :invite_sent

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated))
          }
          attr_reader :ip_allowlist_config_activated

          sig {
            params(
              ip_allowlist_config_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::OrHash
            )
              .void
          }
          attr_writer :ip_allowlist_config_activated

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated))
          }
          attr_reader :ip_allowlist_config_deactivated

          sig {
            params(
              ip_allowlist_config_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::OrHash
            )
              .void
          }
          attr_writer :ip_allowlist_config_deactivated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated)) }
          attr_reader :ip_allowlist_created

          sig {
            params(
              ip_allowlist_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated::OrHash
            )
              .void
          }
          attr_writer :ip_allowlist_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted)) }
          attr_reader :ip_allowlist_deleted

          sig {
            params(
              ip_allowlist_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted::OrHash
            )
              .void
          }
          attr_writer :ip_allowlist_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated)) }
          attr_reader :ip_allowlist_updated

          sig {
            params(
              ip_allowlist_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated::OrHash
            )
              .void
          }
          attr_writer :ip_allowlist_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed)) }
          attr_reader :login_failed

          sig {
            params(login_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed::OrHash).void
          }
          attr_writer :login_failed

          # This event has no additional fields beyond the standard audit log attributes.
          sig { returns(T.nilable(T.anything)) }
          attr_reader :login_succeeded

          sig { params(login_succeeded: T.anything).void }
          attr_writer :login_succeeded

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed)) }
          attr_reader :logout_failed

          sig {
            params(logout_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed::OrHash).void
          }
          attr_writer :logout_failed

          # This event has no additional fields beyond the standard audit log attributes.
          sig { returns(T.nilable(T.anything)) }
          attr_reader :logout_succeeded

          sig { params(logout_succeeded: T.anything).void }
          attr_writer :logout_succeeded

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated)) }
          attr_reader :organization_updated

          sig {
            params(
              organization_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::OrHash
            )
              .void
          }
          attr_writer :organization_updated

          # The project that the action was scoped to. Absent for actions not scoped to
          # projects. Note that any admin actions taken via Admin API keys are associated
          # with the default project.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Project)) }
          attr_reader :project

          sig { params(project: OpenAI::Models::Admin::Organization::AuditLogListResponse::Project::OrHash).void }
          attr_writer :project

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived)) }
          attr_reader :project_archived

          sig {
            params(project_archived: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived::OrHash)
              .void
          }
          attr_writer :project_archived

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated)) }
          attr_reader :project_created

          sig {
            params(project_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::OrHash)
              .void
          }
          attr_writer :project_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted)) }
          attr_reader :project_deleted

          sig {
            params(project_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted::OrHash)
              .void
          }
          attr_writer :project_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated)) }
          attr_reader :project_updated

          sig {
            params(project_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::OrHash)
              .void
          }
          attr_writer :project_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted)) }
          attr_reader :rate_limit_deleted

          sig {
            params(
              rate_limit_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted::OrHash
            )
              .void
          }
          attr_writer :rate_limit_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated)) }
          attr_reader :rate_limit_updated

          sig {
            params(
              rate_limit_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::OrHash
            )
              .void
          }
          attr_writer :rate_limit_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated)) }
          attr_reader :role_assignment_created

          sig {
            params(
              role_assignment_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated::OrHash
            )
              .void
          }
          attr_writer :role_assignment_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted)) }
          attr_reader :role_assignment_deleted

          sig {
            params(
              role_assignment_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted::OrHash
            )
              .void
          }
          attr_writer :role_assignment_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource)) }
          attr_reader :role_bound_to_resource

          sig {
            params(
              role_bound_to_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::OrHash
            )
              .void
          }
          attr_writer :role_bound_to_resource

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated)) }
          attr_reader :role_created

          sig {
            params(role_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated::OrHash).void
          }
          attr_writer :role_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted)) }
          attr_reader :role_deleted

          sig {
            params(role_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted::OrHash).void
          }
          attr_writer :role_deleted

          # The details for events with this `type`.
          sig {
            returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource))
          }
          attr_reader :role_unbound_from_resource

          sig {
            params(
              role_unbound_from_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::OrHash
            )
              .void
          }
          attr_writer :role_unbound_from_resource

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated)) }
          attr_reader :role_updated

          sig {
            params(role_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::OrHash).void
          }
          attr_writer :role_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled)) }
          attr_reader :scim_disabled

          sig {
            params(scim_disabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled::OrHash).void
          }
          attr_writer :scim_disabled

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled)) }
          attr_reader :scim_enabled

          sig {
            params(scim_enabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled::OrHash).void
          }
          attr_writer :scim_enabled

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated)) }
          attr_reader :service_account_created

          sig {
            params(
              service_account_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::OrHash
            )
              .void
          }
          attr_writer :service_account_created

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted)) }
          attr_reader :service_account_deleted

          sig {
            params(
              service_account_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted::OrHash
            )
              .void
          }
          attr_writer :service_account_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated)) }
          attr_reader :service_account_updated

          sig {
            params(
              service_account_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::OrHash
            )
              .void
          }
          attr_writer :service_account_updated

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded)) }
          attr_reader :user_added

          sig { params(user_added: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::OrHash).void }
          attr_writer :user_added

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted)) }
          attr_reader :user_deleted

          sig {
            params(user_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted::OrHash).void
          }
          attr_writer :user_deleted

          # The details for events with this `type`.
          sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated)) }
          attr_reader :user_updated

          sig {
            params(user_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::OrHash).void
          }
          attr_writer :user_updated

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated
              )
            )
          }
          attr_reader :workload_identity_provider_mapping_created

          sig {
            params(
              workload_identity_provider_mapping_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_mapping_created

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted
              )
            )
          }
          attr_reader :workload_identity_provider_mapping_deleted

          sig {
            params(
              workload_identity_provider_mapping_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_mapping_deleted

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated
              )
            )
          }
          attr_reader :workload_identity_provider_mapping_updated

          sig {
            params(
              workload_identity_provider_mapping_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_mapping_updated

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated)
            )
          }
          attr_reader :workload_identity_provider_created

          sig {
            params(
              workload_identity_provider_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_created

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted)
            )
          }
          attr_reader :workload_identity_provider_deleted

          sig {
            params(
              workload_identity_provider_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_deleted

          # The details for events with this `type`.
          sig {
            returns(
              T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated)
            )
          }
          attr_reader :workload_identity_provider_updated

          sig {
            params(
              workload_identity_provider_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated::OrHash
            )
              .void
          }
          attr_writer :workload_identity_provider_updated

          # A log of a user action or configuration change within this organization.
          sig do
            params(

              id: String,

              effective_at: Integer,

              type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::OrSymbol,

              actor: T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::OrHash),

              api_key_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::OrHash,

              api_key_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted::OrHash,

              api_key_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::OrHash,

              certificate_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated::OrHash,

              certificate_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted::OrHash,

              certificate_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated::OrHash,

              certificates_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::OrHash,

              certificates_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::OrHash,

              checkpoint_permission_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::OrHash,

              checkpoint_permission_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted::OrHash,

              external_key_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered::OrHash,

              external_key_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved::OrHash,

              external_storage_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::OrHash,

              external_storage_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved::OrHash,

              group_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::OrHash,

              group_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted::OrHash,

              group_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::OrHash,

              invite_accepted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted::OrHash,

              invite_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted::OrHash,

              invite_sent: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::OrHash,

              ip_allowlist_config_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::OrHash,

              ip_allowlist_config_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::OrHash,

              ip_allowlist_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated::OrHash,

              ip_allowlist_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted::OrHash,

              ip_allowlist_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated::OrHash,

              login_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed::OrHash,

              login_succeeded: T.anything,

              logout_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed::OrHash,

              logout_succeeded: T.anything,

              organization_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::OrHash,

              project: OpenAI::Models::Admin::Organization::AuditLogListResponse::Project::OrHash,

              project_archived: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived::OrHash,

              project_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::OrHash,

              project_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted::OrHash,

              project_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::OrHash,

              rate_limit_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted::OrHash,

              rate_limit_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::OrHash,

              role_assignment_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated::OrHash,

              role_assignment_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted::OrHash,

              role_bound_to_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::OrHash,

              role_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated::OrHash,

              role_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted::OrHash,

              role_unbound_from_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::OrHash,

              role_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::OrHash,

              scim_disabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled::OrHash,

              scim_enabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled::OrHash,

              service_account_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::OrHash,

              service_account_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted::OrHash,

              service_account_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::OrHash,

              user_added: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::OrHash,

              user_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted::OrHash,

              user_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::OrHash,

              workload_identity_provider_mapping_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated::OrHash,

              workload_identity_provider_mapping_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted::OrHash,

              workload_identity_provider_mapping_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated::OrHash,

              workload_identity_provider_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated::OrHash,

              workload_identity_provider_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted::OrHash,

              workload_identity_provider_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of this log.
            id:,

            # The Unix timestamp (in seconds) of the event.
            effective_at:,

            # The event type.
            type:,

            # The actor who performed the audit logged action.
            actor: nil,

            # The details for events with this `type`.
            api_key_created: nil,

            # The details for events with this `type`.
            api_key_deleted: nil,

            # The details for events with this `type`.
            api_key_updated: nil,

            # The details for events with this `type`.
            certificate_created: nil,

            # The details for events with this `type`.
            certificate_deleted: nil,

            # The details for events with this `type`.
            certificate_updated: nil,

            # The details for events with this `type`.
            certificates_activated: nil,

            # The details for events with this `type`.
            certificates_deactivated: nil,

            # The project and fine-tuned model checkpoint that the checkpoint permission was
            # created for.
            checkpoint_permission_created: nil,

            # The details for events with this `type`.
            checkpoint_permission_deleted: nil,

            # The details for events with this `type`.
            external_key_registered: nil,

            # The details for events with this `type`.
            external_key_removed: nil,

            # The details for events with this `type`.
            external_storage_registered: nil,

            # The details for events with this `type`.
            external_storage_removed: nil,

            # The details for events with this `type`.
            group_created: nil,

            # The details for events with this `type`.
            group_deleted: nil,

            # The details for events with this `type`.
            group_updated: nil,

            # The details for events with this `type`.
            invite_accepted: nil,

            # The details for events with this `type`.
            invite_deleted: nil,

            # The details for events with this `type`.
            invite_sent: nil,

            # The details for events with this `type`.
            ip_allowlist_config_activated: nil,

            # The details for events with this `type`.
            ip_allowlist_config_deactivated: nil,

            # The details for events with this `type`.
            ip_allowlist_created: nil,

            # The details for events with this `type`.
            ip_allowlist_deleted: nil,

            # The details for events with this `type`.
            ip_allowlist_updated: nil,

            # The details for events with this `type`.
            login_failed: nil,

            # This event has no additional fields beyond the standard audit log attributes.
            login_succeeded: nil,

            # The details for events with this `type`.
            logout_failed: nil,

            # This event has no additional fields beyond the standard audit log attributes.
            logout_succeeded: nil,

            # The details for events with this `type`.
            organization_updated: nil,

            # The project that the action was scoped to. Absent for actions not scoped to
            # projects. Note that any admin actions taken via Admin API keys are associated
            # with the default project.
            project: nil,

            # The details for events with this `type`.
            project_archived: nil,

            # The details for events with this `type`.
            project_created: nil,

            # The details for events with this `type`.
            project_deleted: nil,

            # The details for events with this `type`.
            project_updated: nil,

            # The details for events with this `type`.
            rate_limit_deleted: nil,

            # The details for events with this `type`.
            rate_limit_updated: nil,

            # The details for events with this `type`.
            role_assignment_created: nil,

            # The details for events with this `type`.
            role_assignment_deleted: nil,

            # The details for events with this `type`.
            role_bound_to_resource: nil,

            # The details for events with this `type`.
            role_created: nil,

            # The details for events with this `type`.
            role_deleted: nil,

            # The details for events with this `type`.
            role_unbound_from_resource: nil,

            # The details for events with this `type`.
            role_updated: nil,

            # The details for events with this `type`.
            scim_disabled: nil,

            # The details for events with this `type`.
            scim_enabled: nil,

            # The details for events with this `type`.
            service_account_created: nil,

            # The details for events with this `type`.
            service_account_deleted: nil,

            # The details for events with this `type`.
            service_account_updated: nil,

            # The details for events with this `type`.
            user_added: nil,

            # The details for events with this `type`.
            user_deleted: nil,

            # The details for events with this `type`.
            user_updated: nil,

            # The details for events with this `type`.
            workload_identity_provider_mapping_created: nil,

            # The details for events with this `type`.
            workload_identity_provider_mapping_deleted: nil,

            # The details for events with this `type`.
            workload_identity_provider_mapping_updated: nil,

            # The details for events with this `type`.
            workload_identity_provider_created: nil,

            # The details for events with this `type`.
            workload_identity_provider_deleted: nil,

            # The details for events with this `type`.

            workload_identity_provider_updated: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                effective_at: Integer,
                type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol,
                actor: T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor),
                api_key_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated,
                api_key_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted,
                api_key_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated,
                certificate_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated,
                certificate_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted,
                certificate_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated,
                certificates_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated,
                certificates_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated,
                checkpoint_permission_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated,
                checkpoint_permission_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted,
                external_key_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered,
                external_key_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved,
                external_storage_registered: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered,
                external_storage_removed: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved,
                group_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated,
                group_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted,
                group_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated,
                invite_accepted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted,
                invite_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted,
                invite_sent: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent,
                ip_allowlist_config_activated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated,
                ip_allowlist_config_deactivated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated,
                ip_allowlist_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated,
                ip_allowlist_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted,
                ip_allowlist_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated,
                login_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed,
                login_succeeded: T.anything,
                logout_failed: OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed,
                logout_succeeded: T.anything,
                organization_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated,
                project: OpenAI::Models::Admin::Organization::AuditLogListResponse::Project,
                project_archived: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived,
                project_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated,
                project_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted,
                project_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated,
                rate_limit_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted,
                rate_limit_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated,
                role_assignment_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated,
                role_assignment_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted,
                role_bound_to_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource,
                role_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated,
                role_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted,
                role_unbound_from_resource: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource,
                role_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated,
                scim_disabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled,
                scim_enabled: OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled,
                service_account_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated,
                service_account_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted,
                service_account_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated,
                user_added: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded,
                user_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted,
                user_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated,
                workload_identity_provider_mapping_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated,
                workload_identity_provider_mapping_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted,
                workload_identity_provider_mapping_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated,
                workload_identity_provider_created: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated,
                workload_identity_provider_deleted: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted,
                workload_identity_provider_updated: OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated
              }
            )
          end
          def to_hash
          end

          # The event type.
          module Type
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Type)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            API_KEY_CREATED = T.let(
              :"api_key.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            API_KEY_UPDATED = T.let(
              :"api_key.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            API_KEY_DELETED = T.let(
              :"api_key.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CERTIFICATE_CREATED = T.let(
              :"certificate.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CERTIFICATE_UPDATED = T.let(
              :"certificate.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CERTIFICATE_DELETED = T.let(
              :"certificate.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CERTIFICATES_ACTIVATED = T.let(
              :"certificates.activated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CERTIFICATES_DEACTIVATED = T.let(
              :"certificates.deactivated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CHECKPOINT_PERMISSION_CREATED = T.let(
              :"checkpoint.permission.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            CHECKPOINT_PERMISSION_DELETED = T.let(
              :"checkpoint.permission.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            EXTERNAL_KEY_REGISTERED = T.let(
              :"external_key.registered",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            EXTERNAL_KEY_REMOVED = T.let(
              :"external_key.removed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            EXTERNAL_STORAGE_REGISTERED = T.let(
              :"external_storage.registered",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            EXTERNAL_STORAGE_REMOVED = T.let(
              :"external_storage.removed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            GROUP_CREATED = T.let(
              :"group.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            GROUP_UPDATED = T.let(
              :"group.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            GROUP_DELETED = T.let(
              :"group.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            INVITE_SENT = T.let(
              :"invite.sent",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            INVITE_ACCEPTED = T.let(
              :"invite.accepted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            INVITE_DELETED = T.let(
              :"invite.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            IP_ALLOWLIST_CREATED = T.let(
              :"ip_allowlist.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            IP_ALLOWLIST_UPDATED = T.let(
              :"ip_allowlist.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            IP_ALLOWLIST_DELETED = T.let(
              :"ip_allowlist.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            IP_ALLOWLIST_CONFIG_ACTIVATED = T.let(
              :"ip_allowlist.config.activated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            IP_ALLOWLIST_CONFIG_DEACTIVATED = T.let(
              :"ip_allowlist.config.deactivated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            LOGIN_SUCCEEDED = T.let(
              :"login.succeeded",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            LOGIN_FAILED = T.let(
              :"login.failed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            LOGOUT_SUCCEEDED = T.let(
              :"logout.succeeded",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            LOGOUT_FAILED = T.let(
              :"logout.failed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ORGANIZATION_UPDATED = T.let(
              :"organization.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            PROJECT_CREATED = T.let(
              :"project.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            PROJECT_UPDATED = T.let(
              :"project.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            PROJECT_ARCHIVED = T.let(
              :"project.archived",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            PROJECT_DELETED = T.let(
              :"project.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            RATE_LIMIT_UPDATED = T.let(
              :"rate_limit.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            RATE_LIMIT_DELETED = T.let(
              :"rate_limit.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            RESOURCE_DELETED = T.let(
              :"resource.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TUNNEL_CREATED = T.let(
              :"tunnel.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TUNNEL_UPDATED = T.let(
              :"tunnel.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TUNNEL_DELETED = T.let(
              :"tunnel.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_CREATED = T.let(
              :"workload_identity_provider.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_UPDATED = T.let(
              :"workload_identity_provider.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_DELETED = T.let(
              :"workload_identity_provider.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_CREATED = T.let(
              :"workload_identity_provider_mapping.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_UPDATED = T.let(
              :"workload_identity_provider_mapping.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_DELETED = T.let(
              :"workload_identity_provider_mapping.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_CREATED = T.let(
              :"role.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_UPDATED = T.let(
              :"role.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_DELETED = T.let(
              :"role.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_ASSIGNMENT_CREATED = T.let(
              :"role.assignment.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_ASSIGNMENT_DELETED = T.let(
              :"role.assignment.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_BOUND_TO_RESOURCE = T.let(
              :"role.bound_to_resource",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            ROLE_UNBOUND_FROM_RESOURCE = T.let(
              :"role.unbound_from_resource",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            SCIM_ENABLED = T.let(
              :"scim.enabled",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            SCIM_DISABLED = T.let(
              :"scim.disabled",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            SERVICE_ACCOUNT_CREATED = T.let(
              :"service_account.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            SERVICE_ACCOUNT_UPDATED = T.let(
              :"service_account.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            SERVICE_ACCOUNT_DELETED = T.let(
              :"service_account.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            USER_ADDED = T.let(
              :"user.added",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            USER_UPDATED = T.let(
              :"user.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            USER_DELETED = T.let(
              :"user.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_METADATA_UPDATED = T.let(
              :"tenant.metadata.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MICROSOFT_ENTRA_MAPPING_UPSERTED = T.let(
              :"tenant.microsoft_entra_mapping.upserted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MICROSOFT_ENTRA_MAPPING_DELETED = T.let(
              :"tenant.microsoft_entra_mapping.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_PROVIDER_CREATED = T.let(
              :"tenant.workload_identity.provider.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_PROVIDER_UPDATED = T.let(
              :"tenant.workload_identity.provider.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_PROVIDER_ARCHIVED = T.let(
              :"tenant.workload_identity.provider.archived",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_MAPPING_CREATED = T.let(
              :"tenant.workload_identity.mapping.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_MAPPING_UPDATED = T.let(
              :"tenant.workload_identity.mapping.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_MAPPING_ARCHIVED = T.let(
              :"tenant.workload_identity.mapping.archived",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_BINDING_CREATED = T.let(
              :"tenant.workload_identity.binding.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_PRINCIPAL_PROVISIONED = T.let(
              :"tenant.workload_identity.principal.provisioned",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKLOAD_IDENTITY_ACCESS_TOKEN_ISSUED = T.let(
              :"tenant.workload_identity.access_token.issued",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ADMIN_API_KEY_CREATED = T.let(
              :"tenant.admin_api_key.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ADMIN_API_KEY_UPDATED = T.let(
              :"tenant.admin_api_key.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ADMIN_API_KEY_DELETED = T.let(
              :"tenant.admin_api_key.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_PROJECT_API_KEY_CREATED = T.let(
              :"tenant.project_api_key.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_TRUSTED_ACCESS_BUSINESS_VERIFICATION_STARTED = T.let(
              :"tenant.trusted_access.business_verification.started",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_TRUSTED_ACCESS_APPLICATION_SUBMITTED = T.let(
              :"tenant.trusted_access.application.submitted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_CHATGPT_ACCESS_TOKEN_REVOKED = T.let(
              :"tenant.chatgpt_access_token.revoked",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MIGRATION_COMPLETED = T.let(
              :"tenant.migration.completed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SSO_MIGRATED = T.let(
              :"tenant.sso.migrated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_DOMAINS_MIGRATED = T.let(
              :"tenant.domains.migrated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SSO_CONNECTION_CREATED = T.let(
              :"tenant.sso_connection.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SSO_CONNECTION_UPDATED = T.let(
              :"tenant.sso_connection.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SSO_CONNECTION_DELETED = T.let(
              :"tenant.sso_connection.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SSO_CONNECTION_SETUP_STARTED = T.let(
              :"tenant.sso_connection.setup.started",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_POLICY_CREATED = T.let(
              :"tenant.policy.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_POLICY_UPDATED = T.let(
              :"tenant.policy.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_POLICY_DELETED = T.let(
              :"tenant.policy.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_POLICY_ATTACHED = T.let(
              :"tenant.policy.attached",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_POLICY_DETACHED = T.let(
              :"tenant.policy.detached",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_PRINCIPAL_AUTHENTICATION_POLICY_RESOLVED = T.let(
              :"tenant.principal_authentication_policy.resolved",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SCIM_SETUP_STARTED = T.let(
              :"tenant.scim.setup.started",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SCIM_DELETION_REQUESTED = T.let(
              :"tenant.scim.deletion.requested",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SCIM_DIRECTORY_CREATED = T.let(
              :"tenant.scim.directory.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_PRODUCT_ACCESS_POLICY_UPDATED = T.let(
              :"tenant.product_access_policy.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_CREATED = T.let(
              :"tenant.resource_share_grant.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_UPDATED = T.let(
              :"tenant.resource_share_grant.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_ACCEPTED = T.let(
              :"tenant.resource_share_grant.accepted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_DECLINED = T.let(
              :"tenant.resource_share_grant.declined",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_REVOKED = T.let(
              :"tenant.resource_share_grant.revoked",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_SHARE_GRANT_DELETED = T.let(
              :"tenant.resource_share_grant.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SERVICE_ACCOUNT_UPDATED = T.let(
              :"tenant.service_account.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SERVICE_ACCOUNT_DELETED = T.let(
              :"tenant.service_account.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SERVICE_ACCOUNT_TOKEN_REVOKED = T.let(
              :"tenant.service_account.token.revoked",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_BILLING_OVERAGE_LIMIT_UPDATED = T.let(
              :"tenant.billing.overage_limit.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_BILLING_ALERTS_UPDATED = T.let(
              :"tenant.billing.alerts.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_BILLING_INFO_UPDATED = T.let(
              :"tenant.billing.info.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USAGE_LIMIT_WORKSPACE_UPDATED = T.let(
              :"tenant.usage_limit.workspace.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USAGE_LIMIT_GROUP_UPDATED = T.let(
              :"tenant.usage_limit.group.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USAGE_LIMIT_USER_UPDATED = T.let(
              :"tenant.usage_limit.user.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USAGE_LIMIT_INCREASE_REQUEST_UPDATED = T.let(
              :"tenant.usage_limit.increase_request.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USAGE_LIMIT_INCREASE_REQUEST_RESOLVED = T.let(
              :"tenant.usage_limit.increase_request.resolved",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_GROUP_CREATED = T.let(
              :"tenant.group.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_GROUP_UPDATED = T.let(
              :"tenant.group.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_GROUP_DELETED = T.let(
              :"tenant.group.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_GROUP_MEMBER_ADDED = T.let(
              :"tenant.group.member.added",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_GROUP_MEMBER_REMOVED = T.let(
              :"tenant.group.member.removed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MIGRATION_ROLLOUT_STATUS_UPDATED = T.let(
              :"tenant.migration_rollout.status.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MIGRATION_ROLLOUT_TIER_UPDATED = T.let(
              :"tenant.migration_rollout.tier.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ROLE_METADATA_UPDATED = T.let(
              :"tenant.role.metadata.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_CUSTOM_ROLE_CREATED = T.let(
              :"tenant.custom_role.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_CUSTOM_ROLE_UPDATED = T.let(
              :"tenant.custom_role.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_CUSTOM_ROLE_DELETED = T.let(
              :"tenant.custom_role.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ROLE_ASSIGNMENT_CREATED = T.let(
              :"tenant.role_assignment.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ROLE_ASSIGNMENT_DELETED = T.let(
              :"tenant.role_assignment.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_ROLE_ASSIGNMENT_CREATED = T.let(
              :"tenant.resource_role_assignment.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_ROLE_ASSIGNMENT_DELETED = T.let(
              :"tenant.resource_role_assignment.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_ACCESS_UPDATED = T.let(
              :"tenant.resource_access.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_RESOURCE_ACCESS_DELETED = T.let(
              :"tenant.resource_access.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_ADS_ACCOUNT_ONBOARDING_REDEMPTION = T.let(
              :"tenant.ads_account.onboarding.redemption",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SESSION_POLICY_CREATED = T.let(
              :"tenant.session_policy.created",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SESSION_POLICY_UPDATED = T.let(
              :"tenant.session_policy.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SESSION_POLICY_DELETED = T.let(
              :"tenant.session_policy.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_SESSION_REVOCATION_STARTED = T.let(
              :"tenant.session_revocation.started",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_THIRD_PARTY_APP_POLICY_UPDATED = T.let(
              :"tenant.third_party_app_policy.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USER_ADDED = T.let(
              :"tenant.user.added",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USER_UPDATED = T.let(
              :"tenant.user.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USER_REMOVED = T.let(
              :"tenant.user.removed",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USER_LOOKED_UP = T.let(
              :"tenant.user.looked_up",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_USER_INVITED = T.let(
              :"tenant.user.invited",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MEMBERSHIP_REVOKED = T.let(
              :"tenant.membership.revoked",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_API_ORGANIZATION_INVITE_UPSERTED = T.let(
              :"tenant.api_organization_invite.upserted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_API_ORGANIZATION_INVITE_DELETED = T.let(
              :"tenant.api_organization_invite.deleted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_CHATGPT_WORKSPACE_INVITE_UPSERTED = T.let(
              :"tenant.chatgpt_workspace_invite.upserted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MEMBERSHIP_ACCEPTED = T.let(
              :"tenant.membership.accepted",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_MEMBERSHIP_DECLINED = T.let(
              :"tenant.membership.declined",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )
            TENANT_WORKSPACE_INVITE_EMAIL_SETTINGS_UPDATED = T.let(
              :"tenant.workspace_invite_email_settings.updated",
              OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Models::Admin::Organization::AuditLogListResponse::Type::TaggedSymbol])
            }
            def self.values
            end
          end

          class Actor < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor,
                OpenAI::Internal::AnyHash
              )
            end

            # The API Key used to perform the audit logged action.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey)) }
            attr_reader :api_key

            sig {
              params(api_key: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::OrHash).void
            }
            attr_writer :api_key

            # The session in which the audit logged action was performed.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session)) }
            attr_reader :session

            sig {
              params(session: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::OrHash).void
            }
            attr_writer :session

            # The type of actor. Is either `session` or `api_key`.
            sig {
              returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::TaggedSymbol))
            }
            attr_reader :type

            sig { params(type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::OrSymbol).void }
            attr_writer :type

            # The actor who performed the audit logged action.
            sig do
              params(

                api_key: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::OrHash,

                session: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::OrHash,

                type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The API Key used to perform the audit logged action.
              api_key: nil,

              # The session in which the audit logged action was performed.
              session: nil,

              # The type of actor. Is either `session` or `api_key`.

              type: nil
            )
            end

            sig do
              override.returns(
                {
                  api_key: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey,
                  session: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session,
                  type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            class APIKey < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey,
                  OpenAI::Internal::AnyHash
                )
              end

              # The tracking id of the API key.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              # The service account that performed the audit logged action.
              sig {
                returns(
                  T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount)
                )
              }
              attr_reader :service_account

              sig {
                params(
                  service_account: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount::OrHash
                )
                  .void
              }
              attr_writer :service_account

              # The type of API key. Can be either `user` or `service_account`.
              sig {
                returns(
                  T.nilable(
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::TaggedSymbol
                  )
                )
              }
              attr_reader :type

              sig {
                params(type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::OrSymbol)
                  .void
              }
              attr_writer :type

              # The user who performed the audit logged action.
              sig {
                returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User))
              }
              attr_reader :user

              sig {
                params(user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User::OrHash)
                  .void
              }
              attr_writer :user

              # The API Key used to perform the audit logged action.
              sig do
                params(

                  id: String,

                  service_account: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount::OrHash,

                  type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::OrSymbol,

                  user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The tracking id of the API key.
                id: nil,

                # The service account that performed the audit logged action.
                service_account: nil,

                # The type of API key. Can be either `user` or `service_account`.
                type: nil,

                # The user who performed the audit logged action.

                user: nil
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    service_account: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount,
                    type: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::TaggedSymbol,
                    user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User
                  }
                )
              end
              def to_hash
              end

              class ServiceAccount < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The service account id.
                sig { returns(T.nilable(String)) }
                attr_reader :id

                sig { params(id: String).void }
                attr_writer :id

                # The service account that performed the audit logged action.
                sig do
                  params(

                    id: String
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The service account id.

                  id: nil
                )
                end

                sig do
                  override.returns(
                    {id: String}
                  )
                end
                def to_hash
                end

              end

              # The type of API key. Can be either `user` or `service_account`.
              module Type
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                USER = T.let(
                  :user,
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::TaggedSymbol
                )
                SERVICE_ACCOUNT = T.let(
                  :service_account,
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type::TaggedSymbol
                    ]
                  )
                }
                def self.values
                end
              end

              class User < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The user id.
                sig { returns(T.nilable(String)) }
                attr_reader :id

                sig { params(id: String).void }
                attr_writer :id

                # The user email.
                sig { returns(T.nilable(String)) }
                attr_reader :email

                sig { params(email: String).void }
                attr_writer :email

                # The user who performed the audit logged action.
                sig do
                  params(

                    id: String,

                    email: String
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The user id.
                  id: nil,

                  # The user email.

                  email: nil
                )
                end

                sig do
                  override.returns(
                    {id: String, email: String}
                  )
                end
                def to_hash
                end

              end
            end

            class Session < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session,
                  OpenAI::Internal::AnyHash
                )
              end

              # The IP address from which the action was performed.
              sig { returns(T.nilable(String)) }
              attr_reader :ip_address

              sig { params(ip_address: String).void }
              attr_writer :ip_address

              # The user who performed the audit logged action.
              sig {
                returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User))
              }
              attr_reader :user

              sig {
                params(user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User::OrHash)
                  .void
              }
              attr_writer :user

              # The session in which the audit logged action was performed.
              sig do
                params(

                  ip_address: String,

                  user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The IP address from which the action was performed.
                ip_address: nil,

                # The user who performed the audit logged action.

                user: nil
              )
              end

              sig do
                override.returns(
                  {
                    ip_address: String,
                    user: OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User
                  }
                )
              end
              def to_hash
              end

              class User < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The user id.
                sig { returns(T.nilable(String)) }
                attr_reader :id

                sig { params(id: String).void }
                attr_writer :id

                # The user email.
                sig { returns(T.nilable(String)) }
                attr_reader :email

                sig { params(email: String).void }
                attr_writer :email

                # The user who performed the audit logged action.
                sig do
                  params(

                    id: String,

                    email: String
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The user id.
                  id: nil,

                  # The user email.

                  email: nil
                )
                end

                sig do
                  override.returns(
                    {id: String, email: String}
                  )
                end
                def to_hash
                end

              end
            end

            # The type of actor. Is either `session` or `api_key`.
            module Type
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SESSION = T.let(
                :session,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::TaggedSymbol
              )
              API_KEY = T.let(
                :api_key,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          class APIKeyCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The tracking ID of the API key.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the API key.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data)) }
            attr_reader :data

            sig {
              params(data: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data::OrHash).void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The tracking ID of the API key.
              id: nil,

              # The payload used to create the API key.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data}
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # A list of scopes allowed for the API key, e.g. `["api.model.request"]`
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :scopes

              sig { params(scopes: T::Array[String]).void }
              attr_writer :scopes

              # The payload used to create the API key.
              sig do
                params(

                  scopes: T::Array[String]
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # A list of scopes allowed for the API key, e.g. `["api.model.request"]`

                scopes: nil
              )
              end

              sig do
                override.returns(
                  {scopes: T::Array[String]}
                )
              end
              def to_hash
              end

            end
          end

          class APIKeyDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The tracking ID of the API key.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The tracking ID of the API key.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class APIKeyUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The tracking ID of the API key.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the API key.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The tracking ID of the API key.
              id: nil,

              # The payload used to update the API key.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # Number of seconds from the update request until the API key expires.
              sig { returns(T.nilable(Integer)) }
              attr_reader :expires_in_seconds

              sig { params(expires_in_seconds: Integer).void }
              attr_writer :expires_in_seconds

              # A list of scopes allowed for the API key, e.g. `["api.model.request"]`
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :scopes

              sig { params(scopes: T::Array[String]).void }
              attr_writer :scopes

              # The payload used to update the API key.
              sig do
                params(

                  expires_in_seconds: Integer,

                  scopes: T::Array[String]
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Number of seconds from the update request until the API key expires.
                expires_in_seconds: nil,

                # A list of scopes allowed for the API key, e.g. `["api.model.request"]`

                scopes: nil
              )
              end

              sig do
                override.returns(
                  {expires_in_seconds: Integer, scopes: T::Array[String]}
                )
              end
              def to_hash
              end

            end
          end

          class CertificateCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The certificate ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The name of the certificate.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The certificate ID.
              id: nil,

              # The name of the certificate.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, name: String}
              )
            end
            def to_hash
            end

          end

          class CertificateDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The certificate ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The certificate content in PEM format.
            sig { returns(T.nilable(String)) }
            attr_reader :certificate

            sig { params(certificate: String).void }
            attr_writer :certificate

            # The name of the certificate.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                certificate: String,

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The certificate ID.
              id: nil,

              # The certificate content in PEM format.
              certificate: nil,

              # The name of the certificate.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, certificate: String, name: String}
              )
            end
            def to_hash
            end

          end

          class CertificateUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The certificate ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The name of the certificate.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The certificate ID.
              id: nil,

              # The name of the certificate.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, name: String}
              )
            end
            def to_hash
            end

          end

          class CertificatesActivated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated,
                OpenAI::Internal::AnyHash
              )
            end

            sig {
              returns(
                T.nilable(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate
                  ]
                )
              )
            }
            attr_reader :certificates

            sig {
              params(
                certificates: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate::OrHash
                ]
              )
                .void
            }
            attr_writer :certificates

            # The details for events with this `type`.
            sig do
              params(

                certificates: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate::OrHash
                ]
              )
                .returns(T.attached_class)
            end
            def self.new(

              certificates: nil
            )
            end

            sig do
              override.returns(
                {
                  certificates: T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate
                  ]
                }
              )
            end
            def to_hash
            end

            class Certificate < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate,
                  OpenAI::Internal::AnyHash
                )
              end

              # The certificate ID.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              # The name of the certificate.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              sig do
                params(

                  id: String,

                  name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The certificate ID.
                id: nil,

                # The name of the certificate.

                name: nil
              )
              end

              sig do
                override.returns(
                  {id: String, name: String}
                )
              end
              def to_hash
              end

            end
          end

          class CertificatesDeactivated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated,
                OpenAI::Internal::AnyHash
              )
            end

            sig {
              returns(
                T.nilable(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate
                  ]
                )
              )
            }
            attr_reader :certificates

            sig {
              params(
                certificates: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate::OrHash
                ]
              )
                .void
            }
            attr_writer :certificates

            # The details for events with this `type`.
            sig do
              params(

                certificates: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate::OrHash
                ]
              )
                .returns(T.attached_class)
            end
            def self.new(

              certificates: nil
            )
            end

            sig do
              override.returns(
                {
                  certificates: T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate
                  ]
                }
              )
            end
            def to_hash
            end

            class Certificate < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate,
                  OpenAI::Internal::AnyHash
                )
              end

              # The certificate ID.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              # The name of the certificate.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              sig do
                params(

                  id: String,

                  name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The certificate ID.
                id: nil,

                # The name of the certificate.

                name: nil
              )
              end

              sig do
                override.returns(
                  {id: String, name: String}
                )
              end
              def to_hash
              end

            end
          end

          class CheckpointPermissionCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the checkpoint permission.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the checkpoint permission.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data)
              )
            }
            attr_reader :data

            sig {
              params(
                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data::OrHash
              )
                .void
            }
            attr_writer :data

            # The project and fine-tuned model checkpoint that the checkpoint permission was
            # created for.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the checkpoint permission.
              id: nil,

              # The payload used to create the checkpoint permission.

              data: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  data: OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data
                }
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The ID of the fine-tuned model checkpoint.
              sig { returns(T.nilable(String)) }
              attr_reader :fine_tuned_model_checkpoint

              sig { params(fine_tuned_model_checkpoint: String).void }
              attr_writer :fine_tuned_model_checkpoint

              # The ID of the project that the checkpoint permission was created for.
              sig { returns(T.nilable(String)) }
              attr_reader :project_id

              sig { params(project_id: String).void }
              attr_writer :project_id

              # The payload used to create the checkpoint permission.
              sig do
                params(

                  fine_tuned_model_checkpoint: String,

                  project_id: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The ID of the fine-tuned model checkpoint.
                fine_tuned_model_checkpoint: nil,

                # The ID of the project that the checkpoint permission was created for.

                project_id: nil
              )
              end

              sig do
                override.returns(
                  {fine_tuned_model_checkpoint: String, project_id: String}
                )
              end
              def to_hash
              end

            end
          end

          class CheckpointPermissionDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the checkpoint permission.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the checkpoint permission.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ExternalKeyRegistered < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the external key configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The configuration for the external key.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :data

            sig { params(data: T.anything).void }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: T.anything
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the external key configuration.
              id: nil,

              # The configuration for the external key.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: T.anything}
              )
            end
            def to_hash
            end

          end

          class ExternalKeyRemoved < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the external key configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the external key configuration.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ExternalStorageRegistered < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the external storage configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The configuration for the external storage.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data)
              )
            }
            attr_reader :data

            sig {
              params(
                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::OrHash
              )
                .void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the external storage configuration.
              id: nil,

              # The configuration for the external storage.

              data: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data
                }
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The OpenAI geography derived from the storage region.
              sig { returns(T.nilable(String)) }
              attr_reader :geography

              sig { params(geography: String).void }
              attr_writer :geography

              # The external storage provider configuration.
              sig {
                returns(
                  T.nilable(
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::Variants
                  )
                )
              }
              attr_reader :provider

              sig {
                params(
                  provider: T.any(
                    OpenAI::Admin::Organization::AwsExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::AzureExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::GcpExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::OciExternalStorageProvider::OrHash,
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint::OrHash
                  )
                )
                  .void
              }
              attr_writer :provider

              # The configuration for the external storage.
              sig do
                params(

                  geography: String,

                  provider: T.any(
                    OpenAI::Admin::Organization::AwsExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::AzureExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::GcpExternalStorageProvider::OrHash,
                    OpenAI::Admin::Organization::OciExternalStorageProvider::OrHash,
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint::OrHash
                  )
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The OpenAI geography derived from the storage region.
                geography: nil,

                # The external storage provider configuration.

                provider: nil
              )
              end

              sig do
                override.returns(
                  {
                    geography: String,
                    provider: OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::Variants
                  }
                )
              end
              def to_hash
              end

              # The external storage provider configuration.
              module Provider
                extend OpenAI::Internal::Type::Union

                Variants = T.type_alias {
                  T.any(
                    OpenAI::Admin::Organization::AwsExternalStorageProvider,
                    OpenAI::Admin::Organization::AzureExternalStorageProvider,
                    OpenAI::Admin::Organization::GcpExternalStorageProvider,
                    OpenAI::Admin::Organization::OciExternalStorageProvider,
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint
                  )
                }

                class CustomEndpoint < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(Symbol) }
                  attr_accessor :type

                  # Registration of a custom endpoint. The audit event records only the provider
                  # type.
                  sig do
                    params(

                      type: Symbol
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    type: :custom_endpoint
                  )
                  end

                  sig do
                    override.returns(
                      {type: Symbol}
                    )
                  end
                  def to_hash
                  end

                end

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::Variants
                    ]
                  )
                }
                def self.variants
                end

              end
            end
          end

          class ExternalStorageRemoved < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the external storage configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the external storage configuration.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class GroupCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the group.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # Information about the created group.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data)) }
            attr_reader :data

            sig {
              params(data: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data::OrHash).void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the group.
              id: nil,

              # Information about the created group.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data}
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The group name.
              sig { returns(T.nilable(String)) }
              attr_reader :group_name

              sig { params(group_name: String).void }
              attr_writer :group_name

              # Information about the created group.
              sig do
                params(

                  group_name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The group name.

                group_name: nil
              )
              end

              sig do
                override.returns(
                  {group_name: String}
                )
              end
              def to_hash
              end

            end
          end

          class GroupDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the group.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the group.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class GroupUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the group.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the group.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the group.
              id: nil,

              # The payload used to update the group.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # The updated group name.
              sig { returns(T.nilable(String)) }
              attr_reader :group_name

              sig { params(group_name: String).void }
              attr_writer :group_name

              # The payload used to update the group.
              sig do
                params(

                  group_name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The updated group name.

                group_name: nil
              )
              end

              sig do
                override.returns(
                  {group_name: String}
                )
              end
              def to_hash
              end

            end
          end

          class InviteAccepted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the invite.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the invite.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class InviteDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the invite.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the invite.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class InviteSent < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the invite.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the invite.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data)) }
            attr_reader :data

            sig {
              params(data: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data::OrHash).void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the invite.
              id: nil,

              # The payload used to create the invite.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data}
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The email invited to the organization.
              sig { returns(T.nilable(String)) }
              attr_reader :email

              sig { params(email: String).void }
              attr_writer :email

              # The role the email was invited to be. Is either `owner` or `member`.
              sig { returns(T.nilable(String)) }
              attr_reader :role

              sig { params(role: String).void }
              attr_writer :role

              # The payload used to create the invite.
              sig do
                params(

                  email: String,

                  role: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The email invited to the organization.
                email: nil,

                # The role the email was invited to be. Is either `owner` or `member`.

                role: nil
              )
              end

              sig do
                override.returns(
                  {email: String, role: String}
                )
              end
              def to_hash
              end

            end
          end

          class IPAllowlistConfigActivated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated,
                OpenAI::Internal::AnyHash
              )
            end

            # The configurations that were activated.
            sig {
              returns(
                T.nilable(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config
                  ]
                )
              )
            }
            attr_reader :configs

            sig {
              params(
                configs: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config::OrHash
                ]
              )
                .void
            }
            attr_writer :configs

            # The details for events with this `type`.
            sig do
              params(

                configs: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config::OrHash
                ]
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The configurations that were activated.

              configs: nil
            )
            end

            sig do
              override.returns(
                {
                  configs: T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config
                  ]
                }
              )
            end
            def to_hash
            end

            class Config < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config,
                  OpenAI::Internal::AnyHash
                )
              end

              # The ID of the IP allowlist configuration.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              # The name of the IP allowlist configuration.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              sig do
                params(

                  id: String,

                  name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The ID of the IP allowlist configuration.
                id: nil,

                # The name of the IP allowlist configuration.

                name: nil
              )
              end

              sig do
                override.returns(
                  {id: String, name: String}
                )
              end
              def to_hash
              end

            end
          end

          class IPAllowlistConfigDeactivated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated,
                OpenAI::Internal::AnyHash
              )
            end

            # The configurations that were deactivated.
            sig {
              returns(
                T.nilable(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config
                  ]
                )
              )
            }
            attr_reader :configs

            sig {
              params(
                configs: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config::OrHash
                ]
              )
                .void
            }
            attr_writer :configs

            # The details for events with this `type`.
            sig do
              params(

                configs: T::Array[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config::OrHash
                ]
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The configurations that were deactivated.

              configs: nil
            )
            end

            sig do
              override.returns(
                {
                  configs: T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config
                  ]
                }
              )
            end
            def to_hash
            end

            class Config < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config,
                  OpenAI::Internal::AnyHash
                )
              end

              # The ID of the IP allowlist configuration.
              sig { returns(T.nilable(String)) }
              attr_reader :id

              sig { params(id: String).void }
              attr_writer :id

              # The name of the IP allowlist configuration.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              sig do
                params(

                  id: String,

                  name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The ID of the IP allowlist configuration.
                id: nil,

                # The name of the IP allowlist configuration.

                name: nil
              )
              end

              sig do
                override.returns(
                  {id: String, name: String}
                )
              end
              def to_hash
              end

            end
          end

          class IPAllowlistCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the IP allowlist configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The IP addresses or CIDR ranges included in the configuration.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :allowed_ips

            sig { params(allowed_ips: T::Array[String]).void }
            attr_writer :allowed_ips

            # The name of the IP allowlist configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                allowed_ips: T::Array[String],

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the IP allowlist configuration.
              id: nil,

              # The IP addresses or CIDR ranges included in the configuration.
              allowed_ips: nil,

              # The name of the IP allowlist configuration.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, allowed_ips: T::Array[String], name: String}
              )
            end
            def to_hash
            end

          end

          class IPAllowlistDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the IP allowlist configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The IP addresses or CIDR ranges that were in the configuration.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :allowed_ips

            sig { params(allowed_ips: T::Array[String]).void }
            attr_writer :allowed_ips

            # The name of the IP allowlist configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                allowed_ips: T::Array[String],

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the IP allowlist configuration.
              id: nil,

              # The IP addresses or CIDR ranges that were in the configuration.
              allowed_ips: nil,

              # The name of the IP allowlist configuration.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, allowed_ips: T::Array[String], name: String}
              )
            end
            def to_hash
            end

          end

          class IPAllowlistUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the IP allowlist configuration.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The updated set of IP addresses or CIDR ranges in the configuration.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :allowed_ips

            sig { params(allowed_ips: T::Array[String]).void }
            attr_writer :allowed_ips

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                allowed_ips: T::Array[String]
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the IP allowlist configuration.
              id: nil,

              # The updated set of IP addresses or CIDR ranges in the configuration.

              allowed_ips: nil
            )
            end

            sig do
              override.returns(
                {id: String, allowed_ips: T::Array[String]}
              )
            end
            def to_hash
            end

          end

          class LoginFailed < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed,
                OpenAI::Internal::AnyHash
              )
            end

            # The error code of the failure.
            sig { returns(T.nilable(String)) }
            attr_reader :error_code

            sig { params(error_code: String).void }
            attr_writer :error_code

            # The error message of the failure.
            sig { returns(T.nilable(String)) }
            attr_reader :error_message

            sig { params(error_message: String).void }
            attr_writer :error_message

            # The details for events with this `type`.
            sig do
              params(

                error_code: String,

                error_message: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The error code of the failure.
              error_code: nil,

              # The error message of the failure.

              error_message: nil
            )
            end

            sig do
              override.returns(
                {error_code: String, error_message: String}
              )
            end
            def to_hash
            end

          end

          class LogoutFailed < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed,
                OpenAI::Internal::AnyHash
              )
            end

            # The error code of the failure.
            sig { returns(T.nilable(String)) }
            attr_reader :error_code

            sig { params(error_code: String).void }
            attr_writer :error_code

            # The error message of the failure.
            sig { returns(T.nilable(String)) }
            attr_reader :error_message

            sig { params(error_message: String).void }
            attr_writer :error_message

            # The details for events with this `type`.
            sig do
              params(

                error_code: String,

                error_message: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The error code of the failure.
              error_code: nil,

              # The error message of the failure.

              error_message: nil
            )
            end

            sig do
              override.returns(
                {error_code: String, error_message: String}
              )
            end
            def to_hash
            end

          end

          class OrganizationUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The organization ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the organization settings.
            sig {
              returns(
                T.nilable(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested
                )
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The organization ID.
              id: nil,

              # The payload used to update the organization settings.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # How your organization logs data from supported API calls. One of `disabled`,
              # `enabled_per_call`, `enabled_for_all_projects`, or
              # `enabled_for_selected_projects`
              sig { returns(T.nilable(String)) }
              attr_reader :api_call_logging

              sig { params(api_call_logging: String).void }
              attr_writer :api_call_logging

              # The list of project ids if api_call_logging is set to
              # `enabled_for_selected_projects`
              sig { returns(T.nilable(String)) }
              attr_reader :api_call_logging_project_ids

              sig { params(api_call_logging_project_ids: String).void }
              attr_writer :api_call_logging_project_ids

              # The organization description.
              sig { returns(T.nilable(String)) }
              attr_reader :description

              sig { params(description: String).void }
              attr_writer :description

              # The organization name.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # Visibility of the threads page which shows messages created with the Assistants
              # API and Playground. One of `ANY_ROLE`, `OWNERS`, or `NONE`.
              sig { returns(T.nilable(String)) }
              attr_reader :threads_ui_visibility

              sig { params(threads_ui_visibility: String).void }
              attr_writer :threads_ui_visibility

              # The organization title.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              # Visibility of the usage dashboard which shows activity and costs for your
              # organization. One of `ANY_ROLE` or `OWNERS`.
              sig { returns(T.nilable(String)) }
              attr_reader :usage_dashboard_visibility

              sig { params(usage_dashboard_visibility: String).void }
              attr_writer :usage_dashboard_visibility

              # The payload used to update the organization settings.
              sig do
                params(

                  api_call_logging: String,

                  api_call_logging_project_ids: String,

                  description: String,

                  name: String,

                  threads_ui_visibility: String,

                  title: String,

                  usage_dashboard_visibility: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # How your organization logs data from supported API calls. One of `disabled`,
                # `enabled_per_call`, `enabled_for_all_projects`, or
                # `enabled_for_selected_projects`
                api_call_logging: nil,

                # The list of project ids if api_call_logging is set to
                # `enabled_for_selected_projects`
                api_call_logging_project_ids: nil,

                # The organization description.
                description: nil,

                # The organization name.
                name: nil,

                # Visibility of the threads page which shows messages created with the Assistants
                # API and Playground. One of `ANY_ROLE`, `OWNERS`, or `NONE`.
                threads_ui_visibility: nil,

                # The organization title.
                title: nil,

                # Visibility of the usage dashboard which shows activity and costs for your
                # organization. One of `ANY_ROLE` or `OWNERS`.

                usage_dashboard_visibility: nil
              )
              end

              sig do
                override.returns(
                  {
                    api_call_logging: String,
                    api_call_logging_project_ids: String,
                    description: String,
                    name: String,
                    threads_ui_visibility: String,
                    title: String,
                    usage_dashboard_visibility: String
                  }
                )
              end
              def to_hash
              end

            end
          end

          class Project < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::Project,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The project title.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The project that the action was scoped to. Absent for actions not scoped to
            # projects. Note that any admin actions taken via Admin API keys are associated
            # with the default project.
            sig do
              params(

                id: String,

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.
              id: nil,

              # The project title.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, name: String}
              )
            end
            def to_hash
            end

          end

          class ProjectArchived < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ProjectCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the project.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data)) }
            attr_reader :data

            sig {
              params(data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data::OrHash).void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.
              id: nil,

              # The payload used to create the project.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data}
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The project name.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # The title of the project as seen on the dashboard.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              # The payload used to create the project.
              sig do
                params(

                  name: String,

                  title: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The project name.
                name: nil,

                # The title of the project as seen on the dashboard.

                title: nil
              )
              end

              sig do
                override.returns(
                  {name: String, title: String}
                )
              end
              def to_hash
              end

            end
          end

          class ProjectDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ProjectUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the project. For Daybreak access changes made in the
            # dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
            # boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
            # value with the same field in the event's `previous` object to see what changed.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous::OrHash)
              )
            }
            attr_reader :previous

            sig {
              params(
                previous: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous::OrHash
              )
                .void
            }
            attr_writer :previous

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested::OrHash,

                previous: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.
              id: nil,

              # The payload used to update the project. For Daybreak access changes made in the
              # dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
              # boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
              # value with the same field in the event's `previous` object to see what changed.
              changes_requested: nil,

              previous: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested,
                  previous: OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous::OrHash
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :daybreak_blue_enabled

              sig { params(daybreak_blue_enabled: T::Boolean).void }
              attr_writer :daybreak_blue_enabled

              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :daybreak_red_enabled

              sig { params(daybreak_red_enabled: T::Boolean).void }
              attr_writer :daybreak_red_enabled

              # The title of the project as seen on the dashboard.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              # The payload used to update the project. For Daybreak access changes made in the
              # dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
              # boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
              # value with the same field in the event's `previous` object to see what changed.
              sig do
                params(

                  daybreak_blue_enabled: T::Boolean,

                  daybreak_red_enabled: T::Boolean,

                  title: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                daybreak_blue_enabled: nil,

                daybreak_red_enabled: nil,

                # The title of the project as seen on the dashboard.

                title: nil
              )
              end

              sig do
                override.returns(
                  {daybreak_blue_enabled: T::Boolean, daybreak_red_enabled: T::Boolean, title: String}
                )
              end
              def to_hash
              end

            end

            class Previous < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :daybreak_blue_enabled

              sig { params(daybreak_blue_enabled: T::Boolean).void }
              attr_writer :daybreak_blue_enabled

              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :daybreak_red_enabled

              sig { params(daybreak_red_enabled: T::Boolean).void }
              attr_writer :daybreak_red_enabled

              sig do
                params(

                  daybreak_blue_enabled: T::Boolean,

                  daybreak_red_enabled: T::Boolean
                )
                  .returns(T.attached_class)
              end
              def self.new(

                daybreak_blue_enabled: nil,

                daybreak_red_enabled: nil
              )
              end

              sig do
                override.returns(
                  {daybreak_blue_enabled: T::Boolean, daybreak_red_enabled: T::Boolean}
                )
              end
              def to_hash
              end

            end
          end

          class RateLimitDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The rate limit ID
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The rate limit ID

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class RateLimitUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The rate limit ID
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the rate limits.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The rate limit ID
              id: nil,

              # The payload used to update the rate limits.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # The maximum batch input tokens per day. Only relevant for certain models.
              sig { returns(T.nilable(Integer)) }
              attr_reader :batch_1_day_max_input_tokens

              sig { params(batch_1_day_max_input_tokens: Integer).void }
              attr_writer :batch_1_day_max_input_tokens

              # The maximum audio megabytes per minute. Only relevant for certain models.
              sig { returns(T.nilable(Integer)) }
              attr_reader :max_audio_megabytes_per_1_minute

              sig { params(max_audio_megabytes_per_1_minute: Integer).void }
              attr_writer :max_audio_megabytes_per_1_minute

              # The maximum images per minute. Only relevant for certain models.
              sig { returns(T.nilable(Integer)) }
              attr_reader :max_images_per_1_minute

              sig { params(max_images_per_1_minute: Integer).void }
              attr_writer :max_images_per_1_minute

              # The maximum requests per day. Only relevant for certain models.
              sig { returns(T.nilable(Integer)) }
              attr_reader :max_requests_per_1_day

              sig { params(max_requests_per_1_day: Integer).void }
              attr_writer :max_requests_per_1_day

              # The maximum requests per minute.
              sig { returns(T.nilable(Integer)) }
              attr_reader :max_requests_per_1_minute

              sig { params(max_requests_per_1_minute: Integer).void }
              attr_writer :max_requests_per_1_minute

              # The maximum tokens per minute.
              sig { returns(T.nilable(Integer)) }
              attr_reader :max_tokens_per_1_minute

              sig { params(max_tokens_per_1_minute: Integer).void }
              attr_writer :max_tokens_per_1_minute

              # The payload used to update the rate limits.
              sig do
                params(

                  batch_1_day_max_input_tokens: Integer,

                  max_audio_megabytes_per_1_minute: Integer,

                  max_images_per_1_minute: Integer,

                  max_requests_per_1_day: Integer,

                  max_requests_per_1_minute: Integer,

                  max_tokens_per_1_minute: Integer
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The maximum batch input tokens per day. Only relevant for certain models.
                batch_1_day_max_input_tokens: nil,

                # The maximum audio megabytes per minute. Only relevant for certain models.
                max_audio_megabytes_per_1_minute: nil,

                # The maximum images per minute. Only relevant for certain models.
                max_images_per_1_minute: nil,

                # The maximum requests per day. Only relevant for certain models.
                max_requests_per_1_day: nil,

                # The maximum requests per minute.
                max_requests_per_1_minute: nil,

                # The maximum tokens per minute.

                max_tokens_per_1_minute: nil
              )
              end

              sig do
                override.returns(
                  {
                    batch_1_day_max_input_tokens: Integer,
                    max_audio_megabytes_per_1_minute: Integer,
                    max_images_per_1_minute: Integer,
                    max_requests_per_1_day: Integer,
                    max_requests_per_1_minute: Integer,
                    max_tokens_per_1_minute: Integer
                  }
                )
              end
              def to_hash
              end

            end
          end

          class RoleAssignmentCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The identifier of the role assignment.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The principal (user or group) that received the role.
            sig { returns(T.nilable(String)) }
            attr_reader :principal_id

            sig { params(principal_id: String).void }
            attr_writer :principal_id

            # The type of principal (user or group) that received the role.
            sig { returns(T.nilable(String)) }
            attr_reader :principal_type

            sig { params(principal_type: String).void }
            attr_writer :principal_type

            # The resource the role assignment is scoped to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_id

            sig { params(resource_id: String).void }
            attr_writer :resource_id

            # The type of resource the role assignment is scoped to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_type

            sig { params(resource_type: String).void }
            attr_writer :resource_type

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                principal_id: String,

                principal_type: String,

                resource_id: String,

                resource_type: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The identifier of the role assignment.
              id: nil,

              # The principal (user or group) that received the role.
              principal_id: nil,

              # The type of principal (user or group) that received the role.
              principal_type: nil,

              # The resource the role assignment is scoped to.
              resource_id: nil,

              # The type of resource the role assignment is scoped to.

              resource_type: nil
            )
            end

            sig do
              override.returns(
                {id: String, principal_id: String, principal_type: String, resource_id: String, resource_type: String}
              )
            end
            def to_hash
            end

          end

          class RoleAssignmentDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The identifier of the role assignment.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The principal (user or group) that had the role removed.
            sig { returns(T.nilable(String)) }
            attr_reader :principal_id

            sig { params(principal_id: String).void }
            attr_writer :principal_id

            # The type of principal (user or group) that had the role removed.
            sig { returns(T.nilable(String)) }
            attr_reader :principal_type

            sig { params(principal_type: String).void }
            attr_writer :principal_type

            # The resource the role assignment was scoped to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_id

            sig { params(resource_id: String).void }
            attr_writer :resource_id

            # The type of resource the role assignment was scoped to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_type

            sig { params(resource_type: String).void }
            attr_writer :resource_type

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                principal_id: String,

                principal_type: String,

                resource_id: String,

                resource_type: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The identifier of the role assignment.
              id: nil,

              # The principal (user or group) that had the role removed.
              principal_id: nil,

              # The type of principal (user or group) that had the role removed.
              principal_type: nil,

              # The resource the role assignment was scoped to.
              resource_id: nil,

              # The type of resource the role assignment was scoped to.

              resource_type: nil
            )
            end

            sig do
              override.returns(
                {id: String, principal_id: String, principal_type: String, resource_id: String, resource_type: String}
              )
            end
            def to_hash
            end

          end

          class RoleBoundToResource < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the resource the role was bound to. ChatGPT workspace connector
            # resources use `<workspace_id>__<connector_id>`.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The connector ID for a ChatGPT workspace connector resource.
            sig { returns(T.nilable(String)) }
            attr_reader :connector_id

            sig { params(connector_id: String).void }
            attr_writer :connector_id

            # The connector display name for a ChatGPT workspace connector resource, or the
            # connector ID when the display name could not be resolved.
            sig { returns(T.nilable(String)) }
            attr_reader :connector_name

            sig { params(connector_name: String).void }
            attr_writer :connector_name

            # Whether the connector is enabled for the role.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :enabled

            sig { params(enabled: T::Boolean).void }
            attr_writer :enabled

            # The permissions granted to the role for the resource.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :permissions

            sig { params(permissions: T::Array[String]).void }
            attr_writer :permissions

            # The ID of the resource the role was bound to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_id

            sig { params(resource_id: String).void }
            attr_writer :resource_id

            # The type of resource the role was bound to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_type

            sig { params(resource_type: String).void }
            attr_writer :resource_type

            # The ID of the role that was bound to the resource.
            sig { returns(T.nilable(String)) }
            attr_reader :role_id

            sig { params(role_id: String).void }
            attr_writer :role_id

            # The connector role mutation path that produced the event.
            sig {
              returns(
                T.nilable(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
                )
              )
            }
            attr_reader :source

            sig {
              params(
                source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::OrSymbol
              )
                .void
            }
            attr_writer :source

            # The workspace ID for a ChatGPT workspace connector resource.
            sig { returns(T.nilable(String)) }
            attr_reader :workspace_id

            sig { params(workspace_id: String).void }
            attr_writer :workspace_id

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                connector_id: String,

                connector_name: String,

                enabled: T::Boolean,

                permissions: T::Array[String],

                resource_id: String,

                resource_type: String,

                role_id: String,

                source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::OrSymbol,

                workspace_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the resource the role was bound to. ChatGPT workspace connector
              # resources use `<workspace_id>__<connector_id>`.
              id: nil,

              # The connector ID for a ChatGPT workspace connector resource.
              connector_id: nil,

              # The connector display name for a ChatGPT workspace connector resource, or the
              # connector ID when the display name could not be resolved.
              connector_name: nil,

              # Whether the connector is enabled for the role.
              enabled: nil,

              # The permissions granted to the role for the resource.
              permissions: nil,

              # The ID of the resource the role was bound to.
              resource_id: nil,

              # The type of resource the role was bound to.
              resource_type: nil,

              # The ID of the role that was bound to the resource.
              role_id: nil,

              # The connector role mutation path that produced the event.
              source: nil,

              # The workspace ID for a ChatGPT workspace connector resource.

              workspace_id: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  connector_id: String,
                  connector_name: String,
                  enabled: T::Boolean,
                  permissions: T::Array[String],
                  resource_id: String,
                  resource_type: String,
                  role_id: String,
                  source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol,
                  workspace_id: String
                }
              )
            end
            def to_hash
            end

            # The connector role mutation path that produced the event.
            module Source
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ROLE_TOGGLE = T.let(
                :role_toggle,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
              )
              ROLE_CONNECTOR_UPDATE = T.let(
                :role_connector_update,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
              )
              ROLE_DELETE = T.let(
                :role_delete,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
              )
              WORKSPACE_PERMISSIONS = T.let(
                :workspace_permissions,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
              )
              CONNECTOR_PUBLISH = T.let(
                :connector_publish,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end

          class RoleCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The role ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The permissions granted by the role.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :permissions

            sig { params(permissions: T::Array[String]).void }
            attr_writer :permissions

            # The resource the role is scoped to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_id

            sig { params(resource_id: String).void }
            attr_writer :resource_id

            # The type of resource the role belongs to.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_type

            sig { params(resource_type: String).void }
            attr_writer :resource_type

            # The name of the role.
            sig { returns(T.nilable(String)) }
            attr_reader :role_name

            sig { params(role_name: String).void }
            attr_writer :role_name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                permissions: T::Array[String],

                resource_id: String,

                resource_type: String,

                role_name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The role ID.
              id: nil,

              # The permissions granted by the role.
              permissions: nil,

              # The resource the role is scoped to.
              resource_id: nil,

              # The type of resource the role belongs to.
              resource_type: nil,

              # The name of the role.

              role_name: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  permissions: T::Array[String],
                  resource_id: String,
                  resource_type: String,
                  role_name: String
                }
              )
            end
            def to_hash
            end

          end

          class RoleDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The role ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The role ID.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class RoleUnboundFromResource < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the resource the role was unbound from. ChatGPT workspace connector
            # resources use `<workspace_id>__<connector_id>`.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The connector ID for a ChatGPT workspace connector resource.
            sig { returns(T.nilable(String)) }
            attr_reader :connector_id

            sig { params(connector_id: String).void }
            attr_writer :connector_id

            # The connector display name for a ChatGPT workspace connector resource, or the
            # connector ID when the display name could not be resolved.
            sig { returns(T.nilable(String)) }
            attr_reader :connector_name

            sig { params(connector_name: String).void }
            attr_writer :connector_name

            # Whether the connector is enabled for the role.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :enabled

            sig { params(enabled: T::Boolean).void }
            attr_writer :enabled

            # The permissions remaining for the role after the change.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :permissions

            sig { params(permissions: T::Array[String]).void }
            attr_writer :permissions

            # The ID of the resource the role was unbound from.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_id

            sig { params(resource_id: String).void }
            attr_writer :resource_id

            # The type of resource the role was unbound from.
            sig { returns(T.nilable(String)) }
            attr_reader :resource_type

            sig { params(resource_type: String).void }
            attr_writer :resource_type

            # The ID of the role that was unbound from the resource.
            sig { returns(T.nilable(String)) }
            attr_reader :role_id

            sig { params(role_id: String).void }
            attr_writer :role_id

            # The connector role mutation path that produced the event.
            sig {
              returns(
                T.nilable(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
                )
              )
            }
            attr_reader :source

            sig {
              params(
                source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::OrSymbol
              )
                .void
            }
            attr_writer :source

            # The workspace ID for a ChatGPT workspace connector resource.
            sig { returns(T.nilable(String)) }
            attr_reader :workspace_id

            sig { params(workspace_id: String).void }
            attr_writer :workspace_id

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                connector_id: String,

                connector_name: String,

                enabled: T::Boolean,

                permissions: T::Array[String],

                resource_id: String,

                resource_type: String,

                role_id: String,

                source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::OrSymbol,

                workspace_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the resource the role was unbound from. ChatGPT workspace connector
              # resources use `<workspace_id>__<connector_id>`.
              id: nil,

              # The connector ID for a ChatGPT workspace connector resource.
              connector_id: nil,

              # The connector display name for a ChatGPT workspace connector resource, or the
              # connector ID when the display name could not be resolved.
              connector_name: nil,

              # Whether the connector is enabled for the role.
              enabled: nil,

              # The permissions remaining for the role after the change.
              permissions: nil,

              # The ID of the resource the role was unbound from.
              resource_id: nil,

              # The type of resource the role was unbound from.
              resource_type: nil,

              # The ID of the role that was unbound from the resource.
              role_id: nil,

              # The connector role mutation path that produced the event.
              source: nil,

              # The workspace ID for a ChatGPT workspace connector resource.

              workspace_id: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  connector_id: String,
                  connector_name: String,
                  enabled: T::Boolean,
                  permissions: T::Array[String],
                  resource_id: String,
                  resource_type: String,
                  role_id: String,
                  source: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol,
                  workspace_id: String
                }
              )
            end
            def to_hash
            end

            # The connector role mutation path that produced the event.
            module Source
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(
                  Symbol,
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source
                )
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ROLE_TOGGLE = T.let(
                :role_toggle,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
              )
              ROLE_CONNECTOR_UPDATE = T.let(
                :role_connector_update,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
              )
              ROLE_DELETE = T.let(
                :role_delete,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
              )
              WORKSPACE_PERMISSIONS = T.let(
                :workspace_permissions,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
              )
              CONNECTOR_PUBLISH = T.let(
                :connector_publish,
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end

          class RoleUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The role ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the role.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The role ID.
              id: nil,

              # The payload used to update the role.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # The updated role description, when provided.
              sig { returns(T.nilable(String)) }
              attr_reader :description

              sig { params(description: String).void }
              attr_writer :description

              # Additional metadata stored on the role.
              sig { returns(T.nilable(T.anything)) }
              attr_reader :metadata

              sig { params(metadata: T.anything).void }
              attr_writer :metadata

              # The permissions added to the role.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :permissions_added

              sig { params(permissions_added: T::Array[String]).void }
              attr_writer :permissions_added

              # The permissions removed from the role.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :permissions_removed

              sig { params(permissions_removed: T::Array[String]).void }
              attr_writer :permissions_removed

              # The resource the role is scoped to.
              sig { returns(T.nilable(String)) }
              attr_reader :resource_id

              sig { params(resource_id: String).void }
              attr_writer :resource_id

              # The type of resource the role belongs to.
              sig { returns(T.nilable(String)) }
              attr_reader :resource_type

              sig { params(resource_type: String).void }
              attr_writer :resource_type

              # The updated role name, when provided.
              sig { returns(T.nilable(String)) }
              attr_reader :role_name

              sig { params(role_name: String).void }
              attr_writer :role_name

              # The payload used to update the role.
              sig do
                params(

                  description: String,

                  metadata: T.anything,

                  permissions_added: T::Array[String],

                  permissions_removed: T::Array[String],

                  resource_id: String,

                  resource_type: String,

                  role_name: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The updated role description, when provided.
                description: nil,

                # Additional metadata stored on the role.
                metadata: nil,

                # The permissions added to the role.
                permissions_added: nil,

                # The permissions removed from the role.
                permissions_removed: nil,

                # The resource the role is scoped to.
                resource_id: nil,

                # The type of resource the role belongs to.
                resource_type: nil,

                # The updated role name, when provided.

                role_name: nil
              )
              end

              sig do
                override.returns(
                  {
                    description: String,
                    metadata: T.anything,
                    permissions_added: T::Array[String],
                    permissions_removed: T::Array[String],
                    resource_id: String,
                    resource_type: String,
                    role_name: String
                  }
                )
              end
              def to_hash
              end

            end
          end

          class ScimDisabled < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the SCIM was disabled for.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the SCIM was disabled for.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ScimEnabled < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the SCIM was enabled for.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the SCIM was enabled for.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ServiceAccountCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The service account ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the service account.
            sig {
              returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data))
            }
            attr_reader :data

            sig {
              params(
                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data::OrHash
              )
                .void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The service account ID.
              id: nil,

              # The payload used to create the service account.

              data: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  data: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data
                }
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The role of the service account. Is either `owner` or `member`.
              sig { returns(T.nilable(String)) }
              attr_reader :role

              sig { params(role: String).void }
              attr_writer :role

              # The payload used to create the service account.
              sig do
                params(

                  role: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The role of the service account. Is either `owner` or `member`.

                role: nil
              )
              end

              sig do
                override.returns(
                  {role: String}
                )
              end
              def to_hash
              end

            end
          end

          class ServiceAccountDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The service account ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The service account ID.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class ServiceAccountUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The service account ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to updated the service account.
            sig {
              returns(
                T.nilable(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested
                )
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The service account ID.
              id: nil,

              # The payload used to updated the service account.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # The role of the service account. Is either `owner` or `member`.
              sig { returns(T.nilable(String)) }
              attr_reader :role

              sig { params(role: String).void }
              attr_writer :role

              # The payload used to updated the service account.
              sig do
                params(

                  role: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The role of the service account. Is either `owner` or `member`.

                role: nil
              )
              end

              sig do
                override.returns(
                  {role: String}
                )
              end
              def to_hash
              end

            end
          end

          class UserAdded < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded,
                OpenAI::Internal::AnyHash
              )
            end

            # The user ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to add the user to the project.
            sig { returns(T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data)) }
            attr_reader :data

            sig {
              params(data: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data::OrHash).void
            }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The user ID.
              id: nil,

              # The payload used to add the user to the project.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data}
              )
            end
            def to_hash
            end

            class Data < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data,
                  OpenAI::Internal::AnyHash
                )
              end

              # The role of the user. Is either `owner` or `member`.
              sig { returns(T.nilable(String)) }
              attr_reader :role

              sig { params(role: String).void }
              attr_writer :role

              # The payload used to add the user to the project.
              sig do
                params(

                  role: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The role of the user. Is either `owner` or `member`.

                role: nil
              )
              end

              sig do
                override.returns(
                  {role: String}
                )
              end
              def to_hash
              end

            end
          end

          class UserDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The user ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The details for events with this `type`.
            sig do
              params(

                id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The user ID.

              id: nil
            )
            end

            sig do
              override.returns(
                {id: String}
              )
            end
            def to_hash
            end

          end

          class UserUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the user.
            sig {
              returns(
                T.nilable(OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested)
              )
            }
            attr_reader :changes_requested

            sig {
              params(
                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested::OrHash
              )
                .void
            }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The project ID.
              id: nil,

              # The payload used to update the user.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  changes_requested: OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested
                }
              )
            end
            def to_hash
            end

            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested,
                  OpenAI::Internal::AnyHash
                )
              end

              # The role of the user. Is either `owner` or `member`.
              sig { returns(T.nilable(String)) }
              attr_reader :role

              sig { params(role: String).void }
              attr_writer :role

              # The payload used to update the user.
              sig do
                params(

                  role: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The role of the user. Is either `owner` or `member`.

                role: nil
              )
              end

              sig do
                override.returns(
                  {role: String}
                )
              end
              def to_hash
              end

            end
          end

          class WorkloadIdentityProviderMappingCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider mapping ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the workload identity provider mapping.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :data

            sig { params(data: T.anything).void }
            attr_writer :data

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :identity_provider_id

            sig { params(identity_provider_id: String).void }
            attr_writer :identity_provider_id

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: T.anything,

                identity_provider_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider mapping ID.
              id: nil,

              # The payload used to create the workload identity provider mapping.
              data: nil,

              # The workload identity provider ID.

              identity_provider_id: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: T.anything, identity_provider_id: String}
              )
            end
            def to_hash
            end

          end

          class WorkloadIdentityProviderMappingDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider mapping ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :identity_provider_id

            sig { params(identity_provider_id: String).void }
            attr_writer :identity_provider_id

            # The project ID.
            sig { returns(T.nilable(String)) }
            attr_reader :project_id

            sig { params(project_id: String).void }
            attr_writer :project_id

            # The mapped service account ID.
            sig { returns(T.nilable(String)) }
            attr_reader :service_account_id

            sig { params(service_account_id: String).void }
            attr_writer :service_account_id

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                identity_provider_id: String,

                project_id: String,

                service_account_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider mapping ID.
              id: nil,

              # The workload identity provider ID.
              identity_provider_id: nil,

              # The project ID.
              project_id: nil,

              # The mapped service account ID.

              service_account_id: nil
            )
            end

            sig do
              override.returns(
                {id: String, identity_provider_id: String, project_id: String, service_account_id: String}
              )
            end
            def to_hash
            end

          end

          class WorkloadIdentityProviderMappingUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider mapping ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the workload identity provider mapping.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :changes_requested

            sig { params(changes_requested: T.anything).void }
            attr_writer :changes_requested

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :identity_provider_id

            sig { params(identity_provider_id: String).void }
            attr_writer :identity_provider_id

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: T.anything,

                identity_provider_id: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider mapping ID.
              id: nil,

              # The payload used to update the workload identity provider mapping.
              changes_requested: nil,

              # The workload identity provider ID.

              identity_provider_id: nil
            )
            end

            sig do
              override.returns(
                {id: String, changes_requested: T.anything, identity_provider_id: String}
              )
            end
            def to_hash
            end

          end

          class WorkloadIdentityProviderCreated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to create the workload identity provider.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :data

            sig { params(data: T.anything).void }
            attr_writer :data

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                data: T.anything
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider ID.
              id: nil,

              # The payload used to create the workload identity provider.

              data: nil
            )
            end

            sig do
              override.returns(
                {id: String, data: T.anything}
              )
            end
            def to_hash
            end

          end

          class WorkloadIdentityProviderDeleted < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The workload identity provider name.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                name: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider ID.
              id: nil,

              # The workload identity provider name.

              name: nil
            )
            end

            sig do
              override.returns(
                {id: String, name: String}
              )
            end
            def to_hash
            end

          end

          class WorkloadIdentityProviderUpdated < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated,
                OpenAI::Internal::AnyHash
              )
            end

            # The workload identity provider ID.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # The payload used to update the workload identity provider.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :changes_requested

            sig { params(changes_requested: T.anything).void }
            attr_writer :changes_requested

            # The details for events with this `type`.
            sig do
              params(

                id: String,

                changes_requested: T.anything
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The workload identity provider ID.
              id: nil,

              # The payload used to update the workload identity provider.

              changes_requested: nil
            )
            end

            sig do
              override.returns(
                {id: String, changes_requested: T.anything}
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
