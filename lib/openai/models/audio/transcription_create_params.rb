# frozen_string_literal: true

module OpenAI
  module Models
    module Audio
      # @see OpenAI::Resources::Audio::Transcriptions#create
      #
      # @see OpenAI::Resources::Audio::Transcriptions#create_streaming
      class TranscriptionCreateParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute file
        #   The audio file object (not file name) to transcribe, in one of these formats:
        #   flac, mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm. The request must include
        #   enough format metadata for the file to be identified. We recommend an
        #   extension-bearing filename and an appropriate content type.
        #
        #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
        #   content type.
        #
        #   @return [Pathname, StringIO, IO, String, OpenAI::FilePart]
        required :file, OpenAI::Internal::Type::FileInput

        # @!attribute model
        #   Use `gpt-transcribe` for
        #   [file transcription](https://developers.openai.com/api/docs/guides/transcription).
        #   For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`. For
        #   word or segment timestamps, `whisper-1` requires `verbose_json`. Both legacy
        #   models are scheduled to shut down on February 26, 2027.
        #
        #   @return [String, Symbol, OpenAI::Models::AudioModel]
        required :model, union: -> { OpenAI::Audio::TranscriptionCreateParams::Model }

        # @!attribute chunking_strategy
        #   Controls how the audio is cut into chunks. When set to `"auto"`, the server
        #   first normalizes loudness and then uses voice activity detection (VAD) to choose
        #   boundaries. `server_vad` object can be provided to tweak VAD detection
        #   parameters manually. If unset, the audio is transcribed as a single block.
        #   Required when using `gpt-4o-transcribe-diarize` for inputs longer than 30
        #   seconds.
        #
        #   @return [Symbol, :auto, OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig, nil]
        optional(
          :chunking_strategy,
          union: -> { OpenAI::Audio::TranscriptionCreateParams::ChunkingStrategy },
          nil?: true
        )

        # @!attribute include
        #   Include `logprobs` to return token log probabilities with
        #   `response_format=json`. Supported by `gpt-transcribe` and the legacy
        #   `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models, including
        #   `gpt-4o-mini-transcribe-2025-12-15`. Diarization does not support this option.
        #
        #   @return [Array<Symbol, OpenAI::Models::Audio::TranscriptionInclude>, nil]
        optional :include, -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Audio::TranscriptionInclude] }

        # @!attribute keywords
        #   Words or phrases to guide transcription of the input audio. Supported by
        #   `gpt-transcribe`.
        #
        #   @return [Array<String>, nil]
        optional :keywords, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute known_speaker_names
        #   Optional list of speaker names that correspond to the audio samples provided in
        #   `known_speaker_references[]`. Each entry should be a short identifier (for
        #   example `customer` or `agent`). Up to 4 speakers are supported.
        #
        #   @return [Array<String>, nil]
        optional :known_speaker_names, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute known_speaker_references
        #   Optional list of audio samples (as
        #   [data URLs](https://developer.mozilla.org/en-US/docs/Web/HTTP/Basics_of_HTTP/Data_URLs))
        #   that contain known speaker references matching `known_speaker_names[]`. Each
        #   sample must be between 2 and 10 seconds, and can use any of the same input audio
        #   formats supported by `file`.
        #
        #   @return [Array<String>, nil]
        optional :known_speaker_references, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute language
        #   The language of the input audio in
        #   [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format for
        #   models that accept a single language hint. For `gpt-transcribe`, use `languages`
        #   instead. Do not send both fields.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute languages
        #   Possible languages of the input audio, in
        #   [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
        #   Supported by `gpt-transcribe`.
        #
        #   @return [Array<String>, nil]
        optional :languages, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute prompt
        #   An optional text to guide the model's style or continue a previous audio
        #   segment. The
        #   [prompt](https://developers.openai.com/api/docs/guides/speech-to-text#prompting)
        #   should match the audio language. This field is not supported when using
        #   `gpt-4o-transcribe-diarize`.
        #
        #   @return [String, nil]
        optional :prompt, String

        # @!attribute response_format
        #   Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
        #   `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
        #   and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
        #   support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
        #   `diarized_json`. Only `diarized_json` returns speaker annotations.
        #
        #   @return [Symbol, OpenAI::Models::AudioResponseFormat, nil]
        optional :response_format, enum: -> { OpenAI::AudioResponseFormat }

        # @!attribute temperature
        #   The sampling temperature, between 0 and 1. Higher values like 0.8 will make the
        #   output more random, while lower values like 0.2 will make it more focused and
        #   deterministic. If set to 0, the model will use
        #   [log probability](https://en.wikipedia.org/wiki/Log_probability) to
        #   automatically increase the temperature until certain thresholds are hit.
        #
        #   @return [Float, nil]
        optional :temperature, Float

        # @!attribute timestamp_granularities
        #   The timestamp granularities to populate for this transcription.
        #   `response_format` must be set `verbose_json` to use timestamp granularities.
        #   Either or both of these options are supported: `word`, or `segment`. Note: There
        #   is no additional latency for segment timestamps, but generating word timestamps
        #   incurs additional latency. This option is not available for
        #   `gpt-4o-transcribe-diarize`.
        #
        #   @return [Array<Symbol, OpenAI::Models::Audio::TranscriptionCreateParams::TimestampGranularity>, nil]
        optional(
          :timestamp_granularities,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Audio::TranscriptionCreateParams::TimestampGranularity] }
        )

        # @!method initialize(file:, model:, chunking_strategy: nil, include: nil, keywords: nil, known_speaker_names: nil, known_speaker_references: nil, language: nil, languages: nil, prompt: nil, response_format: nil, temperature: nil, timestamp_granularities: nil, request_options: {})
        #   @param file [Pathname, StringIO, IO, String, OpenAI::FilePart]
        #     The audio file object (not file name) to transcribe, in one of these formats:
        #     flac, mp3, mp4, mpeg, mpga, m4a, ogg, wav, or webm. The request must include
        #     enough format metadata for the file to be identified. We recommend an
        #     extension-bearing filename and an appropriate content type.
        #
        #     `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        #     metadata. Use `OpenAI::FilePart` when you need to override the filename or
        #     content type.
        #
        #   @param model [String, Symbol, OpenAI::Models::AudioModel]
        #     Use `gpt-transcribe` for
        #     [file transcription](https://developers.openai.com/api/docs/guides/transcription).
        #     For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`. For
        #     word or segment timestamps, `whisper-1` requires `verbose_json`. Both legacy
        #     models are scheduled to shut down on February 26, 2027.
        #
        #   @param chunking_strategy [Symbol, :auto, OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig, nil]
        #     Controls how the audio is cut into chunks. When set to `"auto"`, the server
        #     first normalizes loudness and then uses voice activity detection (VAD) to choose
        #     boundaries. `server_vad` object can be provided to tweak VAD detection
        #     parameters manually. If unset, the audio is transcribed as a single block.
        #     Required when using `gpt-4o-transcribe-diarize` for inputs longer than 30
        #     seconds.
        #
        #   @param include [Array<Symbol, OpenAI::Models::Audio::TranscriptionInclude>]
        #     Include `logprobs` to return token log probabilities with
        #     `response_format=json`. Supported by `gpt-transcribe` and the legacy
        #     `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models, including
        #     `gpt-4o-mini-transcribe-2025-12-15`. Diarization does not support this option.
        #
        #   @param keywords [Array<String>]
        #     Words or phrases to guide transcription of the input audio. Supported by
        #     `gpt-transcribe`.
        #
        #   @param known_speaker_names [Array<String>]
        #     Optional list of speaker names that correspond to the audio samples provided in
        #     `known_speaker_references[]`. Each entry should be a short identifier (for
        #     example `customer` or `agent`). Up to 4 speakers are supported.
        #
        #   @param known_speaker_references [Array<String>]
        #     Optional list of audio samples (as
        #     [data URLs](https://developer.mozilla.org/en-US/docs/Web/HTTP/Basics_of_HTTP/Data_URLs))
        #     that contain known speaker references matching `known_speaker_names[]`. Each
        #     sample must be between 2 and 10 seconds, and can use any of the same input audio
        #     formats supported by `file`.
        #
        #   @param language [String]
        #     The language of the input audio in
        #     [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format for
        #     models that accept a single language hint. For `gpt-transcribe`, use `languages`
        #     instead. Do not send both fields.
        #
        #   @param languages [Array<String>]
        #     Possible languages of the input audio, in
        #     [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
        #     Supported by `gpt-transcribe`.
        #
        #   @param prompt [String]
        #     An optional text to guide the model's style or continue a previous audio
        #     segment. The
        #     [prompt](https://developers.openai.com/api/docs/guides/speech-to-text#prompting)
        #     should match the audio language. This field is not supported when using
        #     `gpt-4o-transcribe-diarize`.
        #
        #   @param response_format [Symbol, OpenAI::Models::AudioResponseFormat]
        #     Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
        #     `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
        #     and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
        #     support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
        #     `diarized_json`. Only `diarized_json` returns speaker annotations.
        #
        #   @param temperature [Float]
        #     The sampling temperature, between 0 and 1. Higher values like 0.8 will make the
        #     output more random, while lower values like 0.2 will make it more focused and
        #     deterministic. If set to 0, the model will use
        #     [log probability](https://en.wikipedia.org/wiki/Log_probability) to
        #     automatically increase the temperature until certain thresholds are hit.
        #
        #   @param timestamp_granularities [Array<Symbol, OpenAI::Models::Audio::TranscriptionCreateParams::TimestampGranularity>]
        #     The timestamp granularities to populate for this transcription.
        #     `response_format` must be set `verbose_json` to use timestamp granularities.
        #     Either or both of these options are supported: `word`, or `segment`. Note: There
        #     is no additional latency for segment timestamps, but generating word timestamps
        #     incurs additional latency. This option is not available for
        #     `gpt-4o-transcribe-diarize`.
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

        # Use `gpt-transcribe` for
        # [file transcription](https://developers.openai.com/api/docs/guides/transcription).
        # For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`. For
        # word or segment timestamps, `whisper-1` requires `verbose_json`. Both legacy
        # models are scheduled to shut down on February 26, 2027.
        module Model
          extend OpenAI::Internal::Type::Union

          variant String

          # Use `gpt-transcribe` for [file transcription](https://developers.openai.com/api/docs/guides/transcription).
          # For speaker labels, `gpt-4o-transcribe-diarize` requires `diarized_json`.
          # For word or segment timestamps, `whisper-1` requires `verbose_json`.
          # Both legacy models are scheduled to shut down on February 26, 2027.
          variant enum: -> { OpenAI::AudioModel }

          # @!method self.variants
          #   @return [Array(String, Symbol, OpenAI::Models::AudioModel)]
        end

        # Controls how the audio is cut into chunks. When set to `"auto"`, the server
        # first normalizes loudness and then uses voice activity detection (VAD) to choose
        # boundaries. `server_vad` object can be provided to tweak VAD detection
        # parameters manually. If unset, the audio is transcribed as a single block.
        # Required when using `gpt-4o-transcribe-diarize` for inputs longer than 30
        # seconds.
        module ChunkingStrategy
          extend OpenAI::Internal::Type::Union

          # Automatically set chunking parameters based on the audio. Must be set to `"auto"`.
          variant const: :auto

          variant -> { OpenAI::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig }

          class VadConfig < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #   Must be set to `server_vad` to enable manual chunking using server side VAD.
            #
            #   @return [Symbol, OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig::Type]
            required :type, enum: -> { OpenAI::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig::Type }

            # @!attribute prefix_padding_ms
            #   Amount of audio to include before the VAD detected speech (in milliseconds).
            #
            #   @return [Integer, nil]
            optional :prefix_padding_ms, Integer

            # @!attribute silence_duration_ms
            #   Duration of silence to detect speech stop (in milliseconds). With shorter values
            #   the model will respond more quickly, but may jump in on short pauses from the
            #   user.
            #
            #   @return [Integer, nil]
            optional :silence_duration_ms, Integer

            # @!attribute threshold
            #   Sensitivity threshold (0.0 to 1.0) for voice activity detection. A higher
            #   threshold will require louder audio to activate the model, and thus might
            #   perform better in noisy environments.
            #
            #   @return [Float, nil]
            optional :threshold, Float

            # @!method initialize(type:, prefix_padding_ms: nil, silence_duration_ms: nil, threshold: nil)
            #   @param type [Symbol, OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig::Type]
            #     Must be set to `server_vad` to enable manual chunking using server side VAD.
            #
            #   @param prefix_padding_ms [Integer]
            #     Amount of audio to include before the VAD detected speech (in milliseconds).
            #
            #   @param silence_duration_ms [Integer]
            #     Duration of silence to detect speech stop (in milliseconds). With shorter values
            #     the model will respond more quickly, but may jump in on short pauses from the
            #     user.
            #
            #   @param threshold [Float]
            #     Sensitivity threshold (0.0 to 1.0) for voice activity detection. A higher
            #     threshold will require louder audio to activate the model, and thus might
            #     perform better in noisy environments.

            # Must be set to `server_vad` to enable manual chunking using server side VAD.
            #
            # @see OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig#type
            module Type
              extend OpenAI::Internal::Type::Enum

              SERVER_VAD = :server_vad

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Symbol, :auto, OpenAI::Models::Audio::TranscriptionCreateParams::ChunkingStrategy::VadConfig)]
        end

        module TimestampGranularity
          extend OpenAI::Internal::Type::Enum

          WORD = :word
          SEGMENT = :segment

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
