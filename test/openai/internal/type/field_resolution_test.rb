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

  class ScalarEntry < Entry
    required :ratio, Float
  end

  class CustomEntry < Entry
    def self.fields(state: nil)
      definitions = super
      definitions[:count][:api_name] = :total
      definitions[:count][:type] = :many
      definitions
    end
  end

  def test_type_options_use_key_precedence_even_for_false_and_nil
    options = {union: -> { Integer }, enum: -> { String }}
    assert_same(String, Converter.type_info(options).call)
    assert_same(NilClass, Converter.type_info(options.merge(const: nil)).call)
    assert_same(OpenAI::Internal::Type::Boolean, Converter.type_info(options.merge(const: false)).call)
    assert_same(NilClass, Converter.type_info({}).call)
  end

  def test_metadata_is_independent_and_excludes_conversion_options
    type = {union: -> { Integer }, nil?: true, description: "value", example: 1}.freeze
    options = {enum: -> { String }, const: false, example: 2}.freeze
    meta = Converter.meta_info(type, options)
    assert_equal({description: "value", example: 2}, meta)
    meta.clear
    assert_equal({description: "value", example: 2}, Converter.meta_info(type, options))
  end

  def test_inherited_field_definitions_are_separate_and_respect_option_overrides
    child = Class.new(Entry)
    child.required(:count, Integer, const: false)
    assert_same(OpenAI::Internal::Type::Boolean, child.fields.fetch(:count).fetch(:type))
    assert_same(Integer, Entry.fields.fetch(:count).fetch(:type))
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

  def test_request_dump_preserves_aliases_explicit_values_and_constant_order
    params = Class.new(Entry) do
      extend(OpenAI::Internal::Type::RequestParameters::Converter)
      include(OpenAI::Internal::Type::RequestParameters)

      request_only { required(:enabled, const: false, api_name: :active) }
      required(:empty, const: nil)
      response_only { required(:status, const: :ready) }
    end

    input = {"count" => 3, "server" => "ignored", "extra" => 4, :request_options => {max_retries: 1}}.freeze
    body, options = params.dump_request(input)

    assert_equal({n: 3, extra: 4, active: false, empty: nil}, body)
    assert_equal([:n, :extra, :active, :empty], body.keys)
    assert_equal({max_retries: 1}, options)
    overridden, = params.dump_request(input.merge(enabled: true))
    assert_equal(true, overridden.fetch(:active))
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

  def test_scalar_readers_preserve_identity_and_convert_replacements
    text = +"value"
    entry = ScalarEntry.new(count: 7, notes: text, ratio: 0.5)
    assert_same(text, entry.notes)
    assert_equal(7, entry.count)
    assert_equal(0.5, entry.ratio)

    entry.count = "08"
    entry.ratio = 2
    entry.notes = :updated
    assert_equal(8, entry.count)
    assert_equal("08", entry[:count])
    assert_instance_of(Float, entry.ratio)
    assert_equal("updated", entry.notes)
    entry.count = "invalid"
    assert_raises(OpenAI::Errors::ConversionError) { entry.count }
  end

  def test_scalar_reader_resolves_the_target_again_on_each_read
    target = String
    model = Class.new(BaseModel) do
      required(:value, -> { target })
    end

    entry = model.new(value: "08")
    assert_equal("08", entry.value)
    target = Integer
    assert_equal(8, entry.value)
    target = String
    assert_equal("08", entry.value)
  end

  def test_redefined_accessors_use_the_child_options_on_existing_instances
    child = Class.new(Entry)
    entry = child.new(count: "08")
    assert_equal(8, entry.count)

    child.optional(:count, String, nil?: true)
    child.required(:kind, const: :entry)
    assert_equal("08", entry.count)
    entry.count = nil
    assert_nil(entry.count)
    assert_equal(:entry, entry.kind)
    assert_equal(8, Entry.new(count: "08").count)
    refute_respond_to(child, :define_field_accessors)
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
