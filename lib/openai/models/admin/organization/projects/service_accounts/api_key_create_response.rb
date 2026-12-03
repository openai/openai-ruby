# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module ServiceAccounts
            # @see OpenAI::Resources::Admin::Organization::Projects::ServiceAccounts::APIKeys#create
            class APIKeyCreateResponse < OpenAI::Internal::Type::BaseModel
              # @!attribute id
              #   The identifier of the API key.
              #
              #   @return [String]
              required :id, String

              # @!attribute created_at
              #   The Unix timestamp (in seconds) when the API key was created.
              #
              #   @return [Integer]
              required :created_at, Integer

              # @!attribute name
              #   The name of the API key.
              #
              #   @return [String]
              required :name, String

              # @!attribute object
              #   The object type, which is always `organization.project.service_account.api_key`
              #
              #   @return [Symbol, :"organization.project.service_account.api_key"]
              required :object, const: :"organization.project.service_account.api_key"

              # @!attribute value
              #   The unredacted API key value.
              #
              #   @return [String]
              required :value, String

              # @!attribute expires_at
              #   The Unix timestamp (in seconds) when the API key expires, or null if it does not
              #   expire.
              #
              #   @return [Integer, nil]
              optional :expires_at, Integer, nil?: true

              # @!attribute spend_limit
              #   The hard spend limit for this API key, or null if no limit is configured.
              #
              #   @return [OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit, nil]
              optional :spend_limit, -> { OpenAI::Admin::Organization::ProjectAPIKeySpendLimit }, nil?: true

              # @!method initialize(id:, created_at:, name:, value:, expires_at: nil, spend_limit: nil, object: :"organization.project.service_account.api_key")
              #   @param id [String]
              #     The identifier of the API key.
              #
              #   @param created_at [Integer]
              #     The Unix timestamp (in seconds) when the API key was created.
              #
              #   @param name [String]
              #     The name of the API key.
              #
              #   @param value [String]
              #     The unredacted API key value.
              #
              #   @param expires_at [Integer, nil]
              #     The Unix timestamp (in seconds) when the API key expires, or null if it does not
              #     expire.
              #
              #   @param spend_limit [OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit, nil]
              #     The hard spend limit for this API key, or null if no limit is configured.
              #
              #   @param object [Symbol, :"organization.project.service_account.api_key"]
              #     The object type, which is always `organization.project.service_account.api_key`
            end
          end
        end
      end
    end
  end
end
