# frozen_string_literal: true

require "open3"
require "tempfile"

require_relative "test_helper"

class OpenAI::Test::HashSorbetCompatibilityTest < Minitest::Test
  extend Minitest::Serial

  def test_mixed_media_messages_and_replayed_timing_and_video_items
    source = File.read(File.expand_path("../fixtures/rbs_compatibility/responses_media_valid.rb.txt", __dir__))
    stdout, stderr, status = typecheck(source)
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_retrieved_file_search_filter_numbers
    source = File.read(File.expand_path("../fixtures/rbs_compatibility/file_search_filters_valid.rb.txt", __dir__))
    stdout, stderr, status = typecheck(source)
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_replay_compacted_tool_updates
    source = File.read(File.expand_path("../fixtures/rbs_compatibility/compacted_tool_updates_valid.rb.txt", __dir__))
    stdout, stderr, status = typecheck(source)
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_tool_update_hash_readers
    %w[OpenAI::Responses:: OpenAI::Beta::Beta].each do |prefix|
      stdout, stderr, status = typecheck(
        <<~RUBY
          # typed: strict
          params = #{prefix}ResponseConfigurationUpdateItemParam.new(
            tools: {add: [{definition: {type: :function, name: "lookup"}}]}
          )
          tools = params.tools
          tools.fetch(:add) if tools.is_a?(Hash)
          params.tools = {replace: []}
          replacement = params.tools
          replacement.fetch(:replace) if replacement.is_a?(Hash)
          #{prefix}ResponseConfigurationUpdateItemParam.new(**params.to_hash)

          item = #{prefix}ResponseConfigurationUpdateItem.new(id: "cu_replaced", tools: {add: []})
          initial = item.tools
          initial.fetch(:add) if initial.is_a?(Hash)
          #{prefix}ResponseConfigurationUpdateItem.new(**item.to_hash)
          item.tools = {replace: []}
          assigned = item.tools
          assigned.fetch(:replace) if assigned.is_a?(Hash)

          reference_entry = #{prefix}ToolReferenceEntry.new(reference: {type: :function, name: "lookup"})
          reference = reference_entry.reference
          puts(reference.is_a?(Hash) ? reference.fetch(:type) : reference.type)
          #{prefix}ToolReferenceEntry.new(**reference_entry.to_hash)

          definition_entry = #{prefix}ToolDefinitionEntry.new(definition: {type: :function, name: "lookup"})
          definition = definition_entry.definition
          puts(definition.is_a?(Hash) ? definition.fetch(:type) : definition.type)
          #{prefix}ToolDefinitionEntry.new(**definition_entry.to_hash)
        RUBY
      )
      assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
    end
  end

  def test_optional_tool_update_fields_and_keyword_splats
    %w[OpenAI::Responses:: OpenAI::Beta::Beta].each do |prefix|
      source = <<~RUBY
        # typed: strict
        item = #{prefix}ResponseConfigurationUpdateItem.new(id: "cu_text", text: {format_: {type: :text}})
        #{prefix}ResponseConfigurationUpdateItem.new(**item.to_hash)
        update = #{prefix}IncrementalToolUpdate.new(add: [{definition: {type: :function, name: "lookup"}}])
        #{prefix}IncrementalToolUpdate.new(**update)
        #{prefix}IncrementalToolUpdate.new(**update.to_hash)
        update.add&.each { |entry| entry.fetch(:definition) if entry.is_a?(Hash) }
        update.remove = [{type: :function, name: "lookup"}, #{prefix}CustomToolReference.new(name: "translate")]
        update.remove&.each do |reference|
          puts(reference.is_a?(Hash) ? reference.fetch(:type) : reference.type)
        end
        replacement = #{prefix}ReplaceToolUpdate.new(replace: [{definition: {type: :function, name: "search"}}])
        replacement.replace.each { |entry| entry.fetch(:definition) if entry.is_a?(Hash) }
      RUBY
      stdout, stderr, status = typecheck(source)
      assert_predicate(status, :success?, "#{stdout}\n#{stderr}")

      stdout, stderr, status = typecheck(source.sub("remove&.each", "remove.each"))
      refute_predicate(status, :success?, "#{stdout}\n#{stderr}")
      assert_includes("#{stdout}\n#{stderr}", "NilClass")
    end
  end

  def test_returned_message_readers_preserve_symbol_types
    stdout, stderr, status = typecheck(
      <<~RUBY
        # typed: strict
        extend T::Sig
        sig {params(message: OpenAI::Responses::ResponseInputMessageItem, beta: OpenAI::Beta::BetaResponseInputMessageItem).void}
        def check_readers(message, beta)
          T.let(message.role, Symbol)
          T.let(message.status, T.nilable(Symbol))
          T.let(beta.role, Symbol)
          T.let(beta.status, T.nilable(Symbol))
        end
      RUBY
    )
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_typed_live_decision_item_reader
    stdout, stderr, status = typecheck(
      <<~RUBY
        # typed: strict
        extend T::Sig
        sig {params(item: OpenAI::Live::DecisionUserMessage).void}
        def check_item(item)
          event = OpenAI::Live::DecisionItemCreateEvent.new(item: item)
          event.item.type
        end
      RUBY
    )
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_request_parameter_keyword_splat
    stdout, stderr, status = typecheck(
      <<~RUBY
        # typed: strict
        client = OpenAI::Client.new(api_key: "synthetic-key")
        params = OpenAI::Models::Chat::CompletionCreateParams.new(
          messages: [OpenAI::Models::ChatCompletionUserMessageParam.new(content: "Synthetic")],
          model: "gpt-4"
        )
        client.chat.completions.create(**params)
      RUBY
    )
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_response_model_constructor_keyword_splat
    stdout, stderr, status = typecheck(
      <<~RUBY
        # typed: strict
        item = OpenAI::Responses::ResponseOutputItem::ImageGenerationCall.new(
          id: "img_synthetic", status: :failed, result: nil
        )
        OpenAI::Responses::ResponseOutputItem::ImageGenerationCall.new(**item)
      RUBY
    )
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")
  end

  def test_required_field_types_remain_checked
    stdout, stderr, status = typecheck(
      <<~RUBY
        # typed: strict
        OpenAI::Responses::ResponseOutputItem::ImageGenerationCall.new(
          id: 123, status: :failed, result: nil
        )
      RUBY
    )
    refute_predicate(status, :success?, "#{stdout}\n#{stderr}")
    assert_includes("#{stdout}\n#{stderr}", "argument `id`")
  end

  def test_image_size_reader_and_raw_hash_support_different_operations
    source = <<~RUBY
      # typed: strict
      class ImageSizeConsumer
        extend T::Sig
        sig { params(size: T.any(String, Symbol), fields: T.untyped).returns(Integer) }
        def self.raw_length(size:, **fields)
          size.to_s.bytesize
        end

        sig { params(event: OpenAI::ImageGenCompletedEvent).returns(Integer) }
        def self.length(event)
          event.size = :auto
          event.size.bytesize + raw_length(**event.to_hash)
        end
      end
    RUBY
    stdout, stderr, status = typecheck(source)
    assert_predicate(status, :success?, "#{stdout}\n#{stderr}")

    stdout, stderr, status = typecheck(source.sub("T.any(String, Symbol)", "String"))
    refute_predicate(status, :success?, "#{stdout}\n#{stderr}")
    assert_includes("#{stdout}\n#{stderr}", "argument `size`")
    assert_includes("#{stdout}\n#{stderr}", "Symbol")
  end

  private def typecheck(source)
    root = File.expand_path("../..", __dir__)
    Tempfile.create(["hash-sorbet-compatibility", ".rb"]) do |file|
      file.write(source)
      file.flush
      Open3.capture3({"SRB_SKIP_GEM_RBIS" => "1"}, "srb", "typecheck", file.path, chdir: root)
    end
  end
end
