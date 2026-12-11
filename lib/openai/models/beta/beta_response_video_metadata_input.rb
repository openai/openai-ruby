# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMetadataInput < OpenAI::Internal::Type::BaseModel
        # @!attribute duration_seconds
        #
        #   @return [Float]
        required :duration_seconds, Float

        # @!attribute has_audio
        #
        #   @return [Boolean]
        required :has_audio, OpenAI::Internal::Type::Boolean

        # @!attribute height
        #
        #   @return [Integer]
        required :height, Integer

        # @!attribute width
        #
        #   @return [Integer]
        required :width, Integer

        # @!attribute source_fps
        #   The source frame rate. Required for client-executed metadata calls.
        #
        #   @return [Float, nil]
        optional :source_fps, Float, nil?: true

        # @!method initialize(duration_seconds:, has_audio:, height:, width:, source_fps: nil)
        #   Properties of the source video.
        #
        #   @param duration_seconds [Float]
        #
        #   @param has_audio [Boolean]
        #
        #   @param height [Integer]
        #
        #   @param width [Integer]
        #
        #   @param source_fps [Float, nil]
        #     The source frame rate. Required for client-executed metadata calls.
      end
    end

    BetaResponseVideoMetadataInput = Beta::BetaResponseVideoMetadataInput
  end
end
