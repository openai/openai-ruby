# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          module ServiceAccounts

            class APIKeyCreateResponse < OpenAI::Internal::Type::BaseModel

              OrHash = T.type_alias do
                T.any(
                  OpenAI::Models::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateResponse,
                  OpenAI::Internal::AnyHash
                )
              end

              # The identifier of the API key.
              sig { returns(String) }
              attr_accessor :id

              # The Unix timestamp (in seconds) when the API key was created.
              sig { returns(Integer) }
              attr_accessor :created_at

              # The name of the API key.
              sig { returns(String) }
              attr_accessor :name

              # The object type, which is always `organization.project.service_account.api_key`
              sig { returns(Symbol) }
              attr_accessor :object

              # The unredacted API key value.
              sig { returns(String) }
              attr_accessor :value

              # The Unix timestamp (in seconds) when the API key expires, or null if it does not
              # expire.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :expires_at

              # The hard spend limit for this API key, or null if no limit is configured.
              sig { returns(T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit)) }
              attr_reader :spend_limit

              sig { params(spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::OrHash)).void }
              attr_writer :spend_limit

              sig do
                params(

                  id: String,

                  created_at: Integer,

                  name: String,

                  value: String,

                  expires_at: T.nilable(Integer),

                  spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::OrHash),

                  object: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The identifier of the API key.
                id:,

                # The Unix timestamp (in seconds) when the API key was created.
                created_at:,

                # The name of the API key.
                name:,

                # The unredacted API key value.
                value:,

                # The Unix timestamp (in seconds) when the API key expires, or null if it does not
                # expire.
                expires_at: nil,

                # The hard spend limit for this API key, or null if no limit is configured.
                spend_limit: nil,

                # The object type, which is always `organization.project.service_account.api_key`

                object: :"organization.project.service_account.api_key"
              )
              end

              sig do
                override.returns(
                  {
                    id: String,
                    created_at: Integer,
                    name: String,
                    object: Symbol,
                    value: String,
                    expires_at: T.nilable(Integer),
                    spend_limit: T.nilable(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit)
                  }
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
