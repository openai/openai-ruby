# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class Sessions

          class OutcomeEvaluations

            # Returns one evaluation and its latest status.
            sig {
              params(
                evaluation_id: String,
                session_id: String,
                outcome_id: String,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation)
            }
            def retrieve(evaluation_id, session_id:, outcome_id:, request_options: {})
            end

            # Lists evaluations in turn order, including pending evaluations.
            sig {
              params(
                outcome_id: String,
                session_id: String,
                after: String,
                limit: Integer,
                order: OpenAI::Beta::Agents::Sessions::OutcomeEvaluationListParams::Order::OrSymbol,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Internal::CursorPage[OpenAI::Beta::Agents::Sessions::OutcomeEvaluation])
            }
            def list(
              # Path param
              outcome_id,
              # Path param
              session_id:,
              # Query param: Return resources after this resource ID in the selected order.
              after: nil,
              # Query param: The maximum number of resources to return, between 1 and 100.
              # Defaults to 20.
              limit: nil,
              # Query param: The order in which resources are returned. Defaults to `desc`.
              order: nil,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: OpenAI::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end

        end

      end

    end

  end
end
