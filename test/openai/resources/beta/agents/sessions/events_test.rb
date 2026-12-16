# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Beta::Agents::Sessions::EventsTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.beta.agents.sessions.events.create(
      "session_id",
      events: [
        {
          outcome: {input: "string", max_iterations: 0, model: "model"},
          type: :"agent.session.input.set_outcome"
        }
      ]
    )

    assert_pattern do
      response => nil
    end
  end
end
