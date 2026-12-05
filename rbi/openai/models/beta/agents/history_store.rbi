# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        class HistoryStore < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::Agents::HistoryStore,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :id

          sig { returns(Integer) }
          attr_accessor :created_at

          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_accessor :metadata

          sig { returns(T.nilable(String)) }
          attr_accessor :name

          sig do
            params(

              id: String,

              created_at: Integer,

              metadata: T.nilable(T::Hash[Symbol, String]),

              name: T.nilable(String)
            )
              .returns(T.attached_class)
          end
          def self.new(

            id:,

            created_at:,

            metadata:,

            name:
          )
          end

          sig do
            override.returns(
              {id: String, created_at: Integer, metadata: T.nilable(T::Hash[Symbol, String]), name: T.nilable(String)}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
