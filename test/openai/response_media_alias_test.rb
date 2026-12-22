# frozen_string_literal: true

require_relative "responses_websocket/connection_test_support"

class OpenAI::Test::ResponseMediaAliasTest < Minitest::Test
  include OpenAI::Test::ResponsesWebSocketConnectionTestSupport

  class Capture < OpenAI::HTTPClient
    attr_reader :input, :tools
    attr_writer :output, :response_tools

    def execute(request)
      body = JSON.parse(request.body)
      @input = body.fetch("input")
      @tools = body["tools"]
      OpenAI::HTTPClient::Response.new(
        status: 200,
        headers: {"content-type" => "application/json"},
        body: [JSON.generate(id: "resp_test", output: @output || [], tools: @response_tools || [])]
      )
    end
  end

  def test_response_preview_tools_are_filtered_on_replay_only
    transport = Capture.new
    returned_tools = %w[web_search_preview web_search_preview_2025_03_11 web_search].map do |type|
      {type: type, search_content_types: ["text"]}
    end

    transport.response_tools = returned_tools
    api = client(http_client: transport)

    [api.responses, api.beta.responses].each do |responses|
      result = responses.create(model: "test", input: "Search")
      previews = result.tools.first(2)
      assert_equal([[:text], [:text]], previews.map(&:search_content_types))

      responses.create(model: "test", input: "Continue", tools: result.tools)
      assert_equal(returned_tools.map { _1.fetch(:type) }, transport.tools.map { _1.fetch("type") })
      transport.tools.first(2).each { refute(_1.key?("search_content_types")) }
      assert_equal(["text"], transport.tools.last.fetch("search_content_types"))
      previews.each { assert_equal(["text"], JSON.parse(_1.to_json).fetch("search_content_types")) }
    end
  end

  def test_response_preview_tools_are_filtered_in_nested_replay_items
    transport = Capture.new
    transport.response_tools = %w[web_search_preview web_search_preview_2025_03_11 web_search].map do |type|
      {type: type, search_content_types: ["text"]}
    end
    api = client(http_client: transport)

    [api.responses, api.beta.responses].each do |responses|
      result = responses.create(model: "test", input: "Search")
      input = [
        {type: :additional_tools, role: :developer, tools: result.tools},
        {type: :tool_search_output, tools: result.tools}
      ]
      responses.create(model: "test", input: input)

      assert_equal(%w[additional_tools tool_search_output], transport.input.map { _1.fetch("type") })
      transport.input.each do |item|
        tools = item.fetch("tools")
        tools.first(2).each { refute(_1.key?("search_content_types")) }
        assert_equal(["text"], tools.last.fetch("search_content_types"))
      end

      result.tools.first(2).each { assert_equal(["text"], JSON.parse(_1.to_json).fetch("search_content_types")) }
    end
  end

  def test_response_preview_tools_are_filtered_in_eval_sampling_params
    preview = OpenAI::Responses::WebSearchPreviewTool.new(type: :web_search_preview, search_content_types: [:text])
    regular = OpenAI::Responses::WebSearchTool.new(type: :web_search, search_content_types: [:text])
    params, = OpenAI::Evals::RunCreateParams.dump_request(
      data_source: {
        type: :responses,
        source: {type: :file_id, id: "file_test"},
        sampling_params: {tools: [preview, regular]}
      }
    )

    tools = params.fetch(:data_source).fetch(:sampling_params).fetch(:tools)
    refute(tools.first.key?(:search_content_types))
    assert_equal([:text], tools.last.fetch(:search_content_types))
    assert_equal(["text"], JSON.parse(preview.to_json).fetch("search_content_types"))
  end

  def test_response_preview_tools_are_filtered_in_inline_tool_updates
    transport = Capture.new
    api = client(http_client: transport)
    update = {
      type: :configuration_update,
      tools: {
        add: [
          {definition: {type: :web_search_preview, search_content_types: [:text]}},
          {definition: {type: :web_search, search_content_types: [:text]}}
        ]
      }
    }

    [api.responses, api.beta.responses].each do |responses|
      responses.create(model: "test", input: [update])
      entries = transport.input.first.fetch("tools").fetch("add")
      refute(entries.first.fetch("definition").key?("search_content_types"))
      assert_equal(["text"], entries.last.fetch("definition").fetch("search_content_types"))
    end
  end

  def test_response_preview_tools_are_filtered_on_websocket_requests
    socket = FakeSocket.new
    preview = {type: :web_search_preview, search_content_types: [:text]}
    regular = {type: :web_search, search_content_types: [:text]}
    client.responses.connect(transport: FakeTransport.new(socket)) do |connection|
      connection.response.create(model: "test", tools: [preview, regular])
      connection.send_event(
        "type" => "response.create",
        "tools" => [
          {"type" => "web_search_preview_2025_03_11", "search_content_types" => ["text"]},
          {"type" => "web_search", "search_content_types" => ["text"]}
        ]
      )
    end

    assert_equal(2, socket.writes.length)
    socket.writes.each do |payload|
      tools = JSON.parse(payload).fetch("tools")
      refute(tools.first.key?("search_content_types"))
      assert_equal(["text"], tools.last.fetch("search_content_types"))
    end

    assert_equal([:text], preview.fetch(:search_content_types))
  end

  def test_only_responses_accepts_timing_and_configuration_history
    timing = %i[reasoning_deadline current_time_reminder clock_call clock_call_output configuration_update]
    unknown = OpenAI::Internal::Type::Unknown
    [OpenAI::Conversations::ConversationCreateParams, OpenAI::Conversations::ItemCreateParams].each do |params|
      item = params.known_fields.fetch(:items).fetch(:type_fn).call.item_type
      assert_empty(item.variants - OpenAI::Responses::ResponseInputItem.variants)
      assert_includes(item.variants, OpenAI::Responses::ResponseInputItem::Message)
      assert_includes(item.variants, OpenAI::Responses::ResponseInputItem::FunctionCallOutput)
      refute_same(unknown, item.variant_for_dump({type: :item_reference, id: "msg_1"}))
      timing.each { |type| assert_same(unknown, item.variant_for_dump({type: type}), "#{params.name}: #{type}") }
    end

    [OpenAI::Responses::ResponseInputItem, OpenAI::Beta::BetaResponseInputItem].each do |item|
      timing.each { |type| refute_same(unknown, item.variant_for_dump({type: type}), "#{item.name}: #{type}") }
    end
  end

  def test_tools_are_scoped_to_the_operation
    unknown = OpenAI::Internal::Type::Unknown
    [
      [OpenAI::Responses::Tool, OpenAI::Responses::ReplayTool, OpenAI::Responses::ResponseContextTool],
      [OpenAI::Beta::BetaTool, OpenAI::Beta::BetaReplayTool, OpenAI::Beta::BetaResponseContextTool]
    ].each do |tool, replay, context|
      [replay, context].each do |subset|
        assert_empty(subset.variants - tool.variants)
        assert_same(tool::LocalShell, subset.variant_for_dump({type: :local_shell}))
      end

      refute_same(unknown, tool.variant_for_dump({type: :clock}))
      refute_same(unknown, tool.variant_for_dump({type: :video_read}))
    end

    [
      OpenAI::Responses::ResponseInputItem::AdditionalTools,
      OpenAI::Responses::ResponseToolSearchOutputItemParam,
      OpenAI::Beta::BetaResponseInputItem::AdditionalTools,
      OpenAI::Beta::BetaResponseToolSearchOutputItemParam
    ].each do |params|
      tool = params.known_fields.fetch(:tools).fetch(:type_fn).call.item_type
      names = tool.variants.map(&:name)
      assert(names.any? { _1.end_with?("::FunctionTool", "::BetaFunctionTool") })
      refute(names.any? { _1.end_with?("ClockTool", "VideoReadTool") })
    end

    [OpenAI::Responses::ResponseCompactParams, OpenAI::Beta::ResponseCompactParams].each do |params|
      tool = params.known_fields.fetch(:tools).fetch(:type_fn).call.item_type
      refute_same(unknown, tool.variant_for_dump({type: :clock}))
      refute_same(unknown, tool.variant_for_dump({type: :video_read}))
    end

    [OpenAI::Responses::InputTokenCountParams, OpenAI::Beta::Responses::InputTokenCountParams].each do |params|
      tool = params.known_fields.fetch(:tools).fetch(:type_fn).call.item_type
      refute_same(unknown, tool.variant_for_dump({type: :clock}))
      assert_same(unknown, tool.variant_for_dump({type: :video_read}))
    end
  end

  def test_replay_returned_timing_items_without_output_only_metadata
    transport = Capture.new
    api = client(http_client: transport)
    now = "2026-12-09T12:34:56.123456789Z"
    items = [
      {type: "reasoning_deadline", id: "rd_1", deadline: "2026-12-10T12:34:56.123456789Z", reason: "activated"},
      {type: "current_time_reminder", id: "ctr_1", current_time: now},
      {type: "clock_call", id: "cc_1", call_id: "clock_1"},
      {type: "clock_call_output", id: "cco_1", call_id: "clock_1", output: now}
    ]

    [api.responses, api.beta.responses].each do |responses|
      transport.output = items.map { _1.merge(agent: {agent_name: "agent"}) }
      result = responses.create(model: "test", input: "Check the clock")
      responses.create(model: "test", input: result.output.map(&:to_input_item))
      assert_equal(JSON.parse(JSON.generate(items)), transport.input)
    end
  end

  def test_stateless_video_replay_uses_returned_calls_and_typed_results
    transport = Capture.new
    api = client(http_client: transport)
    metadata = {type: "video_metadata_call", id: "vm_1", call_id: "call_1", execution: "client", video_id: "clip"}
    clip = video_read_call.merge(execution: :client, video_id: "clip", start_seconds: 0.5, end_seconds: 1.5)
    clip.fetch(:frames)[:crop] = wire_crop
    [
      [
        api.responses,
        OpenAI::Responses::ResponseVideoMetadataCallOutputInput,
        OpenAI::Responses::ResponseVideoReadCallOutputInput
      ],
      [
        api.beta.responses,
        OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput,
        OpenAI::Beta::BetaResponseVideoReadCallOutputInput
      ]
    ].each do |responses, metadata_type, read_type|
      transport.output = [metadata, clip].map { _1.merge(output_only: true) }
      result = responses.create(model: "test", input: "Read the clip", store: false)
      info, read = result.output
      details = {duration_seconds: 3.0, width: 320, height: 240, has_audio: false, source_fps: 30.0}
      info_output = metadata_type.new(call_id: info.call_id, execution: :client, output: details)
      read_output = read_type.new(call_id: read.call_id, execution: :client, output: "No frames available")
      responses.create(
        model: "test",
        store: false,
        input: [info.to_input_item, read.to_input_item, info_output, read_output]
      )
      assert_equal(JSON.parse(JSON.generate([metadata, clip])), transport.input.take(2))
      assert_equal(%w[call_1 call_test], transport.input.last(2).map { _1.fetch("call_id") })
      assert_equal(true, info.to_h[:output_only])
      assert_equal(true, read.to_h[:output_only])
    end
  end

  def test_empty_video_media_is_only_replayable_for_client_execution
    fields = {type: :video_read_call_output, id: "vro_1", call_id: "r", status: :completed, output: {}}
    [OpenAI::Responses::ResponseVideoReadCallOutput, OpenAI::Beta::BetaResponseVideoReadCallOutput].each do |model|
      item = model.new(**fields, execution: :client).to_input_item
      assert_empty(item.output.to_h)
      assert_raises(ArgumentError) { model.new(**fields, execution: :server).to_input_item }
    end
  end

  def test_hosted_video_pairs_replay_nested_input_models_and_original_urls
    transport = Capture.new
    api = client(http_client: transport)
    metadata = {type: "video_metadata_call", id: "vm_1", call_id: "m", execution: "server", file_id: "file-video"}
    details = {width: 320, height: 240, duration_seconds: 2.5, has_audio: true}
    info = {type: "video_metadata_call_output", id: "vmo_1", call_id: "m", execution: "server", output: details}
    clip = {
      type: "video_read_call",
      id: "vr_1",
      call_id: "r",
      execution: "server",
      file_id: "file-video",
      status: "completed",
      start_seconds: 0.0,
      end_seconds: 1.0,
      modalities: %w[audio frames],
      frames: {fps: 1.0}
    }
    read = {type: "video_read_call_output", id: "vro_1", call_id: "r", execution: "server", status: "completed"}
    audio = {start_seconds: 0.05, audio_url: "data:audio/pcm;base64,AQIDBA=="}
    frames = [{timestamp_seconds: 0.1, image_url: "data:image/jpeg;base64,/9j/2Q=="}]
    [
      [api.responses, OpenAI::Responses::ResponseVideoMetadataInput, OpenAI::Responses::ResponseVideoMediaInput],
      [api.beta.responses, OpenAI::Beta::BetaResponseVideoMetadataInput, OpenAI::Beta::BetaResponseVideoMediaInput]
    ].each do |responses, metadata_type, media_type|
      # Output can omit the mode. Completed input requires it explicitly.
      transport.output = [clip.except(:execution), read.merge(output: "Unavailable")]
      implicit = responses.create(model: "test", input: "Read the clip").output
      responses.create(model: "test", store: false, input: implicit.map(&:to_input_item))
      assert_equal(JSON.parse(JSON.generate([clip, read.merge(output: "Unavailable")])), transport.input)
      assert_nil(implicit.first.execution)

      ordered = [frames.first.merge(timestamp_seconds: 0), frames.first]
      [{audio: audio, frames: ordered}, {audio: audio, frames: []}, {frames: frames}, "Unavailable"].each do |payload|
        items = [metadata, info, clip, read.merge(output: payload)]
        transport.output = items.map { _1.merge(output_only: true) }
        result = responses.create(model: "test", store: false, input: "Read the clip")
        before = JSON.generate(result.output)
        replay = result.output.map(&:to_input_item)
        assert_instance_of(metadata_type, replay[1].output)
        if payload.is_a?(Hash)
          media = replay[3].output
          assert_instance_of(media_type, media)
          assert_instance_of(media_type::Audio, media.audio) if payload[:audio]
          assert_instance_of(media_type::Frame, media.frames.first) if payload[:frames]&.any?
        end

        responses.create(model: "test", store: false, input: replay)
        assert_equal(JSON.parse(JSON.generate(items)), transport.input)
        assert_equal(before, JSON.generate(result.output))
      end

      [
        nil,
        {},
        {frames: []},
        {audio: {start_seconds: 0.0}},
        {frames: [{timestamp_seconds: 0.0}]},
        {audio: audio.merge(start_seconds: -1.0)},
        {frames: [frames.first.merge(timestamp_seconds: -1.0)]},
        {frames: [frames.first, frames.first]},
        {frames: ordered.reverse},
        {audio: audio.merge(audio_url: "https://example.invalid/clip.wav")},
        {audio: audio.merge(audio_url: "data:audio/pcm;base64,AAAA")},
        {audio: audio.merge(audio_url: "data:audio/pcm;base64,AA==")},
        {frames: [frames.first.merge(image_url: "https://example.invalid/f.jpg")]}
      ].each do |payload|
        transport.output = [read.merge(output: payload)]
        item = responses.create(model: "test", input: "Read the clip").output.first
        assert_raises(ArgumentError) { item.to_input_item }
      end

      [read.except(:execution), read.merge(execution: "unknown")].each do |invalid|
        transport.output = [invalid.merge(output: "Unavailable"), invalid.merge(output: {frames: frames})]
        results = responses.create(model: "test", input: "Read the clip").output
        results.each { |result| assert_raises(ArgumentError) { result.to_input_item } }
      end

      transport.output = [read.merge(status: "in_progress", output: "Unavailable"), info.merge(output: "Unavailable")]
      pending, diagnostic = responses.create(model: "test", input: "Read the clip").output
      assert_raises(ArgumentError) { pending.to_input_item }
      assert_equal("Unavailable", diagnostic.to_input_item.output)

      ["", "x" * 2001, "🎞" * 2001].each do |text|
        transport.output = [read.merge(output: text), info.merge(output: text)]
        results = responses.create(model: "test", input: "Read the clip").output
        results.each { |result| assert_raises(ArgumentError) { result.to_input_item } }
      end

      ["x", "🎞" * 2000].each do |text|
        transport.output = [read.merge(output: text), info.merge(output: text)]
        results = responses.create(model: "test", input: "Read the clip").output
        results.each { |result| assert_equal(text, result.to_input_item.output) }
      end
    end
  end

  def test_client_metadata_requires_a_frame_rate
    transport = Capture.new
    api = client(http_client: transport)
    info = {type: "video_metadata_call_output", id: "vmo_1", call_id: "m", execution: "client"}
    details = {duration_seconds: 3.0, width: 320, height: 240, has_audio: false}
    [api.responses, api.beta.responses].each do |responses|
      transport.output = [info.merge(output: details), info.merge(output: details.merge(source_fps: nil))]
      results = responses.create(model: "test", input: "Read the clip").output
      results.each { |result| assert_raises(ArgumentError) { result.to_input_item } }
    end
  end

  def test_beta_client_video_output_replay_preserves_producing_agent
    transport = Capture.new
    responses = client(http_client: transport).beta.responses
    base = {execution: "client", agent: {agent_name: "worker"}}
    details = {duration_seconds: 3.0, width: 320, height: 240, has_audio: false, source_fps: 30.0}
    items = [
      base.merge(type: "video_metadata_call", id: "vm_1", call_id: "m", video_id: "clip"),
      base.merge(type: "video_metadata_call_output", id: "vmo_1", call_id: "m", output: details),
      base.merge(
        type: "video_read_call",
        id: "vr_1",
        call_id: "r",
        video_id: "clip",
        start_seconds: 0,
        end_seconds: 1,
        modalities: ["audio"],
        status: "completed"
      ),
      base.merge(type: "video_read_call_output", id: "vro_1", call_id: "r", status: "completed", output: "No audio")
    ]
    transport.output = items.map { _1.merge(output_only: true, agent: _1.fetch(:agent).merge(extra: true)) }
    replay = responses.create(model: "test", input: "Read the clip").output.map(&:to_input_item)
    assert_instance_of(OpenAI::Beta::BetaResponseVideoMetadataCallInput::Agent, replay[0].agent)
    assert_instance_of(OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent, replay[1].agent)
    assert_instance_of(OpenAI::Beta::BetaResponseVideoReadCallInput::Agent, replay[2].agent)
    assert_instance_of(OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent, replay[3].agent)
    responses.create(model: "test", store: false, input: replay)
    assert_equal(JSON.parse(JSON.generate(items)), transport.input)
  end

  def test_video_output_replay_preserves_prompt_cache_breakpoint
    transport = Capture.new
    api = client(http_client: transport)
    breakpoint = {mode: "explicit", ttl: "12h"}
    [api.responses, api.beta.responses].each do |responses|
      item = {type: "video_read_call_output", id: "vro_1", call_id: "r", execution: "client", status: "completed"}
      transport.output = [item.merge(output: {prompt_cache_breakpoint: breakpoint}), item.merge(output: {})]
      results = responses.create(model: "test", input: "Replay the clip").output
      responses.create(model: "test", store: false, input: results.map(&:to_input_item))
      assert_equal(
        {"mode" => "explicit", "ttl" => "12h"},
        transport.input[0].fetch("output").fetch("prompt_cache_breakpoint")
      )
      refute(transport.input[1].fetch("output").key?("prompt_cache_breakpoint"))
    end
  end

  def test_video_replay_checks_call_and_source_ids
    transport = Capture.new
    api = client(http_client: transport)
    limit = "🎬" * 64
    source = "é" * 32
    metadata = {type: "video_metadata_call", id: "vm_1", execution: "server", file_id: source, call_id: limit}
    info = {type: "video_metadata_call_output", id: "vmo_1", execution: "server", call_id: limit, output: "Missing"}
    read = video_read_call.merge(execution: :client, video_id: source, start_seconds: 0, end_seconds: 1)
    [api.responses, api.beta.responses].each do |responses|
      transport.output = [metadata, info, read]
      calls = responses.create(model: "test", input: "Replay the clip").output.map(&:to_input_item)
      assert_equal(source, calls.first.file_id)
      assert_equal(source, calls.last.video_id)

      ["", limit + "x"].each do |invalid|
        transport.output = [
          metadata.merge(file_id: source + "é"),
          read.merge(video_id: source + "é"),
          metadata.merge(file_id: invalid),
          info.merge(call_id: invalid),
          read.merge(video_id: invalid),
          read.merge(call_id: invalid)
        ]
        responses.create(model: "test", input: "Replay the clip").output.each do |item|
          assert_raises(ArgumentError) { item.to_input_item }
        end
      end
    end
  end

  def test_video_replay_validates_frame_geometry
    size = {width: 1, height: 4_294_967_295}
    crop = size.merge(x: 0, y_: 4_294_967_295)
    call = video_read_call.merge(video_id: "clip", start_seconds: 0, end_seconds: 1, modalities: [:frames])
    [OpenAI::Responses::ResponseVideoReadCall, OpenAI::Beta::BetaResponseVideoReadCall].each do |model|
      read = model.new(**call, frames: {fps: 1.0, size: size, crop: crop})
      assert_equal("clip", read.to_input_item.video_id)
      [
        {fps: 1, size: size.merge(width: 0)},
        {fps: 1, crop: crop.merge(height: 1.5)},
        {fps: 1, crop: crop.merge(x: -1)},
        {fps: 1, crop: crop.merge(y_: 4_294_967_296)},
        {fps: 0}
      ].each do |frames|
        assert_raises(ArgumentError) { model.new(**call, frames: frames).to_input_item }
      end
    end
  end

  def test_video_replay_preserves_inline_media_parameters
    read = {type: :video_read_call_output, id: "vro_1", call_id: "r", status: :completed}
    frame = {timestamp_seconds: 0, image_url: "data:image/png;name=frame.png;BASE64, AA=="}
    audio = {start_seconds: 0, audio_url: "data:audio/pcm;BaSe64;rate=24000,AQIDBA=="}
    [OpenAI::Responses::ResponseVideoReadCallOutput, OpenAI::Beta::BetaResponseVideoReadCallOutput].each do |model|
      item = model.new(**read, execution: :server, output: {frames: [frame], audio: audio}).to_input_item
      assert_equal(frame[:image_url], item.output.frames.first.image_url)
      assert_equal(audio[:audio_url], item.output.audio.audio_url)
      client = -> (url) { model.new(**read, execution: :client, output: {audio: audio.merge(audio_url: url)}) }
      wav = "data:audio/wav;name=clip.wav;bAsE64,UklGRgAAAABXQVZF"
      assert_equal(wav, client.call(wav).to_input_item.output.audio.audio_url)
      %w[data:audio/wav;name=clip,AAAA data:audio/wav;base64;BASE64,AAAA data:audio/wav;v=1;BASE64,AA?=].each do |url|
        assert_raises(ArgumentError) { client.call(url).to_input_item }
      end
    end
  end

  def test_video_replay_validates_large_pcm_and_rejects_misplaced_padding
    read = {type: :video_read_call_output, id: "vro_1", call_id: "r", execution: :server, status: :completed}
    replay = lambda do |data|
      audio = {start_seconds: 0, audio_url: "data:audio/pcm;base64,#{data}"}
      OpenAI::Responses::ResponseVideoReadCallOutput.new(**read, output: {audio: audio}).to_input_item
    end

    pcm = "A" * 4_000_000
    assert_equal("data:audio/pcm;base64,#{pcm}", replay.call(pcm).output.audio.audio_url)
    assert_equal("r", replay.call("A\nA\u00a0A=").call_id)
    ["", "A=AA", "AA=A", "A===", "====", "AA==", "AAA", "AA?=", pcm + "A=AA"].each do |data|
      assert_raises(ArgumentError) { replay.call(data) }
    end
  end

  def test_video_replay_limits_each_frame_before_base64_encoding
    read = {type: :video_read_call_output, id: "vro_1", call_id: "r", execution: :server, status: :completed}
    # One padding character gives exactly 50 MiB. A data character adds one byte.
    prefix = "data:image/jpeg;base64," + ("A" * 69_905_067)
    [OpenAI::Responses::ResponseVideoReadCallOutput, OpenAI::Beta::BetaResponseVideoReadCallOutput].each do |model|
      item = -> (suffix) { model.new(**read, output: {frames: [{timestamp_seconds: 0, image_url: prefix + suffix}]}) }
      assert_equal("r", item.call("=").to_input_item.call_id)
      assert_raises(ArgumentError) { item.call("A").to_input_item }
    end
  end

  def test_oversized_video_results_cannot_be_replayed
    read = {type: :video_read_call_output, id: "vro_1", call_id: "r", execution: :server, status: :completed}
    frames = Array.new(16_385) { |i| {timestamp_seconds: i / 16_385.0, image_url: "data:image/jpeg;base64,AAAA"} }
    models = [OpenAI::Responses::ResponseVideoReadCallOutput, OpenAI::Beta::BetaResponseVideoReadCallOutput]
    models.each do |model|
      item = model.new(**read, output: {frames: frames})
      assert_raises(ArgumentError) { item.to_input_item }
    end
  end

  def test_completed_video_read_needs_a_single_matching_source_and_modalities
    [OpenAI::Responses::ResponseVideoReadCall, OpenAI::Beta::BetaResponseVideoReadCall].each do |model|
      call = video_read_call.merge(start_seconds: 0, end_seconds: 1)
      client = call.merge(video_id: "clip")
      hosted = call.merge(file_id: "file-video")
      assert_equal(:client, model.new(**client).to_input_item.execution)
      assert_equal(:server, model.new(**hosted).to_input_item.execution)
      [
        call,
        client.merge(file_id: "file-video"),
        client.merge(execution: :server),
        hosted.merge(execution: :client),
        client.except(:modalities),
        client.merge(modalities: []),
        client.merge(modalities: [:frames, :frames]),
        client.except(:frames)
      ].each do |invalid|
        assert_raises(ArgumentError) { model.new(**invalid).to_input_item }
      end
    end
  end

  def test_video_replay_checks_read_intervals_and_compression
    [OpenAI::Responses::ResponseVideoReadCall, OpenAI::Beta::BetaResponseVideoReadCall].each do |model|
      call = video_read_call.merge(video_id: "clip", start_seconds: 0.0, end_seconds: 1.0)
      [
        {start_seconds: -1.0},
        {end_seconds: 0},
        {end_seconds: Float::INFINITY},
        {compression: -0.1},
        {compression: 1.1}
      ].each do |change|
        read = model.new(**call.merge(change))
        assert_raises(ArgumentError) { read.to_input_item }
      end

      [0.0, 1.0].each do |compression|
        read = model.new(**call.merge(compression: compression))
        assert_equal(compression, read.to_input_item.compression)
      end
    end
  end

  def test_video_replay_checks_hosted_and_client_metadata
    transport = Capture.new
    api = client(http_client: transport)
    info = {type: "video_metadata_call_output", id: "vmo_1", call_id: "m"}
    details = {duration_seconds: 1.0, width: 1, height: 4_294_967_295, has_audio: false, source_fps: 1.0}
    [api.responses, api.beta.responses].each do |responses|
      %w[server client].each do |execution|
        transport.output = [
          details,
          details.merge(width: 0),
          details.merge(height: 4_294_967_296),
          details.merge(duration_seconds: 0),
          details.merge(duration_seconds: -1),
          details.merge(source_fps: 0),
          details.merge(source_fps: -1)
        ].map do |value|
          info.merge(execution: execution, output: value)
        end
        good, *bad = responses.create(model: "test", input: "Read the clip").output
        assert_equal(4_294_967_295, good.to_input_item.output.height)
        bad.each { |result| assert_raises(ArgumentError) { result.to_input_item } }
      end
    end
  end

  def test_unfinished_video_read_cannot_be_replayed
    [OpenAI::Responses::ResponseVideoReadCall, OpenAI::Beta::BetaResponseVideoReadCall].each do |model|
      %i[in_progress incomplete].each do |status|
        read = model.new(**video_read_call.merge(status: status))
        assert_raises(ArgumentError) { read.to_input_item }
      end
    end
  end

  def test_tool_results_use_the_same_audio_model_for_file_and_inline_sources
    [
      [
        OpenAI::Responses::ResponseToolAudio,
        OpenAI::Responses::ResponseFunctionCallOutputItem,
        OpenAI::Responses::ResponseCustomToolCallOutput::Output::OutputContentList
      ],
      [
        OpenAI::Beta::BetaResponseToolAudio,
        OpenAI::Beta::BetaResponseFunctionCallOutputItem,
        OpenAI::Beta::BetaResponseCustomToolCallOutput::Output::OutputContentList
      ]
    ].each do |audio, function, custom|
      [function, custom].each do |part|
        assert_equal(audio, part.variant_for_dump({type: :input_audio, file_id: "file-audio"}))
        assert_equal(
          audio,
          part.variant_for_dump({"type" => "input_audio", "audio_url" => "data:audio/wav;base64,AAAA"})
        )
      end
    end
  end

  def test_tool_output_dispatch_does_not_stringify_nested_discriminators
    transport = Capture.new
    api = client(http_client: transport)
    nested = 80.times.reduce("unknown") { |value, _| [value] }
    def nested.to_s = raise "unexpected discriminator conversion"

    input = %i[function_call_output custom_tool_call_output].map do |type|
      {type: type, call_id: "call_#{type}", output: [{type: nested}, {"type" => nested}]}
    end

    [api.responses, api.beta.responses].each do |responses|
      responses.create(model: "test", input: input)
      assert_equal(JSON.parse(JSON.generate(input)), transport.input)
    end
  end

  def test_tool_audio_uses_wire_format_without_rewriting_its_siblings
    transport = Capture.new
    api = client(http_client: transport)
    format = {type: "audio/pcm", sample_rate: 24_000}
    output = [
      {type: :input_text, text: "before"},
      {type: :input_audio, file_id: "file-audio", format_: format, prompt_cache_breakpoint: {mode: "explicit"}},
      {"type" => "input_audio", "audio_url" => "data:audio/wav;base64,AAAA", "format_" => {"type" => "audio/wav"}},
      {"type" => "input_audio", "file_id" => "file-other", "format" => {"type" => "audio/wav"}},
      {type: :input_text, text: "after"}
    ]
    input = %i[function_call_output custom_tool_call_output].map do |type|
      {type: type, call_id: "call_#{type}", output: output}
    end

    original = JSON.generate(input)
    expected = JSON.parse(original)
    expected.each do |item|
      item.fetch("output").each { |part| part["format"] = part.delete("format_") if part.key?("format_") }
    end

    [api.responses, api.beta.responses].each do |responses|
      responses.create(model: "test", input: input)
      assert_equal(expected, transport.input)
      responses.compact(model: "test", input: input)
      assert_equal(expected, transport.input)
      responses.input_tokens.count(model: "test", input: input)
      assert_equal(expected, transport.input)
    end

    socket = FakeSocket.new
    api.responses.connect(transport: FakeTransport.new(socket)) do |connection|
      connection.response.create(model: "test", input: input)
    end

    assert_equal(expected, JSON.parse(socket.writes.fetch(0)).fetch("input"))

    socket = FakeSocket.new
    event = OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate.new(model: "test", input: input)
    api.beta.responses.connect(query: {beta: true}, transport: FakeTransport.new(socket)) do |connection|
      connection.send_event(event)
    end

    assert_equal(expected, JSON.parse(socket.writes.fetch(0)).fetch("input"))
    assert_equal(original, JSON.generate(input))
  end

  class IndifferentHash < Hash
    def key?(key) = super(key.to_s)
    def [](key) = super(key.to_s)
  end

  def test_tool_audio_counts_only_stored_format_keys
    transport = Capture.new
    api = client(http_client: transport)
    format = {"type" => "audio/wav"}
    %w[format format_].each do |key|
      audio = IndifferentHash["type" => "input_audio", "file_id" => "file-audio", key => format].freeze
      input = %i[function_call_output custom_tool_call_output].map do |kind|
        {type: kind, call_id: "call_#{kind}", output: [audio]}
      end

      expected = JSON.parse(JSON.generate(input))
      expected.each { |item| item["output"][0]["format"] = item["output"][0].delete(key) }

      [api.responses, api.beta.responses].each do |responses|
        responses.create(model: "test", input: input)
        assert_equal(expected, transport.input)
        responses.compact(model: "test", input: input)
        assert_equal(expected, transport.input)
        responses.input_tokens.count(model: "test", input: input)
        assert_equal(expected, transport.input)
      end
    end
  end

  def test_hash_tool_audio_preserves_typed_pcm_format
    transport = Capture.new
    api = client(http_client: transport)
    tool_audio_models(api).each do |responses, _, _, _, pcm|
      format = pcm.new(sample_rate: 24_000)
      parts = [:format, :format_, "format", "format_"].map do |key|
        {:type => :input_audio, :audio_url => "data:audio/pcm;base64,AAA=", key => format}.freeze
      end

      input = %i[function_call_output custom_tool_call_output].map do |kind|
        {type: kind, call_id: "call_#{kind}", output: parts}
      end

      expected = {
        "type" => "input_audio",
        "audio_url" => "data:audio/pcm;base64,AAA=",
        "format" => {"type" => "audio/pcm", "sample_rate" => 24_000}
      }
      outputs = input.map { Array.new(parts.length, expected) }

      responses.create(model: "test", input: input)
      assert_equal(outputs, transport.input.map { _1.fetch("output") })
      responses.compact(model: "test", input: input)
      assert_equal(outputs, transport.input.map { _1.fetch("output") })
      responses.input_tokens.count(model: "test", input: input)
      assert_equal(outputs, transport.input.map { _1.fetch("output") })
    end
  end

  def test_duplicate_format_spelling_in_tool_audio_is_ambiguous
    transport = Capture.new
    api = client(http_client: transport)
    audio = {
      :type => :input_audio,
      :file_id => "file-audio",
      :format_ => {type: "audio/wav"},
      "format" => {type: "audio/mp4"}
    }
    formats = {
      format_: {type: "audio/pcm", sample_rate: 24_000},
      format: {type: "audio/pcm", sample_rate: 16_000}
    }
    tool_audio_models(api).each do |responses, tool, file, url|
      recordings = [
        audio,
        tool.new(file_id: "file-audio", **formats),
        file.new(file_id: "file-audio", **formats),
        url.new(audio_url: "data:audio/pcm;base64,AAA=", **formats)
      ]
      %i[function_call_output custom_tool_call_output].product(recordings).each do |kind, part|
        input = [{type: kind, call_id: "call_1", output: [part]}]
        assert_raises(ArgumentError) { responses.create(model: "test", input: input) }
        assert_raises(ArgumentError) { responses.compact(model: "test", input: input) }
        assert_raises(ArgumentError) { responses.input_tokens.count(model: "test", input: input) }
        assert_nil(transport.input)
      end
    end
  end

  def test_tool_results_reject_duplicate_caller_keys_before_sending
    transport = Capture.new
    api = client(http_client: transport)
    direct = {type: "direct"}
    program = {type: "program", caller_id: "prog_other"}
    audio = {"type" => "input_audio", "file_id" => "file-audio"}
    conflicts = [
      {"caller" => direct, "caller_" => program},
      {caller_: program, caller: direct},
      {:caller => direct, "caller_" => program},
      {"caller" => direct, :caller => program}
    ]
    [api.responses, api.beta.responses].each do |responses|
      %w[function_call_output custom_tool_call_output].product(conflicts).each do |type, conflict|
        item = {"type" => type, "call_id" => "call_1", "output" => [audio]}.merge(conflict).freeze
        assert_raises(ArgumentError) { responses.create(model: "test", input: [item]) }
        assert_raises(ArgumentError) { responses.compact(model: "test", input: [item]) }
        assert_raises(ArgumentError) { responses.input_tokens.count(model: "test", input: [item]) }
        assert_nil(transport.input)
      end
    end
  end

  def test_tool_output_checks_only_stored_caller_keys_on_the_result
    transport = Capture.new
    api = client(http_client: transport)
    audio = {type: :input_audio, file_id: "file-audio"}
    item = IndifferentHash[
      "type" => "custom_tool_call_output",
      "call_id" => "call_1",
      "output" => [audio],
      "caller" => {type: "direct"},
      "future" => {caller_: "keep"}
    ]
      .freeze
    [api.responses, api.beta.responses].each do |responses|
      responses.create(model: "test", input: [item])
      assert_equal(JSON.parse(JSON.generate([item])), transport.input)
    end

    result = OpenAI::Responses::ResponseFunctionToolCallOutputItem.new(
      call_id: "call_1",
      output: [audio],
      caller: {type: "direct"},
      caller_: nil
    )
    assert_raises(ArgumentError) { api.responses.create(model: "test", input: [result]) }
  end

  def test_typed_tool_audio_preserves_caller_alias_on_result_hashes
    transport = Capture.new
    api = client(http_client: transport)
    caller = {type: :program, caller_id: "prog_1"}
    tool_audio_models(api).each do |responses, tool, file, url, pcm|
      recordings = [
        tool.new(file_id: "file-a"),
        file.new(file_id: "file-b", format: {type: "audio/pcm", sample_rate: 16_000}),
        url.new(audio_url: "data:audio/pcm;base64,AAA=", format_: pcm.new(sample_rate: 24_000))
      ]
      kinds = %i[function_call_output custom_tool_call_output]
      input = kinds.product(recordings).map.with_index do |(kind, audio), i|
        {type: kind, call_id: "call_#{i}", caller_: caller, output: [audio]}
      end

      expected = JSON.parse(JSON.generate(input))
      expected.each { |item| item["caller"] = item.delete("caller_") }
      responses.create(model: "test", input: input)
      assert_equal(expected, transport.input)
      responses.compact(model: "test", input: input)
      assert_equal(expected, transport.input)
      responses.input_tokens.count(model: "test", input: input)
      assert_equal(expected, transport.input)
    end
  end

  def test_stored_function_result_serializes_hash_recording_format
    transport = Capture.new
    api = client(http_client: transport)
    format = {type: "audio/pcm", sample_rate: 24_000}
    audio = {type: :input_audio, audio_url: "data:audio/pcm;base64,AAA=", format_: format}
    [
      [api.responses, OpenAI::Responses::ResponseFunctionToolCallOutputItem],
      [api.beta.responses, OpenAI::Beta::BetaResponseFunctionToolCallOutputItem]
    ].each do |responses, model|
      result = model.new(id: "out_1", call_id: "call_1", status: :completed, output: [audio])
      expected = [
        {"type" => "input_audio", "audio_url" => audio[:audio_url], "format" => format.transform_keys(&:to_s)}
      ]
      responses.create(model: "test", input: [result])
      assert_equal(expected, transport.input.first.fetch("output"))
      responses.compact(model: "test", input: [result])
      assert_equal(expected, transport.input.first.fetch("output"))
      responses.input_tokens.count(model: "test", input: [result])
      assert_equal(expected, transport.input.first.fetch("output"))
      assert_equal(format, audio.fetch(:format_))
    end
  end

  def test_beta_websocket_preserves_omitted_and_null_image_detail_in_custom_tool_results
    socket = FakeSocket.new
    image = {type: :input_image, file_id: "file-image"}
    audio = {type: :input_audio, file_id: "file-audio"}
    outputs = [[image], [image, audio, image.merge(detail: nil), image.merge(detail: :high)]]
    input = outputs.map.with_index do |output, index|
      {type: :custom_tool_call_output, call_id: "call_#{index}", output: output}
    end

    expected = JSON.parse(JSON.generate(input))
    event = OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate.new(model: "test", input: input)
    client.beta.responses.connect(query: {beta: true}, transport: FakeTransport.new(socket)) do |connection|
      connection.send_event(event)
    end

    assert_equal(expected, JSON.parse(socket.writes.fetch(0)).fetch("input"))
    parts = OpenAI::Beta::BetaResponseCustomToolCallOutput::Output::OutputContentList
    stored = OpenAI::Internal::Type::Converter.coerce(parts, image.merge(detail: :auto))
    assert_instance_of(OpenAI::Beta::BetaResponseInputImage, stored)
  end

  def test_create_and_compact_serialize_only_known_audio_fields_in_mixed_hashes
    transport = Capture.new
    api = client(http_client: transport)
    format = {type: "audio/pcm", sample_rate: 24_000}
    extension = {format_: "keep"}
    parts = [
      {type: :input_text, text: "Hello"},
      {type: :input_audio, file_id: "file-audio", format_: format, future: extension},
      {"type" => "input_audio", "audio_url" => "data:audio/pcm;base64,AAA=", "format_" => format},
      {type: "input_audio", file_id: "file-other", format: {type: "audio/wav"}},
      {type: "input_audio", input_audio: {data: "AAA=", format: "wav"}},
      {type: "future", format_: "keep"}
    ]
    input = [{"role" => "user", "content" => parts}, {type: "future", role: "user", content: parts}]
    original = JSON.generate(input)
    expected = JSON.parse(original)
    [1, 2].each do |index|
      part = expected.first.fetch("content").fetch(index)
      part["format"] = part.delete("format_")
    end

    [api.responses, api.beta.responses].each do |responses|
      responses.create(model: "test-model", input: input)
      assert_equal(expected, transport.input)
      assert_equal(original, JSON.generate(input))
      responses.compact(model: "test-model", input: input)
      assert_equal(expected, transport.input)
      assert_equal(original, JSON.generate(input))
    end
  end

  def test_beta_websocket_serializes_audio_hashes_in_typed_events
    socket = FakeSocket.new
    part = {
      "type" => "input_audio",
      "audio_url" => "data:audio/pcm;base64,AAA=",
      "format_" => {type: "audio/pcm", sample_rate: 24_000}
    }
    event = OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate.new(
      model: "test-model",
      input: [{role: :user, content: [part]}]
    )

    client.beta.responses.connect(query: {beta: true}, transport: FakeTransport.new(socket)) do |connection|
      connection.send_event(event)
    end

    sent = JSON.parse(socket.writes.fetch(0)).dig("input", 0, "content", 0)
    assert_equal({"type" => "audio/pcm", "sample_rate" => 24_000}, sent.fetch("format"))
    refute(sent.key?("format_"))
  end

  def test_websocket_create_rejects_alias_collisions_but_raw_events_keep_their_keys
    socket = FakeSocket.new
    audio = {type: :input_audio, file_id: "file-audio", format_: {type: "audio/wav"}}
    input = [{role: :user, content: [audio]}]

    client.responses.connect(transport: FakeTransport.new(socket)) do |connection|
      collision = audio.merge("format" => {type: "audio/mpeg"})
      [collision, collision.to_a.reverse.to_h].each do |part|
        assert_raises(OpenAI::Errors::ResponsesClientEventError) do
          connection.response.create(input: [{role: :user, content: [part]}])
        end
      end

      assert_empty(socket.writes)
      connection.response.create(input: input)
      connection.send_event(type: :"response.create", input: input)
    end

    typed, raw = socket.writes.map { JSON.parse(_1).dig("input", 0, "content", 0) }
    assert_equal({"type" => "audio/wav"}, typed.fetch("format"))
    refute(typed.key?("format_"))
    assert_equal(JSON.parse(JSON.generate(audio)), raw)
  end

  def test_create_and_compact_serialize_crop_aliases_only_on_video_read_calls
    transport = Capture.new
    api = client(http_client: transport)
    call = video_read_call
    extension = {type: "future", frames: {crop: {y_: "keep"}}}

    [
      [api.responses, OpenAI::Responses::ResponseVideoReadCallInput],
      [api.beta.responses, OpenAI::Beta::BetaResponseVideoReadCallInput]
    ].each do |responses, model|
      input = [model.new(**call).to_h, JSON.parse(JSON.generate(call)), extension]
      original = JSON.generate(input)
      expected = JSON.parse(original)
      expected.first(2).each { _1.fetch("frames")["crop"] = wire_crop }

      responses.create(model: "test-model", input: input)
      assert_equal(expected, transport.input)
      assert_equal(original, JSON.generate(input))
      responses.compact(model: "test-model", input: input)
      assert_equal(expected, transport.input)
      assert_equal(original, JSON.generate(input))
    end
  end

  def test_websocket_video_replay_rejects_duplicate_aliases_and_keeps_raw_events
    socket = FakeSocket.new
    call = video_read_call
    collision = call.dig(:frames, :crop).merge("y" => 3)
    client.responses.connect(transport: FakeTransport.new(socket)) do |connection|
      [collision, collision.to_a.reverse.to_h].each do |crop|
        assert_raises(OpenAI::Errors::ResponsesClientEventError) do
          connection.response.create(input: [call.merge(frames: {fps: 1.0, crop: crop})])
        end
      end

      assert_empty(socket.writes)
      connection.response.create(input: [call])
      connection.send_event(type: :"response.create", input: [call])
    end

    typed, raw = socket.writes.map { JSON.parse(_1).dig("input", 0, "frames", "crop") }
    assert_equal(wire_crop, typed)
    assert_equal(JSON.parse(JSON.generate(call.dig(:frames, :crop))), raw)
  end

  def test_beta_websocket_rejects_conflicting_media_aliases_before_writing
    socket = FakeSocket.new
    audio = {
      :type => :input_audio,
      :file_id => "file-audio",
      :format_ => {type: "audio/wav"},
      "format" => {type: "audio/mpeg"}
    }
    call = video_read_call
    crop = call.dig(:frames, :crop).merge("y" => 3)

    client.beta.responses.connect(query: {beta: true}, transport: FakeTransport.new(socket)) do |connection|
      [audio, audio.to_a.reverse.to_h].each do |part|
        assert_raises(ArgumentError) do
          connection.send_event(type: :"response.create", input: [{role: :user, content: [part]}])
        end
      end

      [crop, crop.to_a.reverse.to_h].each do |conflict|
        assert_raises(ArgumentError) do
          connection.send_event(type: :"response.create", input: [call.merge(frames: {fps: 1.0, crop: conflict})])
        end
      end

      assert_empty(socket.writes)
    end
  end

  def test_beta_websocket_serializes_video_replay_crop
    socket = FakeSocket.new
    client.beta.responses.connect(query: {beta: true}, transport: FakeTransport.new(socket)) do |connection|
      connection.send_event(type: :"response.create", input: [video_read_call])
    end

    assert_equal(wire_crop, JSON.parse(socket.writes.fetch(0)).dig("input", 0, "frames", "crop"))
  end

  private def tool_audio_models(api)
    [
      [
        api.responses,
        OpenAI::Responses::ResponseToolAudio,
        OpenAI::Responses::ResponseInputAudioFile,
        OpenAI::Responses::ResponseInputAudioURL,
        OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam
      ],
      [
        api.beta.responses,
        OpenAI::Beta::BetaResponseToolAudio,
        OpenAI::Beta::BetaResponseInputAudioFile,
        OpenAI::Beta::BetaResponseInputAudioURL,
        OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam
      ]
    ]
  end

  private def video_read_call
    {
      type: :video_read_call,
      id: "vr_test",
      call_id: "call_test",
      status: :completed,
      modalities: [:frames],
      frames: {fps: 1.0, crop: {x: 1, y_: 2, width: 20, height: 10}}
    }
  end

  private def wire_crop = {"x" => 1, "y" => 2, "width" => 20, "height" => 10}
end
