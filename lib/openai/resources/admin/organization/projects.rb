# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          # @return [OpenAI::Resources::Admin::Organization::Projects::Users]
          attr_reader :users

          # @return [OpenAI::Resources::Admin::Organization::Projects::ServiceAccounts]
          attr_reader :service_accounts

          # @return [OpenAI::Resources::Admin::Organization::Projects::APIKeys]
          attr_reader :api_keys

          # @return [OpenAI::Resources::Admin::Organization::Projects::RateLimits]
          attr_reader :rate_limits

          # @return [OpenAI::Resources::Admin::Organization::Projects::ModelPermissions]
          attr_reader :model_permissions

          # @return [OpenAI::Resources::Admin::Organization::Projects::ServiceTierSettings]
          attr_reader :service_tier_settings

          # @return [OpenAI::Resources::Admin::Organization::Projects::HostedToolPermissions]
          attr_reader :hosted_tool_permissions

          # @return [OpenAI::Resources::Admin::Organization::Projects::Groups]
          attr_reader :groups

          # @return [OpenAI::Resources::Admin::Organization::Projects::Roles]
          attr_reader :roles

          # @return [OpenAI::Resources::Admin::Organization::Projects::DataRetention]
          attr_reader :data_retention

          # @return [OpenAI::Resources::Admin::Organization::Projects::SpendLimit]
          attr_reader :spend_limit

          # @return [OpenAI::Resources::Admin::Organization::Projects::SpendAlerts]
          attr_reader :spend_alerts

          # @return [OpenAI::Resources::Admin::Organization::Projects::Certificates]
          attr_reader :certificates

          # @return [OpenAI::Resources::Admin::Organization::Projects::Health]
          attr_reader :health

          # @return [OpenAI::Resources::Admin::Organization::Projects::TextWatermarking]
          attr_reader :text_watermarking

          # @return [OpenAI::Resources::Admin::Organization::Projects::APIKeyExpiryPolicy]
          attr_reader :api_key_expiry_policy

          # Create a new project in the organization. Projects can be created and archived,
          # but cannot be deleted.
          #
          # @overload create(name:, external_key_id: nil, geography: nil, residency: nil, request_options: {})
          #
          # @param name [String]
          #   The friendly name of the project, this name appears in reports.
          #
          # @param external_key_id [String, nil]
          #   External key ID to associate with the project.
          #
          # @param geography [String, nil]
          #   Create the project with the specified data residency region. Your organization
          #   must have access to Data residency functionality in order to use. See
          #   [data residency controls](https://developers.openai.com/api/docs/guides/your-data#data-residency-controls)
          #   to review the functionality and limitations of setting this field. Deprecated:
          #   use `residency` instead. Do not provide both `geography` and `residency`.
          #
          # @param residency [Symbol, OpenAI::Models::Admin::Organization::ProjectResidency, nil]
          #   Create the project with the specified residency configuration. Your organization
          #   must have access to the requested residency configuration in order to use it.
          #   See
          #   [data residency controls](https://developers.openai.com/api/docs/guides/your-data#data-residency-controls)
          #   to review the functionality and limitations of setting this field.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::Project]
          #
          # @see OpenAI::Models::Admin::Organization::ProjectCreateParams
          def create(params)
            parsed, options = OpenAI::Admin::Organization::ProjectCreateParams.dump_request(params)
            @client.request(
              method: :post,
              path: "organization/projects",
              body: parsed,
              model: OpenAI::Admin::Organization::Project,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Retrieves a project.
          #
          # @overload retrieve(project_id, request_options: {})
          #
          # @param project_id [String]
          #   The ID of the project.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::Project]
          #
          # @see OpenAI::Models::Admin::Organization::ProjectRetrieveParams
          def retrieve(project_id, params = {})
            @client.request(
              method: :get,
              path: ["organization/projects/%1$s", project_id],
              model: OpenAI::Admin::Organization::Project,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # Modifies a project in the organization.
          #
          # @overload update(project_id, access_programs: nil, external_key_id: nil, geography: nil, name: nil, request_options: {})
          #
          # @param project_id [String]
          #   The ID of the project.
          #
          # @param access_programs [OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms]
          #   Access settings for an existing project. Omit this field to keep the current
          #   settings. Send changes to `external_key_id` in a separate request.
          #
          # @param external_key_id [String, nil]
          #   External key ID to associate with the project.
          #
          # @param geography [String, nil]
          #   Geography for the project. Deprecated: use `residency` when creating a project
          #   to configure data residency. This field is retained for backward compatibility.
          #
          # @param name [String, nil]
          #   The updated name of the project, this name appears in reports.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::Project]
          #
          # @see OpenAI::Models::Admin::Organization::ProjectUpdateParams
          def update(project_id, params = {})
            parsed, options = OpenAI::Admin::Organization::ProjectUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["organization/projects/%1$s", project_id],
              body: parsed,
              model: OpenAI::Admin::Organization::Project,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Returns a list of projects.
          #
          # @overload list(after: nil, include_archived: nil, limit: nil, request_options: {})
          #
          # @param after [String]
          #   A cursor for use in pagination. `after` is an object ID that defines your place
          #   in the list. For instance, if you make a list request and receive 100 objects,
          #   ending with obj_foo, your subsequent call can include after=obj_foo in order to
          #   fetch the next page of the list.
          #
          # @param include_archived [Boolean]
          #   If `true` returns all projects including those that have been `archived`.
          #   Archived projects are not included by default.
          #
          # @param limit [Integer]
          #   A limit on the number of objects to be returned. Limit can range between 1 and
          #   100, and the default is 20.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::ConversationCursorPage<OpenAI::Models::Admin::Organization::Project>]
          #
          # @see OpenAI::Models::Admin::Organization::ProjectListParams
          def list(params = {})
            parsed, options = OpenAI::Admin::Organization::ProjectListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/projects",
              query: query,
              page: OpenAI::Internal::ConversationCursorPage,
              model: OpenAI::Admin::Organization::Project,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Archives a project in the organization. Archived projects cannot be used or
          # updated.
          #
          # @overload archive(project_id, request_options: {})
          #
          # @param project_id [String]
          #   The ID of the project.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::Project]
          #
          # @see OpenAI::Models::Admin::Organization::ProjectArchiveParams
          def archive(project_id, params = {})
            @client.request(
              method: :post,
              path: ["organization/projects/%1$s/archive", project_id],
              model: OpenAI::Admin::Organization::Project,
              security: {admin_api_key_auth: true},
              options: params[:request_options]
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
            @users = OpenAI::Resources::Admin::Organization::Projects::Users.new(client: client)
            @service_accounts = OpenAI::Resources::Admin::Organization::Projects::ServiceAccounts.new(client: client)
            @api_keys = OpenAI::Resources::Admin::Organization::Projects::APIKeys.new(client: client)
            @rate_limits = OpenAI::Resources::Admin::Organization::Projects::RateLimits.new(client: client)
            @model_permissions = OpenAI::Resources::Admin::Organization::Projects::ModelPermissions.new(client: client)
            @service_tier_settings = OpenAI::Resources::Admin::Organization::Projects::ServiceTierSettings.new(
              client: client
            )
            @hosted_tool_permissions = OpenAI::Resources::Admin::Organization::Projects::HostedToolPermissions.new(
              client: client
            )
            @groups = OpenAI::Resources::Admin::Organization::Projects::Groups.new(client: client)
            @roles = OpenAI::Resources::Admin::Organization::Projects::Roles.new(client: client)
            @data_retention = OpenAI::Resources::Admin::Organization::Projects::DataRetention.new(client: client)
            @spend_limit = OpenAI::Resources::Admin::Organization::Projects::SpendLimit.new(client: client)
            @spend_alerts = OpenAI::Resources::Admin::Organization::Projects::SpendAlerts.new(client: client)
            @certificates = OpenAI::Resources::Admin::Organization::Projects::Certificates.new(client: client)
            @health = OpenAI::Resources::Admin::Organization::Projects::Health.new(client: client)
            @text_watermarking = OpenAI::Resources::Admin::Organization::Projects::TextWatermarking.new(client: client)
            @api_key_expiry_policy = OpenAI::Resources::Admin::Organization::Projects::APIKeyExpiryPolicy.new(
              client: client
            )
          end
        end
      end
    end
  end
end
