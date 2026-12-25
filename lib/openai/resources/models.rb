# frozen_string_literal: true

module OpenAI
  module Internal
    # @generic Elem
    class ModelsPage < Page
      attr_reader :first_id, :last_id, :has_more

      # @api private
      def initialize(client:, req:, response_metadata:, page_data:)
        super
        @first_id = page_data[:first_id]
        @last_id = page_data[:last_id]
        @pagination_available = [true, false].include?(page_data[:has_more])
        @has_more = page_data.fetch(:has_more, false)
      end

      def next_page?
        has_more && !last_id.nil?
      end

      def next_page
        return super unless next_page?

        page = @client.request(OpenAI::Internal::Util.deep_merge(@req, {query: {after: last_id}}))
        unless page.pagination_available
          raise RuntimeError, "Models pagination became unavailable during continuation. Restart the listing."
        end

        page
      end

      protected

      attr_reader :pagination_available
    end
  end

  module Resources
    # List and describe the various models available in the API.
    class Models
      # Retrieves a model instance, providing basic information about the model such as
      # the owner and permissioning.
      #
      # @overload retrieve(model, request_options: {})
      #
      # @param model [String]
      #   The ID of the model to use for this request
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::Model]
      #
      # @see OpenAI::Models::ModelRetrieveParams
      def retrieve(model, params = {})
        @client.request(
          method: :get,
          path: ["models/%1$s", model],
          model: OpenAI::Model,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # Lists the models available to your organization.
      #
      # @overload list(after: nil, limit: nil, order: nil, request_options: {})
      #
      # @param after [String]
      #   Pass the previous page's last_id to continue when has_more is true. Each request
      #   uses the current catalog and permissions. If the model is no longer visible, the
      #   request returns a 400 error. Omit after to restart from the beginning.
      #
      # @param limit [Integer]
      #   Maximum number of models to return. Defaults to 10,000.
      #
      # @param order [Symbol, OpenAI::Models::ModelListParams::Order]
      #   Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      #   oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      #   same order when continuing.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Internal::ModelsPage<OpenAI::Models::Model>]
      #
      # @see OpenAI::Models::ModelListParams
      def list(params = {})
        parsed, options = OpenAI::ModelListParams.dump_request(params)
        query = OpenAI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "models",
          query: query,
          page: OpenAI::Internal::ModelsPage,
          model: OpenAI::Model,
          security: {bearer_auth: true},
          options: options
        )
      end

      # Delete a fine-tuned model. You must have the Owner role in your organization to
      # delete a model.
      #
      # @overload delete(model, request_options: {})
      #
      # @param model [String]
      #   The model to delete
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ModelDeleted]
      #
      # @see OpenAI::Models::ModelDeleteParams
      def delete(model, params = {})
        @client.request(
          method: :delete,
          path: ["models/%1$s", model],
          model: OpenAI::ModelDeleted,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [OpenAI::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
