# typed: strong

module OpenAI
  module Models

    BetaResponseInputAudioContent = Beta::BetaResponseInputAudioContent

    module Beta

      # Audio in a user message or tool result, supplied as a base64 data URL. The
      # complete clip must be at most 20 minutes and its data URL at most 50 MiB,
      # including the prefix and base64 payload. Remote URLs are not supported.
      # Container formats may omit `format`; raw PCM requires it.
      module BetaResponseInputAudioContent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseInputAudioURL,
            OpenAI::Beta::BetaResponseInputAudioFile
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseInputAudioContent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
