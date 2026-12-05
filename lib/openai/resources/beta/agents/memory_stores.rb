# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class MemoryStores
          # @return [OpenAI::Resources::Beta::Agents::MemoryStores::Notes]
          attr_reader :notes

          # Create a memory store.
          #
          # @overload create(metadata: nil, name: nil, request_options: {})
          #
          # @param metadata [Hash{Symbol=>String}]
          # @param name [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::MemoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::MemoryStoreCreateParams
          def create(params = {})
            parsed, options = OpenAI::Beta::Agents::MemoryStoreCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "agents/memory_stores",
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::Agents::MemoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # Retrieve a memory store.
          #
          # @overload retrieve(store_id, request_options: {})
          #
          # @param store_id [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::MemoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::MemoryStoreRetrieveParams
          def retrieve(store_id, params = {})
            @client.request(
              method: :get,
              path: ["agents/memory_stores/%1$s", store_id],
              headers: {"openai-beta" => "agents=v1"},
              model: OpenAI::Beta::Agents::MemoryStore,
              security: {bearer_auth: true},
              options: params[:request_options]
            )
          end

          # Update a memory store.
          #
          # @overload update(store_id, metadata: nil, name: nil, request_options: {})
          #
          # @param store_id [String]
          # @param metadata [Hash{Symbol=>String}]
          # @param name [String]
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::Agents::MemoryStore]
          #
          # @see OpenAI::Models::Beta::Agents::MemoryStoreUpdateParams
          def update(store_id, params = {})
            parsed, options = OpenAI::Beta::Agents::MemoryStoreUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["agents/memory_stores/%1$s", store_id],
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::Agents::MemoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # List memory stores.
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
          # @return [OpenAI::Internal::TokenPage<OpenAI::Models::Beta::Agents::MemoryStore>]
          #
          # @see OpenAI::Models::Beta::Agents::MemoryStoreListParams
          def list(params = {})
            parsed, options = OpenAI::Beta::Agents::MemoryStoreListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "agents/memory_stores",
              query: query,
              headers: {"openai-beta" => "agents=v1"},
              page: OpenAI::Internal::TokenPage,
              model: OpenAI::Beta::Agents::MemoryStore,
              security: {bearer_auth: true},
              options: options
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
            @notes = OpenAI::Resources::Beta::Agents::MemoryStores::Notes.new(client: client)
          end
        end
      end
    end
  end
end
