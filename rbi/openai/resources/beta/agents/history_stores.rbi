# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class HistoryStores

          sig { returns(OpenAI::Resources::Beta::Agents::HistoryStores::Sessions) }
          attr_reader :sessions

          # Create a history store.
          sig {
            params(metadata: T::Hash[Symbol, String], name: String, request_options: OpenAI::RequestOptions::OrHash)
              .returns(OpenAI::Beta::Agents::HistoryStore)
          }
          def create(metadata: nil, name: nil, request_options: {})
          end

          # Retrieve a history store.
          sig {
            params(store_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Beta::Agents::HistoryStore
            )
          }
          def retrieve(store_id, request_options: {})
          end

          # Update a history store name or metadata.
          sig {
            params(
              store_id: String,
              metadata: T::Hash[Symbol, String],
              name: String,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Beta::Agents::HistoryStore)
          }
          def update(store_id, metadata: nil, name: nil, request_options: {})
          end

          # List history stores.
          sig {
            params(limit: T.nilable(Integer), page: T.nilable(String), request_options: OpenAI::RequestOptions::OrHash)
              .returns(OpenAI::Internal::TokenPage[OpenAI::Beta::Agents::HistoryStore])
          }
          def list(
            limit: nil,
            # Pass the next cursor from the previous page, even if that page was empty.
            page: nil,
            request_options: {}
          )
          end

          # Delete a history store without deleting its source sessions.
          sig {
            params(store_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Beta::Agents::HistoryStoreDeleted
            )
          }
          def delete(store_id, request_options: {})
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
