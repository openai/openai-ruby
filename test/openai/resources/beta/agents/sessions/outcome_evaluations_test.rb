# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Beta::Agents::Sessions::OutcomeEvaluationsTest < OpenAI::Test::ResourceTest
  def test_retrieve_required_params
    response = @openai.beta.agents.sessions.outcome_evaluations.retrieve(
      "evaluation_id",
      session_id: "session_id",
      outcome_id: "outcome_id"
    )

    assert_pattern do
      response => OpenAI::Beta::Agents::Sessions::OutcomeEvaluation
    end

    assert_pattern do
      response => {
          id: String,
          error: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error | nil,
          feedback: String | nil,
          iteration: Integer,
          outcome_id: String,
          session_id: String,
          status: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status,
          turn_id: String,
          usage: OpenAI::Beta::TokenUsage | nil,
          verdict: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict | nil
        }
    end
  end

  def test_list_required_params
    response = @openai.beta.agents.sessions.outcome_evaluations.list("outcome_id", session_id: "session_id")

    assert_pattern do
      response => OpenAI::Internal::CursorPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Beta::Agents::Sessions::OutcomeEvaluation
    end

    assert_pattern do
      row => {
          id: String,
          error: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error | nil,
          feedback: String | nil,
          iteration: Integer,
          outcome_id: String,
          session_id: String,
          status: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status,
          turn_id: String,
          usage: OpenAI::Beta::TokenUsage | nil,
          verdict: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict | nil
        }
    end
  end
end
