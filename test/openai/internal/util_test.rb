# frozen_string_literal: true

require_relative "../test_helper"
require "tempfile"

require "cgi"

class OpenAI::Test::UtilDataHandlingTest < Minitest::Test
  def test_namespace_walk_visits_children_before_parents_and_preserves_aliases
    superclass = Class.new
    superclass.const_set(:Inherited, Module.new)
    root = Class.new(superclass)
    child = root.const_set(:Child, Module.new)
    leaf = child.const_set(:Leaf, Class.new)
    root.const_set(:Alias, child)
    root.const_set(:Value, 1)

    traversal = OpenAI::Internal::Util.walk_namespaces(root)
    expected = [leaf, child, leaf, child, root]
    assert_equal(expected, traversal.to_a)
    assert_equal(expected, traversal.to_a)
  end

  def test_namespace_walk_resolves_children_when_enumerated
    root = Module.new
    child = root.const_set(:Child, Module.new)
    traversal = OpenAI::Internal::Util.walk_namespaces(root)
    leaf = child.const_set(:Leaf, Module.new)
    assert_equal(leaf, traversal.first)
  end

  def test_left_map
    assert_pattern do
      OpenAI::Internal::Util.deep_merge({a: 1}, nil) => nil
    end
  end

  def test_right_map
    assert_pattern do
      OpenAI::Internal::Util.deep_merge(nil, {a: 1}) => {a: 1}
    end
  end

  def test_disjoint_maps
    assert_pattern do
      OpenAI::Internal::Util.deep_merge({b: 2}, {a: 1}) => {a: 1, b: 2}
    end
  end

  def test_overlapping_maps
    assert_pattern do
      OpenAI::Internal::Util.deep_merge({b: 2, c: 3}, {a: 1, c: 4}) => {a: 1, b: 2, c: 4}
    end
  end

  def test_nested
    assert_pattern do
      OpenAI::Internal::Util.deep_merge({b: {b2: 1}}, {b: {b2: 2}}) => {b: {b2: 2}}
    end
  end

  def test_nested_left_map
    assert_pattern do
      OpenAI::Internal::Util.deep_merge({b: {b2: 1}}, {b: 6}) => {b: 6}
    end
  end

  def test_omission
    merged = OpenAI::Internal::Util.deep_merge(
      {b: {b2: 1, b3: {c: 4, d: 5}}},
      {b: {b2: 1, b3: {c: OpenAI::Internal::OMIT, d: 5}}}
    )

    assert_pattern do
      merged => {b: {b2: 1, b3: {d: 5}}}
    end
  end

  def test_concat
    merged = OpenAI::Internal::Util.deep_merge(
      {a: {b: [1, 2]}},
      {a: {b: [3, 4]}},
      concat: true
    )

    assert_pattern do
      merged => {a: {b: [1, 2, 3, 4]}}
    end
  end

  def test_concat_false
    merged = OpenAI::Internal::Util.deep_merge(
      {a: {b: [1, 2]}},
      {a: {b: [3, 4]}},
      concat: false
    )

    assert_pattern do
      merged => {a: {b: [3, 4]}}
    end
  end

  def test_dig
    assert_pattern do
      OpenAI::Internal::Util.dig(1, nil) => 1
      OpenAI::Internal::Util.dig({a: 1}, :b) => nil
      OpenAI::Internal::Util.dig({a: 1}, :a) => 1
      OpenAI::Internal::Util.dig({a: {b: 1}}, [:a, :b]) => 1

      OpenAI::Internal::Util.dig([], 1) => nil
      OpenAI::Internal::Util.dig([nil, [nil, 1]], [1, 1]) => 1
      OpenAI::Internal::Util.dig({a: [nil, 1]}, [:a, 1]) => 1
      OpenAI::Internal::Util.dig([], 1.0) => nil

      OpenAI::Internal::Util.dig(Object, 1) => nil
      OpenAI::Internal::Util.dig([], 1.0) { 2 } => 2
      OpenAI::Internal::Util.dig([], -> (_) { 2 }) => 2
      OpenAI::Internal::Util.dig([1], -> { _1 in [1] }) => true
    end
  end
end

class OpenAI::Test::UtilHeaderHandlingTest < Minitest::Test
  def test_normalized_headers_canonicalizes_symbol_names
    headers = OpenAI::Internal::Util.normalized_headers(
      Authorization: " Bearer secret ",
      "X-Request-Ids": ["first", nil, " second "]
    )

    assert_equal(
      {"authorization" => "Bearer secret", "x-request-ids" => "first, second"},
      headers
    )
  end

  def test_normalized_headers_preserves_mixed_key_precedence
    headers = OpenAI::Internal::Util.normalized_headers(
      {"X-Request-Id" => "first", :"x-request-id" => "second"},
      {"X-Request-Id" => "third"}
    )

    assert_equal({"x-request-id" => "third"}, headers)
  end

  def test_normalized_headers_preserves_precedence_for_every_key_spelling
    keys = ["X-Request-Id", "x-request-id", :"X-Request-Id", :"x-request-id"]

    keys.repeated_permutation(3).each do |first, second, third|
      headers = OpenAI::Internal::Util.normalized_headers(
        {first => "first", second => "second"},
        {third => "third"}
      )

      assert_equal({"x-request-id" => "third"}, headers)
    end
  end
