# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module CostModelFamily
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias do
            T.any(
              String,
              OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol
            )
          end

          sig { override.returns(T::Array[OpenAI::Admin::Organization::CostModelFamily::Variants]) }
          def self.variants
          end

          TaggedSymbol = T.type_alias do
            T.all(Symbol, OpenAI::Admin::Organization::CostModelFamily)
          end

          OrSymbol = T.type_alias { T.any(Symbol, String) }

          GPT_5_5 = T.let(:"gpt-5.5", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_5_4 = T.let(:"gpt-5.4", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_5_2 = T.let(:"gpt-5.2", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_5_1 = T.let(:"gpt-5.1", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_5 = T.let(:"gpt-5", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_4_1 = T.let(:"gpt-4.1", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          GPT_4O = T.let(:"gpt-4o", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          O3 = T.let(:o3, OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)
          O4_MINI = T.let(:"o4-mini", OpenAI::Admin::Organization::CostModelFamily::TaggedSymbol)

        end

      end

    end

  end
end
