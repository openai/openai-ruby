# frozen_string_literal: true

require_relative "../../test_helper"

class OpenAI::Test::Resources::Admin::OrganizationTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.retrieve

    assert_pattern do
      response => OpenAI::Admin::OrganizationProfile
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          description: String | nil,
          name: String | nil,
          object: Symbol,
          personal: OpenAI::Internal::Type::Boolean,
          title: String | nil
        }
    end
  end

  def test_update_required_params
    response = @openai.admin.organization.update(title: "x")

    assert_pattern do
      response => OpenAI::Admin::OrganizationProfile
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          description: String | nil,
          name: String | nil,
          object: Symbol,
          personal: OpenAI::Internal::Type::Boolean,
          title: String | nil
        }
    end
  end
end
