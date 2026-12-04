# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class ServiceTierSettings

          # Retrieve the enabled tiers for the organization bound to the Admin API key.
          sig {
            params(request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationServiceTierSettings
            )
          }
          def retrieve(request_options: {})
          end

          # Choose which service tiers requests in this organization can use. Requires
          # organization.read and organization.write. See
          # [`service_tier` in the Responses API](https://developers.openai.com/api/reference/resources/responses/methods/create).
          sig {
            params(
              enabled_tiers: T.any(
                Symbol,
                T::Array[OpenAI::Admin::Organization::Projects::ProjectOptionalServiceTier::OrSymbol]
              ),
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Admin::Organization::OrganizationServiceTierSettings)
          }
          def update(
            # Additional service tiers that requests in this organization can use. Use `"all"`
            # to allow current and future tiers, or `[]` to allow only Standard. Project
            # settings and tier eligibility still apply.
            enabled_tiers:,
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
