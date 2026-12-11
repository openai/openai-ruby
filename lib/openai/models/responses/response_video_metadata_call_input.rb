# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMetadataCallInput < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallInput::Execution]
        required :execution, enum: -> { OpenAI::Responses::ResponseVideoMetadataCallInput::Execution }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call]
        required :type, const: :video_metadata_call

        # @!attribute file_id
        #   The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        #
        #   @return [String, nil]
        optional :file_id, String, nil?: true

        # @!attribute video_id
        #   The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @return [String, nil]
        optional :video_id, String, nil?: true

        # @!method initialize(id:, call_id:, execution:, file_id: nil, video_id: nil, type: :video_metadata_call)
        #   A request to return the source video's metadata.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallInput::Execution]
        #
        #   @param file_id [String, nil]
        #     The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        #
        #   @param video_id [String, nil]
        #     The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @param type [Symbol, :video_metadata_call]

        # @see OpenAI::Models::Responses::ResponseVideoMetadataCallInput#execution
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
