# frozen_string_literal: true

module OpenAI
  module Resources
    # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for
    # November 30, 2026. Use Promptfoo instead.
    #
    # Manage and run evals in the OpenAI platform.
    class Evals
      # Manage and run evals in the OpenAI platform.
      # @return [OpenAI::Resources::Evals::Runs]
      attr_reader :runs

      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
      #
      # Create the structure of an evaluation that can be used to test a model's
      # performance. An evaluation is a set of testing criteria and the config for a
      # data source, which dictates the schema of the data used in the evaluation. After
      # creating an evaluation, you can run it on different models and model parameters.
      # We support several types of graders and datasources. For more information, see
      # the [Evals guide](https://developers.openai.com/api/docs/guides/evals).
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      #
      # @overload create(data_source_config:, testing_criteria:, metadata: nil, name: nil, request_options: {})
      #
      # @param data_source_config [OpenAI::Models::EvalCreateParams::DataSourceConfig::Custom, OpenAI::Models::EvalCreateParams::DataSourceConfig::Logs, OpenAI::Models::EvalCreateParams::DataSourceConfig::StoredCompletions]
      #   The configuration for the data source used for the evaluation runs. Dictates the
      #   schema of the data used in the evaluation.
      #
      # @param testing_criteria [Array<OpenAI::Models::EvalCreateParams::TestingCriterion::LabelModel, OpenAI::Models::Graders::StringCheckGrader, OpenAI::Models::EvalCreateParams::TestingCriterion::TextSimilarity, OpenAI::Models::EvalCreateParams::TestingCriterion::Python, OpenAI::Models::EvalCreateParams::TestingCriterion::ScoreModel>]
      #   A list of graders for all eval runs in this group. Graders can reference
      #   variables in the data source using double curly braces notation, like
      #   `{{item.variable_name}}`. To reference the model's output, use the `sample`
      #   namespace (ie, `{{sample.output_text}}`).
      #
      # @param metadata [Hash{Symbol=>String}, nil]
      #   Set of 16 key-value pairs that can be attached to an object. This can be useful
      #   for storing additional information about the object in a structured format.
      #
      #   Keys are strings with a maximum length of 64 characters. Values are strings with
      #   a maximum length of 512 characters.
      #
      # @param name [String]
      #   The name of the evaluation.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::EvalCreateResponse]
      #
      # @see OpenAI::Models::EvalCreateParams
      def create(params)
        parsed, options = OpenAI::EvalCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "evals",
          body: parsed,
          model: OpenAI::Models::EvalCreateResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
      #
      # Get an evaluation by ID.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      #
      # @overload retrieve(eval_id, request_options: {})
      #
      # @param eval_id [String]
      #   The ID of the evaluation to retrieve.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::EvalRetrieveResponse]
      #
      # @see OpenAI::Models::EvalRetrieveParams
      def retrieve(eval_id, params = {})
        @client.request(
          method: :get,
          path: ["evals/%1$s", eval_id],
          model: OpenAI::Models::EvalRetrieveResponse,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
      #
      # Update certain properties of an evaluation.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      #
      # @overload update(eval_id, metadata: nil, name: nil, request_options: {})
      #
      # @param eval_id [String]
      #   The ID of the evaluation to update.
      #
      # @param metadata [Hash{Symbol=>String}, nil]
      #   Set of 16 key-value pairs that can be attached to an object. This can be useful
      #   for storing additional information about the object in a structured format.
      #
      #   Keys are strings with a maximum length of 64 characters. Values are strings with
      #   a maximum length of 512 characters.
      #
      # @param name [String]
      #   Rename the evaluation.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::EvalUpdateResponse]
      #
      # @see OpenAI::Models::EvalUpdateParams
      def update(eval_id, params = {})
        parsed, options = OpenAI::EvalUpdateParams.dump_request(params)
        @client.request(
          method: :post,
          path: ["evals/%1$s", eval_id],
          body: parsed,
          model: OpenAI::Models::EvalUpdateResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
      #
      # List evaluations for a project.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      #
      # @overload list(after: nil, limit: nil, order: nil, order_by: nil, request_options: {})
      #
      # @param after [String]
      #   Identifier for the last eval from the previous pagination request.
      #
      # @param limit [Integer]
      #   Number of evals to retrieve.
      #
      # @param order [Symbol, OpenAI::Models::EvalListParams::Order]
      #   Sort order for evals by timestamp. Use `asc` for ascending order or `desc` for
      #   descending order.
      #
      # @param order_by [Symbol, OpenAI::Models::EvalListParams::OrderBy]
      #   Evals can be ordered by creation time or last updated time. Use `created_at` for
      #   creation time or `updated_at` for last updated time.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Internal::CursorPage<OpenAI::Models::EvalListResponse>]
      #
      # @see OpenAI::Models::EvalListParams
      def list(params = {})
        parsed, options = OpenAI::EvalListParams.dump_request(params)
        query = OpenAI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "evals",
          query: query,
          page: OpenAI::Internal::CursorPage,
          model: OpenAI::Models::EvalListResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
      #
      # Delete an evaluation.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      #
      # @overload delete(eval_id, request_options: {})
      #
      # @param eval_id [String]
      #   The ID of the evaluation to delete.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::EvalDeleteResponse]
      #
      # @see OpenAI::Models::EvalDeleteParams
      def delete(eval_id, params = {})
        @client.request(
          method: :delete,
          path: ["evals/%1$s", eval_id],
          model: OpenAI::Models::EvalDeleteResponse,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [OpenAI::Client]
      def initialize(client:)
        @client = client
        @runs = OpenAI::Resources::Evals::Runs.new(client: client)
      end
    end
  end
end
