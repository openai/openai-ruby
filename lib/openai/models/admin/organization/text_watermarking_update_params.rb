# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::TextWatermarking#update
        class TextWatermarkingUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute enabled_model_ids
          #   Replace the selected model IDs. An empty list disables watermarking. Accepts at
          #   most 100 distinct model IDs; duplicates are ignored.
          #
          #   @return [Array<String>, nil]
          optional :enabled_model_ids, OpenAI::Internal::Type::ArrayOf[String]

          # @!method initialize(enabled_model_ids: nil, request_options: {})
          #   @param enabled_model_ids [Array<String>]
          #     Replace the selected model IDs. An empty list disables watermarking. Accepts at
          #     most 100 distinct model IDs; duplicates are ignored.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
