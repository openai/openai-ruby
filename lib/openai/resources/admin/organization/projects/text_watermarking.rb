# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          class TextWatermarking
            # Get a project's effective text watermarking model selection. Available only to
            # organizations enabled for text watermarking. Otherwise, returns HTTP 403 with
            # code text_watermarking_unavailable, even with a valid Admin API key.
            #
            # @overload retrieve(project_id, request_options: {})
            #
            # @param project_id [String]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::ProjectTextWatermarking]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::TextWatermarkingRetrieveParams
            def retrieve(project_id, params = {})
              @client.request(
                method: :get,
                path: ["organization/projects/%1$s/text_watermarking", project_id],
                model: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking,
                security: {admin_api_key_auth: true},
                options: params[:request_options]
              )
            end

            # Replace a project's text watermarking selection or restore the organization
            # default. Available only to organizations enabled for text watermarking.
            # Otherwise, returns HTTP 403 with code text_watermarking_unavailable, even with a
            # valid Admin API key.
            #
            # @overload update(project_id, enabled_model_ids: nil, source: nil, request_options: {})
            #
            # @param project_id [String]
            #
            # @param enabled_model_ids [Array<String>]
            #   Replace the selected model IDs. An empty list disables watermarking. Accepts at
            #   most 100 distinct model IDs; duplicates are ignored.
            #
            # @param source [Symbol, OpenAI::Models::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source]
            #   Use organization_default to restore inheritance without enabled_model_ids. Use
            #   project_override with enabled_model_ids to create an override. A model list
            #   without source also creates an override.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::ProjectTextWatermarking]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::TextWatermarkingUpdateParams
            def update(project_id, params = {})
              parsed, options = OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams.dump_request(params)
              @client.request(
                method: :post,
                path: ["organization/projects/%1$s/text_watermarking", project_id],
                body: parsed,
                model: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking,
                security: {admin_api_key_auth: true},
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
end
