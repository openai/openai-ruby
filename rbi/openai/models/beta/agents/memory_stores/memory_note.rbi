# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module MemoryStores

          class MemoryNote < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::MemoryStores::MemoryNote,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(String) }
            attr_accessor :content

            sig { returns(Integer) }
            attr_accessor :created_at

            sig { returns(String) }
            attr_accessor :path

            sig { returns(Integer) }
            attr_accessor :revision

            sig { returns(Integer) }
            attr_accessor :updated_at

            sig do
              params(

                id: String,

                content: String,

                created_at: Integer,

                path: String,

                revision: Integer,

                updated_at: Integer
              )
                .returns(T.attached_class)
            end
            def self.new(

              id:,

              content:,

              created_at:,

              path:,

              revision:,

              updated_at:
            )
            end

            sig do
              override.returns(
                {id: String, content: String, created_at: Integer, path: String, revision: Integer, updated_at: Integer}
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