end

class OpenAI::Test::UtilUriHandlingTest < Minitest::Test
  def test_decoding_query
    assert_equal(
      {"name" => ["first last", "✓"], "path" => ["/v1/files"]},
      OpenAI::Internal::Util.decode_query("name=first+last&name=%E2%9C%93&path=%2Fv1%2Ffiles")
    )
  end

  def test_decoding_query_with_semicolon_separators_and_empty_segments
    assert_equal(
      {"first" => ["1"], "second" => ["2"]},
      OpenAI::Internal::Util.decode_query("&&first=1;;second=2&")
    )
  end

  def test_decoding_query_with_valueless_keys
    assert_equal(
      {"flag" => [], "empty" => [""]},
      OpenAI::Internal::Util.decode_query("flag&empty=&flag")
    )
  end

  def test_decoding_query_with_malformed_percent_escapes
    assert_equal(
      {"%" => ["100%"], "mixed" => ["A%GGB"], "tail" => ["%+"]},
      OpenAI::Internal::Util.decode_query("%=100%&mixed=%41%GG%42&tail=%+")
    )
  end

  def test_decoding_query_preserves_binary_and_invalid_utf8
    binary = OpenAI::Internal::Util.decode_query("value=%FF".b).fetch("value").fetch(0)
    invalid_utf8 = OpenAI::Internal::Util.decode_query("value=%FF").fetch("value").fetch(0)

    assert_equal("\xFF".b, binary)
    assert_equal(Encoding::BINARY, binary.encoding)
    assert_equal("\xFF".b, invalid_utf8.b)
    assert_equal(Encoding::UTF_8, invalid_utf8.encoding)
    refute_predicate(invalid_utf8, :valid_encoding?)
  end

  def test_decoding_query_default
    decoded = OpenAI::Internal::Util.decode_query(nil)
    default = decoded["missing"]

    assert_equal({}, decoded)
    assert_equal([], default)
    assert_predicate(default, :frozen?)
    refute_includes(decoded, "missing")
  end

  def test_parsing
    %w[
      http://example.com
      https://example.com/
      https://example.com:443/example?e1=e1&e2=e2&e=
    ].each do |url|
      parsed = OpenAI::Internal::Util.parse_uri(url)
      unparsed = OpenAI::Internal::Util.unparse_uri(parsed).to_s

      assert_equal(url, unparsed)
      assert_equal(parsed, OpenAI::Internal::Util.parse_uri(unparsed))
    end
  end

  def test_joining
    cases = [
      [
        "h://a.b/c?d=e",
        "h://nope/ignored",
        OpenAI::Internal::Util.parse_uri("h://a.b/c?d=e")
      ],
      [
        "h://a.b/c?d=e",
        "h://nope",
        {
          host: "a.b",
          path: "/c",
          query: {"d" => ["e"]}
        }
      ],
      [
        "h://a.b/c?d=e",
        "h://nope",
        {
          path: "h://a.b/c",
          query: {"d" => ["e"]}
        }
      ]
    ]

    cases.each do |expect, lhs, rhs|
      assert_equal(
        URI.parse(expect),
        OpenAI::Internal::Util.join_parsed_uri(
          OpenAI::Internal::Util.parse_uri(lhs),
          rhs
        )
      )
    end
  end

  def test_joining_queries
    base_url = "h://a.b/c?d=e"
    cases = {
      "c2" => "h://a.b/c/c2",
      "/c2?f=g" => "h://a.b/c2?f=g",
      "/c?f=g" => "h://a.b/c?d=e&f=g"
    }

    cases.each do |path, expected|
      assert_equal(
        URI.parse(expected),
        OpenAI::Internal::Util.join_parsed_uri(
          OpenAI::Internal::Util.parse_uri(base_url),
          {path: path}
        )
      )
    end
  end
end

