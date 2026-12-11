# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCall::Execution]
        required :execution, enum: -> { OpenAI::Responses::ResponseVideoMetadataCall::Execution }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call]
        required :type, const: :video_metadata_call

        # @!attribute file_id
        #   The uploaded video file ID for a server read.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute video_id
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(id:, call_id:, execution:, file_id: nil, video_id: nil, type: :video_metadata_call)
        #   A request to return the source video's metadata.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCall::Execution]
        #
        #   @param file_id [String]
        #     The uploaded video file ID for a server read.
        #
        #   @param video_id [String]
        #
        #   @param type [Symbol, :video_metadata_call]

        # @see OpenAI::Models::Responses::ResponseVideoMetadataCall#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
