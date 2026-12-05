# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module MemoryStores

          class NoteListParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::MemoryStores::NoteListParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :store_id

            sig { returns(T.nilable(String)) }
            attr_accessor :after

            sig { returns(T.nilable(Integer)) }
            attr_accessor :limit

            sig do
              params(

                store_id: String,

                after: T.nilable(String),

                limit: T.nilable(Integer),

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              store_id:,

              after: nil,

              limit: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  store_id: String,
                  after: T.nilable(String),
                  limit: T.nilable(Integer),
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
