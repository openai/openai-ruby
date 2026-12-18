# frozen_string_literal: true

require_relative "../../../models/responses/response"
require_relative "../../structured_output/response_parser"
require_relative "request_input_media"
require_relative "returned_input_audio"
require_relative "timing"
require_relative "video"

module OpenAI
  module Internal
    # Compact uses the same tool schemas as create, without parsing tool calls in the result.
    # @api private
    module CompactRequest
      def dump_request(params)
        body, options = super
        OpenAI::Helpers::StructuredOutput::ResponseParser.get_models(body)
        [body, options]
      end
    end
  end

  module Models
    Beta::ResponseCompactParams.extend(Internal::CompactRequest)
    Responses::ResponseCompactParams.extend(Internal::CompactRequest)

    module Responses
      class ResponseCreateParams
        # The transport replaces the entire input array. Use that same input
        # when create and stream choose their local argument parsers.
        # @api private
        def self.dump_request(params)
          body, options = super
          extra = options&.[](:extra_body)
          if extra.is_a?(Hash) && (extra.key?(:input) || extra.key?("input"))
            body = OpenAI::Internal::Transport::RequestBodyMerge.merge(body, extra.slice(:input, "input"))
          end

          [body, options]
        end
      end

      class Response
        # Convenience property that aggregates all `output_text` items from the `output` list.
        #
        # If no `output_text` content blocks exist, then an empty string is returned.
        #
        # @return [String]
        def output_text
          texts = []

          output.each do |item|
            next unless item.is_a?(OpenAI::Models::Responses::ResponseOutputMessage)

            item.content.each do |content|
              next unless content.is_a?(OpenAI::Models::Responses::ResponseOutputText)

              texts << content.text
            end
          end

          # Like join, return a fresh mutable string. CRuby can share the bytes
          # of a single large text block until either string is written to.
          return String.new(texts.first) if texts.length == 1 && texts.first.instance_of?(String)

          texts.join
        end
      end
    end
  end
end
