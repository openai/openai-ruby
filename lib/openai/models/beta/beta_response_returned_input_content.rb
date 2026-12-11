# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A text input to the model.
      module BetaResponseReturnedInputContent
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # A text input to the model.
        variant :input_text, -> { OpenAI::Beta::BetaResponseInputText }

        # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision).
        variant :input_image, -> { OpenAI::Beta::BetaResponseInputImage }

        # A file input to the model.
        variant :input_file, -> { OpenAI::Beta::BetaResponseInputFile }

        # An audio input to the model.
        variant :input_audio, -> { OpenAI::Beta::BetaResponseReturnedInputAudio }

        # A stored video reference with its resolved execution mode and source ID.
        variant :input_video_reference, -> { OpenAI::Beta::BetaResponseReturnedVideoReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponseInputText, OpenAI::Models::Beta::BetaResponseInputImage, OpenAI::Models::Beta::BetaResponseInputFile, OpenAI::Models::Beta::BetaResponseReturnedInputAudio, OpenAI::Models::Beta::BetaResponseReturnedVideoReference)]
      end
    end

    BetaResponseReturnedInputContent = Beta::BetaResponseReturnedInputContent
  end
end
