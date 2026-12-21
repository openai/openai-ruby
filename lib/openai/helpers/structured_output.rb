# frozen_string_literal: true

module OpenAI
  module Helpers
    # Helpers for the structured output API.
    #
    # see https://platform.openai.com/docs/guides/structured-outputs
    # see https://json-schema.org
    #
    # Based on the DSL in {OpenAI::Internal::Type}, but currently only support the limited subset of JSON schema types used in structured output APIs.
    #
    # Supported types: {NilClass} {String} {Symbol} {Integer} {Float} {OpenAI::Boolean}, {OpenAI::EnumOf}, {OpenAI::UnionOf}, {OpenAI::ArrayOf}, {OpenAI::BaseModel}
    module StructuredOutput
      # Carries a visible format update's local parser without adding a wire field.
      # A nil model means the update explicitly cleared typed parsing.
      # @api private
      module RequestWithFormatUpdate
        attr_accessor :text_model
      end

      # Keep the local converter on the copied function, outside the wire JSON.
      # @api private
      module FunctionWithModel
        attr_accessor :parameters_model

        def self.prepare!(function, model)
          name_key = function.key?("name") ? "name" : :name
          params_key = function.key?("parameters") ? "parameters" : :parameters
          name = function[name_key] ||= model.name.split("::").last
          function[params_key] = if model.respond_to?(:to_json_schema)
            model.to_json_schema
          else
            JsonSchemaConverter.to_json_schema(model)
          end

          name
        end
      end

      private_constant :RequestWithFormatUpdate, :FunctionWithModel

      # Prepare tool and schema fields after the SDK has copied the request or event.
      #
      # @api private
      def self.prepare_configuration_updates!(request)
        prepare_preview_tools!(request)
        data_source = request[:data_source] || request["data_source"]
        if data_source.is_a?(Hash) && (data_source[:type] || data_source["type"]).to_s == "responses"
          prepare_preview_tools!(data_source[:sampling_params] || data_source["sampling_params"])
        end

        input = request[:input] || request["input"]
        items = request[:items] || request["items"]
        if input.is_a?(Array)
          input.each do |item|
            prepare_configuration_update!(item) do |model|
              request.extend(RequestWithFormatUpdate) unless request.is_a?(RequestWithFormatUpdate)
              request.text_model = model
            end
          end
        end

        items.each { |item| prepare_configuration_update!(item) } if items.is_a?(Array)
        prepare_configuration_update!(request[:item] || request["item"])
        request
      end

      def self.prepare_configuration_update!(item)
        return unless item.is_a?(Hash)
        case (item[:type] || item["type"]).to_s
        when "additional_tools", "tool_search_output"
          prepare_preview_tools!(item)
          return
        when "configuration_update"
          # Continue with the configuration update below.
        else
          return
        end

        prepare_tool_update!(item[:tools] || item["tools"])
        text = item[:text] || item["text"]
        return unless text.is_a?(Hash)
        unless text.key?(:format) || text.key?("format")
          key = text.key?(:format_) ? :format_ : "format_"
          text[:format] = text.delete(key) if text.key?(key)
        end

        format = text[:format] || text["format"]
        return unless format.is_a?(Hash)
        type = format[:type] || format["type"]
        model = nil
        if type == :json_schema || type == "json_schema"
          key = format.key?(:schema) ? :schema : "schema"
          schema = format[key]
          if schema.is_a?(JsonSchemaConverter)
            model = schema
            format[key] = JsonSchemaConverter.to_json_schema(schema)
          end
        end

        yield model if block_given?
      end

      def self.prepare_tool_update!(changes)
        return unless changes.is_a?(Hash)
        entries = changes[:add] || changes["add"] || changes[:replace] || changes["replace"]
        return unless entries.is_a?(Array)

        entries.each do |entry|
          next unless entry.is_a?(Hash)
          definition = entry[:definition] || entry["definition"]
          next unless definition.is_a?(Hash)
          if (definition[:type] || definition["type"]).to_s == "namespace"
            members = definition[:tools] || definition["tools"]
            members.each { |member| prepare_inline_tool!(member) } if members.is_a?(Array)
          else
            prepare_inline_tool!(definition)
          end
        end
      end

      def self.prepare_inline_tool!(tool)
        return unless tool.is_a?(Hash)

        omit_preview_search_content_types!(tool)

        case (tool[:type] || tool["type"]).to_s
        when "custom"
          # deep_to_h uses Ruby's format_ accessor for the wire field format.
          [:format_, "format_"].each do |key|
            next unless tool.key?(key)
            format = tool.delete(key)
            tool[:format] = format unless tool.key?(:format) || tool.key?("format")
          end

        when "function"
          model = tool[:parameters] || tool["parameters"]
          return unless model.is_a?(JsonSchemaConverter)

          if defined?(SorbetAdapter) && model.is_a?(SorbetAdapter)
            raise ArgumentError, "Sorbet structured-output function tools are not supported"
          end

          tool.extend(FunctionWithModel).parameters_model = model
          FunctionWithModel.prepare!(tool, model)
        end
      end

      def self.prepare_preview_tools!(container)
        return unless container.is_a?(Hash)

        tools = container[:tools] || container["tools"]
        tools.each { |tool| omit_preview_search_content_types!(tool) } if tools.is_a?(Array)
      end

      def self.omit_preview_search_content_types!(tool)
        return unless tool.is_a?(Hash)

        case (tool[:type] || tool["type"]).to_s
        when "web_search_preview", "web_search_preview_2025_03_11"
          tool.delete(:search_content_types)
          tool.delete("search_content_types")
        end
      end

      private_class_method(
        :prepare_configuration_update!,
        :prepare_tool_update!,
        :prepare_inline_tool!,
        :prepare_preview_tools!,
        :omit_preview_search_content_types!
      )
    end
  end
end
