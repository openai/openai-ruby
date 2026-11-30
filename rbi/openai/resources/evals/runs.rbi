# typed: strong

module OpenAI
  module Resources

    class Evals

      # Manage and run evals in the OpenAI platform.
      class Runs

        # Manage and run evals in the OpenAI platform.
        sig { returns(OpenAI::Resources::Evals::Runs::OutputItems) }
        attr_reader :output_items

        # Kicks off a new run for a given evaluation, specifying the data source, and what
        # model configuration to use to test. The datasource will be validated against the
        # schema specified in the config of the evaluation.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        sig {
          params(
            eval_id: String,
            data_source: T.any(
              OpenAI::Evals::CreateEvalJSONLRunDataSource::OrHash,
              OpenAI::Evals::CreateEvalCompletionsRunDataSource::OrHash,
              OpenAI::Evals::RunCreateParams::DataSource::CreateEvalResponsesRunDataSource::OrHash
            ),
            metadata: T.nilable(T::Hash[Symbol, String]),
            name: String,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Models::Evals::RunCreateResponse)
        }
        def create(
          # The ID of the evaluation to create a run for.
          eval_id,
          # Details about the run's data source.
          data_source:,
          # Set of 16 key-value pairs that can be attached to an object. This can be useful
          # for storing additional information about the object in a structured format.
          #
          # Keys are strings with a maximum length of 64 characters. Values are strings with
          # a maximum length of 512 characters.
          metadata: nil,
          # The name of the run.
          name: nil,
          request_options: {}
        )
        end

        # Get an evaluation run by ID.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        sig {
          params(run_id: String, eval_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::Models::Evals::RunRetrieveResponse
          )
        }
        def retrieve(
          # The ID of the run to retrieve.
          run_id,
          # The ID of the evaluation to retrieve runs for.
          eval_id:,
          request_options: {}
        )
        end

        # Get a list of runs for an evaluation.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        sig {
          params(
            eval_id: String,
            after: String,
            limit: Integer,
            order: OpenAI::Evals::RunListParams::Order::OrSymbol,
            status: OpenAI::Evals::RunListParams::Status::OrSymbol,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Internal::CursorPage[OpenAI::Models::Evals::RunListResponse])
        }
        def list(
          # The ID of the evaluation to retrieve runs for.
          eval_id,
          # Identifier for the last run from the previous pagination request.
          after: nil,
          # Number of runs to retrieve.
          limit: nil,
          # Sort order for runs by timestamp. Use `asc` for ascending order or `desc` for
          # descending order. Defaults to `asc`.
          order: nil,
          # Filter runs by status. One of `queued` | `in_progress` | `failed` | `completed`
          # | `canceled`.
          status: nil,
          request_options: {}
        )
        end

        # Delete an eval run.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        sig {
          params(run_id: String, eval_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::Models::Evals::RunDeleteResponse
          )
        }
        def delete(
          # The ID of the run to delete.
          run_id,
          # The ID of the evaluation to delete the run from.
          eval_id:,
          request_options: {}
        )
        end

        # Cancel an ongoing evaluation run.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        sig {
          params(run_id: String, eval_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::Models::Evals::RunCancelResponse
          )
        }
        def cancel(
          # The ID of the run to cancel.
          run_id,
          # The ID of the evaluation whose run you want to cancel.
          eval_id:,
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
end
