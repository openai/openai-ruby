# typed: strong

module OpenAI
  module Resources

    # Manage and run evals in the OpenAI platform.
    class Evals

      # Manage and run evals in the OpenAI platform.
      sig { returns(OpenAI::Resources::Evals::Runs) }
      attr_reader :runs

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
      sig {
        params(
          data_source_config: T.any(
            OpenAI::EvalCreateParams::DataSourceConfig::Custom::OrHash,
            OpenAI::EvalCreateParams::DataSourceConfig::Logs::OrHash,
            OpenAI::EvalCreateParams::DataSourceConfig::StoredCompletions::OrHash
          ),
          testing_criteria: T::Array[
            T.any(
              OpenAI::EvalCreateParams::TestingCriterion::LabelModel::OrHash,
              OpenAI::Graders::StringCheckGrader::OrHash,
              OpenAI::EvalCreateParams::TestingCriterion::TextSimilarity::OrHash,
              OpenAI::EvalCreateParams::TestingCriterion::Python::OrHash,
              OpenAI::EvalCreateParams::TestingCriterion::ScoreModel::OrHash
            )
          ],
          metadata: T.nilable(T::Hash[Symbol, String]),
          name: String,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Models::EvalCreateResponse)
      }
      def create(
        # The configuration for the data source used for the evaluation runs. Dictates the
        # schema of the data used in the evaluation.
        data_source_config:,
        # A list of graders for all eval runs in this group. Graders can reference
        # variables in the data source using double curly braces notation, like
        # `{{item.variable_name}}`. To reference the model's output, use the `sample`
        # namespace (ie, `{{sample.output_text}}`).
        testing_criteria:,
        # Set of 16 key-value pairs that can be attached to an object. This can be useful
        # for storing additional information about the object in a structured format.
        #
        # Keys are strings with a maximum length of 64 characters. Values are strings with
        # a maximum length of 512 characters.
        metadata: nil,
        # The name of the evaluation.
        name: nil,
        request_options: {}
      )
      end

      # Get an evaluation by ID.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      sig {
        params(eval_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
          OpenAI::Models::EvalRetrieveResponse
        )
      }
      def retrieve(
        # The ID of the evaluation to retrieve.
        eval_id,
        request_options: {}
      )
      end

      # Update certain properties of an evaluation.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      sig {
        params(
          eval_id: String,
          metadata: T.nilable(T::Hash[Symbol, String]),
          name: String,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Models::EvalUpdateResponse)
      }
      def update(
        # The ID of the evaluation to update.
        eval_id,
        # Set of 16 key-value pairs that can be attached to an object. This can be useful
        # for storing additional information about the object in a structured format.
        #
        # Keys are strings with a maximum length of 64 characters. Values are strings with
        # a maximum length of 512 characters.
        metadata: nil,
        # Rename the evaluation.
        name: nil,
        request_options: {}
      )
      end

      # List evaluations for a project.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      sig {
        params(
          after: String,
          limit: Integer,
          order: OpenAI::EvalListParams::Order::OrSymbol,
          order_by: OpenAI::EvalListParams::OrderBy::OrSymbol,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Internal::CursorPage[OpenAI::Models::EvalListResponse])
      }
      def list(
        # Identifier for the last eval from the previous pagination request.
        after: nil,
        # Number of evals to retrieve.
        limit: nil,
        # Sort order for evals by timestamp. Use `asc` for ascending order or `desc` for
        # descending order.
        order: nil,
        # Evals can be ordered by creation time or last updated time. Use `created_at` for
        # creation time or `updated_at` for last updated time.
        order_by: nil,
        request_options: {}
      )
      end

      # Delete an evaluation.
      #
      # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
      # 2026.
      # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
      sig {
        params(eval_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
          OpenAI::Models::EvalDeleteResponse
        )
      }
      def delete(
        # The ID of the evaluation to delete.
        eval_id,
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
