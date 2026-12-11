# typed: strong

module OpenAI
  module Models

    BetaResponseClockCall = Beta::BetaResponseClockCall

    module Beta

      class BetaResponseClockCall < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseClockCall,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseClockCall::Agent)) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::BetaResponseClockCall::Agent::OrHash).void }
        attr_writer :agent

        # A call to the hosted clock. The server provides the result automatically.
        sig do
          params(

            id: String,

            call_id: String,

            agent: OpenAI::Beta::BetaResponseClockCall::Agent::OrHash,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          id:,

          call_id:,

          # The agent that produced this item.
          agent: nil,

          type: :clock_call
        )
        end

        sig do
          override.returns(
            {id: String, call_id: String, type: Symbol, agent: OpenAI::Beta::BetaResponseClockCall::Agent}
          )
        end
        def to_hash
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseClockCall::Agent,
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
