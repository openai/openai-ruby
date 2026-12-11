# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMetadataCallOutputInput < OpenAI::Internal::Type::BaseModel
        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute output
        #   Properties of the source video.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMetadataInput, String]
        required :output, union: -> { OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Output }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call_output]
        required :type, const: :video_metadata_call_output

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput::Execution, nil]
        optional :execution, enum: -> { OpenAI::Responses::ResponseVideoMetadataCallOutputInput::Execution }

        # @!method initialize(call_id:, output:, id: nil, execution: nil, type: :video_metadata_call_output)
        #   Source video metadata or a diagnostic from a server metadata call.
        #
        #   @param call_id [String]
        #
        #   @param output [OpenAI::Models::Responses::ResponseVideoMetadataInput, String]
        #     Properties of the source video.
        #
        #   @param id [String, nil]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput::Execution]
        #
        #   @param type [Symbol, :video_metadata_call_output]

        # Properties of the source video.
        #
        # @see OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Properties of the source video.
          variant -> { OpenAI::Responses::ResponseVideoMetadataInput }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Responses::ResponseVideoMetadataInput, String)]
        end

        # @see OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput#execution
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
