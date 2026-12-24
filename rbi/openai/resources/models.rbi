# typed: strong

module OpenAI

  module Internal
    class ModelsPage < Page
      Elem = type_member

      sig { returns(T.nilable(String)) }
      attr_reader :first_id

      sig { returns(T.nilable(String)) }
      attr_reader :last_id

      sig { returns(T::Boolean) }
      attr_reader :has_more
    end
  end

  module Resources

    # List and describe the various models available in the API.
    class Models

      # Retrieves a model instance, providing basic information about the model such as
      # the owner and permissioning.
      sig { params(model: String, request_options: OpenAI::RequestOptions::OrHash).returns(OpenAI::Model) }
      def retrieve(
        # The ID of the model to use for this request
        model,
        request_options: {}
      )
      end

      # Lists the models available to your organization.
      sig {
        params(
          after: String,
          limit: Integer,
          order: OpenAI::ModelListParams::Order::OrSymbol,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Internal::ModelsPage[OpenAI::Model])
      }
      def list(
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

      # Delete a fine-tuned model. You must have the Owner role in your organization to
      # delete a model.
      sig { params(model: String, request_options: OpenAI::RequestOptions::OrHash).returns(OpenAI::ModelDeleted) }
      def delete(
        # The model to delete
        model,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: OpenAI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end

  end
end
