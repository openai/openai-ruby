# typed: strong

module OpenAI
  module Models

    BetaResponseClockCallOutputParam = Beta::BetaResponseClockCallOutputParam

    module Beta

      class BetaResponseClockCallOutputParam < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseClockCallOutputParam,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :output

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(

            id: String,

            call_id: String,

            output: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          # RFC 3339 timestamp in UTC.
          output:,

          type: :clock_call_output
        )
        end

        sig do
          override.returns(
            {id: String, call_id: String, output: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
