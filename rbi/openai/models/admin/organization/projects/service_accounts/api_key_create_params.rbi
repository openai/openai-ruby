# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          module ServiceAccounts

            class APIKeyCreateParams < OpenAI::Internal::Type::BaseModel

              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams,
                  OpenAI::Internal::AnyHash
                )
              end

              # The ID of the project.
              sig { returns(String) }
              attr_accessor :project_id

              # The ID of the service account.
              sig { returns(String) }
              attr_accessor :service_account_id

              # Number of seconds until the API key expires.
              sig { returns(T.nilable(Integer)) }
              attr_accessor :expires_in_seconds

              # API key name.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # API key scopes.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :scopes

              sig { params(scopes: T::Array[String]).void }
              attr_writer :scopes

              # The monthly hard spend limit for the new API key.
              sig {
                returns(
                  T.nilable(OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit)
                )
              }
              attr_reader :spend_limit

              sig {
                params(
                  spend_limit: T.nilable(
                    OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit::OrHash
                  )
                )
                  .void
              }
              attr_writer :spend_limit

              sig do
                params(

                  project_id: String,

                  service_account_id: String,

                  expires_in_seconds: T.nilable(Integer),

                  name: String,

                  scopes: T::Array[String],

                  spend_limit: T.nilable(
                    OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit::OrHash
                  ),

                  request_options: OpenAI::RequestOptions::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The ID of the project.
                project_id:,

                # The ID of the service account.
                service_account_id:,

                # Number of seconds until the API key expires.
                expires_in_seconds: nil,

                # API key name.
                name: nil,

                # API key scopes.
                scopes: nil,

                # The monthly hard spend limit for the new API key.
                spend_limit: nil,

                request_options: {}
              )
              end

              sig do
                override.returns(
                  {
                    project_id: String,
                    service_account_id: String,
                    expires_in_seconds: T.nilable(Integer),
                    name: String,
                    scopes: T::Array[String],
                    spend_limit: T.nilable(
                      OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit
                    ),
                    request_options: OpenAI::RequestOptions
                  }
                )
              end
              def to_hash
              end

              class SpendLimit < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The currency for the threshold amount. Currently, only `USD` is supported.
                sig { returns(Symbol) }
                attr_accessor :currency

                # The time interval for evaluating spend against the threshold. Currently, only
                # `month` is supported.
                sig { returns(Symbol) }
                attr_accessor :interval

                # The monthly hard spend limit amount, in USD cents.
                sig { returns(Integer) }
                attr_accessor :threshold_amount

                # The monthly hard spend limit for the new API key.
                sig do
                  params(

                    threshold_amount: Integer,

                    currency: Symbol,

                    interval: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The monthly hard spend limit amount, in USD cents.
                  threshold_amount:,

                  # The currency for the threshold amount. Currently, only `USD` is supported.
                  currency: :USD,

                  # The time interval for evaluating spend against the threshold. Currently, only
                  # `month` is supported.

                  interval: :month
                )
                end

                sig do
                  override.returns(
                    {currency: Symbol, interval: Symbol, threshold_amount: Integer}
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
end
