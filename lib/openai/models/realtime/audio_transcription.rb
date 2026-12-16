# frozen_string_literal: true

module OpenAI
  module Models
    module Realtime
      class AudioTranscription < OpenAI::Internal::Type::BaseModel
        # @!attribute delay
        #   Controls how long the model waits before emitting transcription text. Higher
        #   values can improve transcription accuracy at the cost of latency. Only supported
        #   with `gpt-realtime-whisper` in GA Realtime sessions.
        #
        #   @return [Symbol, OpenAI::Models::Realtime::AudioTranscription::Delay, nil]
        optional :delay, enum: -> { OpenAI::Realtime::AudioTranscription::Delay }

        # @!attribute keywords
        #   Words or phrases to guide transcription of the input audio. Supported by
        #   `gpt-transcribe` and `gpt-live-transcribe`.
        #
        #   @return [Array<String>, nil]
        optional :keywords, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute language
        #   An ISO-639-1 language code for models that accept a single hint. For
        #   `gpt-transcribe` and `gpt-live-transcribe`, use `languages` instead. Do not send
        #   both fields.
        #
        #   @return [String, nil]
        optional :language, String

        # @!attribute languages
        #   Possible languages of the input audio, in
        #   [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
        #   Supported by `gpt-transcribe` and `gpt-live-transcribe`.
        #
        #   @return [Array<String>, nil]
        optional :languages, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute model
        #   Use `gpt-live-transcribe` for
        #   [live transcription](https://developers.openai.com/api/docs/guides/realtime-transcription).
        #   This model does not support voice activity detection (VAD). To update a
        #   transcription session over WebSocket, send `session.update` with `session.type`
        #   set to `transcription`. Set `session.audio.input.transcription` to the model and
        #   language configuration and `session.audio.input.turn_detection` to `null`. If
        #   you omit `turn_detection`, models that support VAD keep the current setting.
        #   Switching to `gpt-live-transcribe` disables VAD even when you omit the field. In
        #   Ruby, use a current Realtime transcription session and pass
        #   `turn_detection: nil` to `RealtimeTranscriptionSessionAudioInput`. The legacy
        #   `TranscriptionSessionUpdate` type cannot clear VAD. Use `gpt-transcribe` for
        #   committed audio over WebSocket. The legacy Whisper 1 and GPT-4o transcription
        #   models are scheduled to shut down on February 26, 2027.
        #
        #   @return [String, Symbol, OpenAI::Models::Realtime::AudioTranscription::Model, nil]
        optional :model, union: -> { OpenAI::Realtime::AudioTranscription::Model }

        # @!attribute prompt
        #   Provide context about the recording, such as its topic or setting, for
        #   `gpt-live-transcribe` or `gpt-transcribe`. Use `keywords` for specific terms.
        #   The `gpt-realtime-whisper` model does not support prompts. For legacy
        #   `whisper-1` requests, supply a
        #   [list of keywords](https://developers.openai.com/api/docs/guides/speech-to-text#prompting).
        #
        #   @return [String, nil]
        optional :prompt, String

        # @!method initialize(delay: nil, keywords: nil, language: nil, languages: nil, model: nil, prompt: nil)
        #   @param delay [Symbol, OpenAI::Models::Realtime::AudioTranscription::Delay]
        #     Controls how long the model waits before emitting transcription text. Higher
        #     values can improve transcription accuracy at the cost of latency. Only supported
        #     with `gpt-realtime-whisper` in GA Realtime sessions.
        #
        #   @param keywords [Array<String>]
        #     Words or phrases to guide transcription of the input audio. Supported by
        #     `gpt-transcribe` and `gpt-live-transcribe`.
        #
        #   @param language [String]
        #     An ISO-639-1 language code for models that accept a single hint. For
        #     `gpt-transcribe` and `gpt-live-transcribe`, use `languages` instead. Do not send
        #     both fields.
        #
        #   @param languages [Array<String>]
        #     Possible languages of the input audio, in
        #     [ISO-639-1](https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) format.
        #     Supported by `gpt-transcribe` and `gpt-live-transcribe`.
        #
        #   @param model [String, Symbol, OpenAI::Models::Realtime::AudioTranscription::Model]
        #     Use `gpt-live-transcribe` for
        #     [live transcription](https://developers.openai.com/api/docs/guides/realtime-transcription).
        #     This model does not support voice activity detection (VAD). To update a
        #     transcription session over WebSocket, send `session.update` with `session.type`
        #     set to `transcription`. Set `session.audio.input.transcription` to the model and
        #     language configuration and `session.audio.input.turn_detection` to `null`. If
        #     you omit `turn_detection`, models that support VAD keep the current setting.
        #     Switching to `gpt-live-transcribe` disables VAD even when you omit the field. In
        #     Ruby, use a current Realtime transcription session and pass
        #     `turn_detection: nil` to `RealtimeTranscriptionSessionAudioInput`. The legacy
        #     `TranscriptionSessionUpdate` type cannot clear VAD. Use `gpt-transcribe` for
        #     committed audio over WebSocket. The legacy Whisper 1 and GPT-4o transcription
        #     models are scheduled to shut down on February 26, 2027.
        #
        #   @param prompt [String]
        #     Provide context about the recording, such as its topic or setting, for
        #     `gpt-live-transcribe` or `gpt-transcribe`. Use `keywords` for specific terms.
        #     The `gpt-realtime-whisper` model does not support prompts. For legacy
        #     `whisper-1` requests, supply a
        #     [list of keywords](https://developers.openai.com/api/docs/guides/speech-to-text#prompting).

        # Controls how long the model waits before emitting transcription text. Higher
        # values can improve transcription accuracy at the cost of latency. Only supported
        # with `gpt-realtime-whisper` in GA Realtime sessions.
        #
        # @see OpenAI::Models::Realtime::AudioTranscription#delay
        module Delay
          extend OpenAI::Internal::Type::Enum

          MINIMAL = :minimal
          LOW = :low
          MEDIUM = :medium
          HIGH = :high
          XHIGH = :xhigh

          # @!method self.values
          #   @return [Array<Symbol>]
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
        #
        # @see OpenAI::Models::Realtime::AudioTranscription#model
        module Model
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::WHISPER_1 }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_TRANSCRIBE }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_LIVE_TRANSCRIBE }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_4O_MINI_TRANSCRIBE }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_4O_MINI_TRANSCRIBE_2025_12_15 }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_4O_TRANSCRIBE }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_4O_TRANSCRIBE_DIARIZE }

          variant const: -> { OpenAI::Models::Realtime::AudioTranscription::Model::GPT_REALTIME_WHISPER }

          # @!method self.variants
          #   @return [Array(String, Symbol)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(String, OpenAI::Realtime::AudioTranscription::Model::TaggedSymbol) }
          end

          # @!group

          # @deprecated Announced shutdown date: 2027-02-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          WHISPER_1 = :"whisper-1"
          GPT_TRANSCRIBE = :"gpt-transcribe"
          GPT_LIVE_TRANSCRIBE = :"gpt-live-transcribe"
          # @deprecated Announced shutdown date: 2027-02-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_TRANSCRIBE = :"gpt-4o-mini-transcribe"
          # @deprecated Announced shutdown date: 2027-02-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_MINI_TRANSCRIBE_2025_12_15 = :"gpt-4o-mini-transcribe-2025-12-15"
          # @deprecated Announced shutdown date: 2027-02-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_TRANSCRIBE = :"gpt-4o-transcribe"
          # @deprecated Announced shutdown date: 2027-02-26. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_4O_TRANSCRIBE_DIARIZE = :"gpt-4o-transcribe-diarize"
          GPT_REALTIME_WHISPER = :"gpt-realtime-whisper"

          # @!endgroup
        end
      end
    end
  end
end
