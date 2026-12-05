# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::CompletionWindowReportingTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
    WebMock.disable_net_connect!
  end

  def after_all
    WebMock.reset!
    WebMock.disable!
    super
  end

  def client
    OpenAI::Client.new(admin_api_key: "fake-admin-key", base_url: "http://localhost", max_retries: 0)
  end

  def response(rows, next_page: nil)
    JSON.generate(
      object: "page",
      data: [{object: "bucket", start_time: 0, end_time: 60, results: rows}],
      has_more: !next_page.nil?,
      next_page: next_page
    )
  end

  def stub_page(path, query, rows, next_page: nil)
    stub_request(:get, "http://localhost#{path}")
      .with(query: query)
      .to_return(headers: {"Content-Type" => "application/json"}, body: response(rows, next_page: next_page))
  end

  def cost_row(window)
    {
      object: "organization.costs.result",
      completion_window: window,
      amount: {value: 1.25, currency: "usd"},
      model: "distinct-billed-model",
      token_type: "input_cache_write_30m",
      line_item: "distinct-billed-model, input_tokens",
      project_id: "proj-fake"
    }
  end

  def completion_row(window)
    {
      object: "organization.usage.completions.result",
      completion_window: window,
      input_tokens: 117,
      output_tokens: 19,
      num_model_requests: 3,
      model: "distinct-usage-model",
      service_tier: "default"
    }
  end

  def assert_windows(page, expected)
    rows = page.data.fetch(0).results
    assert_equal(expected, rows.map { _1[:completion_window] })
    assert_equal(expected, rows.map { _1.to_h[:completion_window] })
    assert_equal(expected, rows.map(&:completion_window))
    assert_equal(expected, rows.map { JSON.parse(_1.to_json).fetch("completion_window") })
  end

  def assert_null_and_omitted(rows)
    explicit_null, omitted = rows
    assert_nil(explicit_null.completion_window)
    assert_nil(explicit_null[:completion_window])
    assert_nil(omitted.completion_window)
    assert_nil(omitted[:completion_window])
    assert(explicit_null.to_h.key?(:completion_window))
    refute(omitted.to_h.key?(:completion_window))
  end

  def test_costs_filters_grouping_and_pagination
    grouping = [:completion_window, :line_item, :project_id]
    line_items = ["distinct-billed-model, input_tokens", "distinct-billed-model, output_tokens"]
    query = {
      "start_time" => "0",
      "end_time" => "60",
      "project_ids" => ["proj-fake"],
      "group_by" => grouping.map(&:to_s),
      "line_items" => line_items
    }
    first = stub_page("/organization/costs", query, [cost_row("2h"), cost_row("8h")], next_page: "fake+cursor/=")
    second = stub_page(
      "/organization/costs",
      query.merge("page" => "fake+cursor/="),
      [cost_row("unlabeled"), cost_row("future-window")]
    )

    usage = client.admin.organization.usage
    params = {
      start_time: 0,
      end_time: 60,
      project_ids: ["proj-fake"],
      group_by: grouping,
      line_items: line_items
    }
    page = usage.costs(**params)
    assert_windows(page, ["2h", "8h"])
    assert_equal("fake+cursor/=", page.next_page)
    assert_equal(true, page.has_more)
    row = page.data.fetch(0).results.fetch(0)
    assert_equal("distinct-billed-model", row.model)
    assert_equal("input_cache_write_30m", row.token_type)
    assert_equal(line_items.fetch(0), row.line_item)
    assert_equal("proj-fake", row.project_id)
    assert_equal(2.5, page.data.fetch(0).results.sum { _1.amount.value })
    following = usage.costs(**params, page: page.next_page)
    assert_windows(following, ["unlabeled", "future-window"])
    assert_equal(false, following.has_more)
    assert_nil(following.next_page)
    assert_requested(first, times: 1)
    assert_requested(second, times: 1)
  end

  def test_completions_filters_grouping_and_pagination
    grouping = [:completion_window, :model, :service_tier]
    query = {
      "start_time" => "0",
      "end_time" => "60",
      "models" => ["distinct-usage-model"],
      "group_by" => grouping.map(&:to_s)
    }
    first = stub_page(
      "/organization/usage/completions",
      query,
      [completion_row("2h"), completion_row("8h")],
      next_page: "usage+cursor/="
    )
    second = stub_page(
      "/organization/usage/completions",
      query.merge("page" => "usage+cursor/="),
      [completion_row("unlabeled"), completion_row("future-window")]
    )

    usage = client.admin.organization.usage
    params = {start_time: 0, end_time: 60, models: ["distinct-usage-model"], group_by: grouping}
    page = usage.completions(**params)
    assert_windows(page, ["2h", "8h"])
    assert_equal("usage+cursor/=", page.next_page)
    assert_equal(true, page.has_more)
    assert_equal("distinct-usage-model", page.data.fetch(0).results.fetch(0).model)
    assert_equal("default", page.data.fetch(0).results.fetch(0).service_tier)
    assert_equal(234, page.data.fetch(0).results.sum(&:input_tokens))
    assert_equal(38, page.data.fetch(0).results.sum(&:output_tokens))
    assert_equal(6, page.data.fetch(0).results.sum(&:num_model_requests))
    following = usage.completions(**params, page: page.next_page)
    assert_windows(following, ["unlabeled", "future-window"])
    assert_equal(false, following.has_more)
    assert_nil(following.next_page)
    assert_requested(first, times: 1)
    assert_requested(second, times: 1)
  end

  def test_costs_null_and_omitted_without_window_grouping
    rows = [cost_row(nil), cost_row(nil).reject { |key, _| key == :completion_window }]
    request = stub_page("/organization/costs", {"start_time" => "0"}, rows)
    assert_null_and_omitted(client.admin.organization.usage.costs(start_time: 0).data.fetch(0).results)
    assert_requested(request, times: 1)
  end

  def test_completions_null_and_omitted_without_window_grouping
    rows = [completion_row(nil), completion_row(nil).reject { |key, _| key == :completion_window }]
    request = stub_page("/organization/usage/completions", {"start_time" => "0"}, rows)
    assert_null_and_omitted(client.admin.organization.usage.completions(start_time: 0).data.fetch(0).results)
    assert_requested(request, times: 1)
  end
end