class OpenAI::Test::UtilFormDataEncodingTest < Minitest::Test
  class FakeCGI < CGI
    def initialize(headers, io)
      encoded = io.to_a
      @ctype = headers["content-type"]
      # rubocop:disable Lint/EmptyBlock
      @io = OpenAI::Internal::Util::ReadIOAdapter.new(encoded.to_enum) { }
      # rubocop:enable Lint/EmptyBlock
      @c_len = encoded.join.bytesize.to_s
      super()
    end

    def stdinput = @io

    def env_table
      {
        "REQUEST_METHOD" => "POST",
        "CONTENT_TYPE" => @ctype,
        "CONTENT_LENGTH" => @c_len
      }
    end
  end

  def test_encoding_length
    headers, = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      Pathname(__FILE__)
    )
    boundary_prefix = "multipart/form-data; boundary="
    content_type = headers.fetch("content-type")
    assert(content_type.start_with?(boundary_prefix))
    field = content_type.delete_prefix(boundary_prefix)
    refute_empty(field)
    assert(field.length < 70 - 6)
  end

  def test_file_encode
    file = Pathname(__FILE__)
    fileinput = OpenAI::Internal::Type::Converter.dump(OpenAI::Internal::Type::FileInput, "abc")
    headers = {"content-type" => "multipart/form-data"}
    cases = {
      "abc" => ["", "abc"],
      StringIO.new("abc") => ["", "abc"],
      fileinput => %w[upload abc],
      OpenAI::FilePart.new(StringIO.new("abc")) => ["", "abc"],
      file => [file.basename.to_path, /^class OpenAI/],
      OpenAI::FilePart.new(file, filename: "d o g") => ["d o g", /^class OpenAI/]
    }
    cases.each do |body, testcase|
      filename, val = testcase
      encoded = OpenAI::Internal::Util.encode_content(headers, body)
      cgi = FakeCGI.new(*encoded)
      io = cgi[""]
      assert_pattern do
        io.original_filename => ^filename
        io.read => ^val
      end
    end
  end

  def test_multipart_string_io_uses_current_position
    sensitive_prefix = "fake-sensitive-prefix"
    file = StringIO.new("#{sensitive_prefix}safe-payload")
    file.pos = sensitive_prefix.bytesize

    encoded = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {file: OpenAI::FilePart.new(file, filename: "upload")}
    )
    uploaded = FakeCGI.new(*encoded)["file"].read

    assert_equal("safe-payload", uploaded)
    refute_includes(uploaded, sensitive_prefix)
    assert_equal(sensitive_prefix.bytesize, file.pos)
  end

  def test_multipart_pathless_io_uses_fallback_filename
    reader, writer = IO.pipe
    writer.write("piped-body")
    writer.close

    _headers, stream = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {file: reader}
    )
    body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

    assert_includes(body, "Content-Disposition: form-data; name=\"file\"; filename=\"upload\"")
    assert_includes(body, "piped-body")
  ensure
    reader&.close
    writer&.close
  end

  def test_multipart_content_type_matching_ignores_case
    # Media type names are case-insensitive, and the sibling patterns in the same
    # `case` (JSON_CONTENT, JSONL_CONTENT) already ignore case. Matching only the
    # lowercase spelling left the body unencoded and the boundary unset, so the
    # request went out as an inspected Hash rather than a multipart payload.
    file = OpenAI::FilePart.new(StringIO.new("x"), filename: "a.txt")

    ["multipart/form-data", "Multipart/Form-Data", "MULTIPART/FORM-DATA"].each do |content_type|
      headers, stream = OpenAI::Internal::Util.encode_content({"content-type" => content_type}, {file: file})
      body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

      assert_match(/\Amultipart\/form-data; boundary=/i, headers.fetch("content-type"), content_type)
      assert_includes(body, "filename=\"a.txt\"", content_type)
    end
  end

  def test_multipart_content_type_requires_a_full_media_type
    # The name has to end at a parameter delimiter or the end of the header, so a
    # longer media type that merely starts with it is not multipart.
    file = OpenAI::FilePart.new(StringIO.new("x"), filename: "a.txt")

    ["multipart/form-dataX", "multipart/mixed"].each do |content_type|
      headers, = OpenAI::Internal::Util.encode_content({"content-type" => content_type}, {file: file})

      refute_includes(headers.fetch("content-type"), "boundary", content_type)
    end
  end

  def test_multipart_filename_quoting
    file = OpenAI::FilePart.new(StringIO.new("x"), filename: "a \"b\"\r\nEvil: 1.md")
    _headers, stream = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {"f" => [file]}
    )
    body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

    assert_includes(body, "filename=\"a \\\"b\\\"Evil: 1.md\"")
    refute_includes(body, "\r\nEvil:")
  end

  def test_multipart_file_part_io_omits_absolute_local_path
    Tempfile.create(["upload-", ".txt"]) do |content|
      content.write("upload-body")
      content.rewind
      local_path = content.to_path
      _headers, stream = OpenAI::Internal::Util.encode_content(
        {"content-type" => "multipart/form-data"},
        {file: OpenAI::FilePart.new(content)}
      )
      body = stream.to_a.join

      assert_includes(body, "filename=\"#{File.basename(local_path)}\"")
      refute_includes(body, local_path)
    end
  end

  def test_multipart_filename_encoding_with_binary_content
    file = OpenAI::FilePart.new(StringIO.new("\xFF".b), filename: "\u00E9.png")
    _headers, stream = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {"f" => [file]}
    )
    body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

    assert_equal(Encoding::ASCII_8BIT, body.encoding)
    assert_includes(body, "filename=\"\u00E9.png\"".b)
  end

  def test_multipart_field_name_quoting
    _headers, stream = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {"a \"b\"\\c\r\nEvil: 1" => "x"}
    )
    body = stream.respond_to?(:read) ? stream.read : stream.to_a.join

    assert_includes(body, "name=\"a \\\"b\\\"\\\\cEvil: 1\"")
    refute_includes(body, "\r\nEvil:")
  end

  def test_primitive_arrays_use_bracketed_field_names
    body, = OpenAI::Audio::TranscriptionCreateParams.dump_request(
      file: OpenAI::FilePart.new("audio", filename: "audio.wav"),
      model: :"whisper-1",
      timestamp_granularities: [:word, :segment]
    )
    encoded = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      body
    )
    cgi = FakeCGI.new(*encoded)

    assert_equal(%w[word segment], cgi.params.fetch("timestamp_granularities[]"))
    refute_includes(cgi.params, "timestamp_granularities")
  end

  def test_file_arrays_use_bracketed_field_names
    files = [
      OpenAI::FilePart.new(StringIO.new("a"), filename: "a.png"),
      OpenAI::FilePart.new(StringIO.new("b"), filename: "b.png")
    ]
    body, = OpenAI::ImageEditParams.dump_request(image: files, prompt: "Edit both images")
    encoded = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      body
    )
    parts = FakeCGI.new(*encoded).params

    assert_equal(["image[]"], parts.keys.grep(/^image/))
    assert_equal(%w[a.png b.png], parts.fetch("image[]").map(&:original_filename))
    assert_equal(%w[a b], parts.fetch("image[]").map(&:read))
  end

  def test_scalar_files_keep_unbracketed_field_names
    body, = OpenAI::ImageEditParams.dump_request(
      image: OpenAI::FilePart.new(StringIO.new("image"), filename: "image.png"),
      prompt: "Edit one image"
    )
    encoded = OpenAI::Internal::Util.encode_content({"content-type" => "multipart/form-data"}, body)
    parts = FakeCGI.new(*encoded).params

    assert_equal(["image"], parts.keys.grep(/^image/))
    assert_equal(["image.png"], parts.fetch("image").map(&:original_filename))
    assert_equal(["image"], parts.fetch("image").map(&:read))
  end

  def test_generated_nested_values_use_bracket_notation
    body, = OpenAI::FileCreateParams.dump_request(
      file: OpenAI::FilePart.new("{}", filename: "batch.jsonl"),
      purpose: :batch,
      expires_after: {anchor: :created_at, seconds: 3600}
    )
    encoded = OpenAI::Internal::Util.encode_content({"content-type" => "multipart/form-data"}, body)
    parts = FakeCGI.new(*encoded).params

    assert_equal(["created_at"], parts.fetch("expires_after[anchor]"))
    assert_equal(["3600"], parts.fetch("expires_after[seconds]"))
    refute_includes(parts, "expires_after")
  end

  def test_nested_values_use_bracket_notation
    encoded = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {
        expires_after: {anchor: :created_at, seconds: 3600},
        items: [
          {name: "first", tags: %w[a b]},
          {name: "second", tags: %w[c]}
        ]
      }
    )
    cgi = FakeCGI.new(*encoded)

    assert_equal(
      {
        "expires_after[anchor]" => ["created_at"],
        "expires_after[seconds]" => ["3600"],
        "items[][name]" => %w[first second],
        "items[][tags][]" => %w[a b c]
      },
      cgi.params
    )
  end

  def test_empty_collections_are_omitted
    encoded = OpenAI::Internal::Util.encode_content(
      {"content-type" => "multipart/form-data"},
      {empty_array: [], empty_hash: {}, nested: {empty: []}, present: 1}
    )
    cgi = FakeCGI.new(*encoded)

    assert_equal({"present" => ["1"]}, cgi.params)
  end

  def test_hash_encode
    headers = {"content-type" => "multipart/form-data"}
    cases = {
      {a: 2, b: 3} => {"a" => "2", "b" => "3"},
      {a: 2, b: nil} => {"a" => "2", "b" => "null"},
      {strio: StringIO.new("a")} => {"strio" => "a"},
      {strio: OpenAI::FilePart.new("a")} => {"strio" => "a"},
      {pathname: Pathname(__FILE__)} => {"pathname" => -> { _1.read in /^class OpenAI/ }},
      {pathname: OpenAI::FilePart.new(Pathname(__FILE__))} => {"pathname" => -> { _1.read in /^class OpenAI/ }}
    }
    cases.each do |body, testcase|
      encoded = OpenAI::Internal::Util.encode_content(headers, body)
      cgi = FakeCGI.new(*encoded)
      testcase.each do |key, val|
        assert_pattern do
          parsed = case (p = cgi[key])
          in StringIO
            p.read
          else
            p
          end

          parsed => ^val
        end
      end
    end
  end
