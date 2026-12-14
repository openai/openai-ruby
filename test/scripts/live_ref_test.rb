# frozen_string_literal: true

require "minitest/autorun"
require "yaml"

class LiveRefTest < Minitest::Test
  def test_live_jobs_require_a_case_sensitive_ref_check_before_entering_an_environment
    %w[examples-e2e live-smoke realtime-live-smoke].each do |name|
      workflow = YAML.safe_load_file(File.expand_path("../../.github/workflows/#{name}.yml", __dir__))
      jobs = workflow.fetch("jobs")
      check = jobs.fetch("verify-main")
      assert_empty(check.fetch("permissions"))
      refute(check.key?("environment"))
      assert_equal([{"run" => "test \"$GITHUB_REF\" = refs/heads/main"}], check.fetch("steps"))
      assert_equal("verify-main", jobs.fetch(name).fetch("needs"))
      assert_equal("live-smoke", jobs.fetch("x509-live-smoke").fetch("needs")) if name == "live-smoke"

      %w[heads/main heads/Main heads/MAIN heads/main/sub tags/main].each do |ref|
        success = system({"GITHUB_REF" => "refs/#{ref}"}, "bash", "-ec", check.fetch("steps").first.fetch("run"))
        assert_equal(ref == "heads/main", success, ref)
      end
    end
  end
end
