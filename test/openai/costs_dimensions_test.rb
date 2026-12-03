# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::CostsDimensionsTest < Minitest::Test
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

  def test_costs_dimensions
    client = OpenAI::Client.new(admin_api_key: "fake-admin-key", base_url: "http://localhost", max_retries: 0)
    rows = [
      {object: "organization.costs.result", model: "distinct-billed-model", token_type: "input_cache_write_30m"},
      {object: "organization.costs.result", model: nil, token_type: nil},
      {object: "organization.costs.result"}
    ]
    request = stub_request(:get, "http://localhost/organization/costs")
      .with(query: {start_time: "0"})
      .to_return(
        headers: {"Content-Type" => "application/json"},
        body: JSON.generate(
          object: "page",
          data: [{object: "bucket", start_time: 0, end_time: 60, results: rows}],
          has_more: false,
          next_page: nil
        )
      )

    populated, explicit_null, omitted = client.admin.organization.usage.costs(start_time: 0).data.fetch(0).results
    assert_equal("distinct-billed-model", populated.model)
    assert_equal("input_cache_write_30m", populated.token_type)
    assert_nil(explicit_null.model)
    assert_nil(explicit_null.token_type)
    assert_nil(omitted.model)
    assert_nil(omitted.token_type)
    assert_requested(request, times: 1)
  end
end