end

class OpenAI::Test::UtilIOAdapterTest < Minitest::Test
  def test_copy_read
    cases = {
      StringIO.new("abc") => "abc",
      Enumerator.new { _1 << "abc" } => "abc"
    }
    cases.each do |input, expected|
      io = StringIO.new
      # rubocop:disable Lint/EmptyBlock
      adapter = OpenAI::Internal::Util::ReadIOAdapter.new(input) { }
      # rubocop:enable Lint/EmptyBlock
      IO.copy_stream(adapter, io)
      assert_equal(expected, io.string)
    end
  end

  def test_read_all_from_enumerator
    # rubocop:disable Lint/EmptyBlock
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(["hello ", "world"].each) { }
    # rubocop:enable Lint/EmptyBlock

    assert_equal("hello world", adapter.read)
  end

  def test_io_read_preserves_native_length_conversion
    length = Object.new
    def length.to_int = 2
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(
      StringIO.new("abc")
    ) { |_chunk| nil }

    assert_equal("ab", adapter.read(length))
  end

  def test_enum_read_respects_max_len
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(%w[abc def].to_enum) { |_chunk| nil }

    assert_equal("", adapter.read(0))
    assert_equal("a", adapter.read(1))
    assert_equal("bcd", adapter.read(3))
    assert_equal("ef", adapter.read(99))
    assert_nil(adapter.read(1))
  end

  def test_enum_read_preserves_mixed_encoding_chunks_by_byte_length
    chunks = ["caf\u00E9", "\xFF\xFE".b]
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(chunks.to_enum) { |_chunk| nil }
    actual = String.new.b

    while (chunk = adapter.read(2))
      assert_operator(chunk.bytesize, :<=, 2)
      actual << chunk
    end

    assert_equal(chunks.map(&:b).join, actual)
    assert_equal(Encoding::ASCII_8BIT, actual.encoding)
  end

  def test_enum_read_all_preserves_mixed_encoding_chunks
    chunks = ["caf\u00E9", "\xFF\xFE".b]
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(chunks.to_enum) { |_chunk| nil }

    result = adapter.read

    assert_equal(chunks.map(&:b).join, result)
    assert_equal(Encoding::ASCII_8BIT, result.encoding)
  end

  def test_enum_read_all_includes_buffered_bytes
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(%w[abc def].to_enum) { |_chunk| nil }

    assert_equal("ab", adapter.read(2))
    assert_equal("cdef", adapter.read)
    assert_equal("", adapter.read)
  end

  def test_enum_read_clears_out_string_at_eof
    out = +"stale"
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(["abc"].to_enum) { |_chunk| nil }

    assert_equal("abc", adapter.read(99, out))
    assert_same(out, adapter.read(0, out))
    assert_equal("", out)
    assert_nil(adapter.read(1, out))
    assert_equal("", out)
  end

  def test_enum_read_rejects_negative_lengths
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(["abc"].to_enum) { |_chunk| nil }

    assert_raises(ArgumentError) { adapter.read(-1) }
    assert_equal("abc", adapter.read(99))
    assert_raises(ArgumentError) { adapter.read(-1) }
  end

  def test_copy_write
    cases = {
      StringIO.new => "",
      StringIO.new("abc") => "abc"
    }
    cases.each do |input, expected|
      enum = OpenAI::Internal::Util.writable_enum do |y|
        IO.copy_stream(input, y)
      end

      assert_equal(expected, enum.to_a.join)
    end
  end

  def test_close_interrupts_an_enumerator_without_draining_it
    closed = false
    advanced = false
    input = Enumerator.new do |yielder|
      yielder << "first"
      advanced = true
      raise "request enumerator was drained"
    ensure
      closed = true
    end
    # rubocop:disable Lint/EmptyBlock
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(input) { }
    # rubocop:enable Lint/EmptyBlock

    assert_equal("first", adapter.read(5))
    refute(closed)

    adapter.close

    assert(closed)
    refute(advanced)
  end

  def test_close_does_not_start_an_unread_enumerator
    started = false
    input = Enumerator.new do |yielder|
      started = true
      yielder << "first"
    end
    # rubocop:disable Lint/EmptyBlock
    adapter = OpenAI::Internal::Util::ReadIOAdapter.new(input) { }
    # rubocop:enable Lint/EmptyBlock

    adapter.close

    refute(started)
  end
