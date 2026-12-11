# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
      # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
      # must be mono, signed 16-bit little-endian.
      module BetaResponseInputAudioFormat
        extend OpenAI::Internal::Type::Union

        # A WAV, MP3, M4A, WebM, or Ogg container. Omit `sample_rate`; the container carries its audio metadata.
        variant -> { OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam }

        # Headerless mono, signed 16-bit little-endian PCM. Declare the actual source sample rate.
        variant -> { OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam }

        class BetaEncodedAudioFormatParam < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::Type]
          required :type, enum: -> { OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::Type }

          # @!method initialize(type:)
          #   A WAV, MP3, M4A, WebM, or Ogg container. Omit `sample_rate`; the container
          #   carries its audio metadata.
          #
          #   @param type [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::Type]

          # @see OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam#type
          module Type
            extend OpenAI::Internal::Type::Enum

            AUDIO_WAV = :"audio/wav"
            AUDIO_MPEG = :"audio/mpeg"
            AUDIO_MP4 = :"audio/mp4"
            AUDIO_WEBM = :"audio/webm"
            AUDIO_OGG = :"audio/ogg"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class BetaRawAudioFormatParam < OpenAI::Internal::Type::BaseModel
          # @!attribute sample_rate
          #   Source sample rate in Hz, as an integer from 8,000 through 48,000.
          #
          #   @return [Integer]
          required :sample_rate, Integer

          # @!attribute type
          #
          #   @return [Symbol, :"audio/pcm"]
          required :type, const: :"audio/pcm"

          # @!method initialize(sample_rate:, type: :"audio/pcm")
          #   Headerless mono, signed 16-bit little-endian PCM. Declare the actual source
          #   sample rate.
          #
          #   @param sample_rate [Integer]
          #     Source sample rate in Hz, as an integer from 8,000 through 48,000.
          #
          #   @param type [Symbol, :"audio/pcm"]
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam)]
      end
    end

    BetaResponseInputAudioFormat = Beta::BetaResponseInputAudioFormat
  end
end
