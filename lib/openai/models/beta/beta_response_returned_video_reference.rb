# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseReturnedVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseReturnedVideoReference::Execution }

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!attribute file_id
        #   The uploaded file ID returned for server execution.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute video_id
        #   The local identifier returned for client execution.
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(execution:, file_id: nil, video_id: nil, type: :input_video_reference)
        #   A stored video reference with its resolved execution mode and source ID.
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::Execution]
        #
        #   @param file_id [String]
        #     The uploaded file ID returned for server execution.
        #
        #   @param video_id [String]
        #     The local identifier returned for client execution.
        #
        #   @param type [Symbol, :input_video_reference]

        # @see OpenAI::Models::Beta::BetaResponseReturnedVideoReference#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseReturnedVideoReference = Beta::BetaResponseReturnedVideoReference
  end
end
