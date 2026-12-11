# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoReadCallOutputInput < OpenAI::Internal::Type::BaseModel
        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput::Execution]
        required :execution, enum: -> { OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution }

        # @!attribute output
        #   Return a diagnostic string if the requested media could not be read.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMediaInput, String]
        required :output, union: -> { OpenAI::Responses::ResponseVideoReadCallOutputInput::Output }

        # @!attribute status
        #   The tool finished processing the call and returned media or a diagnostic.
        #
        #   @return [Symbol, :completed]
        required :status, const: :completed

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call_output]
        required :type, const: :video_read_call_output

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!method initialize(call_id:, execution:, output:, id: nil, status: :completed, type: :video_read_call_output)
        #   Media or a diagnostic supplied in response to a video read call.
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput::Execution]
        #
        #   @param output [OpenAI::Models::Responses::ResponseVideoMediaInput, String]
        #     Return a diagnostic string if the requested media could not be read.
        #
        #   @param id [String, nil]
        #
        #   @param status [Symbol, :completed]
        #     The tool finished processing the call and returned media or a diagnostic.
        #
        #   @param type [Symbol, :video_read_call_output]

        # @see OpenAI::Models::Responses::ResponseVideoReadCallOutputInput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Return a diagnostic string if the requested media could not be read.
        #
        # @see OpenAI::Models::Responses::ResponseVideoReadCallOutputInput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Timestamped frames and audio for a requested video interval.
          variant -> { OpenAI::Responses::ResponseVideoMediaInput }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Responses::ResponseVideoMediaInput, String)]
        end
      end
    end
  end
end
