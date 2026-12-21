# frozen_string_literal: true

module OpenAI
  module Internal
    # Plain hashes do not match model variants via ===. Select the media models
    # that own wire aliases so dumping and WebSocket key validation agree.
    # @api private
    module RequestInputMedia
      def self.fallback(union, &select)
        union.define_singleton_method(:variant_for_dump) do |value|
          super(value) || select.call(value)
        end
      end

      def self.array(union, items)
        fallback(union) { |value| items if value.is_a?(Array) }
      end

      # Calling to_s on a nested array or hash recursively renders its contents.
      def self.discriminator(data, key = :type)
        value = data[key] || data[key.name]
        value.is_a?(Symbol) ? value.name : value
      end

      # A typed part can omit its constant discriminator from the stored data.
      def self.typed_audio?(part)
        part.is_a?(OpenAI::Internal::Type::BaseModel) && part.class.known_fields.dig(:type, :const) == :input_audio
      end

      # Indifferent hashes can answer true for both spellings of one key.
      def self.format_key(data)
        keys = data.keys & [:format_, "format_", :format, "format"]
        raise ArgumentError, "Duplicate format in tool audio" if keys.length > 1

        keys.first
      end

      def self.tool_output(model, items)
        array(model::Output, items)
        # Both aliases serialize as caller. Check stored keys before either can overwrite the other.
        model.define_singleton_method(:dump) do |value, state:|
          data = OpenAI::Internal::Util.coerce_hash(value)
          if data.is_a?(Hash) && (data.keys & [:caller, "caller", :caller_, "caller_"]).length > 1
            raise ArgumentError, "Duplicate caller in tool output"
          end

          super(data, state: state)
        end

        # File and URL models bypass ResponseToolAudio.dump. Check the keys
        # before dispatch, keeping the model's own serializer for nested fields.
        items.item_type.define_singleton_method(:dump) do |value, state:|
          RequestInputMedia.format_key(value.to_h) if RequestInputMedia.typed_audio?(value)
          super(value, state: state)
        end
      end

      def self.items(input, list, message, video_read, results)
        array(input, list)
        fallback(list.item_type) do |value|
          next unless value.is_a?(Hash)

          type = discriminator(value)
          next video_read if type == "video_read_call"
          if type.is_a?(String) && (result = results[type])
            output = value[:output] || value["output"]
            next unless output.is_a?(Array)

            has_audio = output.any? do |part|
              typed_audio?(part) || (part.is_a?(Hash) && discriminator(part) == "input_audio")
            end

            next result if has_audio
          end

          next unless type.nil? || type == "message"

          message if discriminator(value, :role) == "user"
        end
      end

      # Dump at the model boundary so typed parts and hashes follow the same
      # path, including typed parts nested in otherwise untyped tool outputs.
      def self.tool_audio(model)
        model.define_singleton_method(:dump) do |value, state:|
          data = value.is_a?(OpenAI::Internal::Type::BaseModel) ? value.to_h : value
          if data.is_a?(Hash) && (key = RequestInputMedia.format_key(data))
            value = data.dup
            format = value.delete(key)
            # Typed PCM formats supply their implicit audio/pcm discriminator when dumped.
            format = format.class.dump(format, state: state) if format.is_a?(OpenAI::Internal::Type::BaseModel)
            value[:format_] = format
          end

          super(value, state: state)
        end
      end

      def self.parts(union, url, file)
        fallback(union) do |value|
          next unless value.is_a?(Hash) && discriminator(value) == "input_audio"

          has_url = value.key?(:audio_url) || value.key?("audio_url")
          has_file = value.key?(:file_id) || value.key?("file_id")
          next if has_url == has_file

          has_url ? url : file
        end
      end
    end
  end

  module Models
    module Responses
      input = ResponseCreateParams::Input
      compact = ResponseCompactParams::Input
      event = ResponsesClientEvent::ResponseCreate::Input
      content = ResponseWebsocketUserMessage::Content
      read = ResponseVideoReadCallInput
      results = {
        "function_call_output" => ResponseInputItem::FunctionCallOutput,
        "custom_tool_call_output" => ResponseCustomToolCallOutput
      }
      Internal::RequestInputMedia.tool_output(
        ResponseInputItem::FunctionCallOutput,
        ResponseFunctionCallOutputItemList
      )
      Internal::RequestInputMedia.tool_output(
        ResponseFunctionToolCallOutputItem,
        ResponseFunctionToolCallOutputItem::Output::OutputContentListArray
      )
      Internal::RequestInputMedia.tool_output(
        ResponseCustomToolCallOutput,
        ResponseCustomToolCallOutput::Output::OutputContentListArray
      )
      Internal::RequestInputMedia.tool_audio(ResponseToolAudio)
      Internal::RequestInputMedia.items(
        input,
        input::ResponseMediaInputItemArray,
        ResponseMediaUserMessage,
        read,
        results
      )
      # Compact has a separate list wrapper but shares the item union with create.
      Internal::RequestInputMedia.array(compact, compact::ResponseMediaInputItemArray)
      # Counts use a narrower list. Select it for hashes so tool aliases reach the wire.
      count = InputTokenCountParams::Input
      Internal::RequestInputMedia.array(count, count::ResponseInputItemArray)
      Internal::RequestInputMedia.items(
        event,
        event::ResponseWebsocketInputItemArray,
        ResponseWebsocketUserMessage,
        read,
        results
      )
      Internal::RequestInputMedia.array(content, content::ContentPartsArray)
      Internal::RequestInputMedia.parts(ResponseUserInputContent, ResponseInputAudioURL, ResponseInputAudioFile)
      Internal::RequestInputMedia.parts(content::ContentPart, ResponseInputAudioURL, ResponseInputAudioFile)
    end

    module Beta
      input = ResponseCreateParams::Input
      compact = ResponseCompactParams::Input
      event = BetaResponsesClientEvent::ResponseCreate::Input
      content = BetaResponseWebsocketUserMessage::Content
      read = BetaResponseVideoReadCallInput
      results = {
        "function_call_output" => BetaResponseInputItem::FunctionCallOutput,
        "custom_tool_call_output" => BetaResponseCustomToolCallOutput
      }
      Internal::RequestInputMedia.tool_output(
        BetaResponseInputItem::FunctionCallOutput,
        BetaResponseFunctionCallOutputItemList
      )
      Internal::RequestInputMedia.tool_output(
        BetaResponseFunctionToolCallOutputItem,
        BetaResponseFunctionToolCallOutputItem::Output::OutputContentListArray
      )
      Internal::RequestInputMedia.tool_output(
        BetaResponseCustomToolCallOutput,
        BetaResponseCustomToolCallOutput::Output::OutputContentListArray
      )
      Internal::RequestInputMedia.tool_audio(BetaResponseToolAudio)

      # The stored image model requires detail. Validate outgoing custom tool
      # images against the same request model used for function tool images.
      module BetaResponseCustomToolCallOutput::Output::OutputContentList
        # @api private
        def self.coerce(value, state:)
          return super unless state[:request_only] && value.is_a?(Hash)
          return super unless Internal::RequestInputMedia.discriminator(value) == "input_image"

          Internal::Type::Converter.coerce(BetaResponseInputImageContent, value, state: state)
        end
      end

      Internal::RequestInputMedia.items(
        input,
        input::BetaResponseMediaInputItemArray,
        BetaResponseMediaUserMessage,
        read,
        results
      )
      Internal::RequestInputMedia.array(compact, compact::BetaResponseMediaInputItemArray)
      count = Responses::InputTokenCountParams::Input
      Internal::RequestInputMedia.array(count, count::BetaResponseInputItemArray)
      Internal::RequestInputMedia.items(
        event,
        event::BetaResponseWebsocketInputItemArray,
        BetaResponseWebsocketUserMessage,
        read,
        results
      )
      Internal::RequestInputMedia.array(content, content::ContentPartsArray)
      Internal::RequestInputMedia.parts(
        BetaResponseUserInputContent,
        BetaResponseInputAudioURL,
        BetaResponseInputAudioFile
      )
      Internal::RequestInputMedia.parts(content::ContentPart, BetaResponseInputAudioURL, BetaResponseInputAudioFile)
    end
  end
end
