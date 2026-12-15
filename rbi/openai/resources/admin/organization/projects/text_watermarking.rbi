# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Projects

          class TextWatermarking

            # Get a project's effective text watermarking model selection. If the project
            # cannot see all selected fine-tuned models, the read fails with HTTP 409 and
            # `error.code` set to `text_watermarking_selection_incomplete`. Restore access to
            # read the full list. The saved selection stays intact. Available only to
            # organizations enabled for text watermarking. Otherwise, returns HTTP 403 with
            # code text_watermarking_unavailable, even with a valid Admin API key.
            sig {
              params(project_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                OpenAI::Admin::Organization::Projects::ProjectTextWatermarking
              )
            }
            def retrieve(project_id, request_options: {})
            end

            # Replace a project's text watermarking selection or restore the organization
            # default. The bare model ID covers every `service_tier` except `ultrafast`,
            # including `default`, `flex`, `fast`, and `priority`. For `auto`, the resolved
            # tier determines the selection. To enable both regular and ultrafast requests
            # where supported, send
            # `{"enabled_model_ids": ["gpt-6.2-sol", "gpt-6.2-sol (ultrafast)"]}`. Use the
            # suffix only in watermarking settings. Keep the bare model ID in generation
            # requests. An empty object reads the current settings without changing them. If
            # the project cannot see all selected fine-tuned models, the read fails with HTTP
            # 409 and `error.code` set to `text_watermarking_selection_incomplete`. Restore
            # access to read the full list. The saved selection stays intact. A concurrent
            # write can also return HTTP 409 with a null error code. In that case, read the
            # latest settings and retry. Available only to organizations enabled for text
            # watermarking. Otherwise, returns HTTP 403 with code
            # text_watermarking_unavailable, even with a valid Admin API key.
            sig {
              params(
                project_id: String,
                enabled_model_ids: T::Array[String],
                source: OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::OrSymbol,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Admin::Organization::Projects::ProjectTextWatermarking)
            }
            def update(
              project_id,
              # Replace the selected model IDs. An empty list disables watermarking. Accepts at
              # most 100 distinct model IDs; duplicates are ignored.
              enabled_model_ids: nil,
              # Use organization_default to restore inheritance without enabled_model_ids. Use
              # project_override with enabled_model_ids to create an override. A model list
              # without source also creates an override.
              source: nil,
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
end
