# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class APIKeyExpiryPolicy

          # Retrieve the organization's API key expiry policy. A null maximum means the
          # organization does not require expiration. Individual projects can set a stricter
          # limit.
          sig {
            params(request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationAPIKeyExpiryPolicy
            )
          }
          def retrieve(request_options: {})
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
