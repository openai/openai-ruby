# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Beta::Agents::MemoryStores::NotesTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.beta.agents.memory_stores.notes.create("store_id", content: "content", path: "path")

    assert_pattern do
      response => OpenAI::Beta::Agents::MemoryStores::MemoryNote
    end

    assert_pattern do
      response => {
          id: String,
          content: String,
          created_at: Integer,
          path: String,
          revision: Integer,
          updated_at: Integer
        }
    end
  end

  def test_retrieve_required_params
    response = @openai.beta.agents.memory_stores.notes.retrieve("note_id", store_id: "store_id")

    assert_pattern do
      response => OpenAI::Beta::Agents::MemoryStores::MemoryNote
    end

    assert_pattern do
      response => {
          id: String,
          content: String,
          created_at: Integer,
          path: String,
          revision: Integer,
          updated_at: Integer
        }
    end
  end

  def test_update_required_params
    response = @openai.beta.agents.memory_stores.notes.update(
      "note_id",
      store_id: "store_id",
      content: "content",
      expected_revision: 0
    )

    assert_pattern do
      response => OpenAI::Beta::Agents::MemoryStores::MemoryNote
    end

    assert_pattern do
      response => {
          id: String,
          content: String,
          created_at: Integer,
          path: String,
          revision: Integer,
          updated_at: Integer
        }
    end
  end

  def test_list
    response = @openai.beta.agents.memory_stores.notes.list("store_id")

    assert_pattern do
      response => OpenAI::Internal::CursorPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Beta::Agents::MemoryStores::MemoryNoteMetadata
    end

    assert_pattern do
      row => {
          id: String,
          created_at: Integer,
          path: String,
          revision: Integer,
          updated_at: Integer
        }
    end
  end

  def test_delete_required_params
    response = @openai.beta.agents.memory_stores.notes.delete("note_id", store_id: "store_id", expected_revision: 0)

    assert_pattern do
      response => OpenAI::Beta::Agents::MemoryStores::MemoryNoteDeleted
    end

    assert_pattern do
      response => {
          id: String,
          deleted: OpenAI::Internal::Type::Boolean
        }
    end
  end
end
