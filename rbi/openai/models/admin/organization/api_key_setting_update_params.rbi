# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class APIKeySettingUpdateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::APIKeySettingUpdateParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::OrHash) }
          attr_accessor :creation

          sig do
            params(

              creation: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::OrHash,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            creation:,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                creation: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::OrHash,
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          class Creation < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation,
                OpenAI::Internal::AnyHash
              )
            end

            sig {
              returns(
                T.nilable(OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys::OrHash)
              )
            }
            attr_reader :service_account_keys

            sig {
              params(
                service_account_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys::OrHash
              )
                .void
            }
            attr_writer :service_account_keys

            sig {
              returns(
                T.nilable(
                  OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys::OrHash
                )
              )
            }
            attr_reader :user_owned_project_keys

            sig {
              params(
                user_owned_project_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys::OrHash
              )
                .void
            }
            attr_writer :user_owned_project_keys

            sig do
              params(

                service_account_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys::OrHash,

                user_owned_project_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              service_account_keys: nil,

              user_owned_project_keys: nil
            )
            end

            sig do
              override.returns(
                {
                  service_account_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys::OrHash,
                  user_owned_project_keys: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys::OrHash
                }
              )
            end
            def to_hash
            end

            class ServiceAccountKeys < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::ServiceAccountKeys,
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
                  OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::UserOwnedProjectKeys,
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
