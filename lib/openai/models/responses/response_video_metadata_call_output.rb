# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput::Execution]
        required :execution, enum: -> { OpenAI::Responses::ResponseVideoMetadataCallOutput::Execution }

        # @!attribute output
        #   Properties of the source video.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMetadata, String]
        required :output, union: -> { OpenAI::Responses::ResponseVideoMetadataCallOutput::Output }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call_output]
        required :type, const: :video_metadata_call_output

        # @!method initialize(id:, call_id:, execution:, output:, type: :video_metadata_call_output)
        #   Metadata returned in response to a video call.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput::Execution]
        #
        #   @param output [OpenAI::Models::Responses::ResponseVideoMetadata, String]
        #     Properties of the source video.
        #
        #   @param type [Symbol, :video_metadata_call_output]

        # @see OpenAI::Models::Responses::ResponseVideoMetadataCallOutput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Properties of the source video.
        #
        # @see OpenAI::Models::Responses::ResponseVideoMetadataCallOutput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Properties of the source video.
          variant -> { OpenAI::Responses::ResponseVideoMetadata }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Responses::ResponseVideoMetadata, String)]
        end
      end
    end
  end
end
