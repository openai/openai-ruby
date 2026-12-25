# typed: strong

module OpenAI
  module Models

    class ModelListParams < OpenAI::Internal::Type::BaseModel

      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      OrHash = T.type_alias do
        T.any(
          OpenAI::ModelListParams,
          OpenAI::Internal::AnyHash
        )
      end

      # Pass the previous page's last_id to continue when has_more is true. Each request
      # uses the current catalog and permissions. If the model is no longer visible, the
      # request returns a 400 error. Omit after to restart from the beginning.
      sig { returns(T.nilable(String)) }
      attr_reader :after

      sig { params(after: String).void }
      attr_writer :after

      # Maximum number of models to return. Defaults to 10,000.
      sig { returns(T.nilable(Integer)) }
      attr_reader :limit

      sig { params(limit: Integer).void }
      attr_writer :limit

      # Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      # oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      # same order when continuing.
      sig { returns(T.nilable(OpenAI::ModelListParams::Order::OrSymbol)) }
      attr_reader :order

      sig { params(order: OpenAI::ModelListParams::Order::OrSymbol).void }
      attr_writer :order

      sig do
        params(

          after: String,

          limit: Integer,

          order: OpenAI::ModelListParams::Order::OrSymbol,

          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(

        # Pass the previous page's last_id to continue when has_more is true. Each request
        # uses the current catalog and permissions. If the model is no longer visible, the
        # request returns a 400 error. Omit after to restart from the beginning.
        after: nil,

        # Maximum number of models to return. Defaults to 10,000.
        limit: nil,

        # Sort by creation time. Use `desc` for newest first (the default) or `asc` for
        # oldest first. Exact ties are ordered by model ID in the same direction. Keep the
        # same order when continuing.
        order: nil,

        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            after: String,
            limit: Integer,
            order: OpenAI::ModelListParams::Order::OrSymbol,
            request_options: OpenAI::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      # oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      # same order when continuing.
      module Order
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ModelListParams::Order) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ASC = T.let(:asc, OpenAI::ModelListParams::Order::TaggedSymbol)
        DESC = T.let(:desc, OpenAI::ModelListParams::Order::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ModelListParams::Order::TaggedSymbol]) }
        def self.values
        end
      end

    end

  end
end
