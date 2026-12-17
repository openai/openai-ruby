# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # A piece of user-message content, including audio and video references.
      module ResponseUserInputContent
        extend OpenAI::Internal::Type::Union

        # A text input to the model.
        variant -> { OpenAI::Responses::ResponseInputTextContent }

        # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision)
        variant -> { OpenAI::Responses::ResponseInputImageContent }

        # A file input to the model.
        variant -> { OpenAI::Responses::ResponseInputFileContent }

        # Audio in a user message or tool result, supplied as a base64 data URL. The complete clip must be at most 20 minutes and its data URL at most 50 MiB, including the prefix and base64 payload. Remote URLs are not supported. Container formats may omit `format`; raw PCM requires it.
        variant -> { OpenAI::Responses::ResponseInputAudioURL }

        # Audio in a user message or tool result, supplied through the Files API. The uploaded file must be at most 100 MiB and the complete clip at most 20 minutes. Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container formats may omit `format`; raw PCM requires it.
        variant -> { OpenAI::Responses::ResponseInputAudioFile }

        # A video the client reads locally.
        variant -> { OpenAI::Responses::ResponseClientVideoReference }

        # An uploaded video the server reads through the Files API.
        variant -> { OpenAI::Responses::ResponseHostedVideoReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference)]
      end
    end
  end
end
