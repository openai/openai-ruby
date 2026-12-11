# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseReasoningDeadline,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        # RFC 3339 timestamp in UTC.
        sig { returns(String) }
        attr_accessor :deadline

        # `activated` starts persistent reasoning, `turn_start` renews it for a new user
        # turn after a final answer, and `updated` records an explicit renewal.
        sig { returns(OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol) }
        attr_accessor :reason

        sig { returns(Symbol) }
        attr_accessor :type

        # The UTC deadline for the current turn of persistent reasoning.
        sig do
          params(

            id: String,

            deadline: String,

            reason: OpenAI::Responses::ResponseReasoningDeadline::Reason::OrSymbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          # RFC 3339 timestamp in UTC.
          deadline:,

          # `activated` starts persistent reasoning, `turn_start` renews it for a new user
          # turn after a final answer, and `updated` records an explicit renewal.
          reason:,

          type: :reasoning_deadline
        )
        end

        sig do
          override.returns(
            {
              id: String,
              deadline: String,
              reason: OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol,
              type: Symbol
            }
          )
        end
        def to_hash
        end

        # `activated` starts persistent reasoning, `turn_start` renews it for a new user
        # turn after a final answer, and `updated` records an explicit renewal.
        module Reason
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseReasoningDeadline::Reason) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVATED = T.let(:activated, OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol)
          TURN_START = T.let(:turn_start, OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol)
          UPDATED = T.let(:updated, OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseReasoningDeadline::Reason::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
