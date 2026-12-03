# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          class ServiceAccountCreateParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :project_id

            # The name of the service account being created.
            sig { returns(String) }
            attr_accessor :name

            # Create the service account without default roles or an API key.
            sig { returns(T.nilable(T::Boolean)) }
            attr_accessor :create_service_account_only

            # Number of seconds until the initial API key expires. If omitted or null, the key
            # does not expire unless the effective organization or project policy requires an
            # expiration. When a policy sets a maximum lifetime, this value must be provided
            # and must not exceed that limit. A non-null value cannot be used when
            # `create_service_account_only` is true.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :expires_in_seconds

            # The monthly hard spend limit to set on the API key.
            sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams::SpendLimit)) }
            attr_reader :spend_limit

            sig {
              params(
                spend_limit: T.nilable(
                  OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams::SpendLimit::OrHash
                )
              )
                .void
            }
            attr_writer :spend_limit

            sig do
              params(

                project_id: String,

                name: String,

                create_service_account_only: T.nilable(T::Boolean),

                expires_in_seconds: T.nilable(Integer),

                spend_limit: T.nilable(
                  OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams::SpendLimit::OrHash
                ),

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              project_id:,

              # The name of the service account being created.
              name:,

              # Create the service account without default roles or an API key.
              create_service_account_only: nil,

              # Number of seconds until the initial API key expires. If omitted or null, the key
              # does not expire unless the effective organization or project policy requires an
              # expiration. When a policy sets a maximum lifetime, this value must be provided
              # and must not exceed that limit. A non-null value cannot be used when
              # `create_service_account_only` is true.
              expires_in_seconds: nil,

              # The monthly hard spend limit to set on the API key.
              spend_limit: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  project_id: String,
                  name: String,
                  create_service_account_only: T.nilable(T::Boolean),
                  expires_in_seconds: T.nilable(Integer),
                  spend_limit: T.nilable(OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams::SpendLimit),
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

            class SpendLimit < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::ServiceAccountCreateParams::SpendLimit,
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

              # The monthly hard spend limit to set on the API key.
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
