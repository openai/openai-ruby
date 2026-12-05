# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class MemoryStores

          sig { returns(OpenAI::Resources::Beta::Agents::MemoryStores::Notes) }
          attr_reader :notes

          # Create a memory store.
          sig {
            params(metadata: T::Hash[Symbol, String], name: String, request_options: OpenAI::RequestOptions::OrHash)
              .returns(OpenAI::Beta::Agents::MemoryStore)
          }
          def create(metadata: nil, name: nil, request_options: {})
          end

          # Retrieve a memory store.
          sig {
            params(store_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Beta::Agents::MemoryStore
            )
          }
          def retrieve(store_id, request_options: {})
          end

          # Update a memory store.
          sig {
            params(
              store_id: String,
              metadata: T::Hash[Symbol, String],
              name: String,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Beta::Agents::MemoryStore)
          }
          def update(store_id, metadata: nil, name: nil, request_options: {})
          end

          # List memory stores.
          sig {
            params(limit: T.nilable(Integer), page: T.nilable(String), request_options: OpenAI::RequestOptions::OrHash)
              .returns(OpenAI::Internal::TokenPage[OpenAI::Beta::Agents::MemoryStore])
          }
          def list(
            limit: nil,
            # Pass the next cursor from the previous page, even if that page was empty.
            page: nil,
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
