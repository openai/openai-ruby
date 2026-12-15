# frozen_string_literal: true

module OpenAI
  module Resources
    class FineTuning
      class Alpha
        # Manage fine-tuning jobs to tailor a model to your specific training data.
        class Graders
          # @deprecated
          #
          # This operation shut down for self-serve fine-tuning on December 15, 2026.
          # Existing fine-tuned models can serve requests until their base model shuts down.
          # See the
          # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # Run a grader.
          #
          # @overload run(grader:, model_sample:, item: nil, request_options: {})
          #
          # @param grader [OpenAI::Models::Graders::StringCheckGrader, OpenAI::Models::Graders::TextSimilarityGrader, OpenAI::Models::Graders::PythonGrader, OpenAI::Models::Graders::ScoreModelGrader, OpenAI::Models::Graders::MultiGrader]
          #   The grader used for the fine-tuning job.
          #
          # @param model_sample [String]
          #   The model sample to be evaluated. This value will be used to populate the
          #   `sample` namespace. See
          #   [the guide](https://developers.openai.com/api/docs/guides/graders) for more
          #   details. The `output_json` variable will be populated if the model sample is a
          #   valid JSON string.
          #
          # @param item [Object]
          #   The dataset item provided to the grader. This will be used to populate the
          #   `item` namespace. See
          #   [the guide](https://developers.openai.com/api/docs/guides/graders) for more
          #   details.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::FineTuning::Alpha::GraderRunResponse]
          #
          # @see OpenAI::Models::FineTuning::Alpha::GraderRunParams
          def run(params)
            parsed, options = OpenAI::FineTuning::Alpha::GraderRunParams.dump_request(params)
            @client.request(
              method: :post,
              path: "fine_tuning/alpha/graders/run",
              body: parsed,
              model: OpenAI::Models::FineTuning::Alpha::GraderRunResponse,
              security: {bearer_auth: true},
              options: options
            )
          end

          # @deprecated
          #
          # This operation shut down for self-serve fine-tuning on December 15, 2026.
          # Existing fine-tuned models can serve requests until their base model shuts down.
          # See the
          # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # Validate a grader.
          #
          # @overload validate(grader:, request_options: {})
          #
          # @param grader [OpenAI::Models::Graders::StringCheckGrader, OpenAI::Models::Graders::TextSimilarityGrader, OpenAI::Models::Graders::PythonGrader, OpenAI::Models::Graders::ScoreModelGrader, OpenAI::Models::Graders::MultiGrader]
          #   The grader used for the fine-tuning job.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::FineTuning::Alpha::GraderValidateResponse]
          #
          # @see OpenAI::Models::FineTuning::Alpha::GraderValidateParams
          def validate(params)
            parsed, options = OpenAI::FineTuning::Alpha::GraderValidateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "fine_tuning/alpha/graders/validate",
              body: parsed,
              model: OpenAI::Models::FineTuning::Alpha::GraderValidateResponse,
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
