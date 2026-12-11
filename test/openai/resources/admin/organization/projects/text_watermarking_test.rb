# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::Projects::TextWatermarkingTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.projects.text_watermarking.retrieve("proj_123")

    assert_pattern do
      response => OpenAI::Admin::Organization::Projects::ProjectTextWatermarking
    end

    assert_pattern do
      response => {
          enabled_model_ids: ^(OpenAI::Internal::Type::ArrayOf[String]),
          object: Symbol,
          source: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source
        }
    end
  end

  def test_update
    response = @openai.admin.organization.projects.text_watermarking.update(
      "proj_123",
      enabled_model_ids: ["model-id"],
      source: "project_override"
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::Projects::ProjectTextWatermarking
    end

    assert_pattern do
      response => {
          enabled_model_ids: ^(OpenAI::Internal::Type::ArrayOf[String]),
          object: Symbol,
          source: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source
        }
    end
  end
end
