# frozen_string_literal: true

module OpenAI
  module Resources
    class Evals
      # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for
      # November 30, 2026. Use Promptfoo instead.
      #
      # Manage and run evals in the OpenAI platform.
      class Runs
        # Manage and run evals in the OpenAI platform.
        # @return [OpenAI::Resources::Evals::Runs::OutputItems]
        attr_reader :output_items

        # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
        #
        # Kicks off a new run for a given evaluation, specifying the data source, and what
        # model configuration to use to test. The datasource will be validated against the
        # schema specified in the config of the evaluation.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        #
        # @overload create(eval_id, data_source:, metadata: nil, name: nil, request_options: {})
        #
        # @param eval_id [String]
        #   The ID of the evaluation to create a run for.
        #
        # @param data_source [OpenAI::Models::Evals::CreateEvalJSONLRunDataSource, OpenAI::Models::Evals::CreateEvalCompletionsRunDataSource, OpenAI::Models::Evals::RunCreateParams::DataSource::CreateEvalResponsesRunDataSource]
        #   Details about the run's data source.
        #
        # @param metadata [Hash{Symbol=>String}, nil]
        #   Set of 16 key-value pairs that can be attached to an object. This can be useful
        #   for storing additional information about the object in a structured format.
        #
        #   Keys are strings with a maximum length of 64 characters. Values are strings with
        #   a maximum length of 512 characters.
        #
        # @param name [String]
        #   The name of the run.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Evals::RunCreateResponse]
        #
        # @see OpenAI::Models::Evals::RunCreateParams
        def create(eval_id, params)
          parsed, options = OpenAI::Evals::RunCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["evals/%1$s/runs", eval_id],
            body: parsed,
            model: OpenAI::Models::Evals::RunCreateResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
        #
        # Get an evaluation run by ID.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        #
        # @overload retrieve(run_id, eval_id:, request_options: {})
        #
        # @param run_id [String]
        #   The ID of the run to retrieve.
        #
        # @param eval_id [String]
        #   The ID of the evaluation to retrieve runs for.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Evals::RunRetrieveResponse]
        #
        # @see OpenAI::Models::Evals::RunRetrieveParams
        def retrieve(run_id, params)
          parsed, options = OpenAI::Evals::RunRetrieveParams.dump_request(params)
          eval_id = parsed.delete(:eval_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end

          @client.request(
            method: :get,
            path: ["evals/%1$s/runs/%2$s", eval_id, run_id],
            model: OpenAI::Models::Evals::RunRetrieveResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
        #
        # Get a list of runs for an evaluation.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        #
        # @overload list(eval_id, after: nil, limit: nil, order: nil, status: nil, request_options: {})
        #
        # @param eval_id [String]
        #   The ID of the evaluation to retrieve runs for.
        #
        # @param after [String]
        #   Identifier for the last run from the previous pagination request.
        #
        # @param limit [Integer]
        #   Number of runs to retrieve.
        #
        # @param order [Symbol, OpenAI::Models::Evals::RunListParams::Order]
        #   Sort order for runs by timestamp. Use `asc` for ascending order or `desc` for
        #   descending order. Defaults to `asc`.
        #
        # @param status [Symbol, OpenAI::Models::Evals::RunListParams::Status]
        #   Filter runs by status. One of `queued` | `in_progress` | `failed` | `completed`
        #   | `canceled`.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Evals::RunListResponse>]
        #
        # @see OpenAI::Models::Evals::RunListParams
        def list(eval_id, params = {})
          parsed, options = OpenAI::Evals::RunListParams.dump_request(params)
          query = OpenAI::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["evals/%1$s/runs", eval_id],
            query: query,
            page: OpenAI::Internal::CursorPage,
            model: OpenAI::Models::Evals::RunListResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
        #
        # Delete an eval run.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        #
        # @overload delete(run_id, eval_id:, request_options: {})
        #
        # @param run_id [String]
        #   The ID of the run to delete.
        #
        # @param eval_id [String]
        #   The ID of the evaluation to delete the run from.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Evals::RunDeleteResponse]
        #
        # @see OpenAI::Models::Evals::RunDeleteParams
        def delete(run_id, params)
          parsed, options = OpenAI::Evals::RunDeleteParams.dump_request(params)
          eval_id = parsed.delete(:eval_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end

          @client.request(
            method: :delete,
            path: ["evals/%1$s/runs/%2$s", eval_id, run_id],
            model: OpenAI::Models::Evals::RunDeleteResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @deprecated The Evals API is deprecated. OpenAI scheduled its shutdown for November 30, 2026. Use Promptfoo instead.
        #
        # Cancel an ongoing evaluation run.
        #
        # Deprecated. OpenAI scheduled the shutdown of the Evals API for November 30,
        # 2026.
        # [Migrate to Promptfoo](https://developers.openai.com/cookbook/examples/evaluation/moving-from-openai-evals-to-promptfoo).
        #
        # @overload cancel(run_id, eval_id:, request_options: {})
        #
        # @param run_id [String]
        #   The ID of the run to cancel.
        #
        # @param eval_id [String]
        #   The ID of the evaluation whose run you want to cancel.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Evals::RunCancelResponse]
        #
        # @see OpenAI::Models::Evals::RunCancelParams
        def cancel(run_id, params)
          parsed, options = OpenAI::Evals::RunCancelParams.dump_request(params)
          eval_id = parsed.delete(:eval_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end

          @client.request(
            method: :post,
            path: ["evals/%1$s/runs/%2$s/cancel", eval_id, run_id],
            model: OpenAI::Models::Evals::RunCancelResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [OpenAI::Client]
        def initialize(client:)
          @client = client
          @output_items = OpenAI::Resources::Evals::Runs::OutputItems.new(client: client)
        end
      end
    end
  end
end
