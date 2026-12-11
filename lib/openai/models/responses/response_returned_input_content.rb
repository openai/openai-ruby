# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # A text input to the model.
      module ResponseReturnedInputContent
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # A text input to the model.
        variant :input_text, -> { OpenAI::Responses::ResponseInputText }

        # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision).
        variant :input_image, -> { OpenAI::Responses::ResponseInputImage }

        # A file input to the model.
        variant :input_file, -> { OpenAI::Responses::ResponseInputFile }

        # An audio input to the model.
        variant :input_audio, -> { OpenAI::Responses::ResponseReturnedInputAudio }

        # A stored video reference with its resolved execution mode and source ID.
        variant :input_video_reference, -> { OpenAI::Responses::ResponseReturnedVideoReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseInputText, OpenAI::Models::Responses::ResponseInputImage, OpenAI::Models::Responses::ResponseInputFile, OpenAI::Models::Responses::ResponseReturnedInputAudio, OpenAI::Models::Responses::ResponseReturnedVideoReference)]
      end
    end
  end
end
