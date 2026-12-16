# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class WebhookListParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::WebhookListParams,
              OpenAI::Internal::AnyHash
            )
          end

          # ID of the last webhook endpoint from the previous page.
          sig { returns(T.nilable(String)) }
          attr_accessor :after

          # Maximum number of webhook endpoints to return. Defaults to 20.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Creation order, with ID as the tie-breaker.
          sig { returns(T.nilable(OpenAI::Admin::Organization::WebhookListParams::Order::OrSymbol)) }
          attr_reader :order

          sig { params(order: OpenAI::Admin::Organization::WebhookListParams::Order::OrSymbol).void }
          attr_writer :order

          sig do
            params(

              after: T.nilable(String),

              limit: Integer,

              order: OpenAI::Admin::Organization::WebhookListParams::Order::OrSymbol,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # ID of the last webhook endpoint from the previous page.
            after: nil,

            # Maximum number of webhook endpoints to return. Defaults to 20.
            limit: nil,

            # Creation order, with ID as the tie-breaker.
            order: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                after: T.nilable(String),
                limit: Integer,
                order: OpenAI::Admin::Organization::WebhookListParams::Order::OrSymbol,
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Creation order, with ID as the tie-breaker.
          module Order
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::WebhookListParams::Order) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ASC = T.let(:asc, OpenAI::Admin::Organization::WebhookListParams::Order::TaggedSymbol)
            DESC = T.let(:desc, OpenAI::Admin::Organization::WebhookListParams::Order::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Admin::Organization::WebhookListParams::Order::TaggedSymbol]) }
            def self.values
            end
          end

        end

      end

    end

  end
end
