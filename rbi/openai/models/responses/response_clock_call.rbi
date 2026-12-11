# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseClockCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseClockCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(Symbol) }
        attr_accessor :type

        # A call to the hosted clock. The server provides the result automatically.
        sig do
          params(

            id: String,

            call_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          type: :clock_call
        )
        end

        sig do
          override.returns(
            {id: String, call_id: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
