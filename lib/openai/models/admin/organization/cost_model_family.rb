# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module CostModelFamily
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_5_5 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_5_4 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_5_2 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_5_1 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_5 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_4_1 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::GPT_4O }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::O3 }

          variant const: -> { OpenAI::Models::Admin::Organization::CostModelFamily::O4_MINI }

          # @!method self.variants
          #   @return [Array(String, Symbol)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(String, OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol) }
          end

          # @!group

          GPT_5_5 = :"gpt-5.5"
          GPT_5_4 = :"gpt-5.4"
          GPT_5_2 = :"gpt-5.2"
          GPT_5_1 = :"gpt-5.1"
          GPT_5 = :"gpt-5"
          GPT_4_1 = :"gpt-4.1"
          GPT_4O = :"gpt-4o"
          O3 = :o3
          O4_MINI = :"o4-mini"

          # @!endgroup
        end
      end
    end
  end
end
