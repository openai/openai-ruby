# frozen_string_literal: true

module OpenAI
  module Resources
    class FineTuning
      class Jobs
        # Manage fine-tuning jobs to tailor a model to your specific training data.
        class Checkpoints
          # @deprecated
          #
          # This operation shut down for self-serve fine-tuning on December 15, 2026.
          # Existing fine-tuned models can serve requests until their base model shuts down.
          # See the
          # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # List checkpoints for a fine-tuning job.
          #
          # @overload list(fine_tuning_job_id, after: nil, limit: nil, request_options: {})
          #
          # @param fine_tuning_job_id [String]
          #   The ID of the fine-tuning job to get checkpoints for.
          #
          # @param after [String]
          #   Identifier for the last checkpoint ID from the previous pagination request.
          #
          # @param limit [Integer]
          #   Number of checkpoints to retrieve.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::CursorPage<OpenAI::Models::FineTuning::Jobs::FineTuningJobCheckpoint>]
          #
          # @see OpenAI::Models::FineTuning::Jobs::CheckpointListParams
          def list(fine_tuning_job_id, params = {})
            parsed, options = OpenAI::FineTuning::Jobs::CheckpointListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["fine_tuning/jobs/%1$s/checkpoints", fine_tuning_job_id],
              query: query,
              page: OpenAI::Internal::CursorPage,
              model: OpenAI::FineTuning::Jobs::FineTuningJobCheckpoint,
              security: {bearer_auth: true},
              options: options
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
  end
end
