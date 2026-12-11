# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A video source. Match its execution to the video_read tool when introducing it.
      module BetaResponseInputVideoReference
        extend OpenAI::Internal::Type::Union

        discriminator :execution

        # A video the client reads locally.
        variant :client, -> { OpenAI::Beta::BetaResponseClientVideoReference }

        # An uploaded video the server reads through the Files API.
        variant :server, -> { OpenAI::Beta::BetaResponseHostedVideoReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference)]
      end
    end

    BetaResponseInputVideoReference = Beta::BetaResponseInputVideoReference
  end
end
