# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        class HistoryStoreCreateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::Agents::HistoryStoreCreateParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_reader :metadata

          sig { params(metadata: T::Hash[Symbol, String]).void }
          attr_writer :metadata

          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig do
            params(

              metadata: T::Hash[Symbol, String],

              name: String,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            metadata: nil,

            name: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {metadata: T::Hash[Symbol, String], name: String, request_options: OpenAI::RequestOptions}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
