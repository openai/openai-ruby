# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Beta::Agents::HistoryStores::SessionsTest < OpenAI::Test::ResourceTest
  def test_list
    response = @openai.beta.agents.history_stores.sessions.list("store_id")

    assert_pattern do
      response => OpenAI::Internal::TokenPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Beta::AgentSession
    end

    assert_pattern do
      row => {
          id: String,
          agent: OpenAI::Beta::AgentSession::Agent,
          created_at: Integer,
          environment: OpenAI::Beta::Environment,
          error: String | nil,
          last_active_at: Integer,
          metadata: ^(OpenAI::Internal::Type::HashOf[String]),
          object: Symbol,
          required_actions: ^(OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentSession::RequiredAction]),
          spend_control: OpenAI::Beta::AgentSession::SpendControl,
          status: OpenAI::Beta::AgentSession::Status,
          usage: OpenAI::Beta::TokenUsage | nil,
          vault_ids: ^(OpenAI::Internal::Type::ArrayOf[String]),
          expires_after: OpenAI::Beta::AgentSessionExpiration | nil,
          outcome: OpenAI::Beta::AgentSession::Outcome | nil,
          prompt_cache_options: OpenAI::Beta::AgentSession::PromptCacheOptions | nil,
          review: OpenAI::Beta::AgentSession::Review | nil
        }
    end
  end
end
