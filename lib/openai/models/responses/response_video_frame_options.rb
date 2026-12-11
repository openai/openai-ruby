# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoFrameOptions < OpenAI::Internal::Type::BaseModel
        # @!attribute fps
        #   The requested frame sampling rate in frames per second.
        #
        #   @return [Float]
        required :fps, Float

        # @!attribute crop
        #   A rectangle in full-resolution display pixels measured from the top-left corner
        #   of the source. Apply the crop before resizing.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoFrameOptions::Crop, nil]
        optional :crop, -> { OpenAI::Responses::ResponseVideoFrameOptions::Crop }, nil?: true

        # @!attribute size
        #   The output frame dimensions in pixels after cropping.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoFrameOptions::Size, nil]
        optional :size, -> { OpenAI::Responses::ResponseVideoFrameOptions::Size }, nil?: true

        # @!method initialize(fps:, crop: nil, size: nil)
        #   Frame sampling, resizing, and crop options for a video read.
        #
        #   @param fps [Float]
        #     The requested frame sampling rate in frames per second.
        #
        #   @param crop [OpenAI::Models::Responses::ResponseVideoFrameOptions::Crop, nil]
        #     A rectangle in full-resolution display pixels measured from the top-left corner
        #     of the source. Apply the crop before resizing.
        #
        #   @param size [OpenAI::Models::Responses::ResponseVideoFrameOptions::Size, nil]
        #     The output frame dimensions in pixels after cropping.

        # @see OpenAI::Models::Responses::ResponseVideoFrameOptions#crop
        class Crop < OpenAI::Internal::Type::BaseModel
          # @!attribute height
          #
          #   @return [Integer]
          required :height, Integer

          # @!attribute width
          #
          #   @return [Integer]
          required :width, Integer

          # @!attribute x
          #
          #   @return [Integer]
          required :x, Integer

          # @!attribute y_
          #
          #   @return [Integer]
          required :y_, Integer, api_name: :y

          # @!method initialize(height:, width:, x:, y_:)
          #   A rectangle in full-resolution display pixels measured from the top-left corner
          #   of the source. Apply the crop before resizing.
          #
          #   @param height [Integer]
          #   @param width [Integer]
          #   @param x [Integer]
          #   @param y_ [Integer]
        end

        # @see OpenAI::Models::Responses::ResponseVideoFrameOptions#size
        class Size < OpenAI::Internal::Type::BaseModel
          # @!attribute height
          #
          #   @return [Integer]
          required :height, Integer

          # @!attribute width
          #
          #   @return [Integer]
          required :width, Integer

          # @!method initialize(height:, width:)
          #   The output frame dimensions in pixels after cropping.
          #
          #   @param height [Integer]
          #   @param width [Integer]
        end
      end
    end
  end
end
