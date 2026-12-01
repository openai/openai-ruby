# frozen_string_literal: true

require_relative "test_helper"
require "openai/helpers/local_audio"

class OpenAI::Test::AudioRecordAndPlayExampleTest < Minitest::Test
  extend Minitest::Serial

  def test_prints_transcription_and_rewinds_the_recording_for_playback
    clip = OpenAI::FilePart.new(StringIO.new("synthetic recording"), filename: "audio.wav", content_type: "audio/wav")
    transcriptions = Object.new
    transcriptions.define_singleton_method(:create) do |model:, file:|
      raise "wrong recording" unless file.equal?(clip)
      raise "wrong model" unless model == "gpt-transcribe"
      file.content.read
      OpenAI::Audio::Transcription.new(text: "local audio test")
    end

    audio = Struct.new(:transcriptions).new(transcriptions)
    client = Struct.new(:audio).new(audio)
    played = nil
    playback = -> (source, timeout:) do
      assert_equal(30, timeout)
      played = source.content.read
    end

    stdout, stderr = capture_io do
      OpenAI::Client.stub(:new, client) do
        OpenAI::LocalAudio.stub(:record, clip) do
          OpenAI::LocalAudio.stub(:play, playback) do
            load(File.expand_path("../../examples/audio/record_and_play.rb", __dir__), true)
          end
        end
      end
    end

    assert_equal("local audio test\n", stdout)
    assert_empty(stderr)
    assert_equal("synthetic recording", played)
  end
end
