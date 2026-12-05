# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class HistoryStores
          # @return [OpenAI::Resources::Beta::Agents::HistoryStores::Sessions]
          attr_reader :sessions

          # Create a history store.
          #
          # @overload create(metadata: nil, name: nil, request_options: {})
          #
          # @param metadata [Hash{Symbol=>String}]
          # @param name [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::HistoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::HistoryStoreCreateParams
          def create(params = {})
            parsed, options = OpenAI::Beta::Agents::HistoryStoreCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "agents/history_stores",
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::Agents::HistoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # Retrieve a history store.
          #
          # @overload retrieve(store_id, request_options: {})
          #
          # @param store_id [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::HistoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::HistoryStoreRetrieveParams
          def retrieve(store_id, params = {})
            @client.request(
              method: :get,
              path: ["agents/history_stores/%1$s", store_id],
              headers: {"openai-beta" => "agents=v1"},
              model: OpenAI::Beta::Agents::HistoryStore,
              security: {bearer_auth: true},
              options: params[:request_options]
            )
          end

          # Update a history store name or metadata.
          #
          # @overload update(store_id, metadata: nil, name: nil, request_options: {})
          #
          # @param store_id [String]
          # @param metadata [Hash{Symbol=>String}]
          # @param name [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::HistoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::HistoryStoreUpdateParams
          def update(store_id, params = {})
            parsed, options = OpenAI::Beta::Agents::HistoryStoreUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["agents/history_stores/%1$s", store_id],
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::Agents::HistoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # List history stores.
          #
          # @overload list(limit: nil, page: nil, request_options: {})
          #
          # @param limit [Integer, nil]
          #
          # @param page [String, nil]
          #   Pass the next cursor from the previous page, even if that page was empty.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::TokenPage<OpenAI::Models::Beta::Agents::HistoryStore>]
          #
          # @see OpenAI::Models::Beta::Agents::HistoryStoreListParams
          def list(params = {})
            parsed, options = OpenAI::Beta::Agents::HistoryStoreListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "agents/history_stores",
              query: query,
              headers: {"openai-beta" => "agents=v1"},
              page: OpenAI::Internal::TokenPage,
              model: OpenAI::Beta::Agents::HistoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # Delete a history store without deleting its source sessions.
          #
          # @overload delete(store_id, request_options: {})
          #
          # @param store_id [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::HistoryStoreDeleted]
          #
          # @see OpenAI::Models::Beta::Agents::HistoryStoreDeleteParams
          def delete(store_id, params = {})
            @client.request(
              method: :delete,
              path: ["agents/history_stores/%1$s", store_id],
              headers: {"openai-beta" => "agents=v1"},
              model: OpenAI::Beta::Agents::HistoryStoreDeleted,
              security: {bearer_auth: true},
              options: params[:request_options]
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
            @sessions = OpenAI::Resources::Beta::Agents::HistoryStores::Sessions.new(client: client)
          end
        end
      end
    end
  end
end
