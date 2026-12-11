# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          # @see OpenAI::Resources::Admin::Organization::Projects::TextWatermarking#update
          class TextWatermarkingUpdateParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute project_id
            #
            #   @return [String]
            required :project_id, String

            # @!attribute enabled_model_ids
            #   Replace the selected model IDs. An empty list disables watermarking. Accepts at
            #   most 100 distinct model IDs; duplicates are ignored.
            #
            #   @return [Array<String>, nil]
            optional :enabled_model_ids, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute source
            #   Use organization_default to restore inheritance without enabled_model_ids. Use
            #   project_override with enabled_model_ids to create an override. A model list
            #   without source also creates an override.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source, nil]
            optional :source, enum: -> { OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source }

            # @!method initialize(project_id:, enabled_model_ids: nil, source: nil, request_options: {})
            #   @param project_id [String]
            #
            #   @param enabled_model_ids [Array<String>]
            #     Replace the selected model IDs. An empty list disables watermarking. Accepts at
            #     most 100 distinct model IDs; duplicates are ignored.
            #
            #   @param source [Symbol, OpenAI::Models::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source]
            #     Use organization_default to restore inheritance without enabled_model_ids. Use
            #     project_override with enabled_model_ids to create an override. A model list
            #     without source also creates an override.
            #
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

            # Use organization_default to restore inheritance without enabled_model_ids. Use
            # project_override with enabled_model_ids to create an override. A model list
            # without source also creates an override.
            module Source
              extend OpenAI::Internal::Type::Enum

              ORGANIZATION_DEFAULT = :organization_default
              PROJECT_OVERRIDE = :project_override

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
