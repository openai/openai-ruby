# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        class ProjectAPIKeySpendLimit < OpenAI::Internal::Type::BaseModel
          # @!attribute currency
          #   The currency for the threshold amount. Currently, only `USD` is supported.
          #
          #   @return [Symbol, :USD]
          required :currency, const: :USD

          # @!attribute enforcement
          #   The current enforcement state of the hard spend limit.
          #
          #   @return [OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement]
          required :enforcement, -> { OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement }

          # @!attribute interval
          #   The time interval for evaluating spend against the threshold. Currently, only
          #   `month` is supported.
          #
          #   @return [Symbol, :month]
          required :interval, const: :month

          # @!attribute threshold_amount
          #   The monthly hard spend limit amount, in USD cents.
          #
          #   @return [Integer]
          required :threshold_amount, Integer

          # @!method initialize(enforcement:, threshold_amount:, currency: :USD, interval: :month)
          #   Represents a hard spend limit configured for a project API key.
          #
          #   @param enforcement [OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement]
          #     The current enforcement state of the hard spend limit.
          #
          #   @param threshold_amount [Integer]
          #     The monthly hard spend limit amount, in USD cents.
          #
          #   @param currency [Symbol, :USD]
          #     The currency for the threshold amount. Currently, only `USD` is supported.
          #
          #   @param interval [Symbol, :month]
          #     The time interval for evaluating spend against the threshold. Currently, only
          #     `month` is supported.

          # @see OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit#enforcement
          class Enforcement < OpenAI::Internal::Type::BaseModel
            # @!attribute status
            #   The status is `enforcing` while the spend limit is blocking requests made with
            #   this API key, and `inactive` otherwise.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status]
            required :status, enum: -> { OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status }

            # @!method initialize(status:)
            #   The current enforcement state of the hard spend limit.
            #
            #   @param status [Symbol, OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status]
            #     The status is `enforcing` while the spend limit is blocking requests made with
            #     this API key, and `inactive` otherwise.

            # The status is `enforcing` while the spend limit is blocking requests made with
            # this API key, and `inactive` otherwise.
            #
            # @see OpenAI::Models::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement#status
            module Status
              extend OpenAI::Internal::Type::Enum

              INACTIVE = :inactive
              ENFORCING = :enforcing

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
