# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseReasoningDeadline
        # @return [OpenAI::Models::Responses::ResponseReasoningDeadlineParam] The input fields for continuing a response.
        def to_input_item
          ResponseReasoningDeadlineParam.new(id: id, deadline: deadline, reason: reason)
        end
      end

      class ResponseCurrentTimeReminder
        # @return [OpenAI::Models::Responses::ResponseCurrentTimeReminderParam] The input fields for continuing a response.
        def to_input_item
          ResponseCurrentTimeReminderParam.new(id: id, current_time: current_time)
        end
      end

      class ResponseClockCall
        # @return [OpenAI::Models::Responses::ResponseClockCallParam] The input fields for continuing a response.
        def to_input_item
          ResponseClockCallParam.new(id: id, call_id: call_id)
        end
      end

      class ResponseClockCallOutput
        # @return [OpenAI::Models::Responses::ResponseClockCallOutputParam] The input fields for continuing a response.
        def to_input_item
          ResponseClockCallOutputParam.new(id: id, call_id: call_id, output: output)
        end
      end
    end

    module Beta
      class BetaResponseReasoningDeadline
        # @return [OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam] The input fields for continuing a response.
        def to_input_item
          BetaResponseReasoningDeadlineParam.new(id: id, deadline: deadline, reason: reason)
        end
      end

      class BetaResponseCurrentTimeReminder
        # @return [OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam] The input fields for continuing a response.
        def to_input_item
          BetaResponseCurrentTimeReminderParam.new(id: id, current_time: current_time)
        end
      end

      class BetaResponseClockCall
        # @return [OpenAI::Models::Beta::BetaResponseClockCallParam] The input fields for continuing a response.
        def to_input_item
          BetaResponseClockCallParam.new(id: id, call_id: call_id)
        end
      end

      class BetaResponseClockCallOutput
        # @return [OpenAI::Models::Beta::BetaResponseClockCallOutputParam] The input fields for continuing a response.
        def to_input_item
          BetaResponseClockCallOutputParam.new(id: id, call_id: call_id, output: output)
        end
      end
    end
  end
end
