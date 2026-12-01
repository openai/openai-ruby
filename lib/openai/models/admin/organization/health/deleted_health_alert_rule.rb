# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Health
          # @see OpenAI::Resources::Admin::Organization::Health::AlertRules#delete
          class DeletedHealthAlertRule < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute deleted
            #
            #   @return [Boolean]
            required :deleted, OpenAI::Internal::Type::Boolean

            # @!attribute object
            #
            #   @return [Symbol, :"health.alert_rule.deleted"]
            required :object, const: :"health.alert_rule.deleted"

            # @!method initialize(id:, deleted:, object: :"health.alert_rule.deleted")
            #   @param id [String]
            #   @param deleted [Boolean]
            #   @param object [Symbol, :"health.alert_rule.deleted"]
          end
        end
      end
    end
  end
end
