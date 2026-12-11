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

      def self.items(input, list, message, video_read)
        array(input, list)
        fallback(list.item_type) do |value|
          next unless value.is_a?(Hash)

          type = value[:type] || value["type"]
          next video_read if type.to_s == "video_read_call"
          next unless type.nil? || type.to_s == "message"

          message if (value[:role] || value["role"]).to_s == "user"
        end
      end

      def self.parts(union, url, file)
        fallback(union) do |value|
          next unless value.is_a?(Hash) && (value[:type] || value["type"]).to_s == "input_audio"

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
      Internal::RequestInputMedia.items(input, input::ResponseMediaInputItemArray, ResponseMediaUserMessage, read)
      # Compact has a separate list wrapper but shares the item union with create.
      Internal::RequestInputMedia.array(compact, compact::ResponseMediaInputItemArray)
      Internal::RequestInputMedia.items(
        event,
        event::ResponseWebsocketInputItemArray,
        ResponseWebsocketUserMessage,
        read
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
      Internal::RequestInputMedia.items(
        input,
        input::BetaResponseMediaInputItemArray,
        BetaResponseMediaUserMessage,
        read
      )
      Internal::RequestInputMedia.array(compact, compact::BetaResponseMediaInputItemArray)
      Internal::RequestInputMedia.items(
        event,
        event::BetaResponseWebsocketInputItemArray,
        BetaResponseWebsocketUserMessage,
        read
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
