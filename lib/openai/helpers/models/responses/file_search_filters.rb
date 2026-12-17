# frozen_string_literal: true

module OpenAI
  module Internal
    # File search uses JSON numbers for both IDs and fractional values. Float
    # accepts integers too, so select the exact integer before trying Float.
    # @api private
    module FileSearchFilterNumbers
      private def resolve_variant(value, state: nil)
        value.is_a?(Integer) ? Integer : super
      end
    end
  end

  module Models
    [
      ComparisonFilter::Value,
      Beta::BetaFileSearchTool::Filters::ComparisonFilter::Value,
      Beta::BetaFileSearchTool::Filters::CompoundFilter::Filter::ComparisonFilter::Value
    ].each do |value|
      # The scalar comparison and the elements of an in/nin list have separate unions.
      items = value.variants.grep(Internal::Type::ArrayOf).map(&:item_type)
      [value, *items].each do |union|
        next if union.variants.include?(Integer)

        union.module_eval { variant Integer }
        union.extend(Internal::FileSearchFilterNumbers)
      end
    end
  end
end
