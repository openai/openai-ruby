# typed: strong

module OpenAI
  module Resources

    class Audio

      # Turn audio into text or text into audio.
      class Transcriptions

        # See {OpenAI::Resources::Audio::Transcriptions#create_streaming} for streaming
        # counterpart.
        #
        # Transcribes audio into the input language. Use `gpt-transcribe` for files. The
        # legacy models used for diarization and timestamp examples are scheduled to
        # [shut down on February 26, 2027](https://developers.openai.com/api/docs/deprecations).
        # These formats require the indicated legacy models.
        #
        # Returns a transcription object in `json`, `diarized_json`, or `verbose_json`
        # format, plain text in `text`, `srt`, or `vtt` format, or a stream of transcript
        # events. Supported formats depend on the model.
        sig {
          params(
            file: OpenAI::Internal::FileInput,
            model: T.any(String, OpenAI::AudioModel::OrSymbol),
            chunking_strategy: T.nilable(
              T.any(Symbol, OpenAI::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig::OrHash)
            ),
            include: T::Array[OpenAI::Audio::TranscriptionInclude::OrSymbol],
            keywords: T::Array[String],
            known_speaker_names: T::Array[String],
            known_speaker_references: T::Array[String],
            language: String,
            languages: T::Array[String],
            prompt: String,
            response_format: OpenAI::AudioResponseFormat::OrSymbol,
            temperature: Float,
            timestamp_granularities: T::Array[OpenAI::Audio::TranscriptionCreateParams::TimestampGranularity::OrSymbol],
            stream: T.noreturn,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Models::Audio::TranscriptionCreateResponse::Variants)
        }
        def create(
          # The audio file object (not file name) to transcribe, in one of these formats:
          # flac, mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm. The request must include
          # enough format metadata for the file to be identified. We recommend an
          # extension-bearing filename and an appropriate content type.
          #
          # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
          # metadata. Use `OpenAI::FilePart` when you need to override the filename or
          # content type.
          file:,
          # Use `gpt-transcribe` for
          # [file transcription](https://developers.openai.com/api/docs/guides/transcription).
          # For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`. For
          # word or segment timestamps, `whisper-1` requires `verbose_json`. Both legacy
          # models are scheduled to shut down on February 26, 2027.
          model:,
          # Controls how the audio is cut into chunks. When set to `"auto"`, the server
          # first normalizes loudness and then uses voice activity detection (VAD) to choose
          # boundaries. `server_vad` object can be provided to tweak VAD detection
          # parameters manually. If unset, the audio is transcribed as a single block.
          # Required when using `gpt-4o-transcribe-diarize` for inputs longer than 30
          # seconds.
          chunking_strategy: nil,
          # Include `logprobs` to return token log probabilities with
          # `response_format=json`. Supported by `gpt-transcribe` and the legacy
          # `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models, including
          # `gpt-4o-mini-transcribe-2025-12-15`. Diarization does not support this option.
          include: nil,
          # Words or phrases to guide transcription of the input audio. Supported by
          # `gpt-transcribe`.
          keywords: nil,
          # Optional list of speaker names that correspond to the audio samples provided in
          # `known_speaker_references[]`. Each entry should be a short identifier (for
          # example `customer` or `agent`). Up to 4 speakers are supported.
          known_speaker_names: nil,
          # Optional list of audio samples (as
          # [data URLs](https://developer.mozilla.org/en-US/docs/Web/HTTP/Basics_of_HTTP/Data_URLs))
          # that contain known speaker references matching `known_speaker_names[]`. Each
          # sample must be between 2 and 10 seconds, and can use any of the same input audio
          # formats supported by `file`.
          known_speaker_references: nil,
          # The language of the input audio in
          # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format for
          # models that accept a single language hint. For `gpt-transcribe`, use `languages`
          # instead. Do not send both fields.
          language: nil,
          # Possible languages of the input audio, in
          # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
          # Supported by `gpt-transcribe`.
          languages: nil,
          # An optional text to guide the model's style or continue a previous audio
          # segment. The
          # [prompt](https://developers.openai.com/api/docs/guides/speech-to-text#prompting)
          # should match the audio language. This field is not supported when using
          # `gpt-4o-transcribe-diarize`.
          prompt: nil,
          # Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
          # `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
          # and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
          # support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
          # `diarized_json`. Only `diarized_json` returns speaker annotations.
          response_format: nil,
          # The sampling temperature, between 0 and 1. Higher values like 0.8 will make the
          # output more random, while lower values like 0.2 will make it more focused and
          # deterministic. If set to 0, the model will use
          # [log probability](https://en.wikipedia.org/wiki/Log_probability) to
          # automatically increase the temperature until certain thresholds are hit.
          temperature: nil,
          # The timestamp granularities to populate for this transcription.
          # `response_format` must be set `verbose_json` to use timestamp granularities.
          # Either or both of these options are supported: `word`, or `segment`. Note: There
          # is no additional latency for segment timestamps, but generating word timestamps
          # incurs additional latency. This option is not available for
          # `gpt-4o-transcribe-diarize`.
          timestamp_granularities: nil,
          # There is no need to provide `stream:`. Instead, use `#create_streaming` or
          # `#create` for streaming and non-streaming use cases, respectively.
          stream: false,
          request_options: {}
        )
        end

        # See {OpenAI::Resources::Audio::Transcriptions#create} for non-streaming
        # counterpart.
        #
        # Transcribes audio into the input language. Use `gpt-transcribe` for files. The
        # legacy models used for diarization and timestamp examples are scheduled to
        # [shut down on February 26, 2027](https://developers.openai.com/api/docs/deprecations).
        # These formats require the indicated legacy models.
        #
        # Returns a transcription object in `json`, `diarized_json`, or `verbose_json`
        # format, plain text in `text`, `srt`, or `vtt` format, or a stream of transcript
        # events. Supported formats depend on the model.
        sig {
          params(
            file: OpenAI::Internal::FileInput,
            model: T.any(String, OpenAI::AudioModel::OrSymbol),
            chunking_strategy: T.nilable(
              T.any(Symbol, OpenAI::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig::OrHash)
            ),
            include: T::Array[OpenAI::Audio::TranscriptionInclude::OrSymbol],
            keywords: T::Array[String],
            known_speaker_names: T::Array[String],
            known_speaker_references: T::Array[String],
            language: String,
            languages: T::Array[String],
            prompt: String,
            response_format: OpenAI::AudioResponseFormat::OrSymbol,
            temperature: Float,
            timestamp_granularities: T::Array[OpenAI::Audio::TranscriptionCreateParams::TimestampGranularity::OrSymbol],
            stream: T.noreturn,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Internal::Stream[OpenAI::Audio::TranscriptionStreamEvent::Variants])
        }
        def create_streaming(
          # The audio file object (not file name) to transcribe, in one of these formats:
          # flac, mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm. The request must include
          # enough format metadata for the file to be identified. We recommend an
          # extension-bearing filename and an appropriate content type.
          #
          # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
          # metadata. Use `OpenAI::FilePart` when you need to override the filename or
          # content type.
          file:,
          # Use `gpt-transcribe` for
          # [file transcription](https://developers.openai.com/api/docs/guides/transcription).
          # For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`. For
          # word or segment timestamps, `whisper-1` requires `verbose_json`. Both legacy
          # models are scheduled to shut down on February 26, 2027.
          model:,
          # Controls how the audio is cut into chunks. When set to `"auto"`, the server
          # first normalizes loudness and then uses voice activity detection (VAD) to choose
          # boundaries. `server_vad` object can be provided to tweak VAD detection
          # parameters manually. If unset, the audio is transcribed as a single block.
          # Required when using `gpt-4o-transcribe-diarize` for inputs longer than 30
          # seconds.
          chunking_strategy: nil,
          # Include `logprobs` to return token log probabilities with
          # `response_format=json`. Supported by `gpt-transcribe` and the legacy
          # `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models, including
          # `gpt-4o-mini-transcribe-2025-12-15`. Diarization does not support this option.
          include: nil,
          # Words or phrases to guide transcription of the input audio. Supported by
          # `gpt-transcribe`.
          keywords: nil,
          # Optional list of speaker names that correspond to the audio samples provided in
          # `known_speaker_references[]`. Each entry should be a short identifier (for
          # example `customer` or `agent`). Up to 4 speakers are supported.
          known_speaker_names: nil,
          # Optional list of audio samples (as
          # [data URLs](https://developer.mozilla.org/en-US/docs/Web/HTTP/Basics_of_HTTP/Data_URLs))
          # that contain known speaker references matching `known_speaker_names[]`. Each
          # sample must be between 2 and 10 seconds, and can use any of the same input audio
          # formats supported by `file`.
          known_speaker_references: nil,
          # The language of the input audio in
          # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format for
          # models that accept a single language hint. For `gpt-transcribe`, use `languages`
          # instead. Do not send both fields.
          language: nil,
          # Possible languages of the input audio, in
          # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
          # Supported by `gpt-transcribe`.
          languages: nil,
          # An optional text to guide the model's style or continue a previous audio
          # segment. The
          # [prompt](https://developers.openai.com/api/docs/guides/speech-to-text#prompting)
          # should match the audio language. This field is not supported when using
          # `gpt-4o-transcribe-diarize`.
          prompt: nil,
          # Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
          # `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
          # and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
          # support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
          # `diarized_json`. Only `diarized_json` returns speaker annotations.
          response_format: nil,
          # The sampling temperature, between 0 and 1. Higher values like 0.8 will make the
          # output more random, while lower values like 0.2 will make it more focused and
          # deterministic. If set to 0, the model will use
          # [log probability](https://en.wikipedia.org/wiki/Log_probability) to
          # automatically increase the temperature until certain thresholds are hit.
          temperature: nil,
          # The timestamp granularities to populate for this transcription.
          # `response_format` must be set `verbose_json` to use timestamp granularities.
          # Either or both of these options are supported: `word`, or `segment`. Note: There
          # is no additional latency for segment timestamps, but generating word timestamps
          # incurs additional latency. This option is not available for
          # `gpt-4o-transcribe-diarize`.
          timestamp_granularities: nil,
          # There is no need to provide `stream:`. Instead, use `#create_streaming` or
          # `#create` for streaming and non-streaming use cases, respectively.
          stream: true,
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
