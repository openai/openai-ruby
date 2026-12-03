# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          class APIKeyUpdateParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::APIKeyUpdateParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :project_id

            sig { returns(String) }
            attr_accessor :api_key_id

            # Number of seconds from this request until the API key expires. Must comply with
            # the organization and project expiry policies. Expired keys cannot be updated.
            # Retrying resets the expiry relative to the new request. Omit to keep the current
            # expiration.
            sig { returns(T.nilable(Integer)) }
            attr_reader :expires_in_seconds

            sig { params(expires_in_seconds: Integer).void }
            attr_writer :expires_in_seconds

            # Replace the API key scope restrictions. Omit to leave scopes unchanged. An empty
            # array removes key restrictions (All permissions), subject to the owner's
            # effective permissions. Use ["api.all.read"] for read-only access. Scopes do not
            # change the owner's roles or grant administrative permissions.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :scopes

            sig { params(scopes: T::Array[String]).void }
            attr_writer :scopes

            # The monthly hard spend limit for this API key. Set to `null` to remove the
            # limit.
            sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit)) }
            attr_reader :spend_limit

            sig {
              params(
                spend_limit: T.nilable(OpenAI::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit::OrHash)
              )
                .void
            }
            attr_writer :spend_limit

            sig do
              params(

                project_id: String,

                api_key_id: String,

                expires_in_seconds: Integer,

                scopes: T::Array[String],

                spend_limit: T.nilable(OpenAI::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit::OrHash),

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              project_id:,

              api_key_id:,

              # Number of seconds from this request until the API key expires. Must comply with
              # the organization and project expiry policies. Expired keys cannot be updated.
              # Retrying resets the expiry relative to the new request. Omit to keep the current
              # expiration.
              expires_in_seconds: nil,

              # Replace the API key scope restrictions. Omit to leave scopes unchanged. An empty
              # array removes key restrictions (All permissions), subject to the owner's
              # effective permissions. Use ["api.all.read"] for read-only access. Scopes do not
              # change the owner's roles or grant administrative permissions.
              scopes: nil,

              # The monthly hard spend limit for this API key. Set to `null` to remove the
              # limit.
              spend_limit: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  project_id: String,
                  api_key_id: String,
                  expires_in_seconds: Integer,
                  scopes: T::Array[String],
                  spend_limit: T.nilable(OpenAI::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit),
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

            class SpendLimit < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit,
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

              # The monthly hard spend limit for this API key. Set to `null` to remove the
              # limit.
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
