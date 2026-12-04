# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::APIKeySettings#update
        class APIKeySettingUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute creation
          #
          #   @return [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation]
          required :creation, -> { OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation }

          # @!method initialize(creation:, request_options: {})
          #   @param creation [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation]
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          class Creation < OpenAI::Internal::Type::BaseModel
            # @!attribute service_account_keys
            #
            #   @return [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys, nil]
            optional(
              :service_account_keys,
              -> { OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys }
            )

            # @!attribute user_owned_project_keys
            #
            #   @return [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys, nil]
            optional(
              :user_owned_project_keys,
              -> { OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys }
            )

            # @!method initialize(service_account_keys: nil, user_owned_project_keys: nil)
            #   @param service_account_keys [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys]
            #   @param user_owned_project_keys [OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys]

            # @see OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation#service_account_keys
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

            # @see OpenAI::Models::Admin::Organization::APIKeySettingUpdateParams::Creation#user_owned_project_keys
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
    end
  end
end
