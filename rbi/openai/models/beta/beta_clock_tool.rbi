# typed: strong

module OpenAI
  module Models

    BetaClockTool = Beta::BetaClockTool

    module Beta

      class BetaClockTool < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaClockTool,
            OpenAI::Internal::AnyHash
          )
        end

        # The tool type. Always `clock`.
        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The tool type. Always `clock`.

          type: :clock
        )
        end

        sig do
          override.returns(
            {type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
