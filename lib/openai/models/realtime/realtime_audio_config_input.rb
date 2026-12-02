# frozen_string_literal: true

module OpenAI
  module Models
    module Realtime
      class RealtimeAudioConfigInput < OpenAI::Internal::Type::BaseModel
        # @!attribute format_
        #   The format of the input audio.
        #
        #   @return [OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCM, OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCMU, OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCMA, nil]
        optional :format_, union: -> { OpenAI::Realtime::RealtimeAudioFormats }, api_name: :format

        # @!attribute noise_reduction
        #   When you supply a `noise_reduction` object, you must set `type` to `near_field`
        #   or `far_field`. Set `noise_reduction` to `null` to turn off input audio noise
        #   reduction. Noise reduction filters audio added to the input audio buffer before
        #   it is sent to VAD and the model. Filtering the audio can improve VAD and turn
        #   detection accuracy (reducing false positives) and model performance by improving
        #   perception of the input audio.
        #
        #   @return [OpenAI::Models::Realtime::RealtimeAudioConfigInput::NoiseReduction, nil]
        optional(
          :noise_reduction,
          -> {
            OpenAI::Realtime::RealtimeAudioConfigInput::NoiseReduction
          },
          nil?: true
        )

        # @!attribute transcription
        #   Configuration for input audio transcription, defaults to off and can be set to
        #   `null` to turn off once on. Input audio transcription is not native to the
        #   model, since the model consumes audio directly. Transcription runs
        #   asynchronously through
        #   [the /audio/transcriptions endpoint](https://developers.openai.com/api/reference/resources/audio/subresources/transcriptions/methods/create)
        #   and should be treated as guidance of input audio content rather than precisely
        #   what the model heard. The client can optionally set the language and prompt for
        #   transcription, these offer additional guidance to the transcription service.
        #
        #   @return [OpenAI::Models::Realtime::AudioTranscription, nil]
        optional :transcription, -> { OpenAI::Realtime::AudioTranscription }

        # @!attribute turn_detection
        #   Configuration for turn detection, ether Server VAD or Semantic VAD. This can be
        #   set to `null` to turn off, in which case the client must manually trigger model
        #   response.
        #
        #   Server VAD means that the model will detect the start and end of speech based on
        #   audio volume and respond at the end of user speech.
        #
        #   Semantic VAD is more advanced and uses a turn detection model (in conjunction
        #   with VAD) to semantically estimate whether the user has finished speaking, then
        #   dynamically sets a timeout based on this probability. For example, if user audio
        #   trails off with "uhhm", the model will score a low probability of turn end and
        #   wait longer for the user to continue speaking. This can be useful for more
        #   natural conversations, but may have a higher latency.
        #
        #   For `gpt-realtime-whisper` transcription sessions, turn detection must be set to
        #   `null`; VAD is not supported.
        #
        #   @return [OpenAI::Models::Realtime::RealtimeAudioInputTurnDetection::ServerVad, OpenAI::Models::Realtime::RealtimeAudioInputTurnDetection::SemanticVad, nil]
        optional :turn_detection, union: -> { OpenAI::Realtime::RealtimeAudioInputTurnDetection }, nil?: true

        # @!method initialize(format_: nil, noise_reduction: nil, transcription: nil, turn_detection: nil)
        #   @param format_ [OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCM, OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCMU, OpenAI::Models::Realtime::RealtimeAudioFormats::AudioPCMA]
        #     The format of the input audio.
        #
        #   @param noise_reduction [OpenAI::Models::Realtime::RealtimeAudioConfigInput::NoiseReduction, nil]
        #     When you supply a `noise_reduction` object, you must set `type` to `near_field`
        #     or `far_field`. Set `noise_reduction` to `null` to turn off input audio noise
        #     reduction. Noise reduction filters audio added to the input audio buffer before
        #     it is sent to VAD and the model. Filtering the audio can improve VAD and turn
        #     detection accuracy (reducing false positives) and model performance by improving
        #     perception of the input audio.
        #
        #   @param transcription [OpenAI::Models::Realtime::AudioTranscription]
        #     Configuration for input audio transcription, defaults to off and can be set to
        #     `null` to turn off once on. Input audio transcription is not native to the
        #     model, since the model consumes audio directly. Transcription runs
        #     asynchronously through
        #     [the /audio/transcriptions endpoint](https://developers.openai.com/api/reference/resources/audio/subresources/transcriptions/methods/create)
        #     and should be treated as guidance of input audio content rather than precisely
        #     what the model heard. The client can optionally set the language and prompt for
        #     transcription, these offer additional guidance to the transcription service.
        #
        #   @param turn_detection [OpenAI::Models::Realtime::RealtimeAudioInputTurnDetection::ServerVad, OpenAI::Models::Realtime::RealtimeAudioInputTurnDetection::SemanticVad, nil]
        #     Configuration for turn detection, ether Server VAD or Semantic VAD. This can be
        #     set to `null` to turn off, in which case the client must manually trigger model
        #     response.
        #
        #     Server VAD means that the model will detect the start and end of speech based on
        #     audio volume and respond at the end of user speech.
        #
        #     Semantic VAD is more advanced and uses a turn detection model (in conjunction
        #     with VAD) to semantically estimate whether the user has finished speaking, then
        #     dynamically sets a timeout based on this probability. For example, if user audio
        #     trails off with "uhhm", the model will score a low probability of turn end and
        #     wait longer for the user to continue speaking. This can be useful for more
        #     natural conversations, but may have a higher latency.
        #
        #     For `gpt-realtime-whisper` transcription sessions, turn detection must be set to
        #     `null`; VAD is not supported.

        # @see OpenAI::Models::Realtime::RealtimeAudioConfigInput#noise_reduction
        class NoiseReduction < OpenAI::Internal::Type::BaseModel
          # @!attribute strength
          #   Input noise suppression strength. Higher values apply more suppression. Defaults
          #   to 1 when noise reduction is first enabled. Omitting strength from a session
          #   update preserves the current strength.
          #
          #   @return [Float, nil]
          optional :strength, Float

          # @!attribute type
          #   Type of noise reduction. `near_field` is for close-talking microphones such as
          #   headphones, `far_field` is for far-field microphones such as laptop or
          #   conference room microphones.
          #
          #   @return [Symbol, OpenAI::Models::Realtime::NoiseReductionType, nil]
          optional :type, enum: -> { OpenAI::Realtime::NoiseReductionType }

          # @!method initialize(strength: nil, type: nil)
          #   When you supply a `noise_reduction` object, you must set `type` to `near_field`
          #   or `far_field`. Set `noise_reduction` to `null` to turn off input audio noise
          #   reduction. Noise reduction filters audio added to the input audio buffer before
          #   it is sent to VAD and the model. Filtering the audio can improve VAD and turn
          #   detection accuracy (reducing false positives) and model performance by improving
          #   perception of the input audio.
          #
          #   @param strength [Float]
          #     Input noise suppression strength. Higher values apply more suppression. Defaults
          #     to 1 when noise reduction is first enabled. Omitting strength from a session
          #     update preserves the current strength.
          #
          #   @param type [Symbol, OpenAI::Models::Realtime::NoiseReductionType]
          #     Type of noise reduction. `near_field` is for close-talking microphones such as
          #     headphones, `far_field` is for far-field microphones such as laptop or
          #     conference room microphones.
        end
      end
    end
  end
end
