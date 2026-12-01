# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Health

          sig { returns(OpenAI::Resources::Admin::Organization::Health::Alerts) }
          attr_reader :alerts

          sig { returns(OpenAI::Resources::Admin::Organization::Health::AlertRules) }
          attr_reader :alert_rules

          # @api private
          sig { params(client: OpenAI::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end

      end

    end

  end
end
