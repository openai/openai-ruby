# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseClientVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, :client]
        required :execution, const: :client

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!attribute video_id
        #   The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @return [String]
        required :video_id, String

        # @!method initialize(video_id:, execution: :client, type: :input_video_reference)
        #   A video the client reads locally.
        #
        #   @param video_id [String]
        #     The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @param execution [Symbol, :client]
        #
        #   @param type [Symbol, :input_video_reference]
      end
    end

    BetaResponseClientVideoReference = Beta::BetaResponseClientVideoReference
  end
end
