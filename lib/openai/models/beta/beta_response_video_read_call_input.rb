# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoReadCallInput < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute end_seconds
        #
        #   @return [Float]
        required :end_seconds, Float

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseVideoReadCallInput::Execution }

        # @!attribute modalities
        #
        #   @return [Array<Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Modality>]
        required(
          :modalities,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::BetaResponseVideoReadCallInput::Modality] }
        )

        # @!attribute start_seconds
        #
        #   @return [Float]
        required :start_seconds, Float

        # @!attribute status
        #
        #   @return [Symbol, :completed]
        required :status, const: :completed

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call]
        required :type, const: :video_read_call

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoReadCallInput::Agent }, nil?: true

        # @!attribute compression
        #
        #   @return [Float, nil]
        optional :compression, Float, nil?: true

        # @!attribute file_id
        #   The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        #
        #   @return [String, nil]
        optional :file_id, String, nil?: true

        # @!attribute frames
        #   Frame sampling, resizing, and crop options for a video read.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoFrameOptions, nil]
        optional :frames, -> { OpenAI::Beta::BetaResponseVideoFrameOptions }, nil?: true

        # @!attribute video_id
        #   The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @return [String, nil]
        optional :video_id, String, nil?: true

        # @!method initialize(id:, call_id:, end_seconds:, execution:, modalities:, start_seconds:, agent: nil, compression: nil, file_id: nil, frames: nil, video_id: nil, status: :completed, type: :video_read_call)
        #   A request to read an interval of video. Only completed calls can be replayed.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param end_seconds [Float]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Execution]
        #
        #   @param modalities [Array<Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Modality>]
        #
        #   @param start_seconds [Float]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoReadCallInput::Agent, nil]
        #     The agent that produced this item.
        #
        #   @param compression [Float, nil]
        #
        #   @param file_id [String, nil]
        #     The uploaded video file ID for server execution, 1 to 64 UTF-8 bytes.
        #
        #   @param frames [OpenAI::Models::Beta::BetaResponseVideoFrameOptions, nil]
        #     Frame sampling, resizing, and crop options for a video read.
        #
        #   @param video_id [String, nil]
        #     The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @param status [Symbol, :completed]
        #
        #   @param type [Symbol, :video_read_call]

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallInput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          FRAMES = :frames
          AUDIO = :audio

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallInput#agent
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

    BetaResponseVideoReadCallInput = Beta::BetaResponseVideoReadCallInput
  end
end
