# Responses examples

Requires Ruby 3.3+ and `OPENAI_API_KEY` in your environment. Requests use your
API project and incur usage charges. Run each script as a separate process;
schema constants in different scripts are intentionally independent.

From this directory in the SDK checkout:

```sh
bundle install
bundle exec ruby streaming_basic.rb
```

Bundler finds the repository Gemfile automatically. To copy this folder into
another project, install `openai` and the optional dependencies listed below,
and run `ruby streaming_basic.rb`. The examples load the installed gem with `require "openai"`.
To test unreleased SDK code, use this checkout's bundle.

The HTTP examples use `gpt-6.2-sol`. WebSocket workflows additionally need
`async` and `async-websocket` (included in the repository development bundle).

| Program | What to expect |
| --- | --- |
| `streaming_basic.rb` | Text deltas and a completed response |
| `streaming_text.rb` | Text iterator, matching final text, and character count |
| `streaming_structured_outputs.rb` | A parsed math solution |
| `streaming_tools.rb` | Parsed query arguments; no database query is executed |
| `streaming_previous_response.rb` | Background response IDs, resume cursors, and parsed resumed output |
| `websocket_workflows.rb` | Named lanes, function calls, reconnection, or bounded preview |

Run any filename above with `bundle exec ruby FILE`. Background examples store
responses remotely so that they can be resumed; they require a project supporting
background mode and are unsuitable for Zero Data Retention projects.

Select a WebSocket workflow explicitly:

```sh
bundle exec ruby websocket_workflows.rb tools
bundle exec ruby websocket_workflows.rb multiplex
bundle exec ruby websocket_workflows.rb stored
bundle exec ruby websocket_workflows.rb stateless
bundle exec ruby websocket_workflows.rb preview
```

`OPENAI_RESPONSES_MODEL` selects the WebSocket model (default `gpt-6.2-sol`);
`OPENAI_RESPONSES_TIMEOUT` sets its deadline (default 60 seconds). A preview
can intentionally end at its budget or deadline; that is not a completed answer.

The repository live suite (`bundle exec rake test:examples:e2e`) executes the
HTTP programs and the default WebSocket workflow. Other WebSocket selections
have offline lifecycle tests; they are not all covered by the ordinary live run.
