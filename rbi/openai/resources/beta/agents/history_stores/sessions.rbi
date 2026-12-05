# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class HistoryStores

          class Sessions

            # List sessions enrolled in a history store.
            sig {
              params(
                store_id: String,
                limit: T.nilable(Integer),
                page: T.nilable(String),
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Internal::TokenPage[OpenAI::Beta::AgentSession])
            }
            def list(
              store_id,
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
end
