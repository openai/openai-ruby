# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module MemoryStores

          class NoteCreateParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::MemoryStores::NoteCreateParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :store_id

            sig { returns(String) }
            attr_accessor :content

            sig { returns(String) }
            attr_accessor :path

            sig do
              params(

                store_id: String,

                content: String,

                path: String,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              store_id:,

              content:,

              path:,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {store_id: String, content: String, path: String, request_options: OpenAI::RequestOptions}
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
