# frozen_string_literal: true

require "open3"

require_relative "test_helper"

class OpenAI::Test::AgentDefaultEnvironmentTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  BASE_URL = "https://example.test"
  AGENT_ID = "agent_test"

  def setup
    super
    WebMock.enable!
    WebMock.disable_net_connect!
    @agents = OpenAI::Client.new(api_key: "fake-test-key", base_url: BASE_URL, max_retries: 0).beta.agents
  end

  def teardown
    WebMock.reset!
    WebMock.disable!
    super
  end

  def test_sorbet_accepts_hash_assignments_and_narrowed_reads
    root = File.expand_path("../..", __dir__)
    source = File.read(File.join(root, "test/fixtures/rbs_compatibility/agent_default_environment_valid.rb.txt"))
    source << <<~RUBY
        [
          OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted.new,
          OpenAI::Beta::AgentUpdateParams::DefaultEnvironment::OpenAIHosted.new,
          OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted.new
        ].each do |environment|
          environment.files = [{type: :file_id, file_id: "file_test", path: "/workspace/report"}]
          environment.skills = [{type: :skill_reference, skill_id: "skill_test", version: "17"}]
          [environment.files&.first, environment.skills&.first].each do |item|
            item.is_a?(Hash) ? item[:type] : item&.type
          end
        end
      RUBY
    output, status = Open3.capture2e(
      {"SRB_SKIP_GEM_RBIS" => "1"},
      "srb",
      "typecheck",
      "-e",
      source,
      chdir: root
    )
    assert_predicate(status, :success?, output)
  end

  def test_session_distinguishes_omission_from_explicit_none
    inherited = {agent_id: AGENT_ID, input: "Hello"}
    override = inherited.merge(
      environment: {type: "none"},
      agent: {multi_agent: {enabled: true, max_concurrent_subagents: 2}}
    )

    [inherited, override].each do |body|
      assert_post("/agents/sessions", body) { @agents.sessions.create(**body) }
    end
  end

  def test_create_sends_the_default
    %w[none openai_hosted].each do |type|
      body = {model: "synthetic-model", default_environment: {type:}}
      assert_post("/agents", body) { @agents.create(**body) }
    end
  end

  def test_update_preserves_null_and_omission
    [{name: "Renamed"}, {default_environment: nil}].each do |fields|
      agent = assert_post("/agents/#{AGENT_ID}", fields, response: fields) do
        @agents.update(AGENT_ID, **fields)
      end

      assert_nil(agent.default_environment)
      assert_equal(fields.key?(:default_environment), agent.to_h.key?(:default_environment))
    end
  end

  def test_retrieve_distinguishes_omitted_skills_from_null
    [{}, {skills: nil}].each do |skills|
      hosted = {
        type: "openai_hosted",
        packages: {python: [], npm: [], system: []},
        container_size: nil,
        desktop: nil,
        network: nil,
        setup_commands: nil,
        **skills
      }
      stub_request(:get, "#{BASE_URL}/agents/#{AGENT_ID}").to_return_json(
        body: {id: AGENT_ID, default_environment: hosted}
      )

      environment = @agents.retrieve(AGENT_ID).default_environment

      assert_nil(environment.container_size)
      assert_nil(environment.desktop)
      assert_nil(environment.network)
      assert_nil(environment.setup_commands)
      assert_nil(environment.skills)
      assert_equal(hosted.keys.sort, environment.to_h.keys.sort)
    end
  end

  def test_replay_preserves_retrieved_packages_and_null_subagent_limit
    saved = {
      id: AGENT_ID,
      object: "agent",
      model: "synthetic-model",
      name: nil,
      instructions: nil,
      created_at: 1,
      updated_at: 2,
      metadata: {},
      reasoning: {effort: nil, summary: nil},
      service_tier: "default",
      text: {format: {type: "text"}, verbosity: "medium"},
      tools: [],
      multi_agent: {enabled: false, max_concurrent_subagents: nil},
      default_environment: {
        type: "openai_hosted",
        container_size: "large",
        packages: {python: ["rich"], npm: [], system: []},
        network: {access: "restricted", allowed_domains: ["example.test"]},
        desktop: {enabled: false},
        setup_commands: [
          {command: "pwd", cwd: "/workspace/reports"},
          {command: "python --version", cwd: nil}
        ],
        skills: [
          {type: "skill_reference", skill_id: "skill_report", version: "17"},
          {type: "skill_reference", skill_id: "skill_chart", version: nil}
        ]
      }
    }
    stub_request(:get, "#{BASE_URL}/agents/#{AGENT_ID}").to_return_json(body: saved)

    agent = @agents.retrieve(AGENT_ID)
    environment = agent.default_environment
    assert_equal(:large, environment.container_size)
    assert_equal(false, environment.desktop.enabled)
    assert_equal(:restricted, environment.network.access)
    assert_equal(["example.test"], environment.network.allowed_domains)
    assert_equal(["rich"], environment.packages.python)
    assert_equal(["17", nil], environment.skills.map(&:version))
    assert_equal(["/workspace/reports", nil], environment.setup_commands.map(&:cwd))
    assert_post("/agents/sessions", {agent: saved, input: "Hello"}) do
      @agents.sessions.create(agent: agent.to_h, input: "Hello")
    end
  end

  private

  def assert_post(path, body, response: {})
    expected = JSON.parse(JSON.generate(body))
    sent = []
    stub_request(:post, "#{BASE_URL}#{path}").to_return do |request|
      sent << JSON.parse(request.body)
      {body: JSON.generate(response), headers: {"content-type" => "application/json"}}
    end

    result = yield
    assert_equal([expected], sent)
    result
  end
end
