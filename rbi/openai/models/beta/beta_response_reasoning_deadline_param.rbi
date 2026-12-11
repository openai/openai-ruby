# typed: strong

module OpenAI
  module Models

    BetaResponseReasoningDeadlineParam = Beta::BetaResponseReasoningDeadlineParam

    module Beta

      class BetaResponseReasoningDeadlineParam < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseReasoningDeadlineParam,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :deadline

        sig { returns(OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::OrSymbol) }
        attr_accessor :reason

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(

            id: String,

            deadline: String,

            reason: OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::OrSymbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          # RFC 3339 timestamp in UTC.
          deadline:,

          reason:,

          type: :reasoning_deadline
        )
        end

        sig do
          override.returns(
            {
              id: String,
              deadline: String,
              reason: OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::OrSymbol,
              type: Symbol
            }
          )
        end
        def to_hash
        end

        module Reason
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVATED = T.let(:activated, OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::TaggedSymbol)
          TURN_START = T.let(:turn_start, OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::TaggedSymbol)
          UPDATED = T.let(:updated, OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
