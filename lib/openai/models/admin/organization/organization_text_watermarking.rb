# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::TextWatermarking#retrieve
        class OrganizationTextWatermarking < OpenAI::Internal::Type::BaseModel
          # @!attribute enabled_model_ids
          #
          #   @return [Array<String>]
          required :enabled_model_ids, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute object
          #
          #   @return [Symbol, :"organization.text_watermarking"]
          required :object, const: :"organization.text_watermarking"

          # @!method initialize(enabled_model_ids:, object: :"organization.text_watermarking")
          #   @param enabled_model_ids [Array<String>]
          #   @param object [Symbol, :"organization.text_watermarking"]
        end
      end

      OrganizationTextWatermarking = Organization::OrganizationTextWatermarking
    end
  end
end
