# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        class HistoryStoreListParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::Agents::HistoryStoreListParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(T.nilable(Integer)) }
          attr_accessor :limit

          # Pass the next cursor from the previous page, even if that page was empty.
          sig { returns(T.nilable(String)) }
          attr_accessor :page

          sig do
            params(

              limit: T.nilable(Integer),

              page: T.nilable(String),

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            limit: nil,

            # Pass the next cursor from the previous page, even if that page was empty.
            page: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {limit: T.nilable(Integer), page: T.nilable(String), request_options: OpenAI::RequestOptions}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
