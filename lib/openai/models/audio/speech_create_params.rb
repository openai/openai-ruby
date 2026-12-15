# frozen_string_literal: true

module OpenAI
  module Models
    module Audio
      # @see OpenAI::Resources::Audio::Speech#create
      class SpeechCreateParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute input
        #   The text to generate audio for. The maximum length is 4096 characters.
        #
        #   @return [String]
        required :input, String

        # @!attribute model
        #   All Speech API models are deprecated and scheduled to shut down on January 6,
        #   2027. Use `gpt-4o-mini-tts` only for existing integrations. For new
        #   integrations, use `gpt-realtime-2.1-mini` on the
        #   [Realtime API](https://developers.openai.com/api/docs/guides/realtime).
        #
        #   @return [String, Symbol, OpenAI::Models::Audio::SpeechModel]
        required :model, union: -> { OpenAI::Audio::SpeechCreateParams::Model }

        # @!attribute voice
        #   The voice to use when generating the audio. Supported built-in voices are
        #   `alloy`, `ash`, `ballad`, `coral`, `echo`, `fable`, `onyx`, `nova`, `sage`,
        #   `shimmer`, `verse`, `marin`, and `cedar`. You may also provide a custom voice
        #   object with an `id`, for example `{ "id": "voice_1234" }`. Previews of the
        #   voices are available in the
        #   [Text to speech guide](https://developers.openai.com/api/docs/guides/text-to-speech#voice-options).
        #   Custom voices must be created from audio samples. Voices created from text
        #   prompts are supported only in Live.
        #
        #   @return [String, Symbol, OpenAI::Models::Audio::SpeechCreateParams::Voice::ID, OpenAI::Models::Audio::SpeechCreateParams::Voice]
        required :voice, union: -> { OpenAI::Audio::SpeechCreateParams::Voice }

        # @!attribute instructions
        #   Control the voice of your generated audio with additional instructions. Does not
        #   work with `tts-1` or `tts-1-hd`.
        #
        #   @return [String, nil]
        optional :instructions, String

        # @!attribute response_format
        #   The format to audio in. Supported formats are `mp3`, `opus`, `aac`, `flac`,
        #   `wav`, and `pcm`.
        #
        #   @return [Symbol, OpenAI::Models::Audio::SpeechCreateParams::ResponseFormat, nil]
        optional :response_format, enum: -> { OpenAI::Audio::SpeechCreateParams::ResponseFormat }

        # @!attribute speed
        #   The speed of the generated audio. Select a value from `0.25` to `4.0`. `1.0` is
        #   the default.
        #
        #   @return [Float, nil]
        optional :speed, Float

        # @!attribute stream_format
        #   The format to stream the audio in. Supported formats are `sse` and `audio`.
        #   `sse` is not supported for `tts-1` or `tts-1-hd`.
        #
        #   @return [Symbol, OpenAI::Models::Audio::SpeechCreateParams::StreamFormat, nil]
        optional :stream_format, enum: -> { OpenAI::Audio::SpeechCreateParams::StreamFormat }

        # @!method initialize(input:, model:, voice:, instructions: nil, response_format: nil, speed: nil, stream_format: nil, request_options: {})
        #   @param input [String]
        #     The text to generate audio for. The maximum length is 4096 characters.
        #
        #   @param model [String, Symbol, OpenAI::Models::Audio::SpeechModel]
        #     All Speech API models are deprecated and scheduled to shut down on January 6,
        #     2027. Use `gpt-4o-mini-tts` only for existing integrations. For new
        #     integrations, use `gpt-realtime-2.1-mini` on the
        #     [Realtime API](https://developers.openai.com/api/docs/guides/realtime).
        #
        #   @param voice [String, Symbol, OpenAI::Models::Audio::SpeechCreateParams::Voice::ID, OpenAI::Models::Audio::SpeechCreateParams::Voice]
        #     The voice to use when generating the audio. Supported built-in voices are
        #     `alloy`, `ash`, `ballad`, `coral`, `echo`, `fable`, `onyx`, `nova`, `sage`,
        #     `shimmer`, `verse`, `marin`, and `cedar`. You may also provide a custom voice
        #     object with an `id`, for example `{ "id": "voice_1234" }`. Previews of the
        #     voices are available in the
        #     [Text to speech guide](https://developers.openai.com/api/docs/guides/text-to-speech#voice-options).
        #     Custom voices must be created from audio samples. Voices created from text
        #     prompts are supported only in Live.
        #
        #   @param instructions [String]
        #     Control the voice of your generated audio with additional instructions. Does not
        #     work with `tts-1` or `tts-1-hd`.
        #
        #   @param response_format [Symbol, OpenAI::Models::Audio::SpeechCreateParams::ResponseFormat]
        #     The format to audio in. Supported formats are `mp3`, `opus`, `aac`, `flac`,
        #     `wav`, and `pcm`.
        #
        #   @param speed [Float]
        #     The speed of the generated audio. Select a value from `0.25` to `4.0`. `1.0` is
        #     the default.
        #
        #   @param stream_format [Symbol, OpenAI::Models::Audio::SpeechCreateParams::StreamFormat]
        #     The format to stream the audio in. Supported formats are `sse` and `audio`.
        #     `sse` is not supported for `tts-1` or `tts-1-hd`.
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

        # All Speech API models are deprecated and scheduled to shut down on January 6,
        # 2027. Use `gpt-4o-mini-tts` only for existing integrations. For new
        # integrations, use `gpt-realtime-2.1-mini` on the
        # [Realtime API](https://developers.openai.com/api/docs/guides/realtime).
        module Model
          extend OpenAI::Internal::Type::Union

          variant String

          # All Speech API models are deprecated and scheduled to shut down on January 6, 2027.
          # Use `gpt-4o-mini-tts` only for existing integrations. For new integrations,
          # use `gpt-realtime-2.1-mini` on the [Realtime API](https://developers.openai.com/api/docs/guides/realtime).
          variant enum: -> { OpenAI::Audio::SpeechModel }

          # @!method self.variants
          #   @return [Array(String, Symbol, OpenAI::Models::Audio::SpeechModel)]
        end

        # The voice to use when generating the audio. Supported built-in voices are
        # `alloy`, `ash`, `ballad`, `coral`, `echo`, `fable`, `onyx`, `nova`, `sage`,
        # `shimmer`, `verse`, `marin`, and `cedar`. You may also provide a custom voice
        # object with an `id`, for example `{ "id": "voice_1234" }`. Previews of the
        # voices are available in the
        # [Text to speech guide](https://developers.openai.com/api/docs/guides/text-to-speech#voice-options).
        # Custom voices must be created from audio samples. Voices created from text
        # prompts are supported only in Live.
        module Voice
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::ALLOY }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::ASH }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::BALLAD }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::CORAL }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::ECHO }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::SAGE }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::SHIMMER }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::VERSE }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::MARIN }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::CEDAR }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::FABLE }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::ONYX }

          variant const: -> { OpenAI::Models::Audio::SpeechCreateParams::Voice::NOVA }

          # Custom voice reference.
          variant -> { OpenAI::Audio::SpeechCreateParams::Voice::ID }

          class ID < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #   The custom voice ID, e.g. `voice_1234`.
            #
            #   @return [String]
            required :id, String

            # @!method initialize(id:)
            #   Custom voice reference.
            #
            #   @param id [String]
            #     The custom voice ID, e.g. `voice_1234`.
          end

          # @!method self.variants
          #   @return [Array(String, Symbol, OpenAI::Models::Audio::SpeechCreateParams::Voice::ID)]

          define_sorbet_constant!(:Variants) do
            T.type_alias do
              T.any(
                String,
                OpenAI::Audio::SpeechCreateParams::Voice::TaggedSymbol,
                OpenAI::Audio::SpeechCreateParams::Voice::ID
              )
            end
          end

          # @!group

          ALLOY = :alloy
          ASH = :ash
          BALLAD = :ballad
          CORAL = :coral
          ECHO = :echo
          SAGE = :sage
          SHIMMER = :shimmer
          VERSE = :verse
          MARIN = :marin
          CEDAR = :cedar
          FABLE = :fable
          ONYX = :onyx
          NOVA = :nova

          # @!endgroup
        end

        # The format to audio in. Supported formats are `mp3`, `opus`, `aac`, `flac`,
        # `wav`, and `pcm`.
        module ResponseFormat
          extend OpenAI::Internal::Type::Enum

          MP3 = :mp3
          OPUS = :opus
          AAC = :aac
          FLAC = :flac
          WAV = :wav
          PCM = :pcm

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The format to stream the audio in. Supported formats are `sse` and `audio`.
        # `sse` is not supported for `tts-1` or `tts-1-hd`.
        module StreamFormat
          extend OpenAI::Internal::Type::Enum

          SSE = :sse
          AUDIO = :audio

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
