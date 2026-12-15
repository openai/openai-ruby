# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class TextWatermarking
          # Get the organization's default text watermarking model selection. Available only
          # to organizations enabled for text watermarking. Otherwise, returns HTTP 403 with
          # code text_watermarking_unavailable, even with a valid Admin API key.
          #
          # @overload retrieve(request_options: {})
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationTextWatermarking]
          #
          # @see OpenAI::Models::Admin::Organization::TextWatermarkingRetrieveParams
          def retrieve(params = {})
            @client.request(
              method: :get,
              path: "organization/text_watermarking",
              model: OpenAI::Admin::Organization::OrganizationTextWatermarking,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Replace the organization's default text watermarking model selection. The bare
          # model ID covers every `service_tier` except `ultrafast`, including `default`,
          # `flex`, `fast`, and `priority`. For `auto`, the resolved tier determines the
          # selection. To enable both regular and ultrafast requests where supported, send
          # `{"enabled_model_ids": ["gpt-6.2-sol", "gpt-6.2-sol (ultrafast)"]}`. Use the
          # suffix only in watermarking settings. Keep the bare model ID in generation
          # requests. Available only to organizations enabled for text watermarking.
          # Otherwise, returns HTTP 403 with code text_watermarking_unavailable, even with a
          # valid Admin API key.
          #
          # @overload update(enabled_model_ids: nil, request_options: {})
          #
          # @param enabled_model_ids [Array<String>]
          #   Replace the selected model IDs. An empty list disables watermarking. Accepts at
          #   most 100 distinct model IDs; duplicates are ignored.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::OrganizationTextWatermarking]
          #
          # @see OpenAI::Models::Admin::Organization::TextWatermarkingUpdateParams
          def update(params = {})
            parsed, options = OpenAI::Admin::Organization::TextWatermarkingUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "organization/text_watermarking",
              body: parsed,
              model: OpenAI::Admin::Organization::OrganizationTextWatermarking,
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
