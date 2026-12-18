# typed: strong

module OpenAI
  module Models

    module Responses

      class McpToolReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::McpToolReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :server_label

        sig { returns(Symbol) }
        attr_accessor :type

        # The MCP method name. Omit it to select the entire server.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(

            server_label: String,

            name: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          server_label:,

          # The MCP method name. Omit it to select the entire server.
          name: nil,

          type: :mcp
        )
        end

        sig do
          override.returns(
            {server_label: String, type: Symbol, name: String}
          )
        end
        def to_hash
        end

      end

    end

  end
end
