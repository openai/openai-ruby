# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          # @see OpenAI::Resources::Admin::Organization::Projects::APIKeys#retrieve
          class APIKeyRetrieveParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute project_id
            #
            #   @return [String]
            required :project_id, String

            # @!attribute api_key_id
            #
            #   @return [String]
            required :api_key_id, String

            # @!attribute include_disabled
            #   Allow retrieval of disabled or revoked keys with retained owner and redacted
            #   metadata. Also returns active keys whose owners have lost project access; their
            #   `owner_project_access` is `inactive`. Defaults to `false`, preserving existing
            #   not-found responses.
            #
            #   @return [Boolean, nil]
            optional :include_disabled, OpenAI::Internal::Type::Boolean

            # @!method initialize(project_id:, api_key_id:, include_disabled: nil, request_options: {})
            #   @param project_id [String]
            #
            #   @param api_key_id [String]
            #
            #   @param include_disabled [Boolean]
            #     Allow retrieval of disabled or revoked keys with retained owner and redacted
            #     metadata. Also returns active keys whose owners have lost project access; their
            #     `owner_project_access` is `inactive`. Defaults to `false`, preserving existing
            #     not-found responses.
            #
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
