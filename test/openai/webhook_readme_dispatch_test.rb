# frozen_string_literal: true

require "json"
require "open3"
require "openssl"
require "rbconfig"

require_relative "test_helper"

class OpenAI::Test::WebhookReadmeDispatchTest < Minitest::Test
  README_PATH = File.expand_path("../../README.md", __dir__)
  LIB_PATH = File.expand_path("../../lib", __dir__)
  WEBHOOK_ID = "wh_synthetic_readme_dispatch"
  WEBHOOK_SECRET = "synthetic readme webhook secret"

  def test_unwrap_handler_prints_fixed_messages_without_event_data
    completed = dispatch("response.completed")
    failed = dispatch("response.failed")
    fallback = dispatch("response.cancelled")

    assert_equal("Response completed\n", completed)
    assert_equal("Response failed\n", failed)
    assert_equal("Unhandled webhook event\n", fallback)
    assert_equal("Unhandled webhook event\n", dispatch("video.completed"))
    assert_equal("Unhandled webhook event\n", dispatch("video.failed"))
  end

  private

  def dispatch(type)
    timestamp = Time.now.to_i.to_s
    payload = JSON.generate(
      id: "evt_synthetic_readme_dispatch",
      object: "event",
      created_at: Integer(timestamp, 10),
      type: type,
      data: {id: "resp_synthetic_readme_dispatch"}
    )
    script = <<~RUBY
        require "json"
        require "openai"
        require "webmock"

        WebMock.disable_net_connect!
        client = OpenAI::Client.new(api_key: "sk-synthetic", webhook_secret: ARGV.fetch(2))
        payload = ARGV.fetch(0)
        headers = JSON.parse(ARGV.fetch(1))
        event = client.webhooks.unwrap(payload, headers)
      #{readme_dispatch}
    RUBY
    stdout, stderr, status = Open3.capture3(
      {"RUBYLIB" => $LOAD_PATH.join(File::PATH_SEPARATOR)},
      RbConfig.ruby,
      "-I",
      LIB_PATH,
      "-e",
      script,
      "--",
      payload,
      JSON.generate(signed_headers(payload, timestamp)),
      WEBHOOK_SECRET,
      unsetenv_others: true
    )

    assert(status.success?, stderr)
    stdout
  end

  def readme_dispatch
    readme = File.read(README_PATH)
    section = readme.split("### Parsing webhook payloads\n", 2).fetch(1).split(/^###? /, 2).first
    example = section.match(/```ruby\n(.*?)\n```/m)[1]
    example.match(/^    case [^\n]+\n(?:.*\n)*?^    end$/)[0]
  end

  def signed_headers(payload, timestamp)
    signed_payload = "#{WEBHOOK_ID}.#{timestamp}.#{payload}"
    signature = [OpenSSL::HMAC.digest("sha256", WEBHOOK_SECRET, signed_payload)].pack("m0")

    {
      "webhook-signature" => "v1,#{signature}",
      "webhook-timestamp" => timestamp,
      "webhook-id" => WEBHOOK_ID
    }
  end
end
