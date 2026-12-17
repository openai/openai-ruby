# typed: strong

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

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseInputTextContent,
            OpenAI::Responses::ResponseInputImageContent,
            OpenAI::Responses::ResponseInputFileContent,
            OpenAI::Responses::ResponseToolAudio
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseFunctionCallOutputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
