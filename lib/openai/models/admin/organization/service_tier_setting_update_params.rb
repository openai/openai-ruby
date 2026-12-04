# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::ServiceTierSettings#update
        class ServiceTierSettingUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute enabled_tiers
          #   Additional service tiers that requests in this organization can use. Use `"all"`
          #   to allow current and future tiers, or `[]` to allow only Standard. Project
          #   settings and tier eligibility still apply.
          #
          #   @return [Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>]
          required(
            :enabled_tiers,
            union: -> { OpenAI::Admin::Organization::ServiceTierSettingUpdateParams::EnabledTiers }
          )

          # @!method initialize(enabled_tiers:, request_options: {})
          #   @param enabled_tiers [Symbol, :all, Array<Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier>]
          #     Additional service tiers that requests in this organization can use. Use `"all"`
          #     to allow current and future tiers, or `[]` to allow only Standard. Project
          #     settings and tier eligibility still apply.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          # Additional service tiers that requests in this organization can use. Use `"all"`
          # to allow current and future tiers, or `[]` to allow only Standard. Project
          # settings and tier eligibility still apply.
          module EnabledTiers
            extend OpenAI::Internal::Type::Union

            variant const: :all

            variant(
              -> {
                OpenAI::Models::Admin::Organization::ServiceTierSettingUpdateParams::EnabledTiers::ProjectOptionalServiceTierArray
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
    end
  end
end
