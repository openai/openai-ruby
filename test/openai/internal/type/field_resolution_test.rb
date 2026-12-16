# frozen_string_literal: true

require_relative "../../test_helper"

class OpenAI::Test::FieldResolutionTest < Minitest::Test
  BaseModel = OpenAI::Internal::Type::BaseModel
  Converter = OpenAI::Internal::Type::Converter

  class Entry < BaseModel
    required :count, Integer, api_name: :n
    optional :notes, String, nil?: true
    response_only { optional :server, String }
  end

  class CustomEntry < Entry
    def self.fields(state: nil)
      definitions = super
      definitions[:count][:api_name] = :total
      definitions[:count][:type] = :many
      definitions
    end
  end

  def test_coercion_honors_inherited_field_overrides_without_changing_the_parent
    child = Class.new(CustomEntry)
    result = Converter.coerce(child, {total: "many", extra: "future"})
    assert_equal({count: :many, extra: "future"}, result.to_h)
    assert_equal({count: "08", notes: nil}, Converter.coerce(Entry, {n: "08", notes: nil}).to_h)
    assert_equal(8, Converter.coerce(Entry, {n: "08"}).count)
    assert_equal(:n, Entry.known_fields.fetch(:count).fetch(:api_name))
    refute(Entry.known_fields.fetch(:count).key?(:type))
  end

  def test_projection_preserves_aliases_omissions_and_unknown_keys
    state = Converter.new_coerce_state(request_only: true)
    result = Converter.coerce(Entry, {n: 2, server: "ignored", extra: 4}, state: state)
    assert_equal({count: 2, extra: 4}, result.to_h)
    assert_equal({yes: 3, no: 0, maybe: 0}, state.fetch(:exactness))
    assert_nil(state.fetch(:error))
  end

  def test_resolves_all_fields_in_order_before_nested_coercion_and_only_memoizes_within_one_parse
    calls = []
    nested = Class.new(BaseModel) do
      required(
        :value,
        -> {
          calls << :nested
          Integer
        }
      )
    end

    parent = Class.new(BaseModel) do
      required(
        :child,
        -> {
          calls << :child
          nested
        }
      )
      optional(
        :absent,
        -> {
          calls << :absent
          String
        }
      )
    end

    rows = [{child: {value: 1}}, {child: {value: 2}}]
    target = OpenAI::Internal::Type::ArrayOf[parent]

    2.times do
      calls.clear
      parsed = Converter.coerce_structured(target, rows)
      assert_equal([1, 2], parsed.map { _1[:child][:value] })
      assert_equal([:child, :absent, :nested], calls)
    end
  end

  def test_late_field_redefinition_is_visible_to_the_next_parse
    model = Class.new(Entry)
    assert_equal({count: 2}, Converter.coerce(model, {n: 2}).to_h)
    model.required(:count, String, api_name: :total)
    assert_equal({count: "two", n: 3}, Converter.coerce(model, {n: 3, total: "two"}).to_h)
  end

  def test_nested_conversion_can_extend_the_parent_without_changing_the_current_parse
    parent = Class.new(BaseModel)
    child = Class.new(BaseModel) do
      required(
        :value,
        -> {
          parent.required(:added, const: :new) unless parent.known_fields.key?(:added)
          Integer
        }
      )
    end

    parent.required(:child, child)
    input = {child: {value: 1}, added: "new"}

    assert_equal("new", Converter.coerce(parent, input)[:added])
    assert_equal(:new, Converter.coerce(parent, input)[:added])
  end
end
