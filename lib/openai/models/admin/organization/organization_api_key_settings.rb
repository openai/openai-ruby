# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::APIKeySettings#retrieve
        class OrganizationAPIKeySettings < OpenAI::Internal::Type::BaseModel
          # @!attribute creation
          #   Null when governance is unavailable.
          #
          #   @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation, nil]
          required(
            :creation,
            -> {
              OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation
            },
            nil?: true
          )

          # @!attribute object
          #
          #   @return [Symbol, :"organization.api_key_settings"]
          required :object, const: :"organization.api_key_settings"

          # @!method initialize(creation:, object: :"organization.api_key_settings")
          #   @param creation [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation, nil]
          #     Null when governance is unavailable.
          #
          #   @param object [Symbol, :"organization.api_key_settings"]

          # @see OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings#creation
          class Creation < OpenAI::Internal::Type::BaseModel
            # @!attribute service_account_keys
            #
            #   @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys]
            required(
              :service_account_keys,
              -> { OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys }
            )

            # @!attribute user_owned_project_keys
            #
            #   @return [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys]
            required(
              :user_owned_project_keys,
              -> { OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys }
            )

            # @!method initialize(service_account_keys:, user_owned_project_keys:)
            #   Null when governance is unavailable.
            #
            #   @param service_account_keys [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys]
            #   @param user_owned_project_keys [OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys]

            # @see OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation#service_account_keys
            class ServiceAccountKeys < OpenAI::Internal::Type::BaseModel
              # @!attribute allowed
              #   Whether new keys of this type can be created.
              #
              #   @return [Boolean]
              required :allowed, OpenAI::Internal::Type::Boolean

              # @!method initialize(allowed:)
              #   @param allowed [Boolean]
              #     Whether new keys of this type can be created.
            end

            # @see OpenAI::Models::Admin::Organization::OrganizationAPIKeySettings::Creation#user_owned_project_keys
            class UserOwnedProjectKeys < OpenAI::Internal::Type::BaseModel
              # @!attribute allowed
              #   Whether new keys of this type can be created.
              #
              #   @return [Boolean]
              required :allowed, OpenAI::Internal::Type::Boolean

              # @!method initialize(allowed:)
              #   @param allowed [Boolean]
              #     Whether new keys of this type can be created.
            end
          end
        end
      end

      OrganizationAPIKeySettings = Organization::OrganizationAPIKeySettings
    end
  end
end
