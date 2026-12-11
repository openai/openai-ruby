# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # A video source. Match its execution to the video_read tool when introducing it.
      module ResponseInputVideoReference
        extend OpenAI::Internal::Type::Union

        discriminator :execution

        # A video the client reads locally.
        variant :client, -> { OpenAI::Responses::ResponseClientVideoReference }

        # An uploaded video the server reads through the Files API.
        variant :server, -> { OpenAI::Responses::ResponseHostedVideoReference }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference)]
      end
    end
  end
end
