# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module MemoryStores

          class MemoryNoteDeleted < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::MemoryStores::MemoryNoteDeleted,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(T::Boolean) }
            attr_accessor :deleted

            sig do
              params(

                id: String,

                deleted: T::Boolean
              )
                .returns(T.attached_class)
            end
            def self.new(

              id:,

              deleted:
            )
            end

            sig do
              override.returns(
                {id: String, deleted: T::Boolean}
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
