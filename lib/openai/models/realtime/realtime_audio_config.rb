# frozen_string_literal: true

module OpenAI
  module Models
    module Realtime
      class RealtimeAudioConfig < OpenAI::Internal::Type::BaseModel
        # @!attribute input
        #   Leave turn detection at its default for automatic replies. The example uses
        #   manual turns for live transcription. Send `input_audio_buffer.commit` after each
        #   turn, then `response.create` to trigger a reply.
        #
        #   @return [OpenAI::Models::Realtime::RealtimeAudioConfigInput, nil]
        optional :input, -> { OpenAI::Realtime::RealtimeAudioConfigInput }

        # @!attribute output
        #
        #   @return [OpenAI::Models::Realtime::RealtimeAudioConfigOutput, nil]
        optional :output, -> { OpenAI::Realtime::RealtimeAudioConfigOutput }

        # @!method initialize(input: nil, output: nil)
        #   Configuration for input and output audio.
        #
        #   @param input [OpenAI::Models::Realtime::RealtimeAudioConfigInput]
        #     Leave turn detection at its default for automatic replies. The example uses
        #     manual turns for live transcription. Send `input_audio_buffer.commit` after each
        #     turn, then `response.create` to trigger a reply.
        #
        #   @param output [OpenAI::Models::Realtime::RealtimeAudioConfigOutput]
      end
    end
  end
end
