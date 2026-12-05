# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Beta::Agents::HistoryStoresTest < OpenAI::Test::ResourceTest
  def test_create
    response = @openai.beta.agents.history_stores.create

    assert_pattern do
      response => OpenAI::Beta::Agents::HistoryStore
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          metadata: ^(OpenAI::Internal::Type::HashOf[String]) | nil,
          name: String | nil
        }
    end
  end

  def test_retrieve
    response = @openai.beta.agents.history_stores.retrieve("store_id")

    assert_pattern do
      response => OpenAI::Beta::Agents::HistoryStore
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          metadata: ^(OpenAI::Internal::Type::HashOf[String]) | nil,
          name: String | nil
        }
    end
  end

  def test_update
    response = @openai.beta.agents.history_stores.update("store_id")

    assert_pattern do
      response => OpenAI::Beta::Agents::HistoryStore
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          metadata: ^(OpenAI::Internal::Type::HashOf[String]) | nil,
          name: String | nil
        }
    end
  end

  def test_list
    response = @openai.beta.agents.history_stores.list

    assert_pattern do
      response => OpenAI::Internal::TokenPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Beta::Agents::HistoryStore
    end

    assert_pattern do
      row => {
          id: String,
          created_at: Integer,
          metadata: ^(OpenAI::Internal::Type::HashOf[String]) | nil,
          name: String | nil
        }
    end
  end

  def test_delete
    response = @openai.beta.agents.history_stores.delete("store_id")

    assert_pattern do
      response => OpenAI::Beta::Agents::HistoryStoreDeleted
    end

    assert_pattern do
      response => {
          id: String,
          deleted: OpenAI::Internal::Type::Boolean
        }
    end
  end
end
