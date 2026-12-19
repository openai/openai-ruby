# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          # @see OpenAI::Resources::Admin::Organization::Projects::APIKeyExpiryPolicy#retrieve
          class ProjectAPIKeyExpiryPolicy < OpenAI::Internal::Type::BaseModel
            # @!attribute effective_max_expiry_seconds
            #   The shortest configured limit and its source. Null when expiration is optional.
            #
            #   @return [OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds, nil]
            required(
              :effective_max_expiry_seconds,
              -> {
                OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds
              },
              nil?: true
            )

            # @!attribute max_expiry_seconds
            #   The project's saved limit in seconds, even if the organization sets a shorter
            #   limit. This value is null if the project has no limit or expiry policies are
            #   disabled.
            #
            #   @return [Integer, nil]
            required :max_expiry_seconds, Integer, nil?: true

            # @!attribute object
            #
            #   @return [Symbol, :"project.api_key_expiry_policy"]
            required :object, const: :"project.api_key_expiry_policy"

            # @!method initialize(effective_max_expiry_seconds:, max_expiry_seconds:, object: :"project.api_key_expiry_policy")
            #   @param effective_max_expiry_seconds [OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds, nil]
            #     The shortest configured limit and its source. Null when expiration is optional.
            #
            #   @param max_expiry_seconds [Integer, nil]
            #     The project's saved limit in seconds, even if the organization sets a shorter
            #     limit. This value is null if the project has no limit or expiry policies are
            #     disabled.
            #
            #   @param object [Symbol, :"project.api_key_expiry_policy"]

            # @see OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy#effective_max_expiry_seconds
            class EffectiveMaxExpirySeconds < OpenAI::Internal::Type::BaseModel
              # @!attribute source
              #   The scope that sets the effective limit. If the limits are equal, the source is
              #   `project`.
              #
              #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source]
              required(
                :source,
                enum: -> {
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source
                }
              )

              # @!attribute value
              #   A key must expire within this many seconds of creation or its latest expiration
              #   update. Changing the limit leaves existing expiration dates unchanged.
              #
              #   @return [Integer]
              required :value, Integer

              # @!method initialize(source:, value:)
              #   The shortest configured limit and its source. Null when expiration is optional.
              #
              #   @param source [Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source]
              #     The scope that sets the effective limit. If the limits are equal, the source is
              #     `project`.
              #
              #   @param value [Integer]
              #     A key must expire within this many seconds of creation or its latest expiration
              #     update. Changing the limit leaves existing expiration dates unchanged.

              # The scope that sets the effective limit. If the limits are equal, the source is
              # `project`.
              #
              # @see OpenAI::Models::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds#source
              module Source
                extend OpenAI::Internal::Type::Enum

                ORGANIZATION = :organization
                PROJECT = :project

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        ProjectAPIKeyExpiryPolicy = Projects::ProjectAPIKeyExpiryPolicy
      end
    end
  end
end
