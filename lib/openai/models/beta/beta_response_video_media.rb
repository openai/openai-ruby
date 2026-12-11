# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMedia < OpenAI::Internal::Type::BaseModel
        # @!attribute audio
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMedia::Audio, nil]
        optional :audio, -> { OpenAI::Beta::BetaResponseVideoMedia::Audio }

        # @!attribute frames
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponseVideoMedia::Frame>, nil]
        optional :frames, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::BetaResponseVideoMedia::Frame] }

        # @!method initialize(audio: nil, frames: nil)
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @param audio [OpenAI::Models::Beta::BetaResponseVideoMedia::Audio]
        #   @param frames [Array<OpenAI::Models::Beta::BetaResponseVideoMedia::Frame>]

        # @see OpenAI::Models::Beta::BetaResponseVideoMedia#audio
        class Audio < OpenAI::Internal::Type::BaseModel
          # @!attribute start_seconds
          #
          #   @return [Float]
          required :start_seconds, Float

          # @!attribute audio_url
          #
          #   @return [String, nil]
          optional :audio_url, String

          # @!method initialize(start_seconds:, audio_url: nil)
          #   @param start_seconds [Float]
          #   @param audio_url [String]
        end

        class Frame < OpenAI::Internal::Type::BaseModel
          # @!attribute timestamp_seconds
          #
          #   @return [Float]
          required :timestamp_seconds, Float

          # @!attribute image_url
          #
          #   @return [String, nil]
          optional :image_url, String

          # @!method initialize(timestamp_seconds:, image_url: nil)
          #   @param timestamp_seconds [Float]
          #   @param image_url [String]
        end
      end
    end

    BetaResponseVideoMedia = Beta::BetaResponseVideoMedia
  end
end
