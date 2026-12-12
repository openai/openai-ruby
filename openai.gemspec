# frozen_string_literal: true

require_relative "lib/openai/version"

Gem::Specification.new do |s|
  s.name = "openai"
  s.version = OpenAI::VERSION
  s.summary = "Ruby library to access the OpenAI API"
  s.authors = ["OpenAI"]
  s.email = "support@openai.com"
  s.homepage = "https://gemdocs.org/gems/openai"
  s.metadata["homepage_uri"] = s.homepage
  s.metadata["source_code_uri"] = "https://github.com/openai/openai-ruby"
  s.metadata["rubygems_mfa_required"] = "true"
  s.required_ruby_version = ">= 3.3.0"
  s.license = "Apache-2.0"

  s.files = Dir[
    "lib/**/*.rb",
    "rbi/**/*.rbi",
    "sig/**/*.rbs",
    "manifest.yaml",
    "SECURITY.md",
    "docs/architecture/security-model.md",
    "CHANGELOG.md",
    ".ignore"
  ] +
    [
      "examples/audio/record_and_play.rb",
      "examples/bedrock_runtime.rb",
      "examples/live/webrtc.rb",
      "examples/responses/websocket_workflows.rb",
      "examples/retries.rb",
      "examples/mtls_custom_http_client.rb",
      "examples/x509_workload_identity.rb",
      "examples/realtime/README.md",
      "examples/realtime/SIP.md",
      "examples/realtime/browser/README.md",
      "examples/realtime/browser/server.rb",
      "examples/realtime/browser/index.html",
      "examples/realtime/browser/page.js",
      "examples/realtime/browser/peer.js",
      "examples/realtime/function_calling.rb",
      "examples/realtime/image_input.rb",
      "examples/realtime/mcp_approval.rb",
      "examples/realtime/sideband.rb",
      "examples/realtime/sip_webhook.rb",
      "examples/realtime/websocket_transcription.rb",
      "examples/realtime/websocket_text.rb",
      "examples/realtime/websocket_voice_turn.rb"
    ]
  s.extra_rdoc_files = [
    "README.md",
    "VERSIONING.md",
    "azure.md",
    "bedrock.md",
    "docs/MIGRATION_1.0.0.md",
    "vertex.md",
    "realtime.md",
    "local-audio.md",
    "responses-websocket.md",
    "examples/realtime/README.md"
  ]
  s.add_dependency("connection_pool", ">= 2.2.3", "!= 3.0.0", "!= 3.0.1", "!= 3.0.2")
  s.add_dependency("logger")
end
