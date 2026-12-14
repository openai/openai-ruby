# frozen_string_literal: true

require "minitest/autorun"
require "yaml"

class CIWorkflowTest < Minitest::Test
  WORKFLOW = File.expand_path("../../.github/workflows/ci-checks.yml", __dir__)

  def setup
    @required = YAML.safe_load_file(WORKFLOW).fetch("jobs").fetch("required")
  end

  def test_only_cancelled_pushes_without_failures_can_skip_the_required_check
    assert_equal("ci-required", @required.fetch("name"))
    assert_equal("${{ github.event_name != 'push' || !cancelled() || failure() }}", @required.fetch("if"))
  end

  def test_required_check_rejects_every_unsuccessful_prerequisite
    needs = @required.fetch("needs")
    assert_equal(%w[lint package test-bedrock test-ruby typecheck validate-rbs], needs.sort)

    step = @required.fetch("steps").first
    results = step.fetch("env")
    expected = needs.map { "${{ needs.#{_1}.result }}" }
    assert_equal(expected.sort, results.values.sort)

    env = results.transform_values { "success" }
    command = ["bash", "-ec", step.fetch("run")]
    assert(system(env, *command))

    env.each_key do |key|
      %w[failure cancelled skipped].each do |result|
        refute(system(env.merge(key => result), *command), "#{key}=#{result}")
      end
    end
  end
end
