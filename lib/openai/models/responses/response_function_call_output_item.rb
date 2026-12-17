# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # Tool output can mix text, images, files, and audio. Each audio part requires
      # either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
      # never both. Submit tool audio when creating a response over HTTP or WebSocket
      # (`response.create`), counting input tokens, or compacting. `response.steer` and
      # direct Conversations writes do not support tool audio.
      module ResponseFunctionCallOutputItem
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # A text input to the model.
        variant :input_text, -> { OpenAI::Responses::ResponseInputTextContent }

        # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision)
        variant :input_image, -> { OpenAI::Responses::ResponseInputImageContent }

        # A file input to the model.
        variant :input_file, -> { OpenAI::Responses::ResponseInputFileContent }

        # Each recording has exactly one uploaded file ID or base64 data URL. Submit tool audio when creating a response over HTTP or WebSocket (`response.create`), counting input tokens, or compacting. `response.steer` and direct Conversations writes do not support tool audio.
        variant :input_audio, -> { OpenAI::Responses::ResponseToolAudio }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseToolAudio)]
      end
    end
  end
end
