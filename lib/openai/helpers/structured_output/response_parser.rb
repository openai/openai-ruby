# frozen_string_literal: true

module OpenAI
  module Helpers
    module StructuredOutput
      # Request preparation and response coercion for the Responses API.
      #
      # @api private
      module ResponseParser
        # Responses may omit the conversation ID. Keep the request's history
        # flag with the local converters, outside the wire body.
        class StoredToolModels < Hash
        end

        private_constant :StoredToolModels

        # Post-processes raw API responses to parse and coerce structured outputs into typed Ruby objects.
        #
        # @api private
        #
        # @param raw [Hash] The raw API response hash that will be mutated with parsed data
        # @param model [JsonSchemaConverter, nil] The converter for structured text output
        # @param tool_models [Hash<String, JsonSchemaConverter>] Tool names and their converters
        # @return [Hash] The same response with typed values in its :parsed fields
        def self.parse!(raw, model, tool_models)
          if model.is_a?(OpenAI::StructuredOutput::JsonSchemaConverter)
            raw[:output]
              &.flat_map do |output|
                next [] unless output[:type] == "message"
                output[:content].to_a
              end
              &.each do |content|
                next unless content[:type] == "output_text"
                begin
                  parsed = OpenAI::Internal::Util.parse_response_json(content.fetch(:text))
                rescue JSON::ParserError => e
                  parsed = e
                end

                coerced = OpenAI::Internal::Type::Converter.coerce_structured(model, parsed)
                content.store(:parsed, coerced)
              end
          end

          raw[:output]&.each do |output|
            next unless output[:type] == "function_call"
            next if output[:namespace]
            name = output.fetch(:name)
            next if (model = tool_models[name]).nil?
            if tool_models.is_a?(StoredToolModels)
              next unless matching_function_schema?(raw[:tools], name, model)
            end

            begin
              parsed = OpenAI::Internal::Util.parse_response_json(output.fetch(:arguments))
            rescue JSON::ParserError => e
              parsed = e
            end

            coerced = OpenAI::Internal::Type::Converter.coerce_structured(model, parsed)
            output.store(:parsed, coerced)
          end

          raw
        end

        # Extracts structured output models and replaces request values with JSON Schema.
        #
        # @api private
        #
        # @param parsed [Hash] Request parameters to update in place
        # @return [Array<(JsonSchemaConverter|nil, Hash)>] Text model and named tool models
        def self.get_models(parsed)
          model = nil
          stored = tool_field(parsed, :conversation) || tool_field(parsed, :previous_response_id)
          tool_models = stored ? StoredToolModels.new : {}

          case parsed
          in {text: OpenAI::StructuredOutput::JsonSchemaConverter => model}
            parsed.update(
              text: {
                format: {
                  type: :json_schema,
                  strict: true,
                  name: model.name.split("::").last,
                  schema: model.to_json_schema
                }
              }
            )
          in {text: {format: OpenAI::StructuredOutput::JsonSchemaConverter => model}}
            parsed.fetch(:text).update(
              format: {
                type: :json_schema,
                strict: true,
                name: model.name.split("::").last,
                schema: model.to_json_schema
              }
            )
          in {
              text: {
                  format: {
                      type: :json_schema | "json_schema",
                      schema: OpenAI::StructuredOutput::JsonSchemaConverter => model
                    }
                }
            }
            parsed.dig(:text, :format).store(:schema, model.to_json_schema)
          else
          end

          case parsed
          in {tools: Array => tools}
            mapped = tools.map do |tool|
              case tool
              in OpenAI::StructuredOutput::JsonSchemaConverter
                name = tool.name.split("::").last
                tool_models.store(name, tool)
                {
                  type: :function,
                  strict: true,
                  name: name,
                  parameters: tool.to_json_schema
                }
              in {type: :function | "function", parameters: OpenAI::StructuredOutput::JsonSchemaConverter => params}
                name = FunctionWithModel.prepare!(tool.fetch(:function, tool), params)
                tool_models.store(name, params)
                tool
              in {type: _, function: {parameters: OpenAI::StructuredOutput::JsonSchemaConverter => params, **}}
                name = tool[:function][:name] || params.name.split("::").last
                tool_models.store(name, params)
                tool[:function][:parameters] = params.to_json_schema
                tool
              in {type: _, function: Hash => func}
                params = func[:parameters]
                # rubyfmt 0.14.1 corrupts a long guarded `in` clause into `in if`.
                # Keep the same guard in the existing handwritten branch instead.
                next tool unless params.is_a?(Class) && params < OpenAI::Internal::Type::BaseModel
                name = func[:name] || params.name.split("::").last
                tool_models.store(name, params)
                func[:parameters] = params.to_json_schema
                tool
              else
                tool
              end
            end

            tools.replace(mapped)
          else
          end

          apply_tool_updates!(parsed[:input] || parsed["input"], tool_models)
          model = parsed.text_model if parsed.is_a?(RequestWithFormatUpdate)
          [model, tool_models]
        end

        # A reference can restore a disabled function. A new definition supersedes
        # its local converter, even if a later update references the same name.
        def self.apply_tool_updates!(input, active)
          return unless input.is_a?(Array)

          known = nil
          input.each do |item|
            next unless tool_field(item, :type).to_s == "configuration_update"
            changes = tool_field(item, :tools)
            next unless changes.is_a?(Hash)

            known ||= active.dup
            replacement = tool_field(changes, :replace)
            active.clear if replacement.is_a?(Array)
            removed = tool_field(changes, :remove)
            if removed.is_a?(Array)
              removed.each { |ref| active.delete(tool_field(ref, :name)) if unqualified_function?(ref) }
            end

            entries = replacement || tool_field(changes, :add)
            next unless entries.is_a?(Array)
            entries.each do |entry|
              definition = tool_field(entry, :definition)
              tool = definition || tool_field(entry, :reference)
              next unless unqualified_function?(tool)

              name = tool_field(tool, :name)
              if definition.is_a?(FunctionWithModel)
                known[name] = active[name] = definition.parameters_model
              elsif definition
                known.delete(name)
                active.delete(name)
              elsif known.key?(name)
                active[name] = known.fetch(name)
              end
            end
          end
        end

        # Stored input can redefine a function before the visible request.
        # Only use a local model if it matches the active schema after replay.
        def self.matching_function_schema?(tools, name, model)
          return false unless tools.is_a?(Array)
          tool = tools.find { |candidate| unqualified_function?(candidate) && tool_field(candidate, :name) == name }
          return false unless tool

          schema = model.respond_to?(:to_json_schema) ? model.to_json_schema : JsonSchemaConverter.to_json_schema(model)
          tool_field(tool, :parameters) == OpenAI::Internal::Util.parse_response_json(JSON.generate(schema))
        end

        def self.unqualified_function?(tool)
          tool_field(tool, :type).to_s == "function" && !tool_field(tool, :namespace)
        end

        def self.tool_field(value, key)
          value[key] || value[key.to_s] if value.is_a?(Hash)
        end

        # Extracts retrieval-local structured-output hints without mutating caller-owned values.
        #
        # @api private
        #
        # @param parsed [Hash] Dumped retrieval parameters containing local text/tool hints
        # @return [Array<(JsonSchemaConverter|nil, Hash)>] Text model and named tool models
        def self.get_retrieval_models(parsed)
          get_models(duplicate_retrieval_params(parsed.slice(:text, :tools)))
        end

        # Parses retrieval output only when status and payload shape indicate it is complete.
        #
        # @api private
        #
        # @param raw [Hash] The raw retrieved response hash that will be mutated with parsed data
        # @param model [JsonSchemaConverter, nil] The converter for structured text output
        # @param tool_models [Hash<String, JsonSchemaConverter>] Tool names and their converters
        # @return [Hash] The same response with typed values in its :parsed fields when ready
        def self.parse_retrieved!(raw, model, tool_models)
          staged = {}.compare_by_identity
          return raw unless retrieval_complete?(raw, model, tool_models, staged)

          parse!(raw.merge(output: parsable_output(raw, staged)), model, tool_models)
          staged.each_value do |target, converter, parsed|
            target.store(:parsed, OpenAI::Internal::Type::Converter.coerce_structured(converter, parsed))
          end

          raw
        end

        def self.retrieval_complete?(raw, model, tool_models, staged)
          return false unless [nil, "completed"].include?(raw[:status])

          raw[:output].to_a.none? do |output|
            case output[:type]
            when "message"
              model && unfinished_message?(output, model, staged, response_status: raw[:status])
            when "function_call"
              unfinished_function_call?(output, tool_models, staged, response_status: raw[:status])
            else
              false
            end
          end
        end

        def self.unfinished_message?(output, model, staged, response_status:)
          return true if pending_status?(output[:status])
          return false unless response_status.nil? && output[:status].nil?

          output[:content].to_a.any? do |content|
            next false unless content[:type] == "output_text"
            next true unless content.key?(:text)

            ready, parsed = prepare_value(content[:text])
            staged.store(content, [content, model, parsed]) if ready
            !ready
          end
        end

        def self.unfinished_function_call?(output, tool_models, staged, response_status:)
          return false if tool_models.empty? || output[:namespace]
          return false unless output.key?(:name)
          return false unless tool_models.key?(output[:name])
          return true if pending_status?(output[:status])
          return false unless response_status.nil? && output[:status].nil?
          return true unless output.key?(:arguments)

          model = tool_models.fetch(output[:name])
          ready, parsed = prepare_value(output[:arguments])
          staged.store(output, [output, model, parsed]) if ready
          !ready
        end

        def self.pending_status?(status)
          ["queued", "in_progress", "incomplete"].include?(status)
        end

        def self.prepare_value(value)
          [true, JSON.parse(value, symbolize_names: true)]
        rescue JSON::ParserError, TypeError
          [false, nil]
        end

        def self.parsable_output(raw, staged)
          raw[:output].to_a.filter_map do |output|
            next if output[:type] == "function_call" && (!output.key?(:name) || staged.key?(output))
            next output unless output[:type] == "message"

            content = output[:content].to_a.reject { |item| staged.key?(item) }
            output.merge(content: content)
          end
        end

        def self.duplicate_retrieval_params(value)
          case value
          when Array
            value.map { |item| duplicate_retrieval_params(item) }
          when Hash
            value.to_h do |key, item|
              normalized_key = key.is_a?(String) ? key.to_sym : key
              normalized_key = :format if normalized_key == :format_
              normalized_item = duplicate_retrieval_params(item)
              if normalized_key == :type && ["function", "json_schema"].include?(normalized_item)
                normalized_item = normalized_item.to_sym
              end

              [normalized_key, normalized_item]
            end
          else
            value
          end
        end

        private_class_method(
          :apply_tool_updates!,
          :duplicate_retrieval_params,
          :matching_function_schema?,
          :tool_field,
          :unqualified_function?,
          :parsable_output,
          :pending_status?,
          :prepare_value,
          :retrieval_complete?,
          :unfinished_function_call?,
          :unfinished_message?
        )
      end
    end
  end
end
