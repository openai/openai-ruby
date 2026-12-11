# typed: strong

module OpenAI
  module Models

    BetaResponseReasoningDeadline = Beta::BetaResponseReasoningDeadline

    module Beta

      class BetaResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseReasoningDeadline,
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
        sig { returns(OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol) }
        attr_accessor :reason

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseReasoningDeadline::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseReasoningDeadline::Agent::OrHash).void }
        attr_writer :agent

        # The UTC deadline for the current turn of persistent reasoning.
        sig do
          params(

            id: String,

            deadline: String,

            reason: OpenAI::Beta::BetaResponseReasoningDeadline::Reason::OrSymbol,

            agent: OpenAI::Beta::BetaResponseReasoningDeadline::Agent::OrHash,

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

          # The agent that produced this item.
          agent: nil,

          type: :reasoning_deadline
        )
        end

        sig do
          override.returns(
            {
              id: String,
              deadline: String,
              reason: OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol,
              type: Symbol,
              agent: OpenAI::Beta::BetaResponseReasoningDeadline::Agent
            }
          )
        end
        def to_hash
        end

        # `activated` starts persistent reasoning, `turn_start` renews it for a new user
        # turn after a final answer, and `updated` records an explicit renewal.
        module Reason
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseReasoningDeadline::Reason) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACTIVATED = T.let(:activated, OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol)
          TURN_START = T.let(:turn_start, OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol)
          UPDATED = T.let(:updated, OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseReasoningDeadline::Reason::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseReasoningDeadline::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The canonical name of the agent that produced this item.
          sig { returns(String) }
          attr_accessor :agent_name

          # The agent that produced this item.
          sig do
            params(

              agent_name: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The canonical name of the agent that produced this item.

            agent_name:
          )
          end

          sig do
            override.returns(
              {agent_name: String}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
