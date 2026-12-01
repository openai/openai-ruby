# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          class Health
            # @return [OpenAI::Resources::Admin::Organization::Projects::Health::Alerts]
            attr_reader :alerts

            # @return [OpenAI::Resources::Admin::Organization::Projects::Health::AlertRules]
            attr_reader :alert_rules

            # @api private
            #
            # @param client [OpenAI::Client]
            def initialize(client:)
              @client = client
              @alerts = OpenAI::Resources::Admin::Organization::Projects::Health::Alerts.new(client: client)
              @alert_rules = OpenAI::Resources::Admin::Organization::Projects::Health::AlertRules.new(client: client)
            end
          end
        end
      end
    end
  end
end
