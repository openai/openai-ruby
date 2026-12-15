# typed: strong

module OpenAI
  module Resources

    class FineTuning

      class Jobs

        # Manage fine-tuning jobs to tailor a model to your specific training data.
        class Checkpoints

          # This endpoint shuts down on December 15, 2026. See the
          # [fine-tuning shutdown timeline](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # List checkpoints for a fine-tuning job.
          sig {
            params(
              fine_tuning_job_id: String,
              after: String,
              limit: Integer,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Internal::CursorPage[OpenAI::FineTuning::Jobs::FineTuningJobCheckpoint])
          }
          def list(
            # The ID of the fine-tuning job to get checkpoints for.
            fine_tuning_job_id,
            # Identifier for the last checkpoint ID from the previous pagination request.
            after: nil,
            # Number of checkpoints to retrieve.
            limit: nil,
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
end
