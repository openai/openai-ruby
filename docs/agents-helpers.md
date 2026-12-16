# Agents session helpers

Pass handlers to `create_streaming` to run local function calls from the initial
prompt, including with `environment: {type: :none}`:

```ruby
stream = client.beta.agents.sessions.create_streaming(
  agent: {model: MODEL, tools: [lookup.definition]},
  environment: {type: :none},
  input: "Look up item A123.",
  tool_handlers: lookup.handlers
)
begin
  puts stream.get_final_result.output_text
ensure
  stream.close
end
```

Here `lookup` is a beta `FunctionTool`; plain callable handlers work too.
Handlers run as the stream is consumed. To display events before obtaining the
result, call `with_result_collection` before `each`.

Use `client.beta.agents.sessions.stream` to submit input to an idle session and
iterate through one turn. The helper opens the event connection before submitting
input. During iteration, this caller must be the session's only input writer.
Use the block form to close the connection even if you stop reading early.

The SDK yields models for event types it recognizes and hashes for unknown
types. Use `event[:type].to_s` to handle both forms.

```ruby
require "set"

seen_warnings = Set.new
client.beta.agents.sessions.stream("session_id", input: "Summarize the results") do |stream|
  stream.each do |event|
    case event[:type].to_s
    when "agent.session.budget_consumed_percentage"
      next unless seen_warnings.add?(event[:event_id])

      warn "Crossed #{event[:threshold_percentage]}% of the session budget."
    when "agent.session.turn.output_text.delta"
      print event[:delta]
    end
  end
end
```

Keep reading after a budget warning. If spending crosses several thresholds
at once, the warning reports the highest one. `event[:spend_control][:limit]`
gives the limit in USD cents at the time of the crossing.

The helper filters recent duplicates of typed events. Raw streams and unknown
event types can include replays. The example tracks warning IDs so it prints
each warning once. Keep those IDs across reconnects to avoid repeat notifications.

Input accepts a string or an array of input messages. The stream includes
turn failures and cancellations. Raw session creation and event subscriptions
yield `type: :error` events as values. Handle them in your loop to receive later
lifecycle events. HTTP failures, connection failures, and malformed JSON still
raise exceptions. Final-result collection still raises if it cannot collect a
completed turn.

Initial idle events and subagent completions do not end iteration. The helper
stops when the selected coordinator turn ends and the session becomes idle.
It also stops if the session fails or expires. `agent.session.budget_reached`
signals a pause at the spending limit. The helper stops on that event before
the selected turn starts or after it ends.

An unexpected connection end raises `RuntimeError`.
Closing the stream never cancels the backend turn. Without a block, close it in
an `ensure` clause when abandoning iteration.

Pass `tool_handlers: {"lookup" => ->(arguments) { ... }}` to dispatch registered
function calls sequentially after their events are yielded. Each callback receives
a copied JSON object with string keys and may return a string, JSON object,
input-content array, or `nil`. Invalid arguments, callback errors, and invalid
outputs submit a generic failure without exception text. Unregistered tools stay
available for manual handling through the raw events API.

Input and tool-result submissions use separate idempotency keys, stable across
retries. `idempotency_key:` applies only to input; a case-insensitive
`Idempotency-Key` in `request_options[:extra_headers]` overrides it. Request
options such as timeout and maximum retries apply to each HTTP request.
`stream.until_done` consumes the stream without processing events in caller code.
For an active session or an unrestricted event feed, use the existing
`client.beta.agents.sessions.events.stream_streaming` method.

`message.output_text` joins all output-text blocks in an `AgentSessionMessage`.
It returns an empty string when there are none, includes every message phase,
and neither fetches data nor changes the message's serialization.
