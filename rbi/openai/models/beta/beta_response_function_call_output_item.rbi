# typed: strong

module OpenAI
  module Models

    BetaResponseFunctionCallOutputItem = Beta::BetaResponseFunctionCallOutputItem

    module Beta

      # Tool output can mix text, images, files, and audio. Each audio part requires
      # either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
      # never both. Submit tool audio when creating a response over HTTP or WebSocket
      # (`response.create`), counting input tokens, or compacting. `response.steer` and
      # direct Conversations writes do not support tool audio.
      module BetaResponseFunctionCallOutputItem
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseInputTextContent,
            OpenAI::Beta::BetaResponseInputImageContent,
            OpenAI::Beta::BetaResponseInputFileContent,
            OpenAI::Beta::BetaResponseToolAudio
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseFunctionCallOutputItem::Variants]) }
        def self.variants
        end

      end

    end

  end
end