end

class OpenAI::Test::UtilFusedEnumTest < Minitest::Test
  def test_rewind_closing
    touched = false
    once = 0
    steps = 0
    enum = Enumerator.new do |y|
      next if touched

      10.times do
        steps = _1
        y << _1
      end

    ensure
      once = once.succ
    end

    fused = OpenAI::Internal::Util.fused_enum(enum, external: true) do
      touched = true
      loop { enum.next }
    end

    OpenAI::Internal::Util.close_fused!(fused)

    assert_equal(1, once)
    assert_equal(0, steps)
  end

  def test_thread_interrupts
    once = 0
    que = Queue.new
    enum = Enumerator.new do |y|
      10.times { y << _1 }
    ensure
      once = once.succ
    end

    fused_1 = OpenAI::Internal::Util.fused_enum(enum, external: true) { loop { enum.next } }
    fused_2 = OpenAI::Internal::Util.chain_fused(fused_1) { fused_1.each(&_1) }
    fused_3 = OpenAI::Internal::Util.chain_fused(fused_2) { fused_2.each(&_1) }

    th = ::Thread.new do
      que << "🐶"
      fused_3.each { sleep(10) }
    end

    assert_equal("🐶", que.pop)
    th.kill.join
    assert_equal(1, once)
  end

  def test_closing
    arr = [1, 2, 3]
    once = 0
    fused = OpenAI::Internal::Util.fused_enum(arr.to_enum) do
      once = once.succ
    end

    enumerated_1 = fused.to_a
    assert_equal(arr, enumerated_1)
    assert_equal(1, once)

    enumerated_2 = fused.to_a
    assert_equal([], enumerated_2)
    assert_equal(1, once)
  end

  def test_rewind_chain
    once = 0
    fused = OpenAI::Internal::Util
      .fused_enum([1, 2, 3].to_enum) do
        once = once.succ
      end
      .lazy
      .map(&:succ)
      .filter(&:odd?)
    first = fused.next

    assert_equal(3, first)
    assert_equal(0, once)
    assert_raises(StopIteration) { fused.rewind.next }
    assert_equal(1, once)
  end

  def test_external_iteration
    iter = [1, 2, 3].to_enum
    first = iter.next
    fused = OpenAI::Internal::Util.fused_enum(iter, external: true)

    assert_equal(1, first)
    assert_equal([2, 3], fused.to_a)
  end

  def test_close_fused
    once = 0
    fused = OpenAI::Internal::Util.fused_enum([1, 2, 3].to_enum) do
      once = once.succ
    end

    OpenAI::Internal::Util.close_fused!(fused)

    assert_equal(1, once)
    assert_equal([], fused.to_a)
    assert_equal(1, once)
  end

  def test_closed_fused_extern_iteration
    taken = 0
    enum = [1, 2, 3].to_enum.lazy.map do
      taken = taken.succ
      _1
    end

    fused = OpenAI::Internal::Util.fused_enum(enum)
    first = fused.next

    assert_equal(1, first)
    OpenAI::Internal::Util.close_fused!(fused)
    assert_equal(1, taken)
  end

  def test_closed_fused_taken_count
    taken = 0
    enum = [1, 2, 3]
      .to_enum
      .lazy
      .map do
        taken = taken.succ
        _1
      end
      .map(&:succ)
      .filter(&:odd?)
    fused = OpenAI::Internal::Util.fused_enum(enum)

    assert_equal(0, taken)
    OpenAI::Internal::Util.close_fused!(fused)
    assert_equal(0, taken)
  end

  def test_closed_fused_extern_iter_taken_count
    taken = 0
    enum = [1, 2, 3]
      .to_enum
      .lazy
      .map do
        taken = taken.succ
        _1
      end
      .map(&:succ)
      .filter(&:itself)
    first = enum.next
    assert_equal(2, first)
    assert_equal(1, taken)

    fused = OpenAI::Internal::Util.fused_enum(enum)
    OpenAI::Internal::Util.close_fused!(fused)
    assert_equal(1, taken)
  end

  def test_close_fused_sse_chain
    taken = 0
    enum = [1, 2, 3]
      .to_enum
      .lazy
      .map do
        taken = taken.succ
        _1
      end
      .map(&:succ)
      .filter(&:odd?)
      .map(&:to_s)

    fused_1 = OpenAI::Internal::Util.fused_enum(enum)
    fused_2 = OpenAI::Internal::Util.decode_lines(fused_1)
    fused_3 = OpenAI::Internal::Util.decode_sse(fused_2)

    assert_equal(0, taken)
    OpenAI::Internal::Util.close_fused!(fused_3)
    assert_equal(0, taken)
  end
