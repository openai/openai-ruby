# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class APIKeySettings

          # Retrieve the organization policy for creating new project-attached keys.
          sig {
            params(request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationAPIKeySettings
            )
          }
          def retrieve(request_options: {})
          end

          # Update which project-attached keys can be created. Requires organization.read
          # and organization.write. Omitted key types retain their current policy.
          sig {
            params(
              creation: OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation::OrHash,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Admin::Organization::OrganizationAPIKeySettings)
          }
          def update(creation:, request_options: {})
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
