# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::TextWatermarkingTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.text_watermarking.retrieve

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationTextWatermarking
    end

    assert_pattern do
      response => {
          enabled_model_ids: ^(OpenAI::Internal::Type::ArrayOf[String]),
          object: Symbol
        }
    end
  end

  def test_update
    response = @openai.admin.organization.text_watermarking.update

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationTextWatermarking
    end

    assert_pattern do
      response => {
          enabled_model_ids: ^(OpenAI::Internal::Type::ArrayOf[String]),
          object: Symbol
        }
    end
  end
end