end

class OpenAI::Test::UtilContentDecodingTest < Minitest::Test
  def test_charset
    cases = {
      "application/json" => Encoding::BINARY,
      "application/json; charset=utf-8" => Encoding::UTF_8,
      "charset=uTf-8 application/json; " => Encoding::UTF_8,
      "charset=UTF-8; application/json; " => Encoding::UTF_8,
      "charset=ISO-8859-1 ;application/json; " => Encoding::ISO_8859_1,
      "charset=EUC-KR ;application/json; " => Encoding::EUC_KR
    }
    text = String.new.force_encoding(Encoding::BINARY)
    cases.each do |content_type, encoding|
      OpenAI::Internal::Util.force_charset!(content_type, text: text)
      assert_equal(encoding, text.encoding)
    end
  end

  # Decode a response body the way a caller would, so the assertion covers the
  # path users actually observe. JSON bodies are parsed and never reach
  # `force_charset!`, so the charset only shapes a raw text or error payload.
  def decoded_body_encoding(content_type)
    OpenAI::Internal::Util
      .decode_content({"content-type" => content_type}, stream: ["body".b])
      .string
      .encoding
  end

  def test_charset_parameter_name_is_case_insensitive
    # Media type parameter names are case-insensitive, so a response labelled
    # `Charset=` has to decode the same as one labelled `charset=`. Matching only
    # the lowercase spelling left the body at `Encoding::BINARY`.
    [
      "text/plain; Charset=utf-8",
      "text/plain; CHARSET=utf-8",
      "text/plain; ChArSeT=\"utf-8\""
    ].each do |content_type|
      assert_equal(Encoding::UTF_8, decoded_body_encoding(content_type), content_type)
    end
  end

  def test_charset_matches_only_a_parameter_named_charset
    # The name has to match in full and at the parameter level: a `charset` suffix
    # of another parameter's name, and a `charset=` inside a quoted value, both
    # belong to a different parameter and must not select the encoding.
    cases = {
      "text/plain; X-CHARSET=ISO-8859-1; charset=utf-8" => Encoding::UTF_8,
      "text/plain; title=\"note; Charset=ISO-8859-1;\"; charset=utf-8" => Encoding::UTF_8,
      "text/plain; title=\"note; charset=ISO-8859-1;\"" => Encoding::BINARY,
      "text/plain; not-charset=ISO-8859-1" => Encoding::BINARY,
      "text/plain; charset=\"UTF-8\"junk" => Encoding::BINARY,
      "text/plain; x=\"\\\"charset=ISO-8859-1\\\"\"; charset=\"UTF-8\"" => Encoding::UTF_8
    }

    cases.each do |content_type, encoding|
      assert_equal(encoding, decoded_body_encoding(content_type), content_type)
    end
  end

  def test_quoted_charset
    text = String.new.force_encoding(Encoding::BINARY)

    OpenAI::Internal::Util.force_charset!("application/json; charset=\"UTF-8\"", text: text)

    assert_equal(Encoding::UTF_8, text.encoding)
  end
