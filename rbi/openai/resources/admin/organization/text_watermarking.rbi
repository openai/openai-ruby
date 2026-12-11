# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class TextWatermarking

          # Get the organization's default text watermarking model selection. Available only
          # to organizations enabled for text watermarking. Otherwise, returns HTTP 403 with
          # code text_watermarking_unavailable, even with a valid Admin API key.
          sig {
            params(request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationTextWatermarking
            )
          }
          def retrieve(request_options: {})
          end

          # Replace the organization's default text watermarking model selection. Available
          # only to organizations enabled for text watermarking. Otherwise, returns HTTP 403
          # with code text_watermarking_unavailable, even with a valid Admin API key.
          sig {
            params(enabled_model_ids: T::Array[String], request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Admin::Organization::OrganizationTextWatermarking
            )
          }
          def update(
            # Replace the selected model IDs. An empty list disables watermarking. Accepts at
            # most 100 distinct model IDs; duplicates are ignored.
            enabled_model_ids: nil,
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
