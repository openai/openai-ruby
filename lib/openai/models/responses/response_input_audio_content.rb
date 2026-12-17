# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # Audio in a user message or tool result, supplied as a base64 data URL. The
      # complete clip must be at most 20 minutes and its data URL at most 50 MiB,
      # including the prefix and base64 payload. Remote URLs are not supported.
      # Container formats may omit `format`; raw PCM requires it.
      module ResponseInputAudioContent
        extend OpenAI::Internal::Type::Union

        # Audio in a user message or tool result, supplied as a base64 data URL. The complete clip must be at most 20 minutes and its data URL at most 50 MiB, including the prefix and base64 payload. Remote URLs are not supported. Container formats may omit `format`; raw PCM requires it.
        variant -> { OpenAI::Responses::ResponseInputAudioURL }

        # Audio in a user message or tool result, supplied through the Files API. The uploaded file must be at most 100 MiB and the complete clip at most 20 minutes. Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container formats may omit `format`; raw PCM requires it.
        variant -> { OpenAI::Responses::ResponseInputAudioFile }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile)]
      end
    end
  end
end
