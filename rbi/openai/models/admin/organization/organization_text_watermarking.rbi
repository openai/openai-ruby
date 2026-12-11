# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationTextWatermarking = Organization::OrganizationTextWatermarking

      module Organization

        class OrganizationTextWatermarking < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationTextWatermarking,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(T::Array[String]) }
          attr_accessor :enabled_model_ids

          sig { returns(Symbol) }
          attr_accessor :object

          sig do
            params(

              enabled_model_ids: T::Array[String],

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            enabled_model_ids:,

            object: :"organization.text_watermarking"
          )
          end

          sig do
            override.returns(
              {enabled_model_ids: T::Array[String], object: Symbol}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
