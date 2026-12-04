# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationServiceTierSettings = Organization::OrganizationServiceTierSettings

      module Organization

        class OrganizationServiceTierSettings < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationServiceTierSettings,
              OpenAI::Internal::AnyHash
            )
          end

          # Additional service tiers that requests in this organization can use. Use `"all"`
          # to allow current and future tiers, or `[]` to allow only Standard. Project
          # settings and tier eligibility still apply.
          sig { returns(OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers::Variants) }
          attr_accessor :enabled_tiers

          sig { returns(Symbol) }
          attr_accessor :object

          sig do
            params(

              enabled_tiers: T.any(
                Symbol,
                T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::OrSymbol]
              ),

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Additional service tiers that requests in this organization can use. Use `"all"`
            # to allow current and future tiers, or `[]` to allow only Standard. Project
            # settings and tier eligibility still apply.
            enabled_tiers:,

            object: :"organization.service_tier_settings"
          )
          end

          sig do
            override.returns(
              {
                enabled_tiers: OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers::Variants,
                object: Symbol
              }
            )
          end
          def to_hash
          end

          # Additional service tiers that requests in this organization can use. Use `"all"`
          # to allow current and future tiers, or `[]` to allow only Standard. Project
          # settings and tier eligibility still apply.
          module EnabledTiers
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(Symbol, T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::TaggedSymbol])
            }

            sig {
              override.returns(
                T::Array[OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers::Variants]
              )
            }
            def self.variants
            end

            ProjectOptionalServiceTierArray = T.let(
              OpenAI::Internal::Type::ArrayOf[
                enum: -> { OpenAI::Models::Admin::Organization::Projects::ProjectOptionalServiceTier }
              ],
              OpenAI::Internal::Type::Converter
            )

          end

        end

      end

    end

  end
end
