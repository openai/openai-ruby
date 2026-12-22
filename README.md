# OpenAI Ruby API library

The OpenAI Ruby library provides convenient access to the OpenAI REST API from any Ruby 3.3.0+ application. It includes YARD documentation, RBS signatures for [Steep](#steep), and RBI definitions for [Sorbet](#sorbet). The standard library's `net/http` is used as the HTTP transport, with connection pooling via the `connection_pool` gem.

## Documentation

If you're upgrading from 0.x, see the [Ruby 1.0 migration guide](docs/MIGRATION_1.0.0.md).

Documentation for releases of this gem can be found [on RubyDoc](https://gemdocs.org/gems/openai).

The REST API documentation can be found on [platform.openai.com](https://platform.openai.com/docs).

## Installation

To use this gem, install via Bundler by adding the following to your application's `Gemfile`:

<!-- x-release-please-start-version -->

```ruby
gem "openai", "~> 1.18.0"
```

<!-- x-release-please-end -->

## Usage

```ruby
require "bundler/setup"
require "openai"

openai = OpenAI::Client.new(
  api_key: ENV["OPENAI_API_KEY"] # This is the default and can be omitted
)

response = openai.responses.create(model: "gpt-6.2-sol", input: "Say this is a test")

puts(response.output_text)
```

### Streaming

We provide support for streaming responses using Server-Sent Events (SSE).

```ruby
stream = openai.responses.stream(
  input: "Write a haiku about OpenAI.",
  model: "gpt-6.2-sol"
)

stream.each do |event|
  puts(event.type)
end
```

### Function calling

Use the Responses API to define function tools, run the requested calls, and pass
the results back to the model. See the [function calling guide](https://developers.openai.com/api/docs/guides/function-calling)
and the [runnable WebSocket tool workflow](examples/responses/websocket_workflows.rb).

### Agents session access programs (beta)

Read the explicit selection with `session.access_programs&.cyber`. The reader
returns `nil` when the session uses the model default. The raw hash in
`session[:access_programs]` and `session.to_h` keeps its original strings.

```ruby
session = openai.beta.agents.sessions.retrieve(session_id)
program = session.access_programs&.cyber
```

Pass `access_programs: {cyber: :standard}` to `sessions.create` or `sessions.update`
to select a program. On update, omit `access_programs:` to keep the current
selection. Pass `nil` or `{cyber: nil}` to restore the model default.

### Agents final output (beta)

Collect final output from an Agents creation stream:

```ruby
stream = openai.beta.agents.sessions.create_streaming(
  agent: {model: "gpt-6.2-sol", instructions: "Explain the supplied policy clearly."},
  environment: {type: :none},
  input: "Explain this policy: ..."
)
result = stream.get_final_result
puts(result.output_text)
```

Use the same getter for follow-ups; to display progress first, call
`stream.with_result_collection` before iterating:

```ruby
openai.beta.agents.sessions.stream(result.session_id, input: "Give an example.") do |stream|
  puts(stream.get_final_result.output_text)
end
```

The beta result includes `turn` metadata and final `messages`; unsuccessful or
incomplete collection raises `OpenAI::Helpers::Beta::Agents::ResultError`.

### Typed Agents output (beta)

Use an `OpenAI::BaseModel` with `output_type` to configure and parse a structured answer:

```ruby
class Report < OpenAI::BaseModel
  required :summary, String
  required :findings, OpenAI::ArrayOf[String]
end

result = openai.beta.agents.sessions.create_streaming(
  agent: {model: "gpt-6.2-sol"}, environment: {type: :none},
  input: "Summarize these notes: ...", output_type: Report
).get_final_result
puts(result.output_parsed.summary)

openai.beta.agents.sessions.stream(result.session_id, input: "Update the report.", output_type: Report) do |stream|
  puts(stream.get_final_result.output_parsed.summary)
end
```

Parsing follows the SDK’s existing `BaseModel` conventions. Each output-text item is parsed separately; `output_parsed` returns the first. Follow-up `output_type` only parses the answer; it does not change the session's schema.
`OutputParseError#raw_result` preserves the completed answer if parsing fails.

### Hosted files and artifacts

Prepare selected local files before creating a hosted session, or use `upload` to stage one in an existing environment. Keep `upload_ids` for explicit cleanup through the Files API.

```ruby
prepared = openai.beta.agents.environments.files.prepare({
  "/workspace/source.pdf" => Pathname("source.pdf")
})
stream = openai.beta.agents.sessions.create_streaming(
  agent: {model: "gpt-6-astra"},
  environment: {type: :openai_hosted, files: prepared.files},
  input: "Read source.pdf and write /workspace/outputs/report.md"
)
result = stream.get_final_result
artifacts = openai.beta.agents.sessions.artifacts.for_result(result)
artifacts.download(path: "/workspace/outputs/report.md", to: Pathname("report.md"))

# Or keep the downloaded bytes in memory:
buffer = StringIO.new
artifacts.download(path: "/workspace/outputs/report.md", to: buffer)
puts(buffer.string)
```

`prepare_directory(directory, destination:, include:)` stages an explicitly selected snapshot. Local path and directory helpers assume stable, application-owned source paths; they are not a filesystem sandbox for arbitrary user-supplied paths or hostile local writers. Downloads select the exact result turn and stream to an application-owned local path or the writer you supply. An interrupted transfer may leave partial contents.

### Local audio

Record a clip and play generated speech with optional FFmpeg/FFplay helpers.
See the [local audio guide](local-audio.md) for setup, device selection and examples.

### Choosing a WebSocket endpoint

By default the SDK uses the client's API base URL. When you supply
`websocket_base_url`, the selected server receives the authenticated handshake,
including API or workload credentials and custom headers. This applies to both
Realtime and Responses. Choose the entire URL from trusted application
configuration. Never pass a URL from request data, a model response or a tenant
directly into this option. For remote connections use `wss://` or `https://`.
The `ws://` and `http://` forms send credentials in cleartext.

### Realtime WebSockets

The SDK supports block-scoped, typed Realtime WebSocket sessions for
server-side text, committed-turn transcription, one-turn voice, WebRTC call
creation, and sideband control of existing WebRTC or SIP calls. Add the
optional `async-websocket` gem for WebSocket connections, then use
`client.realtime.connect`:

```ruby
client.realtime.connect(model: "gpt-realtime-2.1") do |connection|
  connection.session.update(type: :realtime, output_modalities: [:text])
  connection.conversation.items.create(
    type: :message,
    role: :user,
    content: [{type: :input_text, text: "Hello"}]
  )
  connection.response.create

  connection.each do |event|
    print(event.delta) if event.is_a?(OpenAI::Realtime::ResponseTextDeltaEvent)
    break if event.is_a?(OpenAI::Realtime::ResponseDoneEvent)
  end
end
```

WebRTC calls can be created with `client.realtime.calls.create`; its HTTP
response preserves the SDP answer and the `Location` header needed to attach a
sideband connection. See the [Realtime WebSocket guide](realtime.md) and the runnable
[text, transcription, voice, and sideband examples](examples/realtime/README.md)
for lifecycle, authentication, proxy, TLS, and custom transport details.

### Responses WebSockets

The Responses API also supports a persistent, block-scoped WebSocket for
sequential and multiplexed response creation. Add the optional
`async-websocket` gem, then send `response.create` events through
`client.responses.connect`:

```ruby
client.responses.connect do |connection|
  connection.response.create(
    model: "gpt-6.2-sol",
    input: "Say hello.",
    stream_id: "turn_1"
  )

  connection.each do |event|
    print(event.delta) if event.type == :"response.output_text.delta"
    case event.type
    when :"response.completed"
      break
    when :"response.failed", :"response.incomplete", :error
      raise "Responses operation did not complete."
    end
  end
end
```

The connection is intentionally single-owner: callers serialize writes and
use one reader (`receive` or `each`). The SDK forwards response fields and
`stream_id` values without imposing additional client-side policy. Known
server events are decoded into generated models on a best-effort basis, while
newer event types remain observable as `UnknownServerEvent` values. The SDK
does not automatically reconnect or replay an ambiguous write. When the server
closes a connection, open a new connection and continue with
`previous_response_id` when the response was stored.

See the [Responses WebSocket guide](responses-websocket.md) and
[runnable workflows](examples/responses/websocket_workflows.rb) for tool turns,
multiplexing, stored continuation, stateless replay, and operation deadlines.

### Pagination

Use `auto_paging_each` to iterate over all files in your project. The SDK
fetches more pages as needed. The `limit` parameter sets the page size.

```ruby
page = openai.files.list(limit: 20)
page.auto_paging_each do |file|
  puts(file.id)
end
```

To fetch pages manually, iterate over `page.data` and check `next_page?`
before calling `next_page`:

```ruby
page = openai.files.list(limit: 20)
loop do
  page.data.each { |file| puts(file.id) }
  break unless page.next_page?

  page = page.next_page
end
```

### File uploads

Request parameters that correspond to file uploads can be passed as raw contents, a [`Pathname`](https://rubyapi.org/3.3/o/pathname) instance, [`StringIO`](https://rubyapi.org/3.3/o/stringio), or more.

Raw `String` and `StringIO` values, and `IO` objects without a path, do not carry format-identifying metadata. The SDK sends them using the fallback filename `upload`; raw `String` values default to `text/plain`, while `StringIO` and pathless `IO` values default to `application/octet-stream`. For format-sensitive endpoints, such as audio transcriptions, wrap each value in `OpenAI::FilePart` and provide an extension-bearing filename and content type.

```ruby
require "pathname"

# Use `Pathname` to send the filename and/or avoid paging a large file into memory:
file_object = openai.files.create(file: Pathname("input.jsonl"), purpose: "fine-tune")

# Alternatively, pass file contents or a `StringIO` directly:
file_object = openai.files.create(file: File.read("input.jsonl"), purpose: "fine-tune")

puts(file_object.id)

# For format-sensitive uploads, provide the filename and content type:
audio_data = StringIO.new(File.binread("audio.wav"))
audio = OpenAI::FilePart.new(
  audio_data,
  filename: "audio.wav",
  content_type: "audio/wav"
)
transcription = openai.audio.transcriptions.create(
  model: "gpt-transcribe",
  file: audio
)
puts(transcription.text)

# FilePart also accepts a Pathname:
image = OpenAI::FilePart.new(Pathname("dog.jpg"), content_type: "image/jpeg")
edited = openai.images.edit(
  prompt: "make this image look like a painting",
  model: "gpt-image-2.6-flare",
  size: "1024x1024",
  image: image
)

puts(edited.data.first)
```

Note that you can also pass a raw `IO` descriptor, but this disables retries, as the library can't be sure if the descriptor is a file or pipe (which cannot be rewound).

#### Polling and vector store ingestion

Polling helpers wait for file processing and return the final resource. Durations are
expressed in seconds. By default, the helpers honor the API's recommended polling
interval, fall back to 5 seconds, and stop after 30 minutes. Pass `timeout: nil` to
wait indefinitely.

To keep a finite overall deadline strict, each polling retrieval includes
authentication and request replay time and does not perform transport-level retries.
Pass `timeout: nil` to retain the client's configured retry behavior.

```ruby
file = openai.files.wait_for_processing(
  file_object.id,
  poll_interval: 2,
  timeout: 10 * 60
)

vector_file = openai.vector_stores.files.upload_and_poll(
  vector_store.id,
  file: Pathname("handbook.pdf"),
  attributes: {department: "engineering"}
)

batch = openai.vector_stores.file_batches.upload_and_poll(
  vector_store.id,
  files: [Pathname("one.pdf"), Pathname("two.pdf")],
  file_ids: [file_object.id],
  max_concurrency: 3
)
```

The vector store helpers return terminal `failed` and `cancelled` resources instead
of raising, so inspect `status`, `last_error`, or `file_counts` as appropriate. An
overall polling timeout raises `OpenAI::Errors::PollingTimeoutError`; its `resource`
attribute contains the last object returned by the API, or `nil` if the deadline
elapsed before the first response.

Batch inputs are enumerated before requests begin so the 2,000-file API limit can be
checked without orphaning uploads. IO streams yielded by an enumerable must remain
open until the helper returns; use paths for block-scoped lazy enumeration. Batch
uploads are concurrent but not transactional. If one upload fails, the helper stops
starting queued uploads and raises that error; files uploaded successfully before the
failure remain available through the Files API.

### Custom HTTP clients

`OpenAI::Client` accepts an `http_client` for advanced transport requirements.
Provide an object that implements `execute(request)` and returns an
`OpenAI::HTTPClient::Response`; subclassing `OpenAI::HTTPClient` is the easiest
way to make that contract explicit. The request exposes the SDK-prepared HTTP
method, URL, headers, encoded body, and timeout. Response bodies are enumerable
byte-string chunks (or a single buffered string), so large and streaming
responses do not need to be buffered.

The OpenAI client owns API authentication, redirects, and API-level retries.
The custom HTTP client owns connection pooling and lifecycle, must enforce
`request.timeout`, and should raise `OpenAI::Errors::APIConnectionError` or
`OpenAI::Errors::APITimeoutError` for retryable transport failures. Other
exceptions propagate without an SDK retry. The SDK does not close an injected
HTTP client. Connection failures are treated as potentially post-send by
default, so non-idempotent requests are not retried automatically. When a
transport can prove that no request bytes were sent, it may raise either error
with `request_may_have_been_sent: false` to allow the SDK retry policy to
retry a replayable request safely.

The default `OpenAI::NetHTTPClient` implements this contract with pooled
`Net::HTTP` connections. It accepts an optional block for native connection
configuration, as shown below. Call `close` to retire its current pools; the
HTTP client remains reusable and creates fresh connections on its next request.

### Mutual TLS with a custom HTTP client

To opt in and activate mTLS for an organization or project, follow the
[OpenAI Mutual TLS Beta Program
guide](https://help.openai.com/en/articles/10876024-openai-mutual-tls-beta-program).
If you use an intermediate chain, confirm that certificate-chain support is
enabled for your organization.

For API-key requests that also require mutual TLS (mTLS), set the mTLS endpoint
explicitly and pass a configured `OpenAI::NetHTTPClient` as `http_client`.
`OpenAI::Client` accepts an HTTP client object so advanced transport behavior
does not require a separate SDK option for every use case. The default
`OpenAI::NetHTTPClient` accepts a block that configures each native
`Net::HTTP` connection before it is pooled and started.

Ruby's native TLS properties configure the client identity. The certificate
file must contain the leaf certificate first, followed by any intermediate
certificates needed when certificate-chain support is enabled for your
organization:

```ruby
require "openai"

mtls_endpoint = URI("https://mtls.api.openai.com/v1")
certificates = OpenSSL::X509::Certificate.load(
  File.binread(ENV.fetch("OPENAI_CLIENT_CERTIFICATE_CHAIN"))
)
raise "Expected a client certificate" if certificates.empty?

leaf_certificate, *intermediates = certificates
private_key = OpenSSL::PKey.read(
  File.binread(ENV.fetch("OPENAI_CLIENT_KEY")),
  ENV["OPENAI_CLIENT_KEY_PASSPHRASE"]
)
raise "Certificate and key do not match" unless leaf_certificate.check_private_key(private_key)

now = Time.now
raise "Certificate is not yet valid" if now < leaf_certificate.not_before
raise "Certificate has expired" if now > leaf_certificate.not_after

mtls_destination = [mtls_endpoint.host, mtls_endpoint.port]
http_client = OpenAI::NetHTTPClient.new do |http|
  unless http.use_ssl? && mtls_destination == [http.address, http.port]
    raise "Refusing to present the client certificate to an unexpected origin"
  end

  http.cert = leaf_certificate
  http.extra_chain_cert = intermediates
  http.key = private_key
end

client = OpenAI::Client.new(
  api_key: ENV.fetch("OPENAI_API_KEY"),
  base_url: mtls_endpoint.to_s,
  http_client: http_client
)
```

The SDK cannot infer whether custom HTTP configuration uses mTLS, so it does not
automatically change `base_url`. An explicit `base_url`, including an EU or
custom endpoint, is always preserved. Scope client certificates to the expected
origin, as above, so they cannot be presented elsewhere. Use the
`OpenAI::NetHTTPClient` block for TLS and other connection-level configuration.
Server trust remains separate from the client identity and can be customized
with `Net::HTTP` properties such as `cert_store` or `ca_file`.

An HTTP client's connection settings do not carry over to the default
WebSocket transport. If you configure `http_client:` with a custom requester
or customized `OpenAI::NetHTTPClient`, pass a compatible `transport:` when
opening Responses, Realtime, Translation, or Live WebSockets. The SDK checks
this before fetching credentials or opening a connection. The supplied
WebSocket transport must enforce the connection settings your application
requires; the SDK still validates its supported authentication and provider
scope. See the [Realtime custom transport contract](realtime.md#custom-transport)
and [Responses transport options](responses-websocket.md).

Each `OpenAI::NetHTTPClient` owns its connection pool, so separate HTTP client
instances do not share connections or credentials.

After a process forks, create new OpenAI and HTTP clients in the child. Keep the
certificate configuration captured by an HTTP client immutable. For certificate
rotation, build and atomically swap in new `OpenAI::NetHTTPClient` and
`OpenAI::Client` instances, then call `close` on the retired HTTP client after
in-flight work finishes. See the complete [custom HTTP client mTLS
example](examples/mtls_custom_http_client.rb).

## Microsoft Azure OpenAI

Use the standard client with the Azure provider to call model deployments through
the Azure OpenAI v1 API. The provider accepts an Azure resource endpoint and
adds `/openai/v1` when needed:

```ruby
require "openai"

client = OpenAI::Client.new(
  provider: OpenAI::Providers.azure(
    endpoint: ENV.fetch("AZURE_OPENAI_ENDPOINT"),
    api_key: ENV.fetch("AZURE_OPENAI_API_KEY")
  )
)

response = client.responses.create(
  model: ENV.fetch("AZURE_OPENAI_DEPLOYMENT"),
  input: "Say hello!"
)

puts(response.output_text)
```

Omit `endpoint` and `api_key` to use `AZURE_OPENAI_ENDPOINT` and
`AZURE_OPENAI_API_KEY`. For Microsoft Entra authentication, pass a callable
that returns a current bearer token. The provider invokes it before every
request attempt, including retries:

```ruby
client = OpenAI::Client.new(
  provider: OpenAI::Providers.azure(
    endpoint: ENV.fetch("AZURE_OPENAI_ENDPOINT"),
    token_provider: -> { fetch_azure_openai_token }
  )
)
```

This integration targets the Azure OpenAI v1 API. It does not add dated
`api-version` query parameters or rewrite requests to legacy
`/deployments/{deployment}` paths. See [azure.md](azure.md) for configuration,
authentication precedence, and endpoint security details.

## Amazon Bedrock

Use the standard client with the Bedrock provider to call OpenAI models through Amazon Bedrock's OpenAI-compatible API. Add `aws-sdk-core` to your application for AWS credential discovery and SigV4 signing:

```ruby
gem "openai"
gem "aws-sdk-core", "~> 3"
```

With your normal AWS credentials configured, only the region is required:

```ruby
require "openai"

client = OpenAI::Client.new(
  provider: OpenAI::Providers.bedrock(region: "us-west-2")
)

response = client.responses.create(
  model: ENV.fetch("BEDROCK_MODEL"),
  input: "Say hello!"
)

puts(response.output_text)
```

The provider uses the standard AWS credential chain, including environment credentials, `~/.aws/credentials`, `~/.aws/config`, `AWS_PROFILE`, named profiles, SSO and assume-role profiles, and workload credentials. Select a profile explicitly with:

```ruby
client = OpenAI::Client.new(
  provider: OpenAI::Providers.bedrock(
    region: "us-west-2",
    profile: "engineering"
  )
)
```

`AWS_BEARER_TOKEN_BEDROCK` and explicit Bedrock bearer credentials are also supported. Bearer authentication does not load or require `aws-sdk-core`:

```ruby
client = OpenAI::Client.new(
  provider: OpenAI::Providers.bedrock(
    region: "us-west-2",
    api_key: ENV.fetch("AWS_BEARER_TOKEN_BEDROCK")
  )
)
```

See [bedrock.md](bedrock.md) for authentication precedence, static and refreshable credentials, endpoint configuration, and SigV4 request constraints.

## Google Vertex AI

Use `OpenAI::Providers.vertex` with the Responses API. See [vertex.md](vertex.md)
for setup with Google Application Default Credentials, a credentials object, or
an access-token callback.

## Workload Identity Authentication

For secure, automated environments like cloud-managed Kubernetes, Azure, and GCP, you can use workload identity authentication with short-lived tokens from cloud identity providers instead of long-lived API keys.

`client_id` remains available as an optional parameter for token exchange setups that require an explicit OAuth client ID.

If `OPENAI_API_KEY` is already set in your environment, pass `api_key: nil`
to explicitly opt out of that ambient API key when constructing a workload
identity client.

### X.509 Workload Identity (Preview)

Organizations enrolled in the X.509 workload identity preview can exchange a
client certificate for a short-lived OpenAI bearer credential. Both the token
exchange and subsequent API request use the same caller-attested mTLS transport.
The bearer is not cryptographically bound to the certificate; the API separately
requires an accepted client certificate.

```ruby
require "openai"

certificates = OpenSSL::X509::Certificate.load(
  File.binread(ENV.fetch("OPENAI_CLIENT_CERTIFICATE_CHAIN"))
)
raise "Expected an enrolled client certificate" if certificates.empty?

client_certificate, *intermediate_certificates = certificates
client_private_key = OpenSSL::PKey.read(
  File.binread(ENV.fetch("OPENAI_CLIENT_KEY")),
  ENV["OPENAI_CLIENT_KEY_PASSPHRASE"]
)
unless client_certificate.check_private_key(client_private_key)
  raise "The enrolled certificate and private key do not match"
end

api_origin = ENV.fetch("OPENAI_X509_API_ORIGIN", "https://mtls.api.openai.com")
api_host = URI(api_origin).host&.downcase
approved_hosts = ["mtls.auth.openai.com", api_host].freeze
native_http_client = OpenAI::NetHTTPClient.new do |connection|
  unless connection.use_ssl? && connection.port == 443 && approved_hosts.include?(connection.address.downcase)
    raise "Refusing to present the enrolled certificate to an unexpected destination"
  end

  connection.cert = client_certificate
  connection.extra_chain_cert = intermediate_certificates
  connection.key = client_private_key
end

identity = OpenAI::Auth::X509WorkloadIdentity.new(
  identity_provider_id: ENV.fetch("IDENTITY_PROVIDER_ID"),
  service_account_id: ENV.fetch("SERVICE_ACCOUNT_ID"),
  http_client: native_http_client,
  api_origin: api_origin
)

client = OpenAI::Client.new(
  api_key: nil,
  workload_identity: identity
)

model = client.models.list.data.first
```

The identity creates its guarded transport internally and selects the matching
mTLS API endpoint automatically. The application still owns its certificate,
key, trust settings, and native HTTP client. Keep the selected certificate
identity static, configure only the approved issuer and API destinations, and
create a fresh native client and identity when rotating credentials. Clients
derived with `with_options` share the original identity's cached token when
their transport is unchanged.

The supported X.509 API regions are global, US, and EU. Set `api_origin:` to
`https://mtls.api.openai.com`, `https://mtls-us.api.openai.com`, or
`https://mtls-eu.api.openai.com`; an optional `data_residency:` on the client
must match. Direct mode rejects ambient proxies; pass `proxy: :http_connect` to
the identity only when an HTTP CONNECT proxy is configured. HTTPS proxies are
rejected before proxy credentials can be transmitted. Arbitrary custom
transports, Azure/Bedrock providers, and Realtime WebSockets are not supported.
The normal client or per-request timeout covers both token exchange and the API
request; `timeout: nil` disables both deadlines. Preview access must be enabled
for the organization, and mTLS can be configured for the enrolled organization
or project.

See the complete [X.509 workload identity live smoke
example](examples/x509_workload_identity.rb). It performs a real token exchange
and API request only when an enrolled certificate, private key, identity-provider
ID, and mapped service-account ID are explicitly supplied.

Keep these values in a private environment file outside your checkout or in a
secret manager, then run the example without an API key:

```sh
export OPENAI_CLIENT_CERTIFICATE_CHAIN=/secure/path/client-chain.pem
export OPENAI_CLIENT_KEY=/secure/path/client-key.pem
export IDENTITY_PROVIDER_ID=idp_example
export SERVICE_ACCOUNT_ID=svc_acct_example

ruby examples/x509_workload_identity.rb
```

Set `OPENAI_X509_PROXY_MODE=http_connect` only when an approved HTTP CONNECT
proxy is configured. Encrypted keys can use `OPENAI_CLIENT_KEY_PASSPHRASE`.

### Kubernetes Service Account

```ruby
require "openai"

# Configure Kubernetes service account provider
provider = OpenAI::Auth::SubjectTokenProviders::K8sServiceAccountTokenProvider.new

workload_identity = OpenAI::Auth::WorkloadIdentity.new(
  identity_provider_id: ENV["IDENTITY_PROVIDER_ID"], # This is the default and can be omitted
  service_account_id: ENV["SERVICE_ACCOUNT_ID"], # This is the default and can be omitted
  provider: provider
)

client = OpenAI::Client.new(
  api_key: nil,
  workload_identity: workload_identity,
)

response = client.responses.create(
  input: "Hello!",
  model: "gpt-6.2-sol"
)
```

### Proxy settings for cloud metadata

The Azure and GCP providers fetch short-lived tokens over HTTP from the local
metadata service. Ruby's Net::HTTP honors the process proxy settings. A proxy
on that path can read or replace the token. Before starting the application,
configure direct access to both metadata hosts unless your deployment requires
a trusted metadata proxy.

```sh
# Keep existing exclusions and append the two fixed metadata destinations.
export no_proxy="${no_proxy:-${NO_PROXY:-}},169.254.169.254,metadata.google.internal"
```

Check this setting in the running application's environment, including any
container or service manager overrides. It affects other HTTP clients in the
same process that honor `no_proxy`.

### Azure Managed Identity

```ruby
provider = OpenAI::Auth::SubjectTokenProviders::AzureManagedIdentityTokenProvider.new

workload_identity = OpenAI::Auth::WorkloadIdentity.new(
  identity_provider_id: ENV["IDENTITY_PROVIDER_ID"], # This is the default and can be omitted
  service_account_id: ENV["SERVICE_ACCOUNT_ID"], # This is the default and can be omitted
  provider: provider
)

client = OpenAI::Client.new(
  api_key: nil,
  workload_identity: workload_identity,
)
```

### GCP Metadata Server

```ruby
provider = OpenAI::Auth::SubjectTokenProviders::GCPIDTokenProvider.new

workload_identity = OpenAI::Auth::WorkloadIdentity.new(
  identity_provider_id: ENV["IDENTITY_PROVIDER_ID"], # This is the default and can be omitted
  service_account_id: ENV["SERVICE_ACCOUNT_ID"], # This is the default and can be omitted
  provider: provider
)

client = OpenAI::Client.new(
  api_key: nil,
  workload_identity: workload_identity,
)
```

### Custom Token Providers

You can implement custom token providers by including the `OpenAI::Auth::SubjectTokenProvider` module:

```ruby
class CustomProvider
  include OpenAI::Auth::SubjectTokenProvider

  def token_type
    OpenAI::Auth::TokenType::JWT
  end

  def get_token
    "custom-token"
  end
end

provider = CustomProvider.new

workload_identity = OpenAI::Auth::WorkloadIdentity.new(
  identity_provider_id: ENV["IDENTITY_PROVIDER_ID"], # This is the default and can be omitted
  service_account_id: ENV["SERVICE_ACCOUNT_ID"], # This is the default and can be omitted
  provider: provider
)

client = OpenAI::Client.new(
  api_key: nil,
  workload_identity: workload_identity,
  organization: ENV["OPENAI_ORG_ID"],
  project: ENV["OPENAI_PROJECT_ID"]
)
```

## Webhook Verification

Verifying webhook signatures is _optional but encouraged_.

For more information about webhooks, see [the API docs](https://platform.openai.com/docs/guides/webhooks).

### Parsing webhook payloads

For most use cases, you will likely want to verify the webhook and parse the payload at the same time. To achieve this, we provide the method `client.webhooks.unwrap`, which parses a webhook request and verifies that it was sent by OpenAI. This method will raise an error if the signature is invalid.

Note that the `body` parameter must be the raw JSON string sent from the server (do not parse it first). The `unwrap` method verifies the signature before parsing the JSON. It returns a typed event for recognized event types and a hash for unrecognized events.

```ruby
require 'sinatra'
require 'openai'

# Set up the client with API credentials and the webhook secret
client = OpenAI::Client.new(
  api_key: ENV.fetch('OPENAI_API_KEY'),
  webhook_secret: ENV.fetch('OPENAI_WEBHOOK_SECRET')
)

post '/webhook' do
  request_body = request.body.read
  
  begin
    event = client.webhooks.unwrap(request_body, request.env)
    
    case event[:type]
    when :'response.completed'
      puts "Response completed"
    when :'response.failed'
      puts "Response failed"
    else
      puts "Unhandled webhook event"
    end
    
    status 200
    'ok'
  rescue StandardError
    puts "Webhook request rejected"
    status 400
    'Invalid signature'
  end
end
```

### Verifying webhook payloads directly

In some cases, you may want to verify the webhook separately from parsing the payload. If you prefer to handle these steps separately, we provide the method `client.webhooks.verify_signature` to _only verify_ the signature of a webhook request. Like `unwrap`, this method will raise an error if the signature is invalid.

Note that the `body` parameter must be the raw JSON string sent from the server (do not parse it first). You will then need to parse the body after verifying the signature.

```ruby
require 'sinatra'
require 'json'
require 'openai'

# Set up the client with API credentials and the webhook secret
client = OpenAI::Client.new(
  api_key: ENV.fetch('OPENAI_API_KEY'),
  webhook_secret: ENV.fetch('OPENAI_WEBHOOK_SECRET')
)

post '/webhook' do
  request_body = request.body.read
  
  begin
    client.webhooks.verify_signature(request_body, request.env)
    
    # Parse the body after verification
    event = JSON.parse(request_body)
    puts "Verified webhook event"
    # Handle the parsed event without logging its payload.
    
    status 200
    'ok'
  rescue StandardError
    puts "Webhook request rejected"
    status 400
    'Invalid signature'
  end
end
```

### [Structured outputs](https://platform.openai.com/docs/guides/structured-outputs) and function calling

This SDK ships with helpers in `OpenAI::BaseModel`, `OpenAI::ArrayOf`, `OpenAI::EnumOf`, and `OpenAI::UnionOf` to help you define the supported JSON schemas used in making structured outputs and function calling requests.

<details>
<summary>Snippet</summary>

```ruby
# Participant model with an optional last_name and an enum for status
class Participant < OpenAI::BaseModel
  required :first_name, String
  required :last_name, String, nil?: true
  required :status, OpenAI::EnumOf[:confirmed, :unconfirmed, :tentative]
end

# CalendarEvent model with a list of participants.
class CalendarEvent < OpenAI::BaseModel
  required :name, String
  required :date, String
  required :participants, OpenAI::ArrayOf[Participant]
end


client = OpenAI::Client.new

response = client.responses.create(
  model: "gpt-6.2-sol",
  input: [
    {role: :system, content: "Extract the event information."},
    {
      role: :user,
      content: <<~CONTENT
        Alice Shah and Lena are going to a science fair on Friday at 123 Main St. in San Diego.
        They have also invited Jasper Vellani and Talia Groves - Jasper has not responded and Talia said she is thinking about it.
      CONTENT
    }
  ],
  text: CalendarEvent
)

response
  .output
  .grep(OpenAI::Responses::ResponseOutputMessage)
  .flat_map(&:content)
  .grep(OpenAI::Responses::ResponseOutputText)
  .each do |content|
    # parsed is an instance of `CalendarEvent`
    pp(content.parsed)
  end
```

For a stored or background response, pass the same structured-output model again
when retrieving it. The model is used locally to populate `content.parsed`; it is
not sent as a retrieval query parameter. A response that is still queued or in
progress can be retrieved the same way, but structured output is parsed only after
a later retrieval reports it completed when status is present. Compatible
statusless responses parse once their hinted output is syntactically complete JSON.
For structured function tools, pass the same model again with
`tools: [ToolArguments]`; matching retrieved function calls expose typed arguments
through `output.parsed`.

```ruby
pending = client.responses.create(
  model: "gpt-6.2-sol",
  input: "Extract the event information.",
  text: CalendarEvent,
  background: true
)

response = client.responses.retrieve(pending.id, text: CalendarEvent)
```

</details>

See the [examples](https://github.com/openai/openai-ruby/tree/main/examples) directory for more usage examples for helper usage.

To make the equivalent request using raw JSON schema format, you would do the following:

<details>
<summary>Snippet</summary>

```ruby
response = client.responses.create(
  model: "gpt-6.2-sol",
  input: [
    {role: :system, content: "Extract the event information."},
    {
      role: :user,
      content: "..."
    }
  ],
  text: {
    format: {
      type: :json_schema,
      name: "CalendarEvent",
      strict: true,
      schema: {
        type: "object",
        properties: {
          name: {type: "string"},
          date: {type: "string"},
          participants: {
            type: "array",
            items: {
              type: "object",
              properties: {
                first_name: {type: "string"},
                last_name: {type: %w[string null]},
                status: {type: "string", enum: %w[confirmed unconfirmed tentative]}
              },
              required: %w[first_name last_name status],
              additionalProperties: false
            }
          }
        },
        required: %w[name date participants],
        additionalProperties: false
      }
    }
  }
)
```

</details>

#### Sorbet structured-output models

Applications that use Sorbet can provide their own `T::Struct` models instead of
subclassing `OpenAI::BaseModel`. Add `sorbet-runtime` to your application's
dependencies and explicitly load the optional integration:

```ruby
require "openai"
require "openai/helpers/sorbet"

class Participant < T::Struct
  const :name, String
  const :email, T.nilable(String)
end

class CalendarEvent < T::Struct
  const :title, String
  const :participants, T::Array[Participant]
end

schema = OpenAI::StructuredOutput.from_sorbet(CalendarEvent)
client = OpenAI::Client.new

response = client.responses.create(
  model: "gpt-6.2-sol",
  input: "Extract the event information.",
  text: schema
)

output_text = response.output.grep(OpenAI::Responses::ResponseOutputMessage)
  .flat_map(&:content)
  .grep(OpenAI::Responses::ResponseOutputText)
  .find { |content| content.parsed.is_a?(CalendarEvent) }
raise "The response did not contain a parsed CalendarEvent" unless output_text
event = T.cast(output_text.parsed, CalendarEvent)
event.participants.fetch(0).name
```

The integration supports nested structs, arrays, nullable values, boolean and
numeric fields, application-defined `T::Enum` values, and Sorbet's `name:` field
aliases. All structured-output fields are required, including nullable fields.
Unsupported unions, hashes, recursive models, and enum values that do not
serialize to strings are rejected. `sorbet-runtime` remains optional and is not
loaded by ordinary SDK usage. This integration supports non-streaming
`responses.create` and `chat.completions.create` requests only; streaming
structured outputs and function-tool schemas are not supported.

### Handling errors

When the library is unable to connect to the API, or if the API returns a non-success status code (i.e., 4xx or 5xx response), a subclass of `OpenAI::Errors::APIError` will be thrown:

```ruby
begin
  # A negative token limit triggers an HTTP 400 BadRequestError.
  openai.responses.create(model: "gpt-6.2-sol", input: "Hello!", max_output_tokens: -1)
rescue OpenAI::Errors::APIConnectionError => e
  puts("The server could not be reached")
  puts(e.cause)  # an underlying Exception, likely raised within `net/http`
rescue OpenAI::Errors::RateLimitError => e
  puts("A 429 status code was received; we should back off a bit.")
rescue OpenAI::Errors::APIStatusError => e
  puts("Another non-200-range status code was received")
  puts(e.status)
end
```

Error codes are as follows:

| Cause            | Error Type                 |
| ---------------- | -------------------------- |
| HTTP 400         | `BadRequestError`          |
| HTTP 401         | `AuthenticationError`      |
| HTTP 403         | `PermissionDeniedError`    |
| HTTP 404         | `NotFoundError`            |
| HTTP 409         | `ConflictError`            |
| HTTP 422         | `UnprocessableEntityError` |
| HTTP 429         | `RateLimitError`           |
| HTTP >= 500      | `InternalServerError`      |
| Other HTTP error | `APIStatusError`           |
| Timeout          | `APITimeoutError`          |
| Polling timeout  | `PollingTimeoutError`      |
| Network error    | `APIConnectionError`       |

### Request logging

Request logging is disabled by default. Enable it with a standard Ruby logger
when creating the client:

```ruby
client = OpenAI::Client.new(
  api_key: ENV.fetch("OPENAI_API_KEY"),
  logger: Rails.logger,
  log_level: :info
)
```

The logger can be any object that responds to `debug`, `info`, `warn`, and
`error`; the SDK does not depend on Rails. Supplying a logger enables `:info`
logging by default. When logging is enabled without a custom logger, the SDK
uses a standard-library `Logger` that writes to stderr. Use `log_level: :off`
when you only need retry notifications.

You can instead set `OPENAI_LOG=info` or `OPENAI_LOG=debug`. An explicit
`log_level:` takes precedence over the environment variable.

For example, to use the stderr logger for one process:

```sh
OPENAI_LOG=info bundle exec ruby app.rb
```

A completion message includes the logical request and retry context:

```text
[openai] request complete log_id=log_a1b2c3d4e5f6 method=POST path=/v1/responses status=200 request_id=sha256-30c7954a89574886 attempts=1 duration_ms=42.7
```

| Level | Behavior |
| --- | --- |
| `:off` | No SDK request logs (default) |
| `:error` | Terminal request failures after retries are exhausted |
| `:warn` | Error events plus retry reason and delay |
| `:info` | Safe request completion summaries |
| `:debug` | Per-attempt headers and bounded structural body diagnostics |

Info, warning, and error logs include operational fields such as the HTTP
method, sanitized path, status, request ID fingerprint, duration, and attempt count. They
never include headers or bodies. Debug logs redact credential-bearing headers
and query parameters, including authorization, API-key, cookie, token,
credential, and signature values. HTTP debug logs and WebSocket traces hide
unknown header values by default.

Treat custom authentication headers as specific to the original API origin.
The SDK preserves them on same-origin requests. On cross-origin redirects it
forwards only selected HTTP metadata, SDK platform headers, trace identifiers
and non-credential idempotency headers. Configure an explicit trusted endpoint
if a gateway requires its own credentials.

The fingerprint uses the first 16 hexadecimal characters of SHA-256 so logs can
correlate requests without repeating a server-supplied value. Use the explicit
request ID accessors below when you need the original ID for support.

Debug body diagnostics never include customer-controlled object keys, string
values, prompts, model responses, tool arguments, form fields, or signed URLs.
JSON bodies report only their byte size, top-level type, and object-field or
array-item count; form bodies report only their byte size and field count. The
built-in logger omits uploaded file contents, multipart bodies, binary bodies,
server-sent event contents, unsupported text bodies, oversized bodies, and
incomplete bodies. Response bodies are observed only as the application consumes
them and are never read eagerly for logging.

SDK log messages are intended for human diagnostics. Their text format is not
a stable structured-event API and may change between releases. Exceptions from
a supplied logger are isolated and never replace an API result or API error.

### Response metadata and request IDs

OpenAI recommends logging request IDs in production so requests can be traced
during troubleshooting. Top-level models, pages, streams, and binary StringIO
values returned by the client expose immutable HTTP response metadata through
`last_response`:

```ruby
response = openai.responses.create(model: "gpt-6.2-sol", input: "Say 'this is a test'.")
puts(response.last_response.status)                 # 200
puts(response.last_response.headers["x-request-id"]) # req_123
puts(response.last_response.request_id)             # req_123
puts(response._request_id)                           # req_123

page = openai.models.list
puts(page.last_response.headers["x-request-id"])     # req_456
puts(page._request_id)                                # req_456
```

Header names and values are normalized to strings, header names are lowercase,
and the metadata and header map are frozen. Streams expose the metadata for the
HTTP response that opened the stream. Higher-level streaming helpers expose the
same metadata as their underlying stream; models assembled from stream events
do not.

`last_response` and `_request_id` are only populated on top-level models,
pages, streams, and direct binary `StringIO` responses returned by the client.
They are `nil` on constructed or nested models, unavailable on primitive or
union-backed plain-text fallbacks, and are not included in `to_h`, JSON, or
YAML output. Endpoints returning `nil` have no object that can carry metadata.
Unlike other properties that begin with an underscore, `_request_id` is public.

For failed HTTP requests, catch `OpenAI::Errors::APIStatusError` and use
`request_id`:

```ruby
begin
  openai.responses.create(model: "gpt-6.2-sol", input: "Say 'this is a test'.")
rescue OpenAI::Errors::APIStatusError => e
  puts(e.request_id) # req_123
  raise
end
```

See the [official OpenAI request debugging documentation](https://developers.openai.com/api/reference/overview#debugging-requests)
for more information.

### Retries

Certain errors will be automatically retried 2 times by default, with a short exponential backoff.

Requests are automatically retried only when their bodies are replayable. For
those requests, after transport execution begins, connection errors (for
example, due to a network connectivity problem) and timeouts are retried by
default only when the transport proves that no request bytes were sent, for
idempotent HTTP methods, or for requests carrying a non-empty
`Idempotency-Key` header. Failures before transport execution retain the
configured retry behavior because no request has been dispatched.
408 Request Timeout, 409 Conflict, 429 Rate Limit, and >=500 Internal errors
are retried by default regardless of the HTTP method.

You can use the `max_retries` option to configure or disable this:

```ruby
# Configure the default for all requests:
openai = OpenAI::Client.new(
  max_retries: 0 # default is 2
)

# Or, configure per-request:
openai.responses.create(
  input: "How can I get the name of the current day in JavaScript?",
  model: "gpt-6.2-sol",
  request_options: {max_retries: 5}
)
```

#### Rate limits

On HTTP 429, `x-should-retry: false` stops retries even if the response
specifies a wait. Otherwise, the SDK uses `retry-after-ms` first, then
`retry-after` in seconds or as an HTTP date. If neither is valid, it uses
exponential backoff with jitter. Rate-limit reset headers and error codes
don't determine whether to retry.

By default, the SDK caps each wait at 8 seconds. If the server asks for
90 seconds, the SDK can retry after 8 seconds. This can succeed or result
in another 429.

To honor the full wait or skip the retry, set `retry_deadline` for a request
or `max_retry_delay` on the client. An explicit `max_retry_delay` still
applies if you also set a deadline. For example, `max_retry_delay: 8`
rejects a 90-second wait even if your deadline would allow it.

Pass `retry_deadline` as a `Time` to limit when a retry can start.
For a Flex request, `request_options: {retry_deadline: Time.now + 360}`
allows a 300-second server delay if enough time remains.
If 10 seconds remain and the server asks for 90, the SDK skips the retry
without calling `on_retry`. When it schedules a retry, it checks the deadline
again after the wait and just before sending the next attempt.

The retry deadline doesn't interrupt an attempt in progress. When the SDK
skips a retry because the wait won't fit, it still reads the API error body
under the usual `timeout`. If the body arrives after the retry deadline,
`OpenAI::Errors::RateLimitError` still includes the body, code and request ID.
If the read times out after that deadline, the error keeps the status and
request ID. Its `body` and `code` are `nil` and its `cause` is the timeout.

With a deadline, the SDK releases the connection before waiting. It saves up
to 4 MiB of a streamed 429 body by default in case time runs out before
the retry starts. To change the allowance for one request, pass
`request_options: {retry_deadline: Time.now + 10, max_saved_error_bytes: 6 * 1024 * 1024}`.
Set `max_saved_error_bytes` to zero to skip this copy.
A larger body doesn't prevent the retry. If time runs out after the SDK
discards that body, the error still includes the status and request ID, but
the body and code are unavailable. This limit doesn't apply to the final
response or to a body already buffered in memory.

With workload identity, authentication and API requests share a timeout.
By default, the capped wait must fit the time left. If you set a timeout
on the client or request, the full server delay must fit, even if you
choose the default value of 600 seconds. Setting `timeout` alone still
leaves the 8-second cap in place. If an API 429 is pending and the wait
won't fit, the SDK raises the API's `RateLimitError`, even if an X.509
issuer also returned 429 during token renewal. Earlier versions could raise
`APITimeoutError` in this case. During renewal after an API 401, you get
the issuer's error if its wait won't fit.

The limits you set with `retry_deadline`, `timeout` and `max_retry_delay`
also apply to an X.509 issuer's 429 before the first API request. If the
full wait won't fit, you get the issuer's `OpenAI::Errors::APIError` with
its status and request ID. If a later token exchange fails, the deadline
still applies to its usual retry wait. You get the latest issuer error if
that wait won't fit. In both cases, `on_call_finished` reports zero API
attempts. A successful token exchange still allows the first API request.

If you use X.509 with `timeout: nil` and no retry deadline, the SDK keeps
buffered errors but closes unread bodies before it waits. If a token refresh
then requires a wait over your explicit limit, you get the API's original 429 and
request ID. The body and code are available only if the body was buffered.

#### Observing retries

Use `on_retry` to see each planned wait and `on_call_finished` to see how
the call ended, including calls that succeeded on the first attempt. Both
callbacks work with logging disabled.

```ruby
require "openai"

client = OpenAI::Client.new(
  on_retry: OpenAI::RetryEvent.observer { |event|
    warn "#{event.call_id} attempt #{event.attempt}/#{event.max_attempts} " \
         "reason=#{event.reason} status=#{event.status} wait=#{event.delay}s"
  },
  on_call_finished: -> (event) {
    warn "#{event.call_id} #{event.stop_reason} sends=#{event.attempts_sent} " \
         "waited=#{event.total_wait}s elapsed=#{event.elapsed}s"
  }
)

client.models.list(request_options: {retry_deadline: Time.now + 10})
```

* **Before a wait**, `OpenAI::RetryEvent::Summary#attempt` is the upcoming one-based
  attempt in the retry budget. `reason` is `:http`, `:timeout`, `:connection` or
  `:authentication`. `server_delay` is the valid server hint before capping,
  or `nil`. `delay` is the planned wait in seconds and `delay_source` is
  `:retry_after_ms`, `:retry_after` or `:backoff`.
* **At completion**, `OpenAI::CallFinishedEvent` reports `outcome`
  (`:success`, `:error` or `:cancelled`), `stop_reason`, `status`, `request_id`,
  `attempts_sent`, `retries_sent`, actual `total_wait` and `elapsed` in seconds.
  Errors distinguish `:retries_exhausted`, `:non_retryable`, `:streaming_body`,
  `:unsafe_replay`, `:retry_delay_exceeded` and other failures (`:error`).
  A returned stream completes the call at handoff. Reading it later emits
  no further completion event.

Both events in the example are immutable. They omit URLs, headers, bodies
and exceptions. They include the server's `request_id` when available.
Keep request and call IDs out of metrics.

Passing a plain callback to `on_retry` still gives you an `OpenAI::RetryEvent`.
Its `response` includes headers. Its `error` is a separate connection or timeout
error with the original message. It omits the cause and custom transport fields.
These details can contain private data. Avoid logging them.

Both events share an opaque `call_id`. The send count includes authentication
replays and excludes credential exchanges, redirect hops and retries inside
the HTTP transport. An interrupted wait can end without another send.

Callbacks run synchronously. Keep them short. The SDK ignores `StandardError`
from either callback. To turn off retry notifications for one call, use
`client.models.list(request_options: {on_retry: nil})`. Retries and wait
times stay the same. Use `with_options` to override either callback for
several calls. Try [the offline example](examples/retries.rb)
with `bundle exec ruby examples/retries.rb`.

### Timeouts

By default, requests will time out after 600 seconds. You can use the timeout option to configure or disable this:

```ruby
# Configure the default for all requests:
openai = OpenAI::Client.new(
  timeout: nil # default is 600
)

# Or, configure per-request:
openai.responses.create(
  input: "How can I list all files in a directory using Python?",
  model: "gpt-6.2-sol",
  request_options: {timeout: 5}
)
```

On timeout, `OpenAI::Errors::APITimeoutError` is raised.

After transport execution begins, requests with replayable bodies that time out
are retried by default only when the transport proves that no request bytes
were sent, for idempotent HTTP methods, or for requests carrying a non-empty
`Idempotency-Key` header. Timeouts before transport execution retain the
configured retry behavior.

## Advanced concepts

### Default request headers

Use `default_headers` to send the same custom headers with every request made by a client:

```ruby
finance = OpenAI::Client.new(
  default_headers: {"x-cost-center" => "finance"}
)
```

Explicit `default_headers` override values from `OPENAI_CUSTOM_HEADERS`. For a single request,
`request_options[:extra_headers]` can override a client default or remove it by assigning `nil`.
Authentication and endpoint-specific headers also take precedence over client defaults.

### BaseModel

All parameter and response objects inherit from `OpenAI::Internal::Type::BaseModel`, which provides several conveniences, including:

1. All fields, including unknown ones, are accessible with `obj[:prop]` syntax, and can be destructured with `obj => {prop: prop}` or pattern-matching syntax.

2. Structural equivalence for equality; if two API calls return the same values, comparing the responses with == will return true.

3. Both instances and the classes themselves can be pretty-printed.

4. Helpers such as `#to_h`, `#deep_to_h`, `#to_json`, and `#to_yaml`.

### Updating project API-key scopes

Use `update_scopes` to replace a project's API-key restrictions without changing
its expiration. Configure an admin API key with permission to write project API
keys:

```ruby
client = OpenAI::Client.new(admin_api_key: ENV.fetch("OPENAI_ADMIN_KEY"))
key = client.admin.organization.projects.api_keys.update_scopes(
  "key_example",
  project_id: "proj_example",
  scopes: ["api.all.read"]
)
```

An empty `scopes: []` removes key restrictions (All permissions), subject to the
owner's effective access; it does **not** mean no access. This does not change
roles or grant administrative permissions. Expired keys cannot be updated, and
scope changes follow the same authentication-cache propagation as dashboard edits.
The response contains the redacted key, never its secret. Use the existing
`update(..., expires_in_seconds: ...)` method to change expiration.

### Making custom or undocumented requests

#### Undocumented properties

You can send undocumented parameters to any endpoint, and read undocumented response properties, like so:

Note: the `extra_` parameters of the same name override the documented parameters.

```ruby
response =
  openai.responses.create(
    input: "How can I get the name of the current day in JavaScript?",
    model: "gpt-6.2-sol",
    request_options: {
      extra_query: {my_query_parameter: value},
      extra_body: {my_body_parameter: value},
      extra_headers: {"my-header": value}
    }
  )

puts(response[:my_undocumented_property])
```

#### Undocumented request params

If you want to explicitly send an extra param, you can do so with the `extra_query`, `extra_body`, and `extra_headers` under the `request_options:` parameter when making a request, as seen in the examples above.

#### Undocumented endpoints

To make requests to undocumented endpoints while retaining the benefit of auth, retries, and so on, you can make requests using `client.request`, like so:

```ruby
response = client.request(
  method: :post,
  path: '/undocumented/endpoint',
  query: {"dog": "woof"},
  headers: {"useful-header": "interesting-value"},
  body: {"hello": "world"}
)
```

Generic requests use the ordinary API key when one is configured, even if an
admin API key is also available. A client configured with only an admin API key
uses that key. To explicitly use an admin API key when both credentials are
configured, pass `security: {admin_api_key_auth: true}` to `client.request`.

### Concurrency & connection pooling

`OpenAI::Client` instances using the default `OpenAI::NetHTTPClient` are threadsafe, but are only fork-safe when there are no in-flight HTTP requests. Injected HTTP clients are responsible for documenting and enforcing their own concurrency guarantees.

#### Asynchronous requests with a fiber scheduler

The default HTTP client also cooperates with Ruby's fiber scheduler interface
(`Fiber.scheduler`). When a request runs inside a non-blocking fiber managed by
an active scheduler, network operations, streaming reads, retry delays, and
waits for a pooled connection yield to other fibers instead of blocking the
thread. Resource methods keep their normal return types; schedule each complete
request or stream operation as a task using the scheduler implementation your
application already uses.

For example, with the [`async`](https://github.com/socketry/async) gem:

```ruby
require "async"

prompts = ["Summarize the incident report.", "Draft the follow-up actions."]

responses = Async do |task|
  prompts.map do |prompt|
    task.async do
      openai.responses.create(model: "gpt-6.2-sol", input: prompt)
    end
  end.map(&:wait)
end.wait
```

Outside a non-blocking fiber managed by an active scheduler, calls block the
current thread as usual. The SDK does not install a scheduler or depend on a
particular scheduler gem.

#### Connection pooling

By default, each `OpenAI::Client` creates its own HTTP connection pool with a size of at least 99 connections. As such, we recommend instantiating the client once per application in most settings. An injected HTTP client may instead share its pool across multiple SDK clients; the caller owns that HTTP client's lifecycle.

When all available connections from the pool are checked out, requests wait for a new connection to become available, with queue time counting towards the request timeout.

Unless otherwise specified, other classes in the SDK do not have locks protecting their underlying data structure.

## Steep

[Steep](https://github.com/soutaro/steep) checks your code against the RBS signatures
in the gem. With `openai` and `steep` in your bundle, save this as `Steepfile`.
It loads the standard library signatures that the SDK types use.

```ruby
target :app do
  check "example.rb"
  library "openai"
  %w[date erb json net-http openssl pathname securerandom time uri].each { |name| library name }
end
```

Save this as `example.rb`.

```ruby
require "openai"

client = OpenAI::Client.new(api_key: "test")
client.with_options(max_retries: 2)
```

Run `bundle exec steep check`. The example should pass. Change `2` to `"two"`
and run it again. Steep should report `Ruby::ArgumentTypeMismatch`. If both pass,
check that Steep loads the signatures and checks the file. For your application,
replace `example.rb` in the `check` line with your source path.

## Sorbet

This library provides comprehensive [RBI](https://sorbet.org/docs/rbi) definitions and has no dependency on sorbet-runtime.

You can provide typesafe request parameters like so:

```ruby
openai.responses.create(
  input: [OpenAI::Responses::EasyInputMessage.new(role: :user, content: "Say this is a test")],
  model: "gpt-6.2-sol"
)
```

Or, equivalently:

```ruby
# Hashes work, but are not typesafe:
openai.responses.create(input: [{role: :user, content: "Say this is a test"}], model: "gpt-6.2-sol")

# To submit a request model, pass its fields as keywords.
params = OpenAI::Responses::ResponseCreateParams.new(
  input: [OpenAI::Responses::EasyInputMessage.new(role: :user, content: "Say this is a test")],
  model: "gpt-6.2-sol"
)
openai.responses.create(**params.to_hash)
```

`to_hash` omits unset optional fields. Sorbet checks the forwarded keywords
but treats lookups like `update.to_hash[:remove]` as untyped. The typed reader
`update.remove` returns `nil` when you omit the list. Each reference keeps
its original form, so read `:type` from a hash or call `.type` on an SDK model.

```ruby
update = OpenAI::Responses::IncrementalToolUpdate.new(
  remove: [
    {type: :function, name: "lookup"},
    OpenAI::Responses::CustomToolReference.new(name: "translate")
  ]
)
update.remove&.each do |reference|
  puts(reference.is_a?(Hash) ? reference.fetch(:type) : reference.type)
end
```

### Constructing nested request values

When you pass a message hash to a model constructor or setter, the model keeps
the same hash. Accessing the nested value through `[]` or `to_h`, or copying the
params with `ResponseCreateParams.new(**params)`, shares that message. You can
keep using hash keys and edit the message before sending the request:

```ruby
message = {role: "user", content: "Draft"}
params = OpenAI::Responses::ResponseCreateParams.new(model: "gpt-6.2-sol", input: [message])
message[:content] = "Hello"
openai.responses.create(**params) # sends "Hello"
```

If your application owns a typed model, map its fields explicitly when building
the request. For example, a Sorbet application can send the same message using
an SDK object with a typed `content` reader:

```ruby
require "sorbet-runtime"

class UserPrompt < T::Struct
  const :text, String
end

prompt = UserPrompt.new(text: "Hello")
message = OpenAI::Responses::EasyInputMessage.new(role: :user, content: prompt.text)
params = OpenAI::Responses::ResponseCreateParams.new(model: "gpt-6.2-sol", input: [message])
openai.responses.create(**params)
```

The generated RBI and RBS describe the fields on SDK objects. A hash you
supply still uses hash access at runtime. This also applies when you construct
a response model yourself. When the client parses an API response, it can
build nested SDK objects and decode known enum values as symbols.

### Enums

Since this library does not depend on `sorbet-runtime`, it cannot provide [`T::Enum`](https://sorbet.org/docs/tenum) instances. Instead, we provide "tagged symbols" instead, which is always a primitive at runtime:

```ruby
# :low
puts(OpenAI::ReasoningEffort::LOW)

# Revealed type: `T.all(OpenAI::ReasoningEffort, Symbol)`
T.reveal_type(OpenAI::ReasoningEffort::LOW)
```

Enum parameters have a "relaxed" type, so you can either pass in enum constants or their literal value:

```ruby
# Using the enum constants preserves the tagged type information:
openai.responses.create(
  model: "gpt-6.2-sol",
  input: "Say this is a test",
  reasoning: {effort: OpenAI::ReasoningEffort::LOW}
)

# Literal values are also permissible:
openai.responses.create(
  model: "gpt-6.2-sol",
  input: "Say this is a test",
  reasoning: {effort: :low}
)
```

## Versioning

This package follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html). See the [versioning policy](VERSIONING.md) for how releases, breaking changes, Ruby support, dependencies, and type definitions are managed.

## Requirements

Ruby 3.3.0 or higher.

Ruby 3.2 users can continue using v0.75.x, the final compatible release line.
This line will not receive separate maintenance.

## Contributing

Please share bug reports and feature requests through [GitHub issues](https://github.com/openai/openai-ruby/issues).
Pull requests are limited to repository collaborators; we do not accept pull requests from non-collaborators.
See [CONTRIBUTING.md](https://github.com/openai/openai-ruby/blob/main/CONTRIBUTING.md) for the contribution policy and development guide.
For security vulnerabilities, follow [SECURITY.md](https://github.com/openai/openai-ruby/blob/main/SECURITY.md).
