# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::ProjectsTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.admin.organization.projects.create(name: "name")

    assert_pattern do
      response => OpenAI::Admin::Organization::Project
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          object: Symbol,
          access_programs: OpenAI::Admin::Organization::Project::AccessPrograms | nil,
          archived_at: Integer | nil,
          external_key_id: String | nil,
          name: String | nil,
          residency: OpenAI::Admin::Organization::ProjectResidency | nil,
          status: String | nil
        }
    end
  end

  def test_retrieve
    response = @openai.admin.organization.projects.retrieve("project_id")

    assert_pattern do
      response => OpenAI::Admin::Organization::Project
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          object: Symbol,
          access_programs: OpenAI::Admin::Organization::Project::AccessPrograms | nil,
          archived_at: Integer | nil,
          external_key_id: String | nil,
          name: String | nil,
          residency: OpenAI::Admin::Organization::ProjectResidency | nil,
          status: String | nil
        }
    end
  end

  def test_update
    response = @openai.admin.organization.projects.update("project_id")

    assert_pattern do
      response => OpenAI::Admin::Organization::Project
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          object: Symbol,
          access_programs: OpenAI::Admin::Organization::Project::AccessPrograms | nil,
          archived_at: Integer | nil,
          external_key_id: String | nil,
          name: String | nil,
          residency: OpenAI::Admin::Organization::ProjectResidency | nil,
          status: String | nil
        }
    end
  end

  def test_list
    response = @openai.admin.organization.projects.list

    assert_pattern do
      response => OpenAI::Internal::ConversationCursorPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Admin::Organization::Project
    end

    assert_pattern do
      row => {
          id: String,
          created_at: Integer,
          object: Symbol,
          access_programs: OpenAI::Admin::Organization::Project::AccessPrograms | nil,
          archived_at: Integer | nil,
          external_key_id: String | nil,
          name: String | nil,
          residency: OpenAI::Admin::Organization::ProjectResidency | nil,
          status: String | nil
        }
    end
  end

  def test_archive
    response = @openai.admin.organization.projects.archive("project_id")

    assert_pattern do
      response => OpenAI::Admin::Organization::Project
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          object: Symbol,
          access_programs: OpenAI::Admin::Organization::Project::AccessPrograms | nil,
          archived_at: Integer | nil,
          external_key_id: String | nil,
          name: String | nil,
          residency: OpenAI::Admin::Organization::ProjectResidency | nil,
          status: String | nil
        }
    end
  end
end
