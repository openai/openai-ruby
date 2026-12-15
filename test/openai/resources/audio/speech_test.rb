# frozen_string_literal: true

require_relative "../../test_helper"

class OpenAI::Test::Resources::Audio::SpeechTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.audio.speech.create(input: "input", model: :"gpt-4o-mini-tts", voice: :ash)

    assert_pattern do
      response => StringIO
    end
  end
end
