# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseCurrentTimeReminder,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :current_time

        sig { returns(Symbol) }
        attr_accessor :type

        # A reminder of the current UTC time that the server supplied to the model.
        sig do
          params(

            id: String,

            current_time: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          # RFC 3339 timestamp in UTC.
          current_time:,

          type: :current_time_reminder
        )
        end

        sig do
          override.returns(
            {id: String, current_time: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
