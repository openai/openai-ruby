# typed: strong

module OpenAI
  module Resources

    class Audio

      # Turn audio into text or text into audio.
      class Translations

        # Translates audio into English.
        #
        # This endpoint supports only `whisper-1`. The endpoint and model are deprecated
        # and scheduled to shut down on February 26, 2027. Migrate to
        # `/v1/realtime/translations` with `gpt-realtime-translate` for streaming
        # translation. This requires a separate integration. See the
        # [deprecation schedule](https://developers.openai.com/api/docs/deprecations) for
        # details.
        sig {
          params(
            file: OpenAI::Internal::FileInput,
            model: T.any(String, OpenAI::AudioModel::OrSymbol),
            prompt: String,
            response_format: OpenAI::Audio::TranslationCreateParams::ResponseFormat::OrSymbol,
            temperature: Float,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Models::Audio::TranslationCreateResponse::Variants)
        }
        def create(
          # The audio file object (not file name) translate, in one of these formats: flac,
          # mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm. The request must include enough
          # format metadata for the file to be identified. We recommend an extension-bearing
          # filename and an appropriate content type.
          #
          # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
          # metadata. Use `OpenAI::FilePart` when you need to override the filename or
          # content type.
          file:,
          # This legacy endpoint accepts only `whisper-1` and is scheduled to shut down on
          # February 26, 2027. For streaming translation, use `gpt-realtime-translate` on
          # `/v1/realtime/translations`.
          model:,
          # An optional text to guide the model's style or continue a previous audio
          # segment. The
          # [prompt](https://developers.openai.com/api/docs/guides/speech-to-text#prompting)
          # should be in English.
          prompt: nil,
          # The format of the output, in one of these options: `json`, `text`, `srt`,
          # `verbose_json`, or `vtt`.
          response_format: nil,
          # The sampling temperature, between 0 and 1. Higher values like 0.8 will make the
          # output more random, while lower values like 0.2 will make it more focused and
          # deterministic. If set to 0, the model will use
          # [log probability](https://en.wikipedia.org/wiki/Log_probability) to
          # automatically increase the temperature until certain thresholds are hit.
          temperature: nil,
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
