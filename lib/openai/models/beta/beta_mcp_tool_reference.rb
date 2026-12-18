# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaMcpToolReference < OpenAI::Internal::Type::BaseModel
        # @!attribute server_label
        #
        #   @return [String]
        required :server_label, String

        # @!attribute type
        #
        #   @return [Symbol, :mcp]
        required :type, const: :mcp

        # @!attribute name
        #   The MCP method name. Omit it to select the entire server.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(server_label:, name: nil, type: :mcp)
        #   @param server_label [String]
        #
        #   @param name [String]
        #     The MCP method name. Omit it to select the entire server.
        #
        #   @param type [Symbol, :mcp]
      end
    end

    BetaMcpToolReference = Beta::BetaMcpToolReference
  end
end
