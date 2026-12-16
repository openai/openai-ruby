# typed: strong

module OpenAI
  module Models

    module Realtime

      class AudioTranscription < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Realtime::AudioTranscription,
            OpenAI::Internal::AnyHash
          )
        end

        # Controls how long the model waits before emitting transcription text. Higher
        # values can improve transcription accuracy at the cost of latency. Only supported
        # with `gpt-realtime-whisper` in GA Realtime sessions.
        sig { returns(T.nilable(OpenAI::Realtime::AudioTranscription::Delay::OrSymbol)) }
        attr_reader :delay

        sig { params(delay: OpenAI::Realtime::AudioTranscription::Delay::OrSymbol).void }
        attr_writer :delay

        # Words or phrases to guide transcription of the input audio. Supported by
        # `gpt-transcribe` and `gpt-live-transcribe`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :keywords

        sig { params(keywords: T::Array[String]).void }
        attr_writer :keywords

        # An ISO-639-1 language code for models that accept a single hint. For
        # `gpt-transcribe` and `gpt-live-transcribe`, use `languages` instead. Do not send
        # both fields.
        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        # Possible languages of the input audio, in
        # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
        # Supported by `gpt-transcribe` and `gpt-live-transcribe`.
        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :languages

        sig { params(languages: T::Array[String]).void }
        attr_writer :languages

        # Use `gpt-live-transcribe` for
        # [live transcription](https://developers.openai.com/api/docs/guides/realtime-transcription).
        # This model does not support voice activity detection (VAD). To update a
        # transcription session over WebSocket, send `session.update` with `session.type`
        # set to `transcription`. Set `session.audio.input.transcription` to the model and
        # language configuration and `session.audio.input.turn_detection` to `null`. If
        # you omit `turn_detection`, models that support VAD keep the current setting.
        # Switching to `gpt-live-transcribe` disables VAD even when you omit the field. In
        # Ruby, use a current Realtime transcription session and pass
        # `turn_detection: nil` to `RealtimeTranscriptionSessionAudioInput`. The legacy
        # `TranscriptionSessionUpdate` type cannot clear VAD. Use `gpt-transcribe` for
        # committed audio over WebSocket. The legacy Whisper 1 and GPT-4o transcription
        # models are scheduled to shut down on February 26, 2027.
        sig { returns(T.nilable(T.any(String, OpenAI::Realtime::AudioTranscription::Model::OrSymbol))) }
        attr_reader :model

        sig { params(model: T.any(String, OpenAI::Realtime::AudioTranscription::Model::OrSymbol)).void }
        attr_writer :model

        # Provide context about the recording, such as its topic or setting, for
        # `gpt-live-transcribe` or `gpt-transcribe`. Use `keywords` for specific terms.
        # The `gpt-realtime-whisper` model does not support prompts. For legacy
        # `whisper-1` requests, supply a
        # [list of keywords](https://developers.openai.com/api/docs/guides/speech-to-text#prompting).
        sig { returns(T.nilable(String)) }
        attr_reader :prompt

        sig { params(prompt: String).void }
        attr_writer :prompt

        sig do
          params(

            delay: OpenAI::Realtime::AudioTranscription::Delay::OrSymbol,

            keywords: T::Array[String],

            language: String,

            languages: T::Array[String],

            model: T.any(String, OpenAI::Realtime::AudioTranscription::Model::OrSymbol),

            prompt: String
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Controls how long the model waits before emitting transcription text. Higher
          # values can improve transcription accuracy at the cost of latency. Only supported
          # with `gpt-realtime-whisper` in GA Realtime sessions.
          delay: nil,

          # Words or phrases to guide transcription of the input audio. Supported by
          # `gpt-transcribe` and `gpt-live-transcribe`.
          keywords: nil,

          # An ISO-639-1 language code for models that accept a single hint. For
          # `gpt-transcribe` and `gpt-live-transcribe`, use `languages` instead. Do not send
          # both fields.
          language: nil,

          # Possible languages of the input audio, in
          # [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
          # Supported by `gpt-transcribe` and `gpt-live-transcribe`.
          languages: nil,

          # Use `gpt-live-transcribe` for
          # [live transcription](https://developers.openai.com/api/docs/guides/realtime-transcription).
          # This model does not support voice activity detection (VAD). To update a
          # transcription session over WebSocket, send `session.update` with `session.type`
          # set to `transcription`. Set `session.audio.input.transcription` to the model and
          # language configuration and `session.audio.input.turn_detection` to `null`. If
          # you omit `turn_detection`, models that support VAD keep the current setting.
          # Switching to `gpt-live-transcribe` disables VAD even when you omit the field. In
          # Ruby, use a current Realtime transcription session and pass
          # `turn_detection: nil` to `RealtimeTranscriptionSessionAudioInput`. The legacy
          # `TranscriptionSessionUpdate` type cannot clear VAD. Use `gpt-transcribe` for
          # committed audio over WebSocket. The legacy Whisper 1 and GPT-4o transcription
          # models are scheduled to shut down on February 26, 2027.
          model: nil,

          # Provide context about the recording, such as its topic or setting, for
          # `gpt-live-transcribe` or `gpt-transcribe`. Use `keywords` for specific terms.
          # The `gpt-realtime-whisper` model does not support prompts. For legacy
          # `whisper-1` requests, supply a
          # [list of keywords](https://developers.openai.com/api/docs/guides/speech-to-text#prompting).

          prompt: nil
        )
        end

        sig do
          override.returns(
            {
              delay: OpenAI::Realtime::AudioTranscription::Delay::OrSymbol,
              keywords: T::Array[String],
              language: String,
              languages: T::Array[String],
              model: T.any(String, OpenAI::Realtime::AudioTranscription::Model::OrSymbol),
              prompt: String
            }
          )
        end
        def to_hash
        end

        # Controls how long the model waits before emitting transcription text. Higher
        # values can improve transcription accuracy at the cost of latency. Only supported
        # with `gpt-realtime-whisper` in GA Realtime sessions.
        module Delay
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Realtime::AudioTranscription::Delay) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MINIMAL = T.let(:minimal, OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol)
          LOW = T.let(:low, OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol)
          MEDIUM = T.let(:medium, OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol)
          HIGH = T.let(:high, OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol)
          XHIGH = T.let(:xhigh, OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Realtime::AudioTranscription::Delay::TaggedSymbol]) }
          def self.values
          end
        end

        # Use `gpt-live-transcribe` for
        # [live transcription](https://developers.openai.com/api/docs/guides/realtime-transcription).
        # This model does not support voice activity detection (VAD). To update a
        # transcription session over WebSocket, send `session.update` with `session.type`
        # set to `transcription`. Set `session.audio.input.transcription` to the model and
        # language configuration and `session.audio.input.turn_detection` to `null`. If
        # you omit `turn_detection`, models that support VAD keep the current setting.
        # Switching to `gpt-live-transcribe` disables VAD even when you omit the field. In
        # Ruby, use a current Realtime transcription session and pass
        # `turn_detection: nil` to `RealtimeTranscriptionSessionAudioInput`. The legacy
        # `TranscriptionSessionUpdate` type cannot clear VAD. Use `gpt-transcribe` for
        # committed audio over WebSocket. The legacy Whisper 1 and GPT-4o transcription
        # models are scheduled to shut down on February 26, 2027.
        module Model
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(String, OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol) }

          sig { override.returns(T::Array[OpenAI::Realtime::AudioTranscription::Model::Variants]) }
          def self.variants
          end

          TaggedSymbol = T.type_alias do
            T.all(Symbol, OpenAI::Realtime::AudioTranscription::Model)
          end

          OrSymbol = T.type_alias { T.any(Symbol, String) }

          WHISPER_1 = T.let(:"whisper-1", OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol)
          GPT_TRANSCRIBE = T.let(:"gpt-transcribe", OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol)
          GPT_LIVE_TRANSCRIBE = T.let(:"gpt-live-transcribe", OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol)
          GPT_4O_MINI_TRANSCRIBE = T.let(
            :"gpt-4o-mini-transcribe",
            OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol
          )
          GPT_4O_MINI_TRANSCRIBE_2025_12_15 = T.let(
            :"gpt-4o-mini-transcribe-2025-12-15",
            OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol
          )
          GPT_4O_TRANSCRIBE = T.let(:"gpt-4o-transcribe", OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol)
          GPT_4O_TRANSCRIBE_DIARIZE = T.let(
            :"gpt-4o-transcribe-diarize",
            OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol
          )
          GPT_REALTIME_WHISPER = T.let(
            :"gpt-realtime-whisper",
            OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol
          )

        end

      end

    end

  end
end
