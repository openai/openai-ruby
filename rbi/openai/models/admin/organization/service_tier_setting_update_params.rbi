# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class ServiceTierSettingUpdateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::ServiceTierSettingUpdateParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Additional service tiers that requests in this organization can use. Use `"all"`
          # to allow current and future tiers, or `[]` to allow only Standard. Project
          # settings and tier eligibility still apply.
          sig {
            returns(
              T.any(Symbol, T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::OrSymbol])
            )
          }
          attr_accessor :enabled_tiers

          sig do
            params(

              enabled_tiers: T.any(
                Symbol,
                T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::OrSymbol]
              ),

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Additional service tiers that requests in this organization can use. Use `"all"`
            # to allow current and future tiers, or `[]` to allow only Standard. Project
            # settings and tier eligibility still apply.
            enabled_tiers:,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                enabled_tiers: T.any(
                  Symbol,
                  T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::OrSymbol]
                ),
                request_options: OpenAI::RequestOptions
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
                T::Array[OpenAI::Admin::Organization::ServiceTierSettingUpdateParams::EnabledTiers::Variants]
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
