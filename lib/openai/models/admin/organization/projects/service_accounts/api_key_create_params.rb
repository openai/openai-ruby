# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module ServiceAccounts
            # @see OpenAI::Resources::Admin::Organization::Projects::ServiceAccounts::APIKeys#create
            class APIKeyCreateParams < OpenAI::Internal::Type::BaseModel
              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              # @!attribute project_id
              #   The ID of the project.
              #
              #   @return [String]
              required :project_id, String

              # @!attribute service_account_id
              #   The ID of the service account.
              #
              #   @return [String]
              required :service_account_id, String

              # @!attribute expires_in_seconds
              #   Number of seconds until the API key expires.
              #
              #   @return [Integer, nil]
              optional :expires_in_seconds, Integer, nil?: true

              # @!attribute name
              #   API key name.
              #
              #   @return [String, nil]
              optional :name, String

              # @!attribute scopes
              #   API key scopes.
              #
              #   @return [Array<String>, nil]
              optional :scopes, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute spend_limit
              #   The monthly hard spend limit for the new API key.
              #
              #   @return [OpenAI::Models::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit, nil]
              optional(
                :spend_limit,
                -> {
                  OpenAI::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit
                },
                nil?: true
              )

              # @!method initialize(project_id:, service_account_id:, expires_in_seconds: nil, name: nil, scopes: nil, spend_limit: nil, request_options: {})
              #   @param project_id [String]
              #     The ID of the project.
              #
              #   @param service_account_id [String]
              #     The ID of the service account.
              #
              #   @param expires_in_seconds [Integer, nil]
              #     Number of seconds until the API key expires.
              #
              #   @param name [String]
              #     API key name.
              #
              #   @param scopes [Array<String>]
              #     API key scopes.
              #
              #   @param spend_limit [OpenAI::Models::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateParams::SpendLimit, nil]
              #     The monthly hard spend limit for the new API key.
              #
              #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

              class SpendLimit < OpenAI::Internal::Type::BaseModel
                # @!attribute currency
                #   The currency for the threshold amount. Currently, only `USD` is supported.
                #
                #   @return [Symbol, :USD]
                required :currency, const: :USD

                # @!attribute interval
                #   The time interval for evaluating spend against the threshold. Currently, only
                #   `month` is supported.
                #
                #   @return [Symbol, :month]
                required :interval, const: :month

                # @!attribute threshold_amount
                #   The monthly hard spend limit amount, in USD cents.
                #
                #   @return [Integer]
                required :threshold_amount, Integer

                # @!method initialize(threshold_amount:, currency: :USD, interval: :month)
                #   The monthly hard spend limit for the new API key.
                #
                #   @param threshold_amount [Integer]
                #     The monthly hard spend limit amount, in USD cents.
                #
                #   @param currency [Symbol, :USD]
                #     The currency for the threshold amount. Currently, only `USD` is supported.
                #
                #   @param interval [Symbol, :month]
                #     The time interval for evaluating spend against the threshold. Currently, only
                #     `month` is supported.
              end
            end
          end
        end
      end
    end
  end
end
