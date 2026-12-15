# frozen_string_literal: true

module OpenAI
  module Resources
    class FineTuning
      class Checkpoints
        # Manage fine-tuning jobs to tailor a model to your specific training data.
        class Permissions
          # @deprecated
          #
          # This operation shut down for self-serve fine-tuning on December 15, 2026.
          # Existing fine-tuned models can serve requests until their base model shuts down.
          # See the
          # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # **NOTE:** Calling this endpoint requires an
          # [admin API key](https://developers.openai.com/api/reference/resources/admin/subresources/organization/subresources/admin_api_keys).
          #
          # This enables organization owners to share fine-tuned models with other projects
          # in their organization.
          #
          # @overload create(fine_tuned_model_checkpoint, project_ids:, request_options: {})
          #
          # @param fine_tuned_model_checkpoint [String]
          #   The ID of the fine-tuned model checkpoint to create a permission for.
          #
          # @param project_ids [Array<String>]
          #   The project identifiers to grant access to.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::Page<OpenAI::Models::FineTuning::Checkpoints::PermissionCreateResponse>]
          #
          # @see OpenAI::Models::FineTuning::Checkpoints::PermissionCreateParams
          def create(fine_tuned_model_checkpoint, params)
            parsed, options = OpenAI::FineTuning::Checkpoints::PermissionCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["fine_tuning/checkpoints/%1$s/permissions", fine_tuned_model_checkpoint],
              body: parsed,
              page: OpenAI::Internal::Page,
              model: OpenAI::Models::FineTuning::Checkpoints::PermissionCreateResponse,
              security: {bearer_auth: true},
              options: options
            )
          end

          # @deprecated Retrieve is deprecated. Please swap to the paginated list method instead.
          #
          # This operation shut down for self-serve fine-tuning on December 15, 2026.
          # Existing fine-tuned models can serve requests until their base model shuts down.
          # See the
          # [fine-tuning deprecation notice](https://developers.openai.com/api/docs/deprecations#update-to-openais-self-serve-fine-tuning).
          #
          # **NOTE:** This endpoint requires an
          # [admin API key](https://developers.openai.com/api/reference/resources/admin/subresources/organization/subresources/admin_api_keys).
          #
          # Organization owners can use this endpoint to view all permissions for a
          # fine-tuned model checkpoint.
          #
          # @overload retrieve(fine_tuned_model_checkpoint, after: nil, limit: nil, order: nil, project_id: nil, request_options: {})
          #
          # @param fine_tuned_model_checkpoint [String]
          #   The ID of the fine-tuned model checkpoint to get permissions for.
          #
          # @param after [String]
          #   Identifier for the last permission ID from the previous pagination request.
          #
          # @param limit [Integer]
          #   Number of permissions to retrieve.
          #
          # @param order [Symbol, OpenAI::Models::FineTuning::Checkpoints::PermissionRetrieveParams::Order]
          #   The order in which to retrieve permissions.
          #
          # @param project_id [String]
          #   The ID of the project to get permissions for.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::FineTuning::Checkpoints::PermissionRetrieveResponse]
          #
          # @see OpenAI::Models::FineTuning::Checkpoints::PermissionRetrieveParams
          def retrieve(fine_tuned_model_checkpoint, params = {})
            parsed, options = OpenAI::FineTuning::Checkpoints::PermissionRetrieveParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["fine_tuning/checkpoints/%1$s/permissions", fine_tuned_model_checkpoint],
              query: query,
              model: OpenAI::Models::FineTuning::Checkpoints::PermissionRetrieveResponse,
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
          # **NOTE:** This endpoint requires an
          # [admin API key](https://developers.openai.com/api/reference/resources/admin/subresources/organization/subresources/admin_api_keys).
          #
          # Organization owners can use this endpoint to view all permissions for a
          # fine-tuned model checkpoint.
          #
          # @overload list(fine_tuned_model_checkpoint, after: nil, limit: nil, order: nil, project_id: nil, request_options: {})
          #
          # @param fine_tuned_model_checkpoint [String]
          #   The ID of the fine-tuned model checkpoint to get permissions for.
          #
          # @param after [String]
          #   Identifier for the last permission ID from the previous pagination request.
          #
          # @param limit [Integer]
          #   Number of permissions to retrieve.
          #
          # @param order [Symbol, OpenAI::Models::FineTuning::Checkpoints::PermissionListParams::Order]
          #   The order in which to retrieve permissions.
          #
          # @param project_id [String]
          #   The ID of the project to get permissions for.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::ConversationCursorPage<OpenAI::Models::FineTuning::Checkpoints::PermissionListResponse>]
          #
          # @see OpenAI::Models::FineTuning::Checkpoints::PermissionListParams
          def list(fine_tuned_model_checkpoint, params = {})
            parsed, options = OpenAI::FineTuning::Checkpoints::PermissionListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: ["fine_tuning/checkpoints/%1$s/permissions", fine_tuned_model_checkpoint],
              query: query,
              page: OpenAI::Internal::ConversationCursorPage,
              model: OpenAI::Models::FineTuning::Checkpoints::PermissionListResponse,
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
          # **NOTE:** This endpoint requires an
          # [admin API key](https://developers.openai.com/api/reference/resources/admin/subresources/organization/subresources/admin_api_keys).
          #
          # Organization owners can use this endpoint to delete a permission for a
          # fine-tuned model checkpoint.
          #
          # @overload delete(permission_id, fine_tuned_model_checkpoint:, request_options: {})
          #
          # @param permission_id [String]
          #   The ID of the fine-tuned model checkpoint permission to delete.
          #
          # @param fine_tuned_model_checkpoint [String]
          #   The ID of the fine-tuned model checkpoint to delete a permission for.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::FineTuning::Checkpoints::PermissionDeleteResponse]
          #
          # @see OpenAI::Models::FineTuning::Checkpoints::PermissionDeleteParams
          def delete(permission_id, params)
            parsed, options = OpenAI::FineTuning::Checkpoints::PermissionDeleteParams.dump_request(params)
            fine_tuned_model_checkpoint = parsed.delete(:fine_tuned_model_checkpoint) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end

            @client.request(
              method: :delete,
              path: [
                "fine_tuning/checkpoints/%1$s/permissions/%2$s",
                fine_tuned_model_checkpoint,
                permission_id
              ],
              model: OpenAI::Models::FineTuning::Checkpoints::PermissionDeleteResponse,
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
