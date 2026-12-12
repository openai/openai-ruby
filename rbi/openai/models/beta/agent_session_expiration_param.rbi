# typed: strong

module OpenAI
  module Models

    module Beta

      class AgentSessionExpirationParam < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSessionExpirationParam,
            OpenAI::Internal::AnyHash
          )
        end

        # Session timestamp from which to measure inactivity.
        sig { returns(Symbol) }
        attr_accessor :anchor

        # Minutes of inactivity before the session expires.
        sig { returns(Integer) }
        attr_accessor :minutes

        sig do
          params(

            minutes: Integer,

            anchor: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Minutes of inactivity before the session expires.
          minutes:,

          # Session timestamp from which to measure inactivity.

          anchor: :last_active_at
        )
        end

        sig do
          override.returns(
            {anchor: Symbol, minutes: Integer}
          )
        end
        def to_hash
        end

      end

    end

  end
end
