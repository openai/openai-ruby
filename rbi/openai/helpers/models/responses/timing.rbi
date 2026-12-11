# typed: true
# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseReasoningDeadlineParam) }
        def to_input_item
        end
      end

      class ResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseCurrentTimeReminderParam) }
        def to_input_item
        end
      end

      class ResponseClockCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseClockCallParam) }
        def to_input_item
        end
      end

      class ResponseClockCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseClockCallOutputParam) }
        def to_input_item
        end
      end
    end

    module Beta
      class BetaResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam) }
        def to_input_item
        end
      end

      class BetaResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam) }
        def to_input_item
        end
      end

      class BetaResponseClockCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseClockCallParam) }
        def to_input_item
        end
      end

      class BetaResponseClockCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseClockCallOutputParam) }
        def to_input_item
        end
      end
    end
  end
end
