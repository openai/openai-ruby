# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          # @see OpenAI::Resources::Admin::Organization::Projects::TextWatermarking#retrieve
          class ProjectTextWatermarking < OpenAI::Internal::Type::BaseModel
            # @!attribute enabled_model_ids
            #
            #   @return [Array<String>]
            required :enabled_model_ids, OpenAI::Internal::Type::ArrayOf[String]

            # @!attribute object
            #
            #   @return [Symbol, :"project.text_watermarking"]
            required :object, const: :"project.text_watermarking"

            # @!attribute source
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectTextWatermarking::Source]
            required :source, enum: -> { OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source }

            # @!method initialize(enabled_model_ids:, source:, object: :"project.text_watermarking")
            #   @param enabled_model_ids [Array<String>]
            #   @param source [Symbol, OpenAI::Models::Admin::Organization::Projects::ProjectTextWatermarking::Source]
            #   @param object [Symbol, :"project.text_watermarking"]

            # @see OpenAI::Models::Admin::Organization::Projects::ProjectTextWatermarking#source
            module Source
              extend OpenAI::Internal::Type::Enum

              ORGANIZATION_DEFAULT = :organization_default
              PROJECT_OVERRIDE = :project_override

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        ProjectTextWatermarking = Projects::ProjectTextWatermarking
      end
    end
  end
end
