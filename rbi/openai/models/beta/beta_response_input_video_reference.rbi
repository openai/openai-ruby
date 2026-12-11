# typed: strong

module OpenAI
  module Models

    BetaResponseInputVideoReference = Beta::BetaResponseInputVideoReference

    module Beta

      # A video source. Match its execution to the video_read tool when introducing it.
      module BetaResponseInputVideoReference
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseClientVideoReference,
            OpenAI::Beta::BetaResponseHostedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseInputVideoReference::Variants]) }
        def self.variants
        end

      end

    end

  end
end
