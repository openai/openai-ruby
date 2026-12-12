# Ruby SDK examples

Each Ruby program runs independently. Use Ruby 3.3+, install the development
bundle with `bundle install` from the repository root, and supply credentials
through your environment. For example:

```sh
cd examples/responses
bundle exec ruby streaming_basic.rb
```

Bundler finds the root Gemfile from any example directory. Scripts use the
bundled SDK and do not depend on your working directory. You can also copy a
script/folder into an application with the `openai` gem installed. Browser
applications must retain their assets and the helper files documented locally.
No example should be loaded alongside another program's schema constants.

## Programs and folders

| Example | Requirements and expected result |
| --- | --- |
| [`retries.rb`](retries.rb) | Offline. Simulates 429, 503 and success, then checks the two waits and final summary. |
| `structured_outputs_responses.rb` | `OPENAI_API_KEY`; parsed calendar event |
| `structured_outputs_responses_function_calling.rb` | Same; parsed weather arguments |
| `picture.rb` | Same and image-model access; writes `picture.png` in the current directory |
| `image_stream.rb` | Same; writes partial PNGs and `final_image.png` in the current directory |
| [responses](responses/README.md) | HTTP streaming, background resumption, and WebSocket workflows |
| [audio](audio/README.md) | FFmpeg, microphone, speakers; transcription and recording playback |
| [realtime](realtime/README.md) | Optional WebSocket transport; text, tools, image, voice, SIP, and browser workflows |
| [live](live/README.md) | Live model access; browser conversation, WebSocket lifecycle, transcript grouping |
| `azure_openai.rb` | `AZURE_OPENAI_ENDPOINT`, `AZURE_OPENAI_API_KEY`, `AZURE_OPENAI_DEPLOYMENT`; Responses output |
| `bedrock.rb` | AWS credentials, `AWS_REGION` (or `AWS_DEFAULT_REGION`), `BEDROCK_MODEL`; Responses output |
| `bedrock_runtime.rb` | Bedrock Runtime access and region; `BEDROCK_MODEL` selects an available model; Responses output |
| `eu_residency.rb` | EU-eligible project key; optional `OPENAI_MODEL`; text from the EU endpoint |
| `mtls_custom_http_client.rb` | Enrolled certificate/key paths, API key, `OPENAI_MODEL`; authenticated text |
| `x509_workload_identity.rb` | Enrolled certificate/key paths, provider/account IDs; issuer exchange and model discovery |

Run root programs with `bundle exec ruby FILENAME`. For Bedrock SigV4 install
the dedicated bundle using `BUNDLE_GEMFILE=gemfiles/bedrock.gemfile bundle install`
from the repository root. Use that bundle when invoking the Bedrock examples.
Runtime also accepts Bedrock API-key authentication; `BEDROCK_AUTH_MODE=sigv4`
selects SigV4 explicitly. `BEDROCK_STREAM=1` also streams a response. Certificate
examples document their environment variables at the top of each file; they
require enrollment, not just an ordinary API key.

Image examples overwrite their fixed output filenames. Run them in an empty
working directory if you want to preserve previous images. The live runner uses
a temporary directory and removes generated images after each run.

## Verification

From this directory or the repository root:

```sh
bundle exec rake test:examples:inventory
bundle exec rake test:examples:e2e
```
