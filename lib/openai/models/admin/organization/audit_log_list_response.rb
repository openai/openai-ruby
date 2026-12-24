# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::AuditLogs#list
        class AuditLogListResponse < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The ID of this log.
          #
          #   @return [String]
          required :id, String

          # @!attribute effective_at
          #   The Unix timestamp (in seconds) of the event.
          #
          #   @return [Integer]
          required :effective_at, Integer

          # @!attribute type
          #   The event type.
          #
          #   @return [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Type]
          required :type, enum: -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Type }

          # @!attribute actor
          #   The actor who performed the audit logged action.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor, nil]
          optional :actor, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor }, nil?: true

          # @!attribute api_key_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated, nil]
          optional(
            :api_key_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated },
            api_name: :"api_key.created"
          )

          # @!attribute api_key_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted, nil]
          optional(
            :api_key_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted },
            api_name: :"api_key.deleted"
          )

          # @!attribute api_key_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated, nil]
          optional(
            :api_key_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated },
            api_name: :"api_key.updated"
          )

          # @!attribute certificate_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated, nil]
          optional(
            :certificate_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated },
            api_name: :"certificate.created"
          )

          # @!attribute certificate_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted, nil]
          optional(
            :certificate_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted },
            api_name: :"certificate.deleted"
          )

          # @!attribute certificate_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated, nil]
          optional(
            :certificate_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated },
            api_name: :"certificate.updated"
          )

          # @!attribute certificates_activated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated, nil]
          optional(
            :certificates_activated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated },
            api_name: :"certificates.activated"
          )

          # @!attribute certificates_deactivated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated, nil]
          optional(
            :certificates_deactivated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated },
            api_name: :"certificates.deactivated"
          )

          # @!attribute checkpoint_permission_created
          #   The project and fine-tuned model checkpoint that the checkpoint permission was
          #   created for.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated, nil]
          optional(
            :checkpoint_permission_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated },
            api_name: :"checkpoint.permission.created"
          )

          # @!attribute checkpoint_permission_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted, nil]
          optional(
            :checkpoint_permission_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted },
            api_name: :"checkpoint.permission.deleted"
          )

          # @!attribute external_key_registered
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered, nil]
          optional(
            :external_key_registered,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered },
            api_name: :"external_key.registered"
          )

          # @!attribute external_key_removed
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved, nil]
          optional(
            :external_key_removed,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved },
            api_name: :"external_key.removed"
          )

          # @!attribute external_storage_registered
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered, nil]
          optional(
            :external_storage_registered,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered },
            api_name: :"external_storage.registered"
          )

          # @!attribute external_storage_removed
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved, nil]
          optional(
            :external_storage_removed,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved },
            api_name: :"external_storage.removed"
          )

          # @!attribute group_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated, nil]
          optional(
            :group_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated },
            api_name: :"group.created"
          )

          # @!attribute group_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted, nil]
          optional(
            :group_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted },
            api_name: :"group.deleted"
          )

          # @!attribute group_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated, nil]
          optional(
            :group_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated },
            api_name: :"group.updated"
          )

          # @!attribute invite_accepted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted, nil]
          optional(
            :invite_accepted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted },
            api_name: :"invite.accepted"
          )

          # @!attribute invite_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted, nil]
          optional(
            :invite_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted },
            api_name: :"invite.deleted"
          )

          # @!attribute invite_sent
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent, nil]
          optional(
            :invite_sent,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent },
            api_name: :"invite.sent"
          )

          # @!attribute ip_allowlist_config_activated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated, nil]
          optional(
            :ip_allowlist_config_activated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated },
            api_name: :"ip_allowlist.config.activated"
          )

          # @!attribute ip_allowlist_config_deactivated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated, nil]
          optional(
            :ip_allowlist_config_deactivated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated },
            api_name: :"ip_allowlist.config.deactivated"
          )

          # @!attribute ip_allowlist_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated, nil]
          optional(
            :ip_allowlist_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated },
            api_name: :"ip_allowlist.created"
          )

          # @!attribute ip_allowlist_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted, nil]
          optional(
            :ip_allowlist_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted },
            api_name: :"ip_allowlist.deleted"
          )

          # @!attribute ip_allowlist_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated, nil]
          optional(
            :ip_allowlist_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated },
            api_name: :"ip_allowlist.updated"
          )

          # @!attribute login_failed
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed, nil]
          optional(
            :login_failed,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed },
            api_name: :"login.failed"
          )

          # @!attribute login_succeeded
          #   This event has no additional fields beyond the standard audit log attributes.
          #
          #   @return [Object, nil]
          optional :login_succeeded, OpenAI::Internal::Type::Unknown, api_name: :"login.succeeded"

          # @!attribute logout_failed
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed, nil]
          optional(
            :logout_failed,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed },
            api_name: :"logout.failed"
          )

          # @!attribute logout_succeeded
          #   This event has no additional fields beyond the standard audit log attributes.
          #
          #   @return [Object, nil]
          optional :logout_succeeded, OpenAI::Internal::Type::Unknown, api_name: :"logout.succeeded"

          # @!attribute organization_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated, nil]
          optional(
            :organization_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated },
            api_name: :"organization.updated"
          )

          # @!attribute project
          #   The project that the action was scoped to. Absent for actions not scoped to
          #   projects. Note that any admin actions taken via Admin API keys are associated
          #   with the default project.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Project, nil]
          optional :project, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Project }

          # @!attribute project_archived
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived, nil]
          optional(
            :project_archived,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived },
            api_name: :"project.archived"
          )

          # @!attribute project_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated, nil]
          optional(
            :project_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated },
            api_name: :"project.created"
          )

          # @!attribute project_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted, nil]
          optional(
            :project_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted },
            api_name: :"project.deleted"
          )

          # @!attribute project_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated, nil]
          optional(
            :project_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated },
            api_name: :"project.updated"
          )

          # @!attribute rate_limit_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted, nil]
          optional(
            :rate_limit_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted },
            api_name: :"rate_limit.deleted"
          )

          # @!attribute rate_limit_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated, nil]
          optional(
            :rate_limit_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated },
            api_name: :"rate_limit.updated"
          )

          # @!attribute role_assignment_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated, nil]
          optional(
            :role_assignment_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated },
            api_name: :"role.assignment.created"
          )

          # @!attribute role_assignment_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted, nil]
          optional(
            :role_assignment_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted },
            api_name: :"role.assignment.deleted"
          )

          # @!attribute role_bound_to_resource
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource, nil]
          optional(
            :role_bound_to_resource,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource },
            api_name: :"role.bound_to_resource"
          )

          # @!attribute role_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated, nil]
          optional(
            :role_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated },
            api_name: :"role.created"
          )

          # @!attribute role_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted, nil]
          optional(
            :role_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted },
            api_name: :"role.deleted"
          )

          # @!attribute role_unbound_from_resource
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource, nil]
          optional(
            :role_unbound_from_resource,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource },
            api_name: :"role.unbound_from_resource"
          )

          # @!attribute role_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated, nil]
          optional(
            :role_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated },
            api_name: :"role.updated"
          )

          # @!attribute scim_disabled
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled, nil]
          optional(
            :scim_disabled,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled },
            api_name: :"scim.disabled"
          )

          # @!attribute scim_enabled
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled, nil]
          optional(
            :scim_enabled,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled },
            api_name: :"scim.enabled"
          )

          # @!attribute service_account_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated, nil]
          optional(
            :service_account_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated },
            api_name: :"service_account.created"
          )

          # @!attribute service_account_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted, nil]
          optional(
            :service_account_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted },
            api_name: :"service_account.deleted"
          )

          # @!attribute service_account_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated, nil]
          optional(
            :service_account_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated },
            api_name: :"service_account.updated"
          )

          # @!attribute user_added
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded, nil]
          optional(
            :user_added,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded },
            api_name: :"user.added"
          )

          # @!attribute user_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted, nil]
          optional(
            :user_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted },
            api_name: :"user.deleted"
          )

          # @!attribute user_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated, nil]
          optional(
            :user_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated },
            api_name: :"user.updated"
          )

          # @!attribute workload_identity_provider_mapping_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated, nil]
          optional(
            :workload_identity_provider_mapping_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated },
            api_name: :"workload_identity_provider_mapping.created"
          )

          # @!attribute workload_identity_provider_mapping_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted, nil]
          optional(
            :workload_identity_provider_mapping_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted },
            api_name: :"workload_identity_provider_mapping.deleted"
          )

          # @!attribute workload_identity_provider_mapping_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated, nil]
          optional(
            :workload_identity_provider_mapping_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated },
            api_name: :"workload_identity_provider_mapping.updated"
          )

          # @!attribute workload_identity_provider_created
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated, nil]
          optional(
            :workload_identity_provider_created,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated },
            api_name: :"workload_identity_provider.created"
          )

          # @!attribute workload_identity_provider_deleted
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted, nil]
          optional(
            :workload_identity_provider_deleted,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted },
            api_name: :"workload_identity_provider.deleted"
          )

          # @!attribute workload_identity_provider_updated
          #   The details for events with this `type`.
          #
          #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated, nil]
          optional(
            :workload_identity_provider_updated,
            -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated },
            api_name: :"workload_identity_provider.updated"
          )

          # @!method initialize(id:, effective_at:, type:, actor: nil, api_key_created: nil, api_key_deleted: nil, api_key_updated: nil, certificate_created: nil, certificate_deleted: nil, certificate_updated: nil, certificates_activated: nil, certificates_deactivated: nil, checkpoint_permission_created: nil, checkpoint_permission_deleted: nil, external_key_registered: nil, external_key_removed: nil, external_storage_registered: nil, external_storage_removed: nil, group_created: nil, group_deleted: nil, group_updated: nil, invite_accepted: nil, invite_deleted: nil, invite_sent: nil, ip_allowlist_config_activated: nil, ip_allowlist_config_deactivated: nil, ip_allowlist_created: nil, ip_allowlist_deleted: nil, ip_allowlist_updated: nil, login_failed: nil, login_succeeded: nil, logout_failed: nil, logout_succeeded: nil, organization_updated: nil, project: nil, project_archived: nil, project_created: nil, project_deleted: nil, project_updated: nil, rate_limit_deleted: nil, rate_limit_updated: nil, role_assignment_created: nil, role_assignment_deleted: nil, role_bound_to_resource: nil, role_created: nil, role_deleted: nil, role_unbound_from_resource: nil, role_updated: nil, scim_disabled: nil, scim_enabled: nil, service_account_created: nil, service_account_deleted: nil, service_account_updated: nil, user_added: nil, user_deleted: nil, user_updated: nil, workload_identity_provider_mapping_created: nil, workload_identity_provider_mapping_deleted: nil, workload_identity_provider_mapping_updated: nil, workload_identity_provider_created: nil, workload_identity_provider_deleted: nil, workload_identity_provider_updated: nil)
          #   A log of a user action or configuration change within this organization.
          #
          #   @param id [String]
          #     The ID of this log.
          #
          #   @param effective_at [Integer]
          #     The Unix timestamp (in seconds) of the event.
          #
          #   @param type [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Type]
          #     The event type.
          #
          #   @param actor [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor, nil]
          #     The actor who performed the audit logged action.
          #
          #   @param api_key_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated]
          #     The details for events with this `type`.
          #
          #   @param api_key_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyDeleted]
          #     The details for events with this `type`.
          #
          #   @param api_key_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated]
          #     The details for events with this `type`.
          #
          #   @param certificate_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateCreated]
          #     The details for events with this `type`.
          #
          #   @param certificate_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateDeleted]
          #     The details for events with this `type`.
          #
          #   @param certificate_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificateUpdated]
          #     The details for events with this `type`.
          #
          #   @param certificates_activated [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated]
          #     The details for events with this `type`.
          #
          #   @param certificates_deactivated [OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated]
          #     The details for events with this `type`.
          #
          #   @param checkpoint_permission_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated]
          #     The project and fine-tuned model checkpoint that the checkpoint permission was
          #     created for.
          #
          #   @param checkpoint_permission_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionDeleted]
          #     The details for events with this `type`.
          #
          #   @param external_key_registered [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRegistered]
          #     The details for events with this `type`.
          #
          #   @param external_key_removed [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalKeyRemoved]
          #     The details for events with this `type`.
          #
          #   @param external_storage_registered [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered]
          #     The details for events with this `type`.
          #
          #   @param external_storage_removed [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRemoved]
          #     The details for events with this `type`.
          #
          #   @param group_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated]
          #     The details for events with this `type`.
          #
          #   @param group_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupDeleted]
          #     The details for events with this `type`.
          #
          #   @param group_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated]
          #     The details for events with this `type`.
          #
          #   @param invite_accepted [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteAccepted]
          #     The details for events with this `type`.
          #
          #   @param invite_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteDeleted]
          #     The details for events with this `type`.
          #
          #   @param invite_sent [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent]
          #     The details for events with this `type`.
          #
          #   @param ip_allowlist_config_activated [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated]
          #     The details for events with this `type`.
          #
          #   @param ip_allowlist_config_deactivated [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated]
          #     The details for events with this `type`.
          #
          #   @param ip_allowlist_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistCreated]
          #     The details for events with this `type`.
          #
          #   @param ip_allowlist_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistDeleted]
          #     The details for events with this `type`.
          #
          #   @param ip_allowlist_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistUpdated]
          #     The details for events with this `type`.
          #
          #   @param login_failed [OpenAI::Models::Admin::Organization::AuditLogListResponse::LoginFailed]
          #     The details for events with this `type`.
          #
          #   @param login_succeeded [Object]
          #     This event has no additional fields beyond the standard audit log attributes.
          #
          #   @param logout_failed [OpenAI::Models::Admin::Organization::AuditLogListResponse::LogoutFailed]
          #     The details for events with this `type`.
          #
          #   @param logout_succeeded [Object]
          #     This event has no additional fields beyond the standard audit log attributes.
          #
          #   @param organization_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated]
          #     The details for events with this `type`.
          #
          #   @param project [OpenAI::Models::Admin::Organization::AuditLogListResponse::Project]
          #     The project that the action was scoped to. Absent for actions not scoped to
          #     projects. Note that any admin actions taken via Admin API keys are associated
          #     with the default project.
          #
          #   @param project_archived [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectArchived]
          #     The details for events with this `type`.
          #
          #   @param project_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated]
          #     The details for events with this `type`.
          #
          #   @param project_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectDeleted]
          #     The details for events with this `type`.
          #
          #   @param project_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated]
          #     The details for events with this `type`.
          #
          #   @param rate_limit_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitDeleted]
          #     The details for events with this `type`.
          #
          #   @param rate_limit_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated]
          #     The details for events with this `type`.
          #
          #   @param role_assignment_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentCreated]
          #     The details for events with this `type`.
          #
          #   @param role_assignment_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleAssignmentDeleted]
          #     The details for events with this `type`.
          #
          #   @param role_bound_to_resource [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource]
          #     The details for events with this `type`.
          #
          #   @param role_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleCreated]
          #     The details for events with this `type`.
          #
          #   @param role_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleDeleted]
          #     The details for events with this `type`.
          #
          #   @param role_unbound_from_resource [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource]
          #     The details for events with this `type`.
          #
          #   @param role_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated]
          #     The details for events with this `type`.
          #
          #   @param scim_disabled [OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimDisabled]
          #     The details for events with this `type`.
          #
          #   @param scim_enabled [OpenAI::Models::Admin::Organization::AuditLogListResponse::ScimEnabled]
          #     The details for events with this `type`.
          #
          #   @param service_account_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated]
          #     The details for events with this `type`.
          #
          #   @param service_account_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountDeleted]
          #     The details for events with this `type`.
          #
          #   @param service_account_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated]
          #     The details for events with this `type`.
          #
          #   @param user_added [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded]
          #     The details for events with this `type`.
          #
          #   @param user_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserDeleted]
          #     The details for events with this `type`.
          #
          #   @param user_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_mapping_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingCreated]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_mapping_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingDeleted]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_mapping_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderMappingUpdated]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_created [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderCreated]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_deleted [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderDeleted]
          #     The details for events with this `type`.
          #
          #   @param workload_identity_provider_updated [OpenAI::Models::Admin::Organization::AuditLogListResponse::WorkloadIdentityProviderUpdated]
          #     The details for events with this `type`.

          # The event type.
          #
          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#type
          module Type
            extend OpenAI::Internal::Type::Enum

            API_KEY_CREATED = :"api_key.created"
            API_KEY_UPDATED = :"api_key.updated"
            API_KEY_DELETED = :"api_key.deleted"
            CERTIFICATE_CREATED = :"certificate.created"
            CERTIFICATE_UPDATED = :"certificate.updated"
            CERTIFICATE_DELETED = :"certificate.deleted"
            CERTIFICATES_ACTIVATED = :"certificates.activated"
            CERTIFICATES_DEACTIVATED = :"certificates.deactivated"
            CHECKPOINT_PERMISSION_CREATED = :"checkpoint.permission.created"
            CHECKPOINT_PERMISSION_DELETED = :"checkpoint.permission.deleted"
            EXTERNAL_KEY_REGISTERED = :"external_key.registered"
            EXTERNAL_KEY_REMOVED = :"external_key.removed"
            EXTERNAL_STORAGE_REGISTERED = :"external_storage.registered"
            EXTERNAL_STORAGE_REMOVED = :"external_storage.removed"
            GROUP_CREATED = :"group.created"
            GROUP_UPDATED = :"group.updated"
            GROUP_DELETED = :"group.deleted"
            INVITE_SENT = :"invite.sent"
            INVITE_ACCEPTED = :"invite.accepted"
            INVITE_DELETED = :"invite.deleted"
            IP_ALLOWLIST_CREATED = :"ip_allowlist.created"
            IP_ALLOWLIST_UPDATED = :"ip_allowlist.updated"
            IP_ALLOWLIST_DELETED = :"ip_allowlist.deleted"
            IP_ALLOWLIST_CONFIG_ACTIVATED = :"ip_allowlist.config.activated"
            IP_ALLOWLIST_CONFIG_DEACTIVATED = :"ip_allowlist.config.deactivated"
            LOGIN_SUCCEEDED = :"login.succeeded"
            LOGIN_FAILED = :"login.failed"
            LOGOUT_SUCCEEDED = :"logout.succeeded"
            LOGOUT_FAILED = :"logout.failed"
            ORGANIZATION_UPDATED = :"organization.updated"
            PROJECT_CREATED = :"project.created"
            PROJECT_UPDATED = :"project.updated"
            PROJECT_ARCHIVED = :"project.archived"
            PROJECT_DELETED = :"project.deleted"
            RATE_LIMIT_UPDATED = :"rate_limit.updated"
            RATE_LIMIT_DELETED = :"rate_limit.deleted"
            RESOURCE_DELETED = :"resource.deleted"
            TUNNEL_CREATED = :"tunnel.created"
            TUNNEL_UPDATED = :"tunnel.updated"
            TUNNEL_DELETED = :"tunnel.deleted"
            WORKLOAD_IDENTITY_PROVIDER_CREATED = :"workload_identity_provider.created"
            WORKLOAD_IDENTITY_PROVIDER_UPDATED = :"workload_identity_provider.updated"
            WORKLOAD_IDENTITY_PROVIDER_DELETED = :"workload_identity_provider.deleted"
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_CREATED = :"workload_identity_provider_mapping.created"
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_UPDATED = :"workload_identity_provider_mapping.updated"
            WORKLOAD_IDENTITY_PROVIDER_MAPPING_DELETED = :"workload_identity_provider_mapping.deleted"
            ROLE_CREATED = :"role.created"
            ROLE_UPDATED = :"role.updated"
            ROLE_DELETED = :"role.deleted"
            ROLE_ASSIGNMENT_CREATED = :"role.assignment.created"
            ROLE_ASSIGNMENT_DELETED = :"role.assignment.deleted"
            ROLE_BOUND_TO_RESOURCE = :"role.bound_to_resource"
            ROLE_UNBOUND_FROM_RESOURCE = :"role.unbound_from_resource"
            SCIM_ENABLED = :"scim.enabled"
            SCIM_DISABLED = :"scim.disabled"
            SERVICE_ACCOUNT_CREATED = :"service_account.created"
            SERVICE_ACCOUNT_UPDATED = :"service_account.updated"
            SERVICE_ACCOUNT_DELETED = :"service_account.deleted"
            USER_ADDED = :"user.added"
            USER_UPDATED = :"user.updated"
            USER_DELETED = :"user.deleted"
            TENANT_METADATA_UPDATED = :"tenant.metadata.updated"
            TENANT_MICROSOFT_ENTRA_MAPPING_UPSERTED = :"tenant.microsoft_entra_mapping.upserted"
            TENANT_MICROSOFT_ENTRA_MAPPING_DELETED = :"tenant.microsoft_entra_mapping.deleted"
            TENANT_WORKLOAD_IDENTITY_PROVIDER_CREATED = :"tenant.workload_identity.provider.created"
            TENANT_WORKLOAD_IDENTITY_PROVIDER_UPDATED = :"tenant.workload_identity.provider.updated"
            TENANT_WORKLOAD_IDENTITY_PROVIDER_ARCHIVED = :"tenant.workload_identity.provider.archived"
            TENANT_WORKLOAD_IDENTITY_MAPPING_CREATED = :"tenant.workload_identity.mapping.created"
            TENANT_WORKLOAD_IDENTITY_MAPPING_UPDATED = :"tenant.workload_identity.mapping.updated"
            TENANT_WORKLOAD_IDENTITY_MAPPING_ARCHIVED = :"tenant.workload_identity.mapping.archived"
            TENANT_WORKLOAD_IDENTITY_BINDING_CREATED = :"tenant.workload_identity.binding.created"
            TENANT_WORKLOAD_IDENTITY_PRINCIPAL_PROVISIONED = :"tenant.workload_identity.principal.provisioned"
            TENANT_WORKLOAD_IDENTITY_ACCESS_TOKEN_ISSUED = :"tenant.workload_identity.access_token.issued"
            TENANT_ADMIN_API_KEY_CREATED = :"tenant.admin_api_key.created"
            TENANT_ADMIN_API_KEY_UPDATED = :"tenant.admin_api_key.updated"
            TENANT_ADMIN_API_KEY_DELETED = :"tenant.admin_api_key.deleted"
            TENANT_PROJECT_API_KEY_CREATED = :"tenant.project_api_key.created"
            TENANT_TRUSTED_ACCESS_BUSINESS_VERIFICATION_STARTED = :"tenant.trusted_access.business_verification.started"
            TENANT_TRUSTED_ACCESS_APPLICATION_SUBMITTED = :"tenant.trusted_access.application.submitted"
            TENANT_CHATGPT_ACCESS_TOKEN_REVOKED = :"tenant.chatgpt_access_token.revoked"
            TENANT_MIGRATION_COMPLETED = :"tenant.migration.completed"
            TENANT_SSO_MIGRATED = :"tenant.sso.migrated"
            TENANT_DOMAINS_MIGRATED = :"tenant.domains.migrated"
            TENANT_SSO_CONNECTION_CREATED = :"tenant.sso_connection.created"
            TENANT_SSO_CONNECTION_UPDATED = :"tenant.sso_connection.updated"
            TENANT_SSO_CONNECTION_DELETED = :"tenant.sso_connection.deleted"
            TENANT_SSO_CONNECTION_SETUP_STARTED = :"tenant.sso_connection.setup.started"
            TENANT_POLICY_CREATED = :"tenant.policy.created"
            TENANT_POLICY_UPDATED = :"tenant.policy.updated"
            TENANT_POLICY_DELETED = :"tenant.policy.deleted"
            TENANT_POLICY_ATTACHED = :"tenant.policy.attached"
            TENANT_POLICY_DETACHED = :"tenant.policy.detached"
            TENANT_PRINCIPAL_AUTHENTICATION_POLICY_RESOLVED = :"tenant.principal_authentication_policy.resolved"
            TENANT_SCIM_SETUP_STARTED = :"tenant.scim.setup.started"
            TENANT_SCIM_DELETION_REQUESTED = :"tenant.scim.deletion.requested"
            TENANT_SCIM_DIRECTORY_CREATED = :"tenant.scim.directory.created"
            TENANT_PRODUCT_ACCESS_POLICY_UPDATED = :"tenant.product_access_policy.updated"
            TENANT_RESOURCE_SHARE_GRANT_CREATED = :"tenant.resource_share_grant.created"
            TENANT_RESOURCE_SHARE_GRANT_UPDATED = :"tenant.resource_share_grant.updated"
            TENANT_RESOURCE_SHARE_GRANT_ACCEPTED = :"tenant.resource_share_grant.accepted"
            TENANT_RESOURCE_SHARE_GRANT_DECLINED = :"tenant.resource_share_grant.declined"
            TENANT_RESOURCE_SHARE_GRANT_REVOKED = :"tenant.resource_share_grant.revoked"
            TENANT_RESOURCE_SHARE_GRANT_DELETED = :"tenant.resource_share_grant.deleted"
            TENANT_SERVICE_ACCOUNT_UPDATED = :"tenant.service_account.updated"
            TENANT_SERVICE_ACCOUNT_DELETED = :"tenant.service_account.deleted"
            TENANT_SERVICE_ACCOUNT_TOKEN_REVOKED = :"tenant.service_account.token.revoked"
            TENANT_BILLING_OVERAGE_LIMIT_UPDATED = :"tenant.billing.overage_limit.updated"
            TENANT_BILLING_ALERTS_UPDATED = :"tenant.billing.alerts.updated"
            TENANT_BILLING_INFO_UPDATED = :"tenant.billing.info.updated"
            TENANT_USAGE_LIMIT_WORKSPACE_UPDATED = :"tenant.usage_limit.workspace.updated"
            TENANT_USAGE_LIMIT_GROUP_UPDATED = :"tenant.usage_limit.group.updated"
            TENANT_USAGE_LIMIT_USER_UPDATED = :"tenant.usage_limit.user.updated"
            TENANT_USAGE_LIMIT_INCREASE_REQUEST_UPDATED = :"tenant.usage_limit.increase_request.updated"
            TENANT_USAGE_LIMIT_INCREASE_REQUEST_RESOLVED = :"tenant.usage_limit.increase_request.resolved"
            TENANT_GROUP_CREATED = :"tenant.group.created"
            TENANT_GROUP_UPDATED = :"tenant.group.updated"
            TENANT_GROUP_DELETED = :"tenant.group.deleted"
            TENANT_GROUP_MEMBER_ADDED = :"tenant.group.member.added"
            TENANT_GROUP_MEMBER_REMOVED = :"tenant.group.member.removed"
            TENANT_MIGRATION_ROLLOUT_STATUS_UPDATED = :"tenant.migration_rollout.status.updated"
            TENANT_MIGRATION_ROLLOUT_TIER_UPDATED = :"tenant.migration_rollout.tier.updated"
            TENANT_ROLE_METADATA_UPDATED = :"tenant.role.metadata.updated"
            TENANT_CUSTOM_ROLE_CREATED = :"tenant.custom_role.created"
            TENANT_CUSTOM_ROLE_UPDATED = :"tenant.custom_role.updated"
            TENANT_CUSTOM_ROLE_DELETED = :"tenant.custom_role.deleted"
            TENANT_ROLE_ASSIGNMENT_CREATED = :"tenant.role_assignment.created"
            TENANT_ROLE_ASSIGNMENT_DELETED = :"tenant.role_assignment.deleted"
            TENANT_RESOURCE_ROLE_ASSIGNMENT_CREATED = :"tenant.resource_role_assignment.created"
            TENANT_RESOURCE_ROLE_ASSIGNMENT_DELETED = :"tenant.resource_role_assignment.deleted"
            TENANT_RESOURCE_ACCESS_UPDATED = :"tenant.resource_access.updated"
            TENANT_RESOURCE_ACCESS_DELETED = :"tenant.resource_access.deleted"
            TENANT_ADS_ACCOUNT_ONBOARDING_REDEMPTION = :"tenant.ads_account.onboarding.redemption"
            TENANT_SESSION_POLICY_CREATED = :"tenant.session_policy.created"
            TENANT_SESSION_POLICY_UPDATED = :"tenant.session_policy.updated"
            TENANT_SESSION_POLICY_DELETED = :"tenant.session_policy.deleted"
            TENANT_SESSION_REVOCATION_STARTED = :"tenant.session_revocation.started"
            TENANT_THIRD_PARTY_APP_POLICY_UPDATED = :"tenant.third_party_app_policy.updated"
            TENANT_USER_ADDED = :"tenant.user.added"
            TENANT_USER_UPDATED = :"tenant.user.updated"
            TENANT_USER_REMOVED = :"tenant.user.removed"
            TENANT_USER_LOOKED_UP = :"tenant.user.looked_up"
            TENANT_USER_INVITED = :"tenant.user.invited"
            TENANT_MEMBERSHIP_REVOKED = :"tenant.membership.revoked"
            TENANT_API_ORGANIZATION_INVITE_UPSERTED = :"tenant.api_organization_invite.upserted"
            TENANT_API_ORGANIZATION_INVITE_DELETED = :"tenant.api_organization_invite.deleted"
            TENANT_CHATGPT_WORKSPACE_INVITE_UPSERTED = :"tenant.chatgpt_workspace_invite.upserted"
            TENANT_MEMBERSHIP_ACCEPTED = :"tenant.membership.accepted"
            TENANT_MEMBERSHIP_DECLINED = :"tenant.membership.declined"
            TENANT_WORKSPACE_INVITE_EMAIL_SETTINGS_UPDATED = :"tenant.workspace_invite_email_settings.updated"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#actor
          class Actor < OpenAI::Internal::Type::BaseModel
            # @!attribute api_key
            #   The API Key used to perform the audit logged action.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey, nil]
            optional :api_key, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey }

            # @!attribute session
            #   The session in which the audit logged action was performed.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session, nil]
            optional :session, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session }

            # @!attribute type
            #   The type of actor. Is either `session` or `api_key`.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type, nil]
            optional :type, enum: -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type }

            # @!method initialize(api_key: nil, session: nil, type: nil)
            #   The actor who performed the audit logged action.
            #
            #   @param api_key [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey]
            #     The API Key used to perform the audit logged action.
            #
            #   @param session [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session]
            #     The session in which the audit logged action was performed.
            #
            #   @param type [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Type]
            #     The type of actor. Is either `session` or `api_key`.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor#api_key
            class APIKey < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The tracking id of the API key.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute service_account
              #   The service account that performed the audit logged action.
              #
              #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount, nil]
              optional(
                :service_account,
                -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount }
              )

              # @!attribute type
              #   The type of API key. Can be either `user` or `service_account`.
              #
              #   @return [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type, nil]
              optional(
                :type,
                enum: -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type }
              )

              # @!attribute user
              #   The user who performed the audit logged action.
              #
              #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User, nil]
              optional :user, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User }

              # @!method initialize(id: nil, service_account: nil, type: nil, user: nil)
              #   The API Key used to perform the audit logged action.
              #
              #   @param id [String]
              #     The tracking id of the API key.
              #
              #   @param service_account [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::ServiceAccount]
              #     The service account that performed the audit logged action.
              #
              #   @param type [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::Type]
              #     The type of API key. Can be either `user` or `service_account`.
              #
              #   @param user [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey::User]
              #     The user who performed the audit logged action.

              # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey#service_account
              class ServiceAccount < OpenAI::Internal::Type::BaseModel
                # @!attribute id
                #   The service account id.
                #
                #   @return [String, nil]
                optional :id, String

                # @!method initialize(id: nil)
                #   The service account that performed the audit logged action.
                #
                #   @param id [String]
                #     The service account id.
              end

              # The type of API key. Can be either `user` or `service_account`.
              #
              # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey#type
              module Type
                extend OpenAI::Internal::Type::Enum

                USER = :user
                SERVICE_ACCOUNT = :service_account

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::APIKey#user
              class User < OpenAI::Internal::Type::BaseModel
                # @!attribute id
                #   The user id.
                #
                #   @return [String, nil]
                optional :id, String

                # @!attribute email
                #   The user email.
                #
                #   @return [String, nil]
                optional :email, String

                # @!method initialize(id: nil, email: nil)
                #   The user who performed the audit logged action.
                #
                #   @param id [String]
                #     The user id.
                #
                #   @param email [String]
                #     The user email.
              end
            end

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor#session
            class Session < OpenAI::Internal::Type::BaseModel
              # @!attribute ip_address
              #   The IP address from which the action was performed.
              #
              #   @return [String, nil]
              optional :ip_address, String

              # @!attribute user
              #   The user who performed the audit logged action.
              #
              #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User, nil]
              optional :user, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User }

              # @!method initialize(ip_address: nil, user: nil)
              #   The session in which the audit logged action was performed.
              #
              #   @param ip_address [String]
              #     The IP address from which the action was performed.
              #
              #   @param user [OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session::User]
              #     The user who performed the audit logged action.

              # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor::Session#user
              class User < OpenAI::Internal::Type::BaseModel
                # @!attribute id
                #   The user id.
                #
                #   @return [String, nil]
                optional :id, String

                # @!attribute email
                #   The user email.
                #
                #   @return [String, nil]
                optional :email, String

                # @!method initialize(id: nil, email: nil)
                #   The user who performed the audit logged action.
                #
                #   @param id [String]
                #     The user id.
                #
                #   @param email [String]
                #     The user email.
              end
            end

            # The type of actor. Is either `session` or `api_key`.
            #
            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::Actor#type
            module Type
              extend OpenAI::Internal::Type::Enum

              SESSION = :session
              API_KEY = :api_key

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#api_key_created
          class APIKeyCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The tracking ID of the API key.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the API key.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data, nil]
            optional :data, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data }

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The tracking ID of the API key.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated::Data]
            #     The payload used to create the API key.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyCreated#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute scopes
              #   A list of scopes allowed for the API key, e.g. `["api.model.request"]`
              #
              #   @return [Array<String>, nil]
              optional :scopes, OpenAI::Internal::Type::ArrayOf[String]

              # @!method initialize(scopes: nil)
              #   The payload used to create the API key.
              #
              #   @param scopes [Array<String>]
              #     A list of scopes allowed for the API key, e.g. `["api.model.request"]`
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#api_key_deleted
          class APIKeyDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The tracking ID of the API key.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The tracking ID of the API key.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#api_key_updated
          class APIKeyUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The tracking ID of the API key.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the API key.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The tracking ID of the API key.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated::ChangesRequested]
            #     The payload used to update the API key.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::APIKeyUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute expires_in_seconds
              #   Number of seconds from the update request until the API key expires.
              #
              #   @return [Integer, nil]
              optional :expires_in_seconds, Integer

              # @!attribute scopes
              #   A list of scopes allowed for the API key, e.g. `["api.model.request"]`
              #
              #   @return [Array<String>, nil]
              optional :scopes, OpenAI::Internal::Type::ArrayOf[String]

              # @!method initialize(expires_in_seconds: nil, scopes: nil)
              #   The payload used to update the API key.
              #
              #   @param expires_in_seconds [Integer]
              #     Number of seconds from the update request until the API key expires.
              #
              #   @param scopes [Array<String>]
              #     A list of scopes allowed for the API key, e.g. `["api.model.request"]`
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#certificate_created
          class CertificateCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The certificate ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute name
            #   The name of the certificate.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The certificate ID.
            #
            #   @param name [String]
            #     The name of the certificate.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#certificate_deleted
          class CertificateDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The certificate ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute certificate
            #   The certificate content in PEM format.
            #
            #   @return [String, nil]
            optional :certificate, String

            # @!attribute name
            #   The name of the certificate.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, certificate: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The certificate ID.
            #
            #   @param certificate [String]
            #     The certificate content in PEM format.
            #
            #   @param name [String]
            #     The name of the certificate.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#certificate_updated
          class CertificateUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The certificate ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute name
            #   The name of the certificate.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The certificate ID.
            #
            #   @param name [String]
            #     The name of the certificate.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#certificates_activated
          class CertificatesActivated < OpenAI::Internal::Type::BaseModel
            # @!attribute certificates
            #
            #   @return [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate>, nil]
            optional(
              :certificates,
              -> {
                OpenAI::Internal::Type::ArrayOf[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate
                ]
              }
            )

            # @!method initialize(certificates: nil)
            #   The details for events with this `type`.
            #
            #   @param certificates [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesActivated::Certificate>]

            class Certificate < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The certificate ID.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute name
              #   The name of the certificate.
              #
              #   @return [String, nil]
              optional :name, String

              # @!method initialize(id: nil, name: nil)
              #   @param id [String]
              #     The certificate ID.
              #
              #   @param name [String]
              #     The name of the certificate.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#certificates_deactivated
          class CertificatesDeactivated < OpenAI::Internal::Type::BaseModel
            # @!attribute certificates
            #
            #   @return [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate>, nil]
            optional(
              :certificates,
              -> {
                OpenAI::Internal::Type::ArrayOf[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate
                ]
              }
            )

            # @!method initialize(certificates: nil)
            #   The details for events with this `type`.
            #
            #   @param certificates [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::CertificatesDeactivated::Certificate>]

            class Certificate < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The certificate ID.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute name
              #   The name of the certificate.
              #
              #   @return [String, nil]
              optional :name, String

              # @!method initialize(id: nil, name: nil)
              #   @param id [String]
              #     The certificate ID.
              #
              #   @param name [String]
              #     The name of the certificate.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#checkpoint_permission_created
          class CheckpointPermissionCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the checkpoint permission.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the checkpoint permission.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data, nil]
            optional(
              :data,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data }
            )

            # @!method initialize(id: nil, data: nil)
            #   The project and fine-tuned model checkpoint that the checkpoint permission was
            #   created for.
            #
            #   @param id [String]
            #     The ID of the checkpoint permission.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated::Data]
            #     The payload used to create the checkpoint permission.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::CheckpointPermissionCreated#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute fine_tuned_model_checkpoint
              #   The ID of the fine-tuned model checkpoint.
              #
              #   @return [String, nil]
              optional :fine_tuned_model_checkpoint, String

              # @!attribute project_id
              #   The ID of the project that the checkpoint permission was created for.
              #
              #   @return [String, nil]
              optional :project_id, String

              # @!method initialize(fine_tuned_model_checkpoint: nil, project_id: nil)
              #   The payload used to create the checkpoint permission.
              #
              #   @param fine_tuned_model_checkpoint [String]
              #     The ID of the fine-tuned model checkpoint.
              #
              #   @param project_id [String]
              #     The ID of the project that the checkpoint permission was created for.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#checkpoint_permission_deleted
          class CheckpointPermissionDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the checkpoint permission.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the checkpoint permission.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#external_key_registered
          class ExternalKeyRegistered < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the external key configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The configuration for the external key.
            #
            #   @return [Object, nil]
            optional :data, OpenAI::Internal::Type::Unknown

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the external key configuration.
            #
            #   @param data [Object]
            #     The configuration for the external key.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#external_key_removed
          class ExternalKeyRemoved < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the external key configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the external key configuration.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#external_storage_registered
          class ExternalStorageRegistered < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the external storage configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The configuration for the external storage.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data, nil]
            optional(
              :data,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data }
            )

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the external storage configuration.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data]
            #     The configuration for the external storage.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute geography
              #   The OpenAI geography derived from the storage region.
              #
              #   @return [String, nil]
              optional :geography, String

              # @!attribute provider
              #   The external storage provider configuration.
              #
              #   @return [OpenAI::Models::Admin::Organization::AwsExternalStorageProvider, OpenAI::Models::Admin::Organization::AzureExternalStorageProvider, OpenAI::Models::Admin::Organization::GcpExternalStorageProvider, OpenAI::Models::Admin::Organization::OciExternalStorageProvider, OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint, nil]
              optional(
                :provider,
                union: -> {
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider
                }
              )

              # @!method initialize(geography: nil, provider: nil)
              #   The configuration for the external storage.
              #
              #   @param geography [String]
              #     The OpenAI geography derived from the storage region.
              #
              #   @param provider [OpenAI::Models::Admin::Organization::AwsExternalStorageProvider, OpenAI::Models::Admin::Organization::AzureExternalStorageProvider, OpenAI::Models::Admin::Organization::GcpExternalStorageProvider, OpenAI::Models::Admin::Organization::OciExternalStorageProvider, OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint]
              #     The external storage provider configuration.

              # The external storage provider configuration.
              #
              # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data#provider
              module Provider
                extend OpenAI::Internal::Type::Union

                discriminator :type

                variant :aws, -> { OpenAI::Admin::Organization::AwsExternalStorageProvider }

                variant :azure, -> { OpenAI::Admin::Organization::AzureExternalStorageProvider }

                variant :gcp, -> { OpenAI::Admin::Organization::GcpExternalStorageProvider }

                variant :oci, -> { OpenAI::Admin::Organization::OciExternalStorageProvider }

                # Registration of a custom endpoint. The audit event records only the provider type.
                variant(
                  :custom_endpoint,
                  -> {
                    OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint
                  }
                )

                class CustomEndpoint < OpenAI::Internal::Type::BaseModel
                  # @!attribute type
                  #
                  #   @return [Symbol, :custom_endpoint]
                  required :type, const: :custom_endpoint

                  # @!method initialize(type: :custom_endpoint)
                  #   Registration of a custom endpoint. The audit event records only the provider
                  #   type.
                  #
                  #   @param type [Symbol, :custom_endpoint]
                end

                # @!method self.variants
                #   @return [Array(OpenAI::Models::Admin::Organization::AwsExternalStorageProvider, OpenAI::Models::Admin::Organization::AzureExternalStorageProvider, OpenAI::Models::Admin::Organization::GcpExternalStorageProvider, OpenAI::Models::Admin::Organization::OciExternalStorageProvider, OpenAI::Models::Admin::Organization::AuditLogListResponse::ExternalStorageRegistered::Data::Provider::CustomEndpoint)]
              end
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#external_storage_removed
          class ExternalStorageRemoved < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the external storage configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the external storage configuration.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#group_created
          class GroupCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the group.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   Information about the created group.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data, nil]
            optional :data, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data }

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the group.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated::Data]
            #     Information about the created group.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupCreated#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute group_name
              #   The group name.
              #
              #   @return [String, nil]
              optional :group_name, String

              # @!method initialize(group_name: nil)
              #   Information about the created group.
              #
              #   @param group_name [String]
              #     The group name.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#group_deleted
          class GroupDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the group.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the group.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#group_updated
          class GroupUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the group.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the group.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the group.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated::ChangesRequested]
            #     The payload used to update the group.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::GroupUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute group_name
              #   The updated group name.
              #
              #   @return [String, nil]
              optional :group_name, String

              # @!method initialize(group_name: nil)
              #   The payload used to update the group.
              #
              #   @param group_name [String]
              #     The updated group name.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#invite_accepted
          class InviteAccepted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the invite.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the invite.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#invite_deleted
          class InviteDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the invite.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the invite.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#invite_sent
          class InviteSent < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the invite.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the invite.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data, nil]
            optional :data, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data }

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the invite.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent::Data]
            #     The payload used to create the invite.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::InviteSent#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute email
              #   The email invited to the organization.
              #
              #   @return [String, nil]
              optional :email, String

              # @!attribute role
              #   The role the email was invited to be. Is either `owner` or `member`.
              #
              #   @return [String, nil]
              optional :role, String

              # @!method initialize(email: nil, role: nil)
              #   The payload used to create the invite.
              #
              #   @param email [String]
              #     The email invited to the organization.
              #
              #   @param role [String]
              #     The role the email was invited to be. Is either `owner` or `member`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#ip_allowlist_config_activated
          class IPAllowlistConfigActivated < OpenAI::Internal::Type::BaseModel
            # @!attribute configs
            #   The configurations that were activated.
            #
            #   @return [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config>, nil]
            optional(
              :configs,
              -> {
                OpenAI::Internal::Type::ArrayOf[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config
                ]
              }
            )

            # @!method initialize(configs: nil)
            #   The details for events with this `type`.
            #
            #   @param configs [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigActivated::Config>]
            #     The configurations that were activated.
            class Config < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The ID of the IP allowlist configuration.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute name
              #   The name of the IP allowlist configuration.
              #
              #   @return [String, nil]
              optional :name, String

              # @!method initialize(id: nil, name: nil)
              #   @param id [String]
              #     The ID of the IP allowlist configuration.
              #
              #   @param name [String]
              #     The name of the IP allowlist configuration.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#ip_allowlist_config_deactivated
          class IPAllowlistConfigDeactivated < OpenAI::Internal::Type::BaseModel
            # @!attribute configs
            #   The configurations that were deactivated.
            #
            #   @return [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config>, nil]
            optional(
              :configs,
              -> {
                OpenAI::Internal::Type::ArrayOf[
                  OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config
                ]
              }
            )

            # @!method initialize(configs: nil)
            #   The details for events with this `type`.
            #
            #   @param configs [Array<OpenAI::Models::Admin::Organization::AuditLogListResponse::IPAllowlistConfigDeactivated::Config>]
            #     The configurations that were deactivated.
            class Config < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The ID of the IP allowlist configuration.
              #
              #   @return [String, nil]
              optional :id, String

              # @!attribute name
              #   The name of the IP allowlist configuration.
              #
              #   @return [String, nil]
              optional :name, String

              # @!method initialize(id: nil, name: nil)
              #   @param id [String]
              #     The ID of the IP allowlist configuration.
              #
              #   @param name [String]
              #     The name of the IP allowlist configuration.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#ip_allowlist_created
          class IPAllowlistCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the IP allowlist configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute allowed_ips
            #   The IP addresses or CIDR ranges included in the configuration.
            #
            #   @return [Array<String>, nil]
            optional :allowed_ips, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute name
            #   The name of the IP allowlist configuration.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, allowed_ips: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the IP allowlist configuration.
            #
            #   @param allowed_ips [Array<String>]
            #     The IP addresses or CIDR ranges included in the configuration.
            #
            #   @param name [String]
            #     The name of the IP allowlist configuration.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#ip_allowlist_deleted
          class IPAllowlistDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the IP allowlist configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute allowed_ips
            #   The IP addresses or CIDR ranges that were in the configuration.
            #
            #   @return [Array<String>, nil]
            optional :allowed_ips, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute name
            #   The name of the IP allowlist configuration.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, allowed_ips: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the IP allowlist configuration.
            #
            #   @param allowed_ips [Array<String>]
            #     The IP addresses or CIDR ranges that were in the configuration.
            #
            #   @param name [String]
            #     The name of the IP allowlist configuration.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#ip_allowlist_updated
          class IPAllowlistUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the IP allowlist configuration.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute allowed_ips
            #   The updated set of IP addresses or CIDR ranges in the configuration.
            #
            #   @return [Array<String>, nil]
            optional :allowed_ips, OpenAI::Internal::Type::ArrayOf[String]

            # @!method initialize(id: nil, allowed_ips: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the IP allowlist configuration.
            #
            #   @param allowed_ips [Array<String>]
            #     The updated set of IP addresses or CIDR ranges in the configuration.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#login_failed
          class LoginFailed < OpenAI::Internal::Type::BaseModel
            # @!attribute error_code
            #   The error code of the failure.
            #
            #   @return [String, nil]
            optional :error_code, String

            # @!attribute error_message
            #   The error message of the failure.
            #
            #   @return [String, nil]
            optional :error_message, String

            # @!method initialize(error_code: nil, error_message: nil)
            #   The details for events with this `type`.
            #
            #   @param error_code [String]
            #     The error code of the failure.
            #
            #   @param error_message [String]
            #     The error message of the failure.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#logout_failed
          class LogoutFailed < OpenAI::Internal::Type::BaseModel
            # @!attribute error_code
            #   The error code of the failure.
            #
            #   @return [String, nil]
            optional :error_code, String

            # @!attribute error_message
            #   The error message of the failure.
            #
            #   @return [String, nil]
            optional :error_message, String

            # @!method initialize(error_code: nil, error_message: nil)
            #   The details for events with this `type`.
            #
            #   @param error_code [String]
            #     The error code of the failure.
            #
            #   @param error_message [String]
            #     The error message of the failure.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#organization_updated
          class OrganizationUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The organization ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the organization settings.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The organization ID.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated::ChangesRequested]
            #     The payload used to update the organization settings.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::OrganizationUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute api_call_logging
              #   How your organization logs data from supported API calls. One of `disabled`,
              #   `enabled_per_call`, `enabled_for_all_projects`, or
              #   `enabled_for_selected_projects`
              #
              #   @return [String, nil]
              optional :api_call_logging, String

              # @!attribute api_call_logging_project_ids
              #   The list of project ids if api_call_logging is set to
              #   `enabled_for_selected_projects`
              #
              #   @return [String, nil]
              optional :api_call_logging_project_ids, String

              # @!attribute description
              #   The organization description.
              #
              #   @return [String, nil]
              optional :description, String

              # @!attribute name
              #   The organization name.
              #
              #   @return [String, nil]
              optional :name, String

              # @!attribute threads_ui_visibility
              #   Visibility of the threads page which shows messages created with the Assistants
              #   API and Playground. One of `ANY_ROLE`, `OWNERS`, or `NONE`.
              #
              #   @return [String, nil]
              optional :threads_ui_visibility, String

              # @!attribute title
              #   The organization title.
              #
              #   @return [String, nil]
              optional :title, String

              # @!attribute usage_dashboard_visibility
              #   Visibility of the usage dashboard which shows activity and costs for your
              #   organization. One of `ANY_ROLE` or `OWNERS`.
              #
              #   @return [String, nil]
              optional :usage_dashboard_visibility, String

              # @!method initialize(api_call_logging: nil, api_call_logging_project_ids: nil, description: nil, name: nil, threads_ui_visibility: nil, title: nil, usage_dashboard_visibility: nil)
              #   The payload used to update the organization settings.
              #
              #   @param api_call_logging [String]
              #     How your organization logs data from supported API calls. One of `disabled`,
              #     `enabled_per_call`, `enabled_for_all_projects`, or
              #     `enabled_for_selected_projects`
              #
              #   @param api_call_logging_project_ids [String]
              #     The list of project ids if api_call_logging is set to
              #     `enabled_for_selected_projects`
              #
              #   @param description [String]
              #     The organization description.
              #
              #   @param name [String]
              #     The organization name.
              #
              #   @param threads_ui_visibility [String]
              #     Visibility of the threads page which shows messages created with the Assistants
              #     API and Playground. One of `ANY_ROLE`, `OWNERS`, or `NONE`.
              #
              #   @param title [String]
              #     The organization title.
              #
              #   @param usage_dashboard_visibility [String]
              #     Visibility of the usage dashboard which shows activity and costs for your
              #     organization. One of `ANY_ROLE` or `OWNERS`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#project
          class Project < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute name
            #   The project title.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, name: nil)
            #   The project that the action was scoped to. Absent for actions not scoped to
            #   projects. Note that any admin actions taken via Admin API keys are associated
            #   with the default project.
            #
            #   @param id [String]
            #     The project ID.
            #
            #   @param name [String]
            #     The project title.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#project_archived
          class ProjectArchived < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The project ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#project_created
          class ProjectCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the project.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data, nil]
            optional :data, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data }

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The project ID.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated::Data]
            #     The payload used to create the project.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectCreated#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute name
              #   The project name.
              #
              #   @return [String, nil]
              optional :name, String

              # @!attribute title
              #   The title of the project as seen on the dashboard.
              #
              #   @return [String, nil]
              optional :title, String

              # @!method initialize(name: nil, title: nil)
              #   The payload used to create the project.
              #
              #   @param name [String]
              #     The project name.
              #
              #   @param title [String]
              #     The title of the project as seen on the dashboard.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#project_deleted
          class ProjectDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The project ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#project_updated
          class ProjectUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the project. For Daybreak access changes made in the
            #   dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
            #   boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
            #   value with the same field in the event's `previous` object to see what changed.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested }
            )

            # @!attribute previous
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous, nil]
            optional(
              :previous,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous }
            )

            # @!method initialize(id: nil, changes_requested: nil, previous: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The project ID.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::ChangesRequested]
            #     The payload used to update the project. For Daybreak access changes made in the
            #     dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
            #     boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
            #     value with the same field in the event's `previous` object to see what changed.
            #
            #   @param previous [OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated::Previous]

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute daybreak_blue_enabled
              #
              #   @return [Boolean, nil]
              optional :daybreak_blue_enabled, OpenAI::Internal::Type::Boolean

              # @!attribute daybreak_red_enabled
              #
              #   @return [Boolean, nil]
              optional :daybreak_red_enabled, OpenAI::Internal::Type::Boolean

              # @!attribute title
              #   The title of the project as seen on the dashboard.
              #
              #   @return [String, nil]
              optional :title, String

              # @!method initialize(daybreak_blue_enabled: nil, daybreak_red_enabled: nil, title: nil)
              #   The payload used to update the project. For Daybreak access changes made in the
              #   dashboard, `daybreak_blue_enabled` and `daybreak_red_enabled` are the new
              #   boolean settings. Enabling Daybreak Red also enables Daybreak Blue. Compare each
              #   value with the same field in the event's `previous` object to see what changed.
              #
              #   @param daybreak_blue_enabled [Boolean]
              #
              #   @param daybreak_red_enabled [Boolean]
              #
              #   @param title [String]
              #     The title of the project as seen on the dashboard.
            end

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ProjectUpdated#previous
            class Previous < OpenAI::Internal::Type::BaseModel
              # @!attribute daybreak_blue_enabled
              #
              #   @return [Boolean, nil]
              optional :daybreak_blue_enabled, OpenAI::Internal::Type::Boolean

              # @!attribute daybreak_red_enabled
              #
              #   @return [Boolean, nil]
              optional :daybreak_red_enabled, OpenAI::Internal::Type::Boolean

              # @!method initialize(daybreak_blue_enabled: nil, daybreak_red_enabled: nil)
              #   @param daybreak_blue_enabled [Boolean]
              #   @param daybreak_red_enabled [Boolean]
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#rate_limit_deleted
          class RateLimitDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The rate limit ID
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The rate limit ID
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#rate_limit_updated
          class RateLimitUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The rate limit ID
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the rate limits.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The rate limit ID
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated::ChangesRequested]
            #     The payload used to update the rate limits.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::RateLimitUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute batch_1_day_max_input_tokens
              #   The maximum batch input tokens per day. Only relevant for certain models.
              #
              #   @return [Integer, nil]
              optional :batch_1_day_max_input_tokens, Integer

              # @!attribute max_audio_megabytes_per_1_minute
              #   The maximum audio megabytes per minute. Only relevant for certain models.
              #
              #   @return [Integer, nil]
              optional :max_audio_megabytes_per_1_minute, Integer

              # @!attribute max_images_per_1_minute
              #   The maximum images per minute. Only relevant for certain models.
              #
              #   @return [Integer, nil]
              optional :max_images_per_1_minute, Integer

              # @!attribute max_requests_per_1_day
              #   The maximum requests per day. Only relevant for certain models.
              #
              #   @return [Integer, nil]
              optional :max_requests_per_1_day, Integer

              # @!attribute max_requests_per_1_minute
              #   The maximum requests per minute.
              #
              #   @return [Integer, nil]
              optional :max_requests_per_1_minute, Integer

              # @!attribute max_tokens_per_1_minute
              #   The maximum tokens per minute.
              #
              #   @return [Integer, nil]
              optional :max_tokens_per_1_minute, Integer

              # @!method initialize(batch_1_day_max_input_tokens: nil, max_audio_megabytes_per_1_minute: nil, max_images_per_1_minute: nil, max_requests_per_1_day: nil, max_requests_per_1_minute: nil, max_tokens_per_1_minute: nil)
              #   The payload used to update the rate limits.
              #
              #   @param batch_1_day_max_input_tokens [Integer]
              #     The maximum batch input tokens per day. Only relevant for certain models.
              #
              #   @param max_audio_megabytes_per_1_minute [Integer]
              #     The maximum audio megabytes per minute. Only relevant for certain models.
              #
              #   @param max_images_per_1_minute [Integer]
              #     The maximum images per minute. Only relevant for certain models.
              #
              #   @param max_requests_per_1_day [Integer]
              #     The maximum requests per day. Only relevant for certain models.
              #
              #   @param max_requests_per_1_minute [Integer]
              #     The maximum requests per minute.
              #
              #   @param max_tokens_per_1_minute [Integer]
              #     The maximum tokens per minute.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_assignment_created
          class RoleAssignmentCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The identifier of the role assignment.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute principal_id
            #   The principal (user or group) that received the role.
            #
            #   @return [String, nil]
            optional :principal_id, String

            # @!attribute principal_type
            #   The type of principal (user or group) that received the role.
            #
            #   @return [String, nil]
            optional :principal_type, String

            # @!attribute resource_id
            #   The resource the role assignment is scoped to.
            #
            #   @return [String, nil]
            optional :resource_id, String

            # @!attribute resource_type
            #   The type of resource the role assignment is scoped to.
            #
            #   @return [String, nil]
            optional :resource_type, String

            # @!method initialize(id: nil, principal_id: nil, principal_type: nil, resource_id: nil, resource_type: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The identifier of the role assignment.
            #
            #   @param principal_id [String]
            #     The principal (user or group) that received the role.
            #
            #   @param principal_type [String]
            #     The type of principal (user or group) that received the role.
            #
            #   @param resource_id [String]
            #     The resource the role assignment is scoped to.
            #
            #   @param resource_type [String]
            #     The type of resource the role assignment is scoped to.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_assignment_deleted
          class RoleAssignmentDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The identifier of the role assignment.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute principal_id
            #   The principal (user or group) that had the role removed.
            #
            #   @return [String, nil]
            optional :principal_id, String

            # @!attribute principal_type
            #   The type of principal (user or group) that had the role removed.
            #
            #   @return [String, nil]
            optional :principal_type, String

            # @!attribute resource_id
            #   The resource the role assignment was scoped to.
            #
            #   @return [String, nil]
            optional :resource_id, String

            # @!attribute resource_type
            #   The type of resource the role assignment was scoped to.
            #
            #   @return [String, nil]
            optional :resource_type, String

            # @!method initialize(id: nil, principal_id: nil, principal_type: nil, resource_id: nil, resource_type: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The identifier of the role assignment.
            #
            #   @param principal_id [String]
            #     The principal (user or group) that had the role removed.
            #
            #   @param principal_type [String]
            #     The type of principal (user or group) that had the role removed.
            #
            #   @param resource_id [String]
            #     The resource the role assignment was scoped to.
            #
            #   @param resource_type [String]
            #     The type of resource the role assignment was scoped to.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_bound_to_resource
          class RoleBoundToResource < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the resource the role was bound to. ChatGPT workspace connector
            #   resources use `<workspace_id>__<connector_id>`.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute connector_id
            #   The connector ID for a ChatGPT workspace connector resource.
            #
            #   @return [String, nil]
            optional :connector_id, String

            # @!attribute connector_name
            #   The connector display name for a ChatGPT workspace connector resource, or the
            #   connector ID when the display name could not be resolved.
            #
            #   @return [String, nil]
            optional :connector_name, String

            # @!attribute enabled
            #   Whether the connector is enabled for the role.
            #
            #   @return [Boolean, nil]
            optional :enabled, OpenAI::Internal::Type::Boolean

            # @!attribute permissions
            #   The permissions granted to the role for the resource.
            #
            #   @return [Array<String>, nil]
            optional :permissions, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute resource_id
            #   The ID of the resource the role was bound to.
            #
            #   @return [String, nil]
            optional :resource_id, String

            # @!attribute resource_type
            #   The type of resource the role was bound to.
            #
            #   @return [String, nil]
            optional :resource_type, String

            # @!attribute role_id
            #   The ID of the role that was bound to the resource.
            #
            #   @return [String, nil]
            optional :role_id, String

            # @!attribute source
            #   The connector role mutation path that produced the event.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source, nil]
            optional(
              :source,
              enum: -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source }
            )

            # @!attribute workspace_id
            #   The workspace ID for a ChatGPT workspace connector resource.
            #
            #   @return [String, nil]
            optional :workspace_id, String

            # @!method initialize(id: nil, connector_id: nil, connector_name: nil, enabled: nil, permissions: nil, resource_id: nil, resource_type: nil, role_id: nil, source: nil, workspace_id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the resource the role was bound to. ChatGPT workspace connector
            #     resources use `<workspace_id>__<connector_id>`.
            #
            #   @param connector_id [String]
            #     The connector ID for a ChatGPT workspace connector resource.
            #
            #   @param connector_name [String]
            #     The connector display name for a ChatGPT workspace connector resource, or the
            #     connector ID when the display name could not be resolved.
            #
            #   @param enabled [Boolean]
            #     Whether the connector is enabled for the role.
            #
            #   @param permissions [Array<String>]
            #     The permissions granted to the role for the resource.
            #
            #   @param resource_id [String]
            #     The ID of the resource the role was bound to.
            #
            #   @param resource_type [String]
            #     The type of resource the role was bound to.
            #
            #   @param role_id [String]
            #     The ID of the role that was bound to the resource.
            #
            #   @param source [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource::Source]
            #     The connector role mutation path that produced the event.
            #
            #   @param workspace_id [String]
            #     The workspace ID for a ChatGPT workspace connector resource.

            # The connector role mutation path that produced the event.
            #
            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleBoundToResource#source
            module Source
              extend OpenAI::Internal::Type::Enum

              ROLE_TOGGLE = :role_toggle
              ROLE_CONNECTOR_UPDATE = :role_connector_update
              ROLE_DELETE = :role_delete
              WORKSPACE_PERMISSIONS = :workspace_permissions
              CONNECTOR_PUBLISH = :connector_publish

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_created
          class RoleCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The role ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute permissions
            #   The permissions granted by the role.
            #
            #   @return [Array<String>, nil]
            optional :permissions, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute resource_id
            #   The resource the role is scoped to.
            #
            #   @return [String, nil]
            optional :resource_id, String

            # @!attribute resource_type
            #   The type of resource the role belongs to.
            #
            #   @return [String, nil]
            optional :resource_type, String

            # @!attribute role_name
            #   The name of the role.
            #
            #   @return [String, nil]
            optional :role_name, String

            # @!method initialize(id: nil, permissions: nil, resource_id: nil, resource_type: nil, role_name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The role ID.
            #
            #   @param permissions [Array<String>]
            #     The permissions granted by the role.
            #
            #   @param resource_id [String]
            #     The resource the role is scoped to.
            #
            #   @param resource_type [String]
            #     The type of resource the role belongs to.
            #
            #   @param role_name [String]
            #     The name of the role.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_deleted
          class RoleDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The role ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The role ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_unbound_from_resource
          class RoleUnboundFromResource < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the resource the role was unbound from. ChatGPT workspace connector
            #   resources use `<workspace_id>__<connector_id>`.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute connector_id
            #   The connector ID for a ChatGPT workspace connector resource.
            #
            #   @return [String, nil]
            optional :connector_id, String

            # @!attribute connector_name
            #   The connector display name for a ChatGPT workspace connector resource, or the
            #   connector ID when the display name could not be resolved.
            #
            #   @return [String, nil]
            optional :connector_name, String

            # @!attribute enabled
            #   Whether the connector is enabled for the role.
            #
            #   @return [Boolean, nil]
            optional :enabled, OpenAI::Internal::Type::Boolean

            # @!attribute permissions
            #   The permissions remaining for the role after the change.
            #
            #   @return [Array<String>, nil]
            optional :permissions, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute resource_id
            #   The ID of the resource the role was unbound from.
            #
            #   @return [String, nil]
            optional :resource_id, String

            # @!attribute resource_type
            #   The type of resource the role was unbound from.
            #
            #   @return [String, nil]
            optional :resource_type, String

            # @!attribute role_id
            #   The ID of the role that was unbound from the resource.
            #
            #   @return [String, nil]
            optional :role_id, String

            # @!attribute source
            #   The connector role mutation path that produced the event.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source, nil]
            optional(
              :source,
              enum: -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source }
            )

            # @!attribute workspace_id
            #   The workspace ID for a ChatGPT workspace connector resource.
            #
            #   @return [String, nil]
            optional :workspace_id, String

            # @!method initialize(id: nil, connector_id: nil, connector_name: nil, enabled: nil, permissions: nil, resource_id: nil, resource_type: nil, role_id: nil, source: nil, workspace_id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the resource the role was unbound from. ChatGPT workspace connector
            #     resources use `<workspace_id>__<connector_id>`.
            #
            #   @param connector_id [String]
            #     The connector ID for a ChatGPT workspace connector resource.
            #
            #   @param connector_name [String]
            #     The connector display name for a ChatGPT workspace connector resource, or the
            #     connector ID when the display name could not be resolved.
            #
            #   @param enabled [Boolean]
            #     Whether the connector is enabled for the role.
            #
            #   @param permissions [Array<String>]
            #     The permissions remaining for the role after the change.
            #
            #   @param resource_id [String]
            #     The ID of the resource the role was unbound from.
            #
            #   @param resource_type [String]
            #     The type of resource the role was unbound from.
            #
            #   @param role_id [String]
            #     The ID of the role that was unbound from the resource.
            #
            #   @param source [Symbol, OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource::Source]
            #     The connector role mutation path that produced the event.
            #
            #   @param workspace_id [String]
            #     The workspace ID for a ChatGPT workspace connector resource.

            # The connector role mutation path that produced the event.
            #
            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUnboundFromResource#source
            module Source
              extend OpenAI::Internal::Type::Enum

              ROLE_TOGGLE = :role_toggle
              ROLE_CONNECTOR_UPDATE = :role_connector_update
              ROLE_DELETE = :role_delete
              WORKSPACE_PERMISSIONS = :workspace_permissions
              CONNECTOR_PUBLISH = :connector_publish

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#role_updated
          class RoleUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The role ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the role.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The role ID.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated::ChangesRequested]
            #     The payload used to update the role.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::RoleUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute description
              #   The updated role description, when provided.
              #
              #   @return [String, nil]
              optional :description, String

              # @!attribute metadata
              #   Additional metadata stored on the role.
              #
              #   @return [Object, nil]
              optional :metadata, OpenAI::Internal::Type::Unknown

              # @!attribute permissions_added
              #   The permissions added to the role.
              #
              #   @return [Array<String>, nil]
              optional :permissions_added, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute permissions_removed
              #   The permissions removed from the role.
              #
              #   @return [Array<String>, nil]
              optional :permissions_removed, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute resource_id
              #   The resource the role is scoped to.
              #
              #   @return [String, nil]
              optional :resource_id, String

              # @!attribute resource_type
              #   The type of resource the role belongs to.
              #
              #   @return [String, nil]
              optional :resource_type, String

              # @!attribute role_name
              #   The updated role name, when provided.
              #
              #   @return [String, nil]
              optional :role_name, String

              # @!method initialize(description: nil, metadata: nil, permissions_added: nil, permissions_removed: nil, resource_id: nil, resource_type: nil, role_name: nil)
              #   The payload used to update the role.
              #
              #   @param description [String]
              #     The updated role description, when provided.
              #
              #   @param metadata [Object]
              #     Additional metadata stored on the role.
              #
              #   @param permissions_added [Array<String>]
              #     The permissions added to the role.
              #
              #   @param permissions_removed [Array<String>]
              #     The permissions removed from the role.
              #
              #   @param resource_id [String]
              #     The resource the role is scoped to.
              #
              #   @param resource_type [String]
              #     The type of resource the role belongs to.
              #
              #   @param role_name [String]
              #     The updated role name, when provided.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#scim_disabled
          class ScimDisabled < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the SCIM was disabled for.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the SCIM was disabled for.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#scim_enabled
          class ScimEnabled < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The ID of the SCIM was enabled for.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The ID of the SCIM was enabled for.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#service_account_created
          class ServiceAccountCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The service account ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the service account.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data, nil]
            optional(
              :data,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data }
            )

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The service account ID.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated::Data]
            #     The payload used to create the service account.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountCreated#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute role
              #   The role of the service account. Is either `owner` or `member`.
              #
              #   @return [String, nil]
              optional :role, String

              # @!method initialize(role: nil)
              #   The payload used to create the service account.
              #
              #   @param role [String]
              #     The role of the service account. Is either `owner` or `member`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#service_account_deleted
          class ServiceAccountDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The service account ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The service account ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#service_account_updated
          class ServiceAccountUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The service account ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to updated the service account.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The service account ID.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated::ChangesRequested]
            #     The payload used to updated the service account.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::ServiceAccountUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute role
              #   The role of the service account. Is either `owner` or `member`.
              #
              #   @return [String, nil]
              optional :role, String

              # @!method initialize(role: nil)
              #   The payload used to updated the service account.
              #
              #   @param role [String]
              #     The role of the service account. Is either `owner` or `member`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#user_added
          class UserAdded < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The user ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to add the user to the project.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data, nil]
            optional :data, -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data }

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The user ID.
            #
            #   @param data [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded::Data]
            #     The payload used to add the user to the project.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::UserAdded#data
            class Data < OpenAI::Internal::Type::BaseModel
              # @!attribute role
              #   The role of the user. Is either `owner` or `member`.
              #
              #   @return [String, nil]
              optional :role, String

              # @!method initialize(role: nil)
              #   The payload used to add the user to the project.
              #
              #   @param role [String]
              #     The role of the user. Is either `owner` or `member`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#user_deleted
          class UserDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The user ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!method initialize(id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The user ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#user_updated
          class UserUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the user.
            #
            #   @return [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested, nil]
            optional(
              :changes_requested,
              -> { OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested }
            )

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The project ID.
            #
            #   @param changes_requested [OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated::ChangesRequested]
            #     The payload used to update the user.

            # @see OpenAI::Models::Admin::Organization::AuditLogListResponse::UserUpdated#changes_requested
            class ChangesRequested < OpenAI::Internal::Type::BaseModel
              # @!attribute role
              #   The role of the user. Is either `owner` or `member`.
              #
              #   @return [String, nil]
              optional :role, String

              # @!method initialize(role: nil)
              #   The payload used to update the user.
              #
              #   @param role [String]
              #     The role of the user. Is either `owner` or `member`.
            end
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_mapping_created
          class WorkloadIdentityProviderMappingCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider mapping ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the workload identity provider mapping.
            #
            #   @return [Object, nil]
            optional :data, OpenAI::Internal::Type::Unknown

            # @!attribute identity_provider_id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :identity_provider_id, String

            # @!method initialize(id: nil, data: nil, identity_provider_id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider mapping ID.
            #
            #   @param data [Object]
            #     The payload used to create the workload identity provider mapping.
            #
            #   @param identity_provider_id [String]
            #     The workload identity provider ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_mapping_deleted
          class WorkloadIdentityProviderMappingDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider mapping ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute identity_provider_id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :identity_provider_id, String

            # @!attribute project_id
            #   The project ID.
            #
            #   @return [String, nil]
            optional :project_id, String

            # @!attribute service_account_id
            #   The mapped service account ID.
            #
            #   @return [String, nil]
            optional :service_account_id, String

            # @!method initialize(id: nil, identity_provider_id: nil, project_id: nil, service_account_id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider mapping ID.
            #
            #   @param identity_provider_id [String]
            #     The workload identity provider ID.
            #
            #   @param project_id [String]
            #     The project ID.
            #
            #   @param service_account_id [String]
            #     The mapped service account ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_mapping_updated
          class WorkloadIdentityProviderMappingUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider mapping ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the workload identity provider mapping.
            #
            #   @return [Object, nil]
            optional :changes_requested, OpenAI::Internal::Type::Unknown

            # @!attribute identity_provider_id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :identity_provider_id, String

            # @!method initialize(id: nil, changes_requested: nil, identity_provider_id: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider mapping ID.
            #
            #   @param changes_requested [Object]
            #     The payload used to update the workload identity provider mapping.
            #
            #   @param identity_provider_id [String]
            #     The workload identity provider ID.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_created
          class WorkloadIdentityProviderCreated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute data
            #   The payload used to create the workload identity provider.
            #
            #   @return [Object, nil]
            optional :data, OpenAI::Internal::Type::Unknown

            # @!method initialize(id: nil, data: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider ID.
            #
            #   @param data [Object]
            #     The payload used to create the workload identity provider.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_deleted
          class WorkloadIdentityProviderDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute name
            #   The workload identity provider name.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(id: nil, name: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider ID.
            #
            #   @param name [String]
            #     The workload identity provider name.
          end

          # @see OpenAI::Models::Admin::Organization::AuditLogListResponse#workload_identity_provider_updated
          class WorkloadIdentityProviderUpdated < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The workload identity provider ID.
            #
            #   @return [String, nil]
            optional :id, String

            # @!attribute changes_requested
            #   The payload used to update the workload identity provider.
            #
            #   @return [Object, nil]
            optional :changes_requested, OpenAI::Internal::Type::Unknown

            # @!method initialize(id: nil, changes_requested: nil)
            #   The details for events with this `type`.
            #
            #   @param id [String]
            #     The workload identity provider ID.
            #
            #   @param changes_requested [Object]
            #     The payload used to update the workload identity provider.
          end
        end
      end
    end
  end
end
