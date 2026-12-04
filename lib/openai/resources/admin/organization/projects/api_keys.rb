# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          class APIKeys
            # Retrieves an API key's current retained metadata in the project.
            #
            # Set `include_disabled=true` to retrieve disabled or revoked keys, or active keys
            # whose owners have lost project access. Revoked keys return `status: "inactive"`.
            # Without this option, existing not-found responses are preserved. Keys whose
            # owner or redacted value is no longer retained return `404` even when
            # `include_disabled=true`.
            #
            # @overload retrieve(api_key_id, project_id:, include_disabled: nil, request_options: {})
            #
            # @param api_key_id [String]
            #   Path param: The ID of the API key.
            #
            # @param project_id [String]
            #   Path param: The ID of the project.
            #
            # @param include_disabled [Boolean]
            #   Query param: Allow retrieval of disabled or revoked keys with retained owner and
            #   redacted metadata. Also returns active keys whose owners have lost project
            #   access; their `owner_project_access` is `inactive`. Defaults to `false`,
            #   preserving existing not-found responses.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::ProjectAPIKey]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::APIKeyRetrieveParams
            def retrieve(api_key_id, params)
              parsed, options = OpenAI::Admin::Organization::Projects::APIKeyRetrieveParams.dump_request(params)
              project_id = parsed.delete(:project_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["organization/projects/%1$s/api_keys/%2$s", project_id, api_key_id],
                query: query,
                model: OpenAI::Admin::Organization::Projects::ProjectAPIKey,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # Updates the scopes, expiration, or monthly hard spend limit of an existing
            # project API key, including keys owned by service accounts. Requires permission
            # to write project API keys.
            #
            # Provide at least one of `scopes`, `expires_in_seconds`, or `spend_limit`.
            # Omitted fields stay unchanged. Set `spend_limit` to `null` to remove the limit.
            #
            # `scopes` replaces the key's scope restrictions using the same scope identifiers
            # as the dashboard. An empty array means All permissions, subject to the owner's
            # effective access; it does not mean no access. Use `["api.all.read"]` for
            # read-only access or specific scopes such as `["api.files.read"]` for restricted
            # access. This does not change user or service-account roles or grant admin
            # permissions. Scope changes follow the same authentication-cache propagation as
            # dashboard edits.
            #
            # Provide `expires_in_seconds` to set the expiration relative to this request. The
            # value must satisfy the organization's and project's expiry policies. Expired
            # keys cannot be updated. Retrying resets the expiration relative to the new
            # request. The response contains only the redacted key, not its secret.
            #
            # @overload update(api_key_id, project_id:, expires_in_seconds: nil, scopes: nil, spend_limit: nil, request_options: {})
            #
            # @param api_key_id [String]
            #   Path param: The ID of the API key.
            #
            # @param project_id [String]
            #   Path param: The ID of the project.
            #
            # @param expires_in_seconds [Integer]
            #   Body param: Number of seconds from this request until the API key expires. Must
            #   comply with the organization and project expiry policies. Expired keys cannot be
            #   updated. Retrying resets the expiry relative to the new request. Omit to keep
            #   the current expiration.
            #
            # @param scopes [Array<String>]
            #   Body param: Replace the API key scope restrictions. Omit to leave scopes
            #   unchanged. An empty array removes key restrictions (All permissions), subject to
            #   the owner's effective permissions. Use ["api.all.read"] for read-only access.
            #   Scopes do not change the owner's roles or grant administrative permissions.
            #
            # @param spend_limit [OpenAI::Models::Admin::Organization::Projects::APIKeyUpdateParams::SpendLimit, nil]
            #   Body param: The monthly hard spend limit for this API key. Set to `null` to
            #   remove the limit.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::ProjectAPIKey]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::APIKeyUpdateParams
            def update(api_key_id, params)
              parsed, options = OpenAI::Admin::Organization::Projects::APIKeyUpdateParams.dump_request(params)
              project_id = parsed.delete(:project_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              @client.request(
                method: :post,
                path: ["organization/projects/%1$s/api_keys/%2$s", project_id, api_key_id],
                body: parsed,
                model: OpenAI::Admin::Organization::Projects::ProjectAPIKey,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # Returns a list of API keys in the project. Use `status` to list active,
            # inactive, or all retained keys. Inactive keys include expired, disabled, and
            # revoked keys. Omitting `status` preserves the existing results and ordering,
            # which can include expired keys.
            #
            # Status-filtered lists may take time to reflect changes, including revocations.
            # Keep filters unchanged between pages; each page is a separate read. To check a
            # known key's current retained metadata, use the retrieve endpoint with
            # `include_disabled=true`. Keys whose owner or redacted value is no longer
            # retained are omitted.
            #
            # @overload list(project_id, after: nil, limit: nil, owner_project_access: nil, status: nil, request_options: {})
            #
            # @param project_id [String]
            #   The ID of the project.
            #
            # @param after [String]
            #   A cursor for use in pagination. `after` is an object ID that defines your place
            #   in the list. For instance, if you make a list request and receive 100 objects,
            #   ending with obj_foo, your subsequent call can include after=obj_foo in order to
            #   fetch the next page of the list.
            #
            # @param limit [Integer]
            #   A limit on the number of objects to be returned. Limit can range between 1 and
            #   100, and the default is 20.
            #
            # @param owner_project_access [Symbol, OpenAI::Models::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess]
            #   Filter API keys by whether the owner currently has effective access to the
            #   project. Use `active` for owners with access, `inactive` for owners without
            #   access, or `any` to include retained keys whose owners have lost access. This
            #   filter is independent of the key's `status`. If omitted, the endpoint applies
            #   its existing membership-based visibility rules.
            #
            # @param status [Symbol, OpenAI::Models::Admin::Organization::Projects::APIKeyListParams::Status]
            #   Filter by the credential's status, independently of its owner's project access.
            #   Use `active` for enabled, unexpired keys, `inactive` for expired, disabled, or
            #   revoked keys, or `all` for both. If omitted, existing results and ordering are
            #   preserved, which can include expired keys.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::ConversationCursorPage<OpenAI::Models::Admin::Organization::Projects::ProjectAPIKey>]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::APIKeyListParams
            def list(project_id, params = {})
              parsed, options = OpenAI::Admin::Organization::Projects::APIKeyListParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["organization/projects/%1$s/api_keys", project_id],
                query: query,
                page: OpenAI::Internal::ConversationCursorPage,
                model: OpenAI::Admin::Organization::Projects::ProjectAPIKey,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # Deletes an API key from the project, including keys owned by service accounts.
            #
            # Requires permission to write project API keys. Deleting a service-account key
            # does not delete the service account or its other keys.
            #
            # Returns confirmation of the key deletion.
            #
            # @overload delete(api_key_id, project_id:, request_options: {})
            #
            # @param api_key_id [String]
            #   The ID of the API key.
            #
            # @param project_id [String]
            #   The ID of the project.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Projects::APIKeyDeleteResponse]
            #
            # @see OpenAI::Models::Admin::Organization::Projects::APIKeyDeleteParams
            def delete(api_key_id, params)
              parsed, options = OpenAI::Admin::Organization::Projects::APIKeyDeleteParams.dump_request(params)
              project_id = parsed.delete(:project_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              @client.request(
                method: :delete,
                path: ["organization/projects/%1$s/api_keys/%2$s", project_id, api_key_id],
                model: OpenAI::Models::Admin::Organization::Projects::APIKeyDeleteResponse,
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
