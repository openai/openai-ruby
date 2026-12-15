# typed: strong

module OpenAI
  module Resources

    class Audio

      # Turn audio into text or text into audio.
      class Speech

        # Generates audio from the input text.
        #
        # Returns the audio file content, or a stream of audio events.
        #
        # The `tts-1`, `tts-1-hd`, `gpt-4o-mini-tts`, `gpt-4o-mini-tts-2025-03-20`, and
        # `gpt-4o-mini-tts-2025-12-15` models are deprecated and scheduled to shut down on
        # January 6, 2027. These examples use the existing Speech API; for new
        # integrations, migrate to `gpt-realtime-2.1-mini` through the
        # [Realtime API](https://developers.openai.com/api/docs/guides/realtime). See the
        # [deprecation schedule](https://developers.openai.com/api/docs/deprecations) for
        # migration details.
        sig {
          params(
            input: String,
            model: T.any(String, OpenAI::Audio::SpeechModel::OrSymbol),
            voice: T.any(
              String,
              OpenAI::Audio::SpeechCreateParams::Voice::OrSymbol,
              OpenAI::Audio::SpeechCreateParams::Voice::ID::OrHash
            ),
            instructions: String,
            response_format: OpenAI::Audio::SpeechCreateParams::ResponseFormat::OrSymbol,
            speed: Float,
            stream_format: OpenAI::Audio::SpeechCreateParams::StreamFormat::OrSymbol,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(T.all(StringIO, OpenAI::ResponseCarrier))
        }
        def create(
          # The text to generate audio for. The maximum length is 4096 characters.
          input:,
          # All Speech API models are deprecated and scheduled to shut down on January 6,
          # 2027. Use `gpt-4o-mini-tts` only for existing integrations. For new
          # integrations, use `gpt-realtime-2.1-mini` on the
          # [Realtime API](https://developers.openai.com/api/docs/guides/realtime).
          model:,
          # The voice to use when generating the audio. Supported built-in voices are
          # `alloy`, `ash`, `ballad`, `coral`, `echo`, `fable`, `onyx`, `nova`, `sage`,
          # `shimmer`, `verse`, `marin`, and `cedar`. You may also provide a custom voice
          # object with an `id`, for example `{ "id": "voice_1234" }`. Previews of the
          # voices are available in the
          # [Text to speech guide](https://developers.openai.com/api/docs/guides/text-to-speech#voice-options).
          # Custom voices must be created from audio samples. Voices created from text
          # prompts are supported only in Live.
          voice:,
          # Control the voice of your generated audio with additional instructions. Does not
          # work with `tts-1` or `tts-1-hd`.
          instructions: nil,
          # The format to audio in. Supported formats are `mp3`, `opus`, `aac`, `flac`,
          # `wav`, and `pcm`.
          response_format: nil,
          # The speed of the generated audio. Select a value from `0.25` to `4.0`. `1.0` is
          # the default.
          speed: nil,
          # The format to stream the audio in. Supported formats are `sse` and `audio`.
          # `sse` is not supported for `tts-1` or `tts-1-hd`.
          stream_format: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: OpenAI::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end

    end

  end
end
