# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseHostedVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, :server]
        required :execution, const: :server

        # @!attribute file_id
        #   The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
        #
        #   @return [String]
        required :file_id, String

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!method initialize(file_id:, execution: :server, type: :input_video_reference)
        #   An uploaded video the server reads through the Files API.
        #
        #   @param file_id [String]
        #     The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
        #
        #   @param execution [Symbol, :server]
        #
        #   @param type [Symbol, :input_video_reference]
      end
    end

    BetaResponseHostedVideoReference = Beta::BetaResponseHostedVideoReference
  end
end
