# Streaming Helpers

## Beta Agents: typed application tools

Bind an argument model to a block or bound application method:

```ruby
class Transfer < OpenAI::BaseModel
  required :destination, String
  required :amount, String
end

transfer = OpenAI::Helpers::Beta::Agents::FunctionTool.new(
  name: "transfer", arguments: Transfer, description: "Transfer an approved amount.",
  &wallet.method(:transfer)
)

# At creation, include transfer.definition in agent: {model: MODEL, tools: [...]}.
# For a configured idle session, reuse the local binding:
client.beta.agents.sessions.stream(
  session_id, input: "Transfer the approved amount", tool_handlers: transfer.handlers
) { |stream| stream.until_done }
```

The callback receives a `Transfer` instance using the SDK's `BaseModel` parsing,
not JSON Schema validation. Validate constraints and approval in `wallet` before
side effects. Combine bindings with `transfer.handlers.merge(other.handlers)`;
existing hash-based handlers continue to work.

### Deferred tool loading

Use `defer_loading: true` with hosted tool search to load a typed tool on demand:

```ruby
class LookupItem < OpenAI::BaseModel
  required :item_id, String
end

lookup = OpenAI::Helpers::Beta::Agents::FunctionTool.new(
  name: "lookup_item", arguments: LookupItem, defer_loading: true
) { |args| catalog.lookup(args.item_id) }

session = client.beta.agents.sessions.create(
  agent: {model: MODEL, tools: [{type: :tool_search}, lookup.definition]},
  environment: {type: :openai_hosted}
)
client.beta.agents.sessions.stream(
  session.id, input: "Look up item A123", tool_handlers: lookup.handlers
) { |stream| stream.until_done }
```

Responses already accepts the option with a typed `parameters` model. The same
definition works with `responses.create` and `responses.stream`:

```ruby
tool = OpenAI::Responses::FunctionTool.new(
  name: "lookup_item", parameters: LookupItem, strict: true, defer_loading: true
)
response = client.responses.create(
  model: MODEL, input: "Look up item A123", tools: [{type: :tool_search}, tool]
)
response.output.each do |item|
  next unless item.type == :function_call
  arguments = item.parsed # LookupItem
  # Execute the function and submit its output in your application.
end
```

Omit the option to keep existing defaults, or pass `false` to load the tool
immediately. The API validates tool-search configuration; local argument parsing
and application callbacks are unchanged.

### Observe local tool errors

```ruby
client.beta.agents.sessions.stream(
  session_id, input: "Look up item A123", tool_handlers: handlers,
  on_tool_error: ->(failure) {
    logger.error("Tool #{failure.tool_name} failed during #{failure.stage}; call=#{failure.call_id}")
  }
) { |stream| stream.until_done }
```

Use `on_tool_error` alongside `tool_handlers` to log or monitor local tool failures;
API and transport errors still propagate normally. The beta `ToolError` includes the original `error`, session/turn/call IDs, and
stage (`:arguments`, `:execution`, or `:output`). It stays local; the model still
receives a generic failure. Choose what to log: the original error may contain
sensitive data. Ordinary callback exceptions are ignored so failure submission
can continue. The SDK does not automatically log tool failures.

## Responses API

```ruby
stream = client.responses.stream(
  input: "Tell me a story about programming",
  model: "gpt-6.2-sol"
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ResponseTextDeltaEvent
    print(event.delta)
  end
end

puts
```

`client.responses.stream` returns a `ResponseStream` that is an `Enumerable` emitting events.

The stream will be cancelled when the block exits but you can also close it prematurely by calling `stream.close`.

See an example of streaming helpers in action in [`examples/responses/streaming_basic.rb`](examples/responses/streaming_basic.rb).

### Events

