# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseContentPartBufferAudio < OpenAI::Internal::Type::BaseModel
        # @!attribute format_
        #   Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        #   use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        #   must be mono, signed 16-bit little-endian.
        #
        #   @return [OpenAI::Models::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam, OpenAI::Models::Responses::ResponseInputAudioFormat::RawAudioFormatParam]
        required :format_, union: -> { OpenAI::Responses::ResponseInputAudioFormat }, api_name: :format

        # @!attribute type
        #
        #   @return [Symbol, :input_audio]
        required :type, const: :input_audio

        # @!method initialize(format_:, type: :input_audio)
        #   Declares the format of the audio that will be appended to a buffer. Encoded
        #   chunks must concatenate into a single valid file; raw chunks must concatenate
        #   into valid samples in the declared format.
        #
        #   @param format_ [OpenAI::Models::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam, OpenAI::Models::Responses::ResponseInputAudioFormat::RawAudioFormatParam]
        #     Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        #     use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        #     must be mono, signed 16-bit little-endian.
        #
        #   @param type [Symbol, :input_audio]
      end
    end
  end
end
