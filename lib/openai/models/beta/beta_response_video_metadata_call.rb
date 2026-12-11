# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCall::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseVideoMetadataCall::Execution }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call]
        required :type, const: :video_metadata_call

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMetadataCall::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoMetadataCall::Agent }

        # @!attribute file_id
        #   The uploaded video file ID for a server read.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute video_id
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(id:, call_id:, execution:, agent: nil, file_id: nil, video_id: nil, type: :video_metadata_call)
        #   A request to return the source video's metadata.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCall::Execution]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoMetadataCall::Agent]
        #     The agent that produced this item.
        #
        #   @param file_id [String]
        #     The uploaded video file ID for a server read.
        #
        #   @param video_id [String]
        #
        #   @param type [Symbol, :video_metadata_call]

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCall#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCall#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute agent_name
          #   The canonical name of the agent that produced this item.
          #
          #   @return [String]
          required :agent_name, String

          # @!method initialize(agent_name:)
          #   The agent that produced this item.
          #
          #   @param agent_name [String]
          #     The canonical name of the agent that produced this item.
        end
      end
    end

    BetaResponseVideoMetadataCall = Beta::BetaResponseVideoMetadataCall
  end
end
