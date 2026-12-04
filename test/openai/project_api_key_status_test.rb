# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::ProjectAPIKeyStatusTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_status_queries_and_metadata
    client = OpenAI::Client.new(
      base_url: "http://localhost",
      api_key: "synthetic-key",
      admin_api_key: "synthetic-admin-key",
      max_retries: 0
    )
    keys = client.admin.organization.projects.api_keys
    path = "http://localhost/organization/projects/proj_test/api_keys"
    key = {id: "key_test", object: "organization.project.api_key"}
    populated = key.merge(status: "inactive", deleted_at: 1_711_888_017)
    explicit_null = key.merge(status: "active", deleted_at: nil)
    stub_key("#{path}/key_test?include_disabled=true", populated)
    stub_key("#{path}/key_test?include_disabled=false", explicit_null)
    stub_key("#{path}/key_test", key)
    stub_key("#{path}?status=inactive", {object: "list", data: [populated], has_more: false})

    row = keys.retrieve("key_test", project_id: "proj_test", include_disabled: true)
    assert_equal(:inactive, row.status)
    assert_equal(1_711_888_017, row.deleted_at)

    row = keys.retrieve("key_test", project_id: "proj_test", include_disabled: false)
    assert_equal(:active, row.status)
    assert_nil(row.deleted_at)
    assert(row.to_hash.key?(:deleted_at))

    row = keys.retrieve("key_test", project_id: "proj_test")
    refute(row.to_hash.key?(:status))
    refute(row.to_hash.key?(:deleted_at))

    row = keys.list("proj_test", status: :inactive).data.fetch(0)
    assert_equal(:inactive, row.status)
    assert_equal(1_711_888_017, row.deleted_at)
  ensure
    WebMock.reset!
  end

  private

  def stub_key(url, body)
    stub_request(:get, url)
      .with(headers: {"Authorization" => "Bearer synthetic-admin-key"})
      .to_return(status: 200, headers: {"Content-Type" => "application/json"}, body: JSON.generate(body))
  end
end
