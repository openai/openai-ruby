# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutput::Execution]
        required :execution, enum: -> { OpenAI::Responses::ResponseVideoReadCallOutput::Execution }

        # @!attribute status
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutput::Status]
        required :status, enum: -> { OpenAI::Responses::ResponseVideoReadCallOutput::Status }

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call_output]
        required :type, const: :video_read_call_output

        # @!attribute output
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMedia, String, nil]
        optional :output, union: -> { OpenAI::Responses::ResponseVideoReadCallOutput::Output }

        # @!method initialize(id:, call_id:, execution:, status:, output: nil, type: :video_read_call_output)
        #   Frames, audio, or a diagnostic returned in response to a video read call.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutput::Execution]
        #
        #   @param status [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutput::Status]
        #
        #   @param output [OpenAI::Models::Responses::ResponseVideoMedia, String]
        #     Timestamped frames and audio for a requested video interval.
        #
        #   @param type [Symbol, :video_read_call_output]

        # @see OpenAI::Models::Responses::ResponseVideoReadCallOutput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Responses::ResponseVideoReadCallOutput#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Timestamped frames and audio for a requested video interval.
        #
        # @see OpenAI::Models::Responses::ResponseVideoReadCallOutput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Timestamped frames and audio for a requested video interval.
          variant -> { OpenAI::Responses::ResponseVideoMedia }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Responses::ResponseVideoMedia, String)]
        end
      end
    end
  end
end