The events listed here are just the event types that the SDK extends, for a full list of the events returned by the API, see [these docs](https://platform.openai.com/docs/api-reference/responses/streaming).

When the API introduces a Responses event that your installed SDK does not yet
recognize, both raw and helper streams yield an
`OpenAI::Streaming::UnknownStreamEvent`. Its `type` preserves the original event
name as a symbol, `data` and `to_h` expose the complete immutable JSON payload,
and `sequence_number` exposes an integer sequence when one was supplied. Unknown
events never modify the helper's accumulated response. Resumed helper streams
apply `starting_after` to unknown events with sequence numbers and preserve
unknown events without sequence numbers because they cannot be ordered against
the requested cursor. Transport-only `keepalive` events remain filtered.

```ruby
stream.each do |event|
  case event
  when OpenAI::Streaming::UnknownStreamEvent
    handle_new_event(event.type, event.data)
  when OpenAI::Streaming::ResponseTextDeltaEvent
    print(event.delta)
  end
end
```

```ruby
require "openai"

client = OpenAI::Client.new

stream = client.responses.stream(
  input: "Write a haiku",
  model: "gpt-6.2-sol"
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ResponseTextDeltaEvent
    print(event.delta)
  when OpenAI::Streaming::ResponseTextDoneEvent
    puts("\n\nText completed: #{event.text}")
  when OpenAI::Streaming::ResponseCompletedEvent
    puts("\nResponse ID: #{event.response.id}")
  end
end

# you can still get the accumulated final response outside of
# the block, as long as the entire stream was consumed
# inside of the block
final_response = stream.get_final_response
puts("Final response: #{final_response.to_json}")
```

#### `ResponseTextDeltaEvent`

This event is yielded whenever a text content delta is returned by the API & includes the delta and the accumulated snapshot, e.g.

```ruby
when OpenAI::Streaming::ResponseTextDeltaEvent
  event.type  # :"response.output_text.delta"
  event.delta  # " world"
  event.snapshot  # "Hello world"
```

#### `ResponseTextDoneEvent`

This event is fired when text generation is complete & includes the full text and parsed content if using structured outputs.

```ruby
when OpenAI::Streaming::ResponseTextDoneEvent
  event.type  # :"response.output_text.done"
  event.text  # "Hello world"
  event.parsed  # Your parsed model instance (when using text)
```

#### `ResponseFunctionCallArgumentsDeltaEvent`

This event is yielded whenever function call arguments are being streamed & includes the delta and accumulated snapshot, e.g.

```ruby
when OpenAI::Streaming::ResponseFunctionCallArgumentsDeltaEvent
  event.type  # :"response.function_call_arguments.delta"
  event.delta  # '": "San Francisco"}'
  event.snapshot  # '{"location": "San Francisco"}'
```

#### `ResponseCompletedEvent`

The event is fired when a full Response object has been accumulated.

```ruby
when OpenAI::Streaming::ResponseCompletedEvent
  event.type  # :"response.completed"
  event.response  # ParsedResponse object with all outputs
```

### Methods

Public Methods on the ResponseStream class:

#### `.text`

Returns an enumerable that yields the text deltas from the stream.

#### `.get_output_text`

Blocks until the stream has been read to completion and returns all `text` content deltas concatenated together.

#### `.get_final_response`

Blocks until the stream has been read to completion and returns the accumulated `ParsedResponse` object.

#### `.until_done`

Blocks until the stream has been read to completion.

#### `.close`

Aborts the request.

### Structured Outputs

The Responses API supports structured outputs via the `text` parameter:

```ruby
class Haiku < OpenAI::BaseModel
  required :first_line, String
  required :second_line, String
  required :third_line, String
end

stream = client.responses.stream(
  input: "Write a haiku about Ruby",
  model: "gpt-6.2-sol",
  text: Haiku
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ResponseTextDoneEvent
    haiku = event.parsed
    puts("First line: #{haiku.first_line}")
    puts("Second line: #{haiku.second_line}")
    puts("Third line: #{haiku.third_line}")
  end
end
```

When `text` is provided:
- The model is instructed to output valid JSON matching your schema
- Text content is automatically parsed into instances of your type
- Parsed objects are available via `event.parsed` on text done events

## Chat Completions API

```ruby
stream = client.chat.completions.stream(
  model: "gpt-6.2-sol",
  messages: [{role: "user", content: "Tell me a story about programming"}]
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ChatContentDeltaEvent
    print(event.delta)
  end
end

puts
```

`client.chat.completions.stream` returns a `ChatCompletionStream` that is an `Enumerable` emitting events.

The stream will be cancelled when the block exits but you can also close it prematurely by calling `stream.close`.

See an example of streaming helpers in action in [`examples/chat/streaming_basic.rb`](examples/chat/streaming_basic.rb).

### Events

The events listed here are just the event types that the SDK extends, for a full list of the events returned by the API, see [these docs](https://platform.openai.com/docs/api-reference/chat/streaming).

```ruby
require "openai"

client = OpenAI::Client.new

stream = client.chat.completions.stream(
  model: "gpt-6.2-sol",
  messages: [{role: "user", content: "Write a haiku"}]
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ChatContentDeltaEvent
    print(event.delta)
  when OpenAI::Streaming::ChatContentDoneEvent
    puts("\n\nContent completed: #{event.content}")
  when OpenAI::Streaming::ChatFunctionToolCallArgumentsDoneEvent
    puts("\nTool call completed: #{event.name} with args: #{event.parsed}")
  end
end

# you can still get the accumulated final completion outside of
# the block, as long as the entire stream was consumed
# inside of the block
final_completion = stream.get_final_completion
puts("Final completion: #{final_completion.to_json}")
```

#### `ChatChunkEvent`

This event wraps each raw chunk from the API along with the accumulated state up to that point. All other events are derived from processing these chunks.

```ruby
when OpenAI::Streaming::ChatChunkEvent
  event.type  # :chunk
  event.chunk  # ChatCompletionChunk (raw API response)
  event.snapshot  # ParsedChatCompletion (accumulated state)
```

#### `ChatContentDeltaEvent`

This event is yielded whenever a text content delta is returned by the API & includes the delta and the accumulated snapshot. Use these string values while content is streaming; when using structured outputs, typed parsed content is available from the done event or final completion.

```ruby
when OpenAI::Streaming::ChatContentDeltaEvent
  event.type  # :"content.delta"
  event.delta  # " world"
  event.snapshot  # "Hello world"
```

#### `ChatContentDoneEvent`

This event is fired when text generation is complete & includes the full text and parsed content if using structured outputs.

```ruby
when OpenAI::Streaming::ChatContentDoneEvent
  event.type  # :"content.done"
  event.content  # "Hello world"
  event.parsed  # Your parsed model instance (when using structured outputs)
```

#### `ChatRefusalDeltaEvent`

This event is yielded whenever the assistant is refusing to fulfill a request & includes the delta and accumulated refusal message.

```ruby
when OpenAI::Streaming::ChatRefusalDeltaEvent
  event.type  # :"refusal.delta"
  event.delta  # "I cannot"
  event.snapshot  # "I cannot help with that request"
```

#### `ChatRefusalDoneEvent`

This event is fired when the assistant has finished generating a refusal message.

```ruby
when OpenAI::Streaming::ChatRefusalDoneEvent
  event.type  # :"refusal.done"
  event.refusal  # "I cannot help with that request as it violates..."
```

#### `ChatFunctionToolCallArgumentsDeltaEvent`

This event is yielded whenever function call arguments are being streamed & includes the delta and accumulated snapshot. For strict tools, `parsed` is populated once the accumulated arguments are complete, valid JSON.

```ruby
when OpenAI::Streaming::ChatFunctionToolCallArgumentsDeltaEvent
  event.type  # :"tool_calls.function.arguments.delta"
  event.name  # "get_weather"
  event.index  # 0 (tool call index in array)
  event.arguments_delta  # ' Francisco"}'
  event.arguments  # '{"location": "San Francisco"}'
  event.parsed  # {location: "San Francisco"} (for a strict tool)
```

#### `ChatFunctionToolCallArgumentsDoneEvent`

The event is fired when a function tool call's arguments are complete.

```ruby
when OpenAI::Streaming::ChatFunctionToolCallArgumentsDoneEvent
  event.type  # :"tool_calls.function.arguments.done"
  event.name  # "get_weather"
  event.index  # 0
  event.arguments  # '{"location": "San Francisco", "unit": "celsius"}'
  event.parsed  # {location: "San Francisco", unit: "celsius"} (for strict tools)
```

#### `ChatLogprobsContentDeltaEvent`

This event is yielded when logprobs are requested and content tokens are being generated.

```ruby
when OpenAI::Streaming::ChatLogprobsContentDeltaEvent
  event.type  # :"logprobs.content.delta"
  event.content  # Array of ChatCompletionTokenLogprob objects for new tokens
  event.snapshot  # Array of all logprobs accumulated so far
```

#### `ChatLogprobsContentDoneEvent`

This event is fired when content generation is complete and logprobs were requested.

```ruby
when OpenAI::Streaming::ChatLogprobsContentDoneEvent
  event.type  # :"logprobs.content.done"
  event.content  # Complete array of ChatCompletionTokenLogprob objects
```

#### `ChatLogprobsRefusalDeltaEvent`

This event is yielded when logprobs are requested and refusal tokens are being generated.

```ruby
when OpenAI::Streaming::ChatLogprobsRefusalDeltaEvent
  event.type  # :"logprobs.refusal.delta"
  event.refusal  # Array of ChatCompletionTokenLogprob objects for refusal tokens
  event.snapshot  # Array of all refusal logprobs accumulated so far
```

#### `ChatLogprobsRefusalDoneEvent`

This event is fired when refusal generation is complete and logprobs were requested.

```ruby
when OpenAI::Streaming::ChatLogprobsRefusalDoneEvent
  event.type  # :"logprobs.refusal.done"
  event.refusal  # Complete array of ChatCompletionTokenLogprob objects for refusal
```

### Methods

Public Methods on the ChatCompletionStream class:

#### `.text`

Returns an enumerable that yields the text deltas from the stream.

#### `.get_output_text`

Blocks until the stream has been read to completion and returns all `content` deltas concatenated together.

#### `.get_final_completion`

Blocks until the stream has been read to completion and returns the accumulated `ParsedChatCompletion` object.

#### `.current_completion_snapshot`

Returns the current accumulated `ParsedChatCompletion` at any point during streaming.

#### `.until_done`

Blocks until the stream has been read to completion.

#### `.close`

Aborts the request.

### Structured Outputs

The Chat Completions API supports structured outputs via the `response_format` parameter:

```ruby
class Haiku < OpenAI::BaseModel
  required :first_line, String
  required :second_line, String
  required :third_line, String
end

stream = client.chat.completions.stream(
  model: "gpt-6.2-sol",
  messages: [{role: "user", content: "Write a haiku about Ruby"}],
  response_format: Haiku
)

stream.each do |event|
  case event
  when OpenAI::Streaming::ChatContentDoneEvent
    haiku = event.parsed
    puts("First line: #{haiku.first_line}")
    puts("Second line: #{haiku.second_line}")
    puts("Third line: #{haiku.third_line}")
  end
end
```

When `response_format` is provided:
- The model is instructed to output valid JSON matching your schema
- Content is automatically parsed into instances of your type
- Parsed objects are available via `event.parsed` on content done events
