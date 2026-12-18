# typed: strong

module OpenAI
  module Models

    BetaFunctionToolReference = Beta::BetaFunctionToolReference

    module Beta

      class BetaFunctionToolReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaFunctionToolReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_reader :namespace

        sig { params(namespace: String).void }
        attr_writer :namespace

        sig do
          params(

            name: String,

            namespace: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          name:,

          namespace: nil,

          type: :function
        )
        end

        sig do
          override.returns(
            {name: String, type: Symbol, namespace: String}
          )
        end
        def to_hash
        end

      end

    end

  end
end
