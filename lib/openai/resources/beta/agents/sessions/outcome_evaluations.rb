# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class Sessions
          class OutcomeEvaluations
            # Returns one evaluation and its latest status.
            #
            # @overload retrieve(evaluation_id, session_id:, outcome_id:, request_options: {})
            #
            # @param evaluation_id [String]
            # @param session_id [String]
            # @param outcome_id [String]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation]
            #
            # @see OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluationRetrieveParams
            def retrieve(evaluation_id, params)
              parsed, options = OpenAI::Beta::Agents::Sessions::OutcomeEvaluationRetrieveParams.dump_request(params)
              session_id = parsed.delete(:session_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              outcome_id = parsed.delete(:outcome_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              @client.request(
                method: :get,
                path: [
                  "agents/sessions/%1$s/outcomes/%2$s/evaluations/%3$s",
                  session_id,
                  outcome_id,
                  evaluation_id
                ],
                headers: {"openai-beta" => "agents=v1"},
                model: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                security: {bearer_auth: true},
                options: options
              )
            end

            # Lists evaluations in turn order, including pending evaluations.
            #
            # @overload list(outcome_id, session_id:, after: nil, limit: nil, order: nil, request_options: {})
            #
            # @param outcome_id [String]
            #   Path param
            #
            # @param session_id [String]
            #   Path param
            #
            # @param after [String]
            #   Query param: Return resources after this resource ID in the selected order.
            #
            # @param limit [Integer]
            #   Query param: The maximum number of resources to return, between 1 and 100.
            #   Defaults to 20.
            #
            # @param order [Symbol, OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluationListParams::Order]
            #   Query param: The order in which resources are returned. Defaults to `desc`.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation>]
            #
            # @see OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluationListParams
            def list(outcome_id, params)
              parsed, options = OpenAI::Beta::Agents::Sessions::OutcomeEvaluationListParams.dump_request(params)
              session_id = parsed.delete(:session_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["agents/sessions/%1$s/outcomes/%2$s/evaluations", session_id, outcome_id],
                query: query,
                headers: {"openai-beta" => "agents=v1"},
                page: OpenAI::Internal::CursorPage,
                model: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                security: {bearer_auth: true},
                options: options
              )
            end

            # @api private
            #
            # @param client [OpenAI::Client]
            def initialize(client:)
              @client = client
            end
          end
        end
      end
    end
  end
end
