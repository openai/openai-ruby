# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class HistoryStores
          class Sessions
            # List sessions enrolled in a history store.
            #
            # @overload list(store_id, limit: nil, page: nil, request_options: {})
            #
            # @param store_id [String]
            #
            # @param limit [Integer, nil]
            #
            # @param page [String, nil]
            #   Pass the next cursor from the previous page, even if that page was empty.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::TokenPage<OpenAI::Models::Beta::AgentSession>]
            #
            # @see OpenAI::Models::Beta::Agents::HistoryStores::SessionListParams
            def list(store_id, params = {})
              parsed, options = OpenAI::Beta::Agents::HistoryStores::SessionListParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["agents/history_stores/%1$s/sessions", store_id],
                query: query,
                headers: {"openai-beta" => "agents=v1"},
                page: OpenAI::Internal::TokenPage,
                model: OpenAI::Beta::AgentSession,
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
