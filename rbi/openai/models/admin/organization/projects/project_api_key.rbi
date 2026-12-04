# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        ProjectAPIKey = Projects::ProjectAPIKey

        module Projects

          class ProjectAPIKey < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::ProjectAPIKey,
                OpenAI::Internal::AnyHash
              )
            end

            # The identifier, which can be referenced in API endpoints
            sig { returns(String) }
            attr_accessor :id

            # The Unix timestamp (in seconds) of when the API key was created
            sig { returns(Integer) }
            attr_accessor :created_at

            # The Unix timestamp (in seconds) of when the API key was last used.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :last_used_at

            # The name of the API key
            sig { returns(String) }
            attr_accessor :name

            # The object type, which is always `organization.project.api_key`
            sig { returns(Symbol) }
            attr_accessor :object

            sig { returns(OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner) }
            attr_reader :owner

            sig { params(owner: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::OrHash).void }
            attr_writer :owner

            # Whether the API key's owner currently has effective access to the project.
            sig { returns(OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::TaggedSymbol) }
            attr_accessor :owner_project_access

            # The redacted value of the API key
            sig { returns(String) }
            attr_accessor :redacted_value

            # The Unix timestamp (in seconds) when the key was revoked, or null if
            # unavailable.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :deleted_at

            # The Unix timestamp (in seconds) when the API key expires, or null if it does not
            # expire.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :expires_at

            # Represents a hard spend limit configured for a project API key.
            sig { returns(T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit)) }
            attr_reader :spend_limit

            sig { params(spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::OrHash)).void }
            attr_writer :spend_limit

            sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::TaggedSymbol)) }
            attr_reader :status

            sig { params(status: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::OrSymbol).void }
            attr_writer :status

            # Represents an individual API key in a project.
            sig do
              params(

                id: String,

                created_at: Integer,

                last_used_at: T.nilable(Integer),

                name: String,

                owner: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::OrHash,

                owner_project_access: OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::OrSymbol,

                redacted_value: String,

                deleted_at: T.nilable(Integer),

                expires_at: T.nilable(Integer),

                spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::OrHash),

                status: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::OrSymbol,

                object: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The identifier, which can be referenced in API endpoints
              id:,

              # The Unix timestamp (in seconds) of when the API key was created
              created_at:,

              # The Unix timestamp (in seconds) of when the API key was last used.
              last_used_at:,

              # The name of the API key
              name:,

              owner:,

              # Whether the API key's owner currently has effective access to the project.
              owner_project_access:,

              # The redacted value of the API key
              redacted_value:,

              # The Unix timestamp (in seconds) when the key was revoked, or null if
              # unavailable.
              deleted_at: nil,

              # The Unix timestamp (in seconds) when the API key expires, or null if it does not
              # expire.
              expires_at: nil,

              # Represents a hard spend limit configured for a project API key.
              spend_limit: nil,

              status: nil,

              # The object type, which is always `organization.project.api_key`

              object: :"organization.project.api_key"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  created_at: Integer,
                  last_used_at: T.nilable(Integer),
                  name: String,
                  object: Symbol,
                  owner: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner,
                  owner_project_access: OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::TaggedSymbol,
                  redacted_value: String,
                  deleted_at: T.nilable(Integer),
                  expires_at: T.nilable(Integer),
                  spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit),
                  status: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            class Owner < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner,
                  OpenAI::Internal::AnyHash
                )
              end

              # The service account that owns a project API key.
              sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::ServiceAccount)) }
              attr_reader :service_account

              sig {
                params(
                  service_account: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::ServiceAccount::OrHash
                )
                  .void
              }
              attr_writer :service_account

              # `user` or `service_account`
              sig {
                returns(T.nilable(OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::TaggedSymbol))
              }
              attr_reader :type

              sig { params(type: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::OrSymbol).void }
              attr_writer :type

              # The user that owns a project API key.
              sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::User)) }
              attr_reader :user

              sig { params(user: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::User::OrHash).void }
              attr_writer :user

              sig do
                params(

                  service_account: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::ServiceAccount::OrHash,

                  type: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::OrSymbol,

                  user: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::User::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The service account that owns a project API key.
                service_account: nil,

                # `user` or `service_account`
                type: nil,

                # The user that owns a project API key.

                user: nil
              )
              end

              sig do
                override.returns(
                  {
                    service_account: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::ServiceAccount,
                    type: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::TaggedSymbol,
                    user: OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::User
                  }
                )
              end
              def to_hash
              end

              class ServiceAccount < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::ServiceAccount,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The identifier, which can be referenced in API endpoints
                sig { returns(String) }
                attr_accessor :id

                # The Unix timestamp (in seconds) of when the service account was created.
                sig { returns(Integer) }
                attr_accessor :created_at

                # The name of the service account.
                sig { returns(String) }
                attr_accessor :name

                # The service account's project role.
                sig { returns(String) }
                attr_accessor :role

                # The service account that owns a project API key.
                sig do
                  params(

                    id: String,

                    created_at: Integer,

                    name: String,

                    role: String
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The identifier, which can be referenced in API endpoints
                  id:,

                  # The Unix timestamp (in seconds) of when the service account was created.
                  created_at:,

                  # The name of the service account.
                  name:,

                  # The service account's project role.

                  role:
                )
                end

                sig do
                  override.returns(
                    {id: String, created_at: Integer, name: String, role: String}
                  )
                end
                def to_hash
                end

              end

              # `user` or `service_account`
              module Type
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                USER = T.let(:user, OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::TaggedSymbol)
                SERVICE_ACCOUNT = T.let(
                  :service_account,
                  OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::Type::TaggedSymbol]
                  )
                }
                def self.values
                end
              end

              class User < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Projects::ProjectAPIKey::Owner::User,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The identifier, which can be referenced in API endpoints
                sig { returns(String) }
                attr_accessor :id

                # The Unix timestamp (in seconds) of when the user was created.
                sig { returns(Integer) }
                attr_accessor :created_at

                # The email address of the user.
                sig { returns(String) }
                attr_accessor :email

                # The name of the user.
                sig { returns(String) }
                attr_accessor :name

                # The user's project role.
                sig { returns(String) }
                attr_accessor :role

                # The user that owns a project API key.
                sig do
                  params(

                    id: String,

                    created_at: Integer,

                    email: String,

                    name: String,

                    role: String
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The identifier, which can be referenced in API endpoints
                  id:,

                  # The Unix timestamp (in seconds) of when the user was created.
                  created_at:,

                  # The email address of the user.
                  email:,

                  # The name of the user.
                  name:,

                  # The user's project role.

                  role:
                )
                end

                sig do
                  override.returns(
                    {id: String, created_at: Integer, email: String, name: String, role: String}
                  )
                end
                def to_hash
                end

              end
            end

            # Whether the API key's owner currently has effective access to the project.
            module OwnerProjectAccess
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ACTIVE = T.let(
                :active,
                OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::TaggedSymbol
              )
              INACTIVE = T.let(
                :inactive,
                OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::Projects::ProjectAPIKey::OwnerProjectAccess::TaggedSymbol]
                )
              }
              def self.values
              end
            end

            module Status
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ACTIVE = T.let(:active, OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::TaggedSymbol)
              INACTIVE = T.let(:inactive, OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::TaggedSymbol)

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Projects::ProjectAPIKey::Status::TaggedSymbol])
              }
              def self.values
              end
            end

          end

        end

      end

    end

  end
end
