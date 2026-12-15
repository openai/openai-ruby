# typed: strong

module OpenAI
  module Resources

    class FineTuning

      # Manage fine-tuning jobs to tailor a model to your specific training data.
      class Jobs

        # Manage fine-tuning jobs to tailor a model to your specific training data.
        sig { returns(OpenAI::Resources::FineTuning::Jobs::Checkpoints) }
        attr_reader :checkpoints

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Creates a fine-tuning job which begins the process of creating a new model from
        # a given dataset.
        #
        # Response includes details of the enqueued job including job status and the name
        # of the fine-tuned models once complete.
        #
        # [Learn more about fine-tuning](https://developers.openai.com/api/docs/guides/model-optimization)
        sig {
          params(
            model: T.any(String, OpenAI::FineTuning::JobCreateParams::Model::OrSymbol),
            training_file: String,
            hyperparameters: OpenAI::FineTuning::JobCreateParams::Hyperparameters::OrHash,
            integrations: T.nilable(T::Array[OpenAI::FineTuning::JobCreateParams::Integration::OrHash]),
            metadata: T.nilable(T::Hash[Symbol, String]),
            method_: OpenAI::FineTuning::JobCreateParams::Method::OrHash,
            seed: T.nilable(Integer),
            suffix: T.nilable(String),
            validation_file: T.nilable(String),
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::FineTuning::FineTuningJob)
        }
        def create(
          # The base model of a historical or restricted-access fine-tuning job. Self-serve
          # training ended on December 15, 2026. See the
          # [fine-tuning timeline](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          model:,
          # The ID of an uploaded file that contains training data.
          #
          # See
          # [upload file](https://developers.openai.com/api/reference/resources/files/methods/create)
          # for how to upload a file.
          #
          # Your dataset must be formatted as a JSONL file. Additionally, you must upload
          # your file with the purpose `fine-tune`.
          #
          # The contents of the file should differ depending on if the model uses the
          # [chat](https://developers.openai.com/api/docs/guides/supervised-fine-tuning#formatting-your-data),
          # [completions](https://developers.openai.com/api/docs/guides/supervised-fine-tuning#formatting-your-data)
          # format, or if the fine-tuning method uses the
          # [preference](https://developers.openai.com/api/docs/guides/direct-preference-optimization)
          # format.
          #
          # See the
          # [fine-tuning guide](https://developers.openai.com/api/docs/guides/model-optimization)
          # for more details.
          training_file:,
          # The hyperparameters used for the fine-tuning job. This value is now deprecated
          # in favor of `method`, and should be passed in under the `method` parameter.
          hyperparameters: nil,
          # A list of integrations to enable for your fine-tuning job.
          integrations: nil,
          # Set of 16 key-value pairs that can be attached to an object. This can be useful
          # for storing additional information about the object in a structured format.
          #
          # Keys are strings with a maximum length of 64 characters. Values are strings with
          # a maximum length of 512 characters.
          metadata: nil,
          # The method used for fine-tuning.
          method_: nil,
          # The seed controls the reproducibility of the job. Passing in the same seed and
          # job parameters should produce the same results, but may differ in rare cases. If
          # a seed is not specified, one will be generated for you.
          seed: nil,
          # A string of up to 64 characters that will be added to your fine-tuned model
          # name.
          #
          # For example, a `suffix` of "custom-model-name" would produce a model name like
          # `ft:gpt-4.1-mini-2025-04-14:openai:custom-model-name:7p4lURel`.
          suffix: nil,
          # The ID of an uploaded file that contains validation data.
          #
          # If you provide this file, the data is used to generate validation metrics
          # periodically during fine-tuning. These metrics can be viewed in the fine-tuning
          # results file. The same data should not be present in both train and validation
          # files.
          #
          # Your dataset must be formatted as a JSONL file. You must upload your file with
          # the purpose `fine-tune`.
          #
          # See the
          # [fine-tuning guide](https://developers.openai.com/api/docs/guides/model-optimization)
          # for more details.
          validation_file: nil,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Get info about a fine-tuning job.
        #
        # [Learn more about fine-tuning](https://developers.openai.com/api/docs/guides/model-optimization)
        sig {
          params(fine_tuning_job_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::FineTuning::FineTuningJob
          )
        }
        def retrieve(
          # The ID of the fine-tuning job.
          fine_tuning_job_id,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # List your organization's fine-tuning jobs
        sig {
          params(
            after: String,
            limit: Integer,
            metadata: T.nilable(T::Hash[Symbol, String]),
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Internal::CursorPage[OpenAI::FineTuning::FineTuningJob])
        }
        def list(
          # Identifier for the last job from the previous pagination request.
          after: nil,
          # Number of fine-tuning jobs to retrieve.
          limit: nil,
          # Optional metadata filter. To filter, use the syntax `metadata[k]=v`. Omitting
          # the parameter or passing an empty object applies no metadata filter. An empty
          # value, such as `metadata[k]=`, filters for that key with an empty string value.
          # To select jobs with null metadata, send the literal query string
          # `metadata=null`. Nullable caller types do not specify how a client serializes
          # null for a deep-object parameter. Use a raw query parameter if the client omits
          # null. Do not combine the two query forms.
          metadata: nil,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Immediately cancel a fine-tune job.
        sig {
          params(fine_tuning_job_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::FineTuning::FineTuningJob
          )
        }
        def cancel(
          # The ID of the fine-tuning job to cancel.
          fine_tuning_job_id,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Get status updates for a fine-tuning job.
        sig {
          params(
            fine_tuning_job_id: String,
            after: String,
            limit: Integer,
            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(OpenAI::Internal::CursorPage[OpenAI::FineTuning::FineTuningJobEvent])
        }
        def list_events(
          # The ID of the fine-tuning job to get events for.
          fine_tuning_job_id,
          # Identifier for the last event from the previous pagination request.
          after: nil,
          # Number of events to retrieve.
          limit: nil,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Pause a fine-tune job.
        sig {
          params(fine_tuning_job_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::FineTuning::FineTuningJob
          )
        }
        def pause(
          # The ID of the fine-tuning job to pause.
          fine_tuning_job_id,
          request_options: {}
        )
        end

        # This operation shut down for self-serve fine-tuning on December 15, 2026.
        # Existing fine-tuned models can serve requests until their base model shuts down.
        # See the
        # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
        #
        # Resume a fine-tune job.
        sig {
          params(fine_tuning_job_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
            OpenAI::FineTuning::FineTuningJob
          )
        }
        def resume(
          # The ID of the fine-tuning job to resume.
          fine_tuning_job_id,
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
