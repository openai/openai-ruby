# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # Tool output can mix text, images, files, and audio. Each audio part requires
      # either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
      # never both. Submit tool audio when creating a response over HTTP or WebSocket
      # (`response.create`), counting input tokens, or compacting. `response.steer` and
      # direct Conversations writes do not support tool audio.
      module BetaResponseFunctionCallOutputItem
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # A text input to the model.
        variant :input_text, -> { OpenAI::Beta::BetaResponseInputTextContent }

        # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision)
        variant :input_image, -> { OpenAI::Beta::BetaResponseInputImageContent }

        # A file input to the model.
        variant :input_file, -> { OpenAI::Beta::BetaResponseInputFileContent }

        # Each recording has exactly one uploaded file ID or base64 data URL. Submit tool audio when creating a response over HTTP or WebSocket (`response.create`), counting input tokens, or compacting. `response.steer` and direct Conversations writes do not support tool audio.
        variant :input_audio, -> { OpenAI::Beta::BetaResponseToolAudio }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseToolAudio)]
      end
    end

    BetaResponseFunctionCallOutputItem = Beta::BetaResponseFunctionCallOutputItem
  end
end
