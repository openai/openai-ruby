#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strict

require "openai"
require "openai/helpers/local_audio"

# Running this example explicitly records five seconds from the selected local
# microphone and sends that recording to OpenAI. FFmpeg and FFplay are required.
TRANSCRIPTION_MODEL = "gpt-transcribe"

client = OpenAI::Client.new
clip = OpenAI::LocalAudio.record(duration: 5, timeout: 10)
transcription = client.audio.transcriptions.create(model: TRANSCRIPTION_MODEL, file: clip)
puts(transcription.is_a?(StringIO) ? transcription.read : transcription.text)
audio = clip.content
audio.rewind if audio.is_a?(IO) || audio.is_a?(StringIO)
OpenAI::LocalAudio.play(clip, timeout: 30)
