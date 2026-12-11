# typed: strong

module OpenAI
  module Models

    BetaResponseContentPartBufferAudio = Beta::BetaResponseContentPartBufferAudio

    module Beta

      class BetaResponseContentPartBufferAudio < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseContentPartBufferAudio,
            OpenAI::Internal::AnyHash
          )
        end

        # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        # must be mono, signed 16-bit little-endian.
        sig {
          returns(
            T.any(
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam,
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam
            )
          )
        }
        attr_accessor :format_

        sig { returns(Symbol) }
        attr_accessor :type

        # Declares the format of the audio that will be appended to a buffer. Encoded
        # chunks must concatenate into a single valid file; raw chunks must concatenate
        # into valid samples in the declared format.
        sig do
          params(

            format_: T.any(
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::OrHash,
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam::OrHash
            ),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
          # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
          # must be mono, signed 16-bit little-endian.
          format_:,

          type: :input_audio
        )
        end

        sig do
          override.returns(
            {
              format_: T.any(
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam,
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam
              ),
              type: Symbol
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
