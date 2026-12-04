# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationAPIKeySettings = Organization::OrganizationAPIKeySettings

      module Organization

        class OrganizationAPIKeySettings < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationAPIKeySettings,
              OpenAI::Internal::AnyHash
            )
          end

          # Null when governance is unavailable.
          sig { returns(T.nilable(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation)) }
          attr_reader :creation

          sig {
            params(creation: T.nilable(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::OrHash)).void
          }
          attr_writer :creation

          sig { returns(Symbol) }
          attr_accessor :object

          sig do
            params(

              creation: T.nilable(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::OrHash),

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Null when governance is unavailable.
            creation:,

            object: :"organization.api_key_settings"
          )
          end

          sig do
            override.returns(
              {creation: T.nilable(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation), object: Symbol}
            )
          end
          def to_hash
          end

          class Creation < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys) }
            attr_reader :service_account_keys

            sig {
              params(
                service_account_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys::OrHash
              )
                .void
            }
            attr_writer :service_account_keys

            sig { returns(OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys) }
            attr_reader :user_owned_project_keys

            sig {
              params(
                user_owned_project_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys::OrHash
              )
                .void
            }
            attr_writer :user_owned_project_keys

            # Null when governance is unavailable.
            sig do
              params(

                service_account_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys::OrHash,

                user_owned_project_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              service_account_keys:,

              user_owned_project_keys:
            )
            end

            sig do
              override.returns(
                {
                  service_account_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys,
                  user_owned_project_keys: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys
                }
              )
            end
            def to_hash
            end

            class ServiceAccountKeys < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::ServiceAccountKeys,
                  OpenAI::Internal::AnyHash
                )
              end

              # Whether new keys of this type can be created.
              sig { returns(T::Boolean) }
              attr_accessor :allowed

              sig do
                params(

                  allowed: T::Boolean
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Whether new keys of this type can be created.

                allowed:
              )
              end

              sig do
                override.returns(
                  {allowed: T::Boolean}
                )
              end
              def to_hash
              end

            end

            class UserOwnedProjectKeys < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation::UserOwnedProjectKeys,
                  OpenAI::Internal::AnyHash
                )
              end

              # Whether new keys of this type can be created.
              sig { returns(T::Boolean) }
              attr_accessor :allowed

              sig do
                params(

                  allowed: T::Boolean
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Whether new keys of this type can be created.

                allowed:
              )
              end

              sig do
                override.returns(
                  {allowed: T::Boolean}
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
end
