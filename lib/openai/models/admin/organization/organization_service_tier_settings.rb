# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::ServiceTierSettings#retrieve
        class OrganizationServiceTierSettings < OpenAI::Internal::Type::BaseModel
          # @!attribute enabled_tiers
          #   Additional service tiers that requests in this organization can use. Use `"all"`
          #   to allow current and future tiers, or `[]` to allow only Standard. Project
          #   settings and tier eligibility still apply.
          #
          #   @return [Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>]
          required(
            :enabled_tiers,
            union: -> { OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers }
          )

          # @!attribute object
          #
          #   @return [Symbol, :"organization.service_tier_settings"]
          required :object, const: :"organization.service_tier_settings"

          # @!method initialize(enabled_tiers:, object: :"organization.service_tier_settings")
          #   @param enabled_tiers [Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>]
          #     Additional service tiers that requests in this organization can use. Use `"all"`
          #     to allow current and future tiers, or `[]` to allow only Standard. Project
          #     settings and tier eligibility still apply.
          #
          #   @param object [Symbol, :"organization.service_tier_settings"]

          # Additional service tiers that requests in this organization can use. Use `"all"`
          # to allow current and future tiers, or `[]` to allow only Standard. Project
          # settings and tier eligibility still apply.
          #
          # @see OpenAI::Models::Admin::Organization::OrganizationServiceTierSettings#enabled_tiers
          module EnabledTiers
            extend OpenAI::Internal::Type::Union

            variant const: :all

            variant(
              -> {
                OpenAI::Models::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers::ProjectOptionalServiceTierArray
              }
            )

            # @!method self.variants
            #   @return [Array(Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>)]

            # @type [OpenAI::Internal::Type::Converter]
            ProjectOptionalServiceTierArray = OpenAI::Internal::Type::ArrayOf[
              enum: -> { OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier }
            ]
          end
        end
      end

      OrganizationServiceTierSettings = Organization::OrganizationServiceTierSettings
    end
  end
end
