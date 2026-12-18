# typed: strong

module OpenAI
  module Models

    BetaNamespaceToolReference = Beta::BetaNamespaceToolReference

    module Beta

      class BetaNamespaceToolReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaNamespaceToolReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :type

        sig do
          params(

            name: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          name:,

          type: :namespace
        )
        end

        sig do
          override.returns(
            {name: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