end

class OpenAI::Test::UtilSseTest < Minitest::Test
  def test_decode_lines
    cases = {
      %w[] => %w[],
      %W[\n\n] => %W[\n \n],
      %W[\n \n] => %W[\n \n],
      %w[a] => %w[a],
      %W[a\nb] => %W[a\n b],
      %W[a\nb\n] => %W[a\n b\n],
      %W[\na b\n] => %W[\n ab\n],
      %W[\na b\n\n] => %W[\n ab\n \n],
      %W[\na b] => %W[\n ab],
      %W[\u1F62E\u200D\u1F4A8] => %W[\u1F62E\u200D\u1F4A8],
      %W[\u1F62E \u200D \u1F4A8] => %W[\u1F62E\u200D\u1F4A8],
      ["\xf0\x9f".b, "\xa5\xba".b] => ["\xf0\x9f\xa5\xba".b],
      ["\xf0".b, "\x9f".b, "\xa5".b, "\xba".b] => ["\xf0\x9f\xa5\xba".b]
    }
    eols = %W[\n \r \r\n]
    cases.each do |enum, expected|
      eols.each do |eol|
        lines = OpenAI::Internal::Util.decode_lines(enum.map { _1.gsub("\n", eol) })
        assert_equal(expected.map { _1.gsub("\n", eol) }, lines.to_a, "eol=#{JSON.generate(eol)}")
      end
    end
  end

  def test_bare_cr_does_not_wait_for_another_line_break
    source = Enumerator.new do |out|
      out << "first\r"
      out << ""
      out << "second"
      flunk("requested another fragment before yielding the complete line")
    end

    assert_equal("first\r", OpenAI::Internal::Util.decode_lines(source).first)
  end

  def test_fragmented_long_lines_after_bare_cr
    fragments = Array.new(4096, "a" * 512)
    jsonl = ["1\r", "\"", *fragments, "\"\n"]
    data = OpenAI::Internal::Util.decode_content({"content-type" => "application/jsonl"}, stream: jsonl)
    assert_equal([1, fragments.join], data.to_a)

    sse = [":comment\r", "data: ", *fragments, "\r", "", "\n\r\n"]
    events = OpenAI::Internal::Util.decode_content({"content-type" => "text/event-stream"}, stream: sse)
    assert_equal([fragments.join + "\n"], events.map { _1[:data] })
  end

  def test_many_short_lines_in_one_frozen_fragment
    body = ("a\r\nb\rc\n" * 40_000).freeze
    assert_equal(120_000, OpenAI::Internal::Util.decode_lines([body]).count)
  end

  def test_mixed_decode_lines
    cases = {
      %w[] => %w[],
      %W[\r\r] => %W[\r \r],
      %W[\r \r] => %W[\r \r],
      %W[\r\r\r] => %W[\r \r \r],
      %W[\r\r \r] => %W[\r \r \r],
      %W[\r \n] => %W[\r\n],
      %W[\r\r\n] => %W[\r \r\n],
      %W[\n\r] => %W[\n \r],
      ["A\rB\n"] => ["A\r", "B\n"],
      ["A\r", "B\n"] => ["A\r", "B\n"],
      ["A\rB", "\n"] => ["A\r", "B\n"],
      ["A\r", "\nB\n"] => ["A\r\n", "B\n"]
    }
    cases.each do |enum, expected|
      lines = OpenAI::Internal::Util.decode_lines(enum)
      assert_equal(expected, lines.to_a)
    end
  end

  def test_decode_sse
    cases = {
      "empty input" => {
        [] => []
      },
      "single data event" => {
        [
          "data: hello world\n",
          "\n"
        ] => [
          {data: "hello world\n"}
        ]
      },
      "multiple data lines" => {
        [
          "data: line 1\n",
          "data: line 2\n",
          "\n"
        ] => [
          {data: "line 1\nline 2\n"}
        ]
      },
      "complete event" => {
        [
          "id: 123\n",
          "event: update\n",
          "data: hello world\n",
          "retry: 5000\n",
          "\n"
        ] => [
          {
            event: "update",
            id: "123",
            data: "hello world\n",
            retry: 5000
          }
        ]
      },
      "multiple events" => {
        [
          "event: update\n",
          "data: first\n",
          "\n",
          "event: message\n",
          "data: second\n",
          "\n"
        ] => [
          {event: "update", data: "first\n"},
          {event: "message", data: "second\n"}
        ]
      },
      "comments" => {
        [
          ": this is a comment\n",
          "data: actual data\n",
          "\n"
        ] => [
          {data: "actual data\n"}
        ]
      },
      "invalid retry" => {
        [
          "retry: not a number\n",
          "data: hello\n",
          "\n"
        ] => [
          {data: "hello\n"}
        ]
      },
      "invalid id with null" => {
        [
          "id: bad\0id\n",
          "data: hello\n",
          "\n"
        ] => [
          {data: "hello\n"}
        ]
      },
      "leading space in value" => {
        [
          "data: hello world\n",
          "data:  leading space\n",
          "\n"
        ] => [
          {data: "hello world\n leading space\n"}
        ]
      },
      "no final newline" => {
        [
          "data: hello\n",
          "id: 1"
        ] => [
          {data: "hello\n", id: "1"}
        ]
      },
      "multiple empty lines" => {
        [
          "data: first\n",
          "\n",
          "\n",
          "data: second\n",
          "\n"
        ] => [
          {data: "first\n"},
          {data: "second\n"}
        ]
      },
      "valueless data line" => {
        [
          "data: line 1\n",
          "data\n",
          "data: line 2\n",
          "\n"
        ] => [
          {data: "line 1\n\nline 2\n"}
        ]
      },
      "valueless event and id lines" => {
        [
          "event\n",
          "id\n",
          "data: hello\n",
          "\n"
        ] => [
          {event: "", id: "", data: "hello\n"}
        ]
      },
      "valueless retry line is ignored" => {
        [
          "retry\n",
          "data: hello\n",
          "\n"
        ] => [
          {data: "hello\n"}
        ]
      },
      "multibyte unicode" => {
        [
          "data: \u1F62E\u200D\u1F4A8\n"
        ] => [
          {data: "\u1F62E\u200D\u1F4A8\n"}
        ]
      }
    }

    cases.each do |name, test_cases|
      test_cases.each do |input, expected|
        actual = OpenAI::Internal::Util.decode_sse(input).map(&:compact)
        assert_equal(expected, actual, name)
      end
    end
  end
end
