# frozen_string_literal: true

module OpenAI
  module Internal
    module Type
      # @abstract
      class BaseModel
        extend OpenAI::Internal::Type::Converter
        extend OpenAI::Internal::Util::SorbetRuntimeSupport

        MCP_SECRET_FIELDS = {authorization: true, headers: true, server_url: true}.freeze
        MCP_STDIO_SECRET_FIELDS = {env: true}.freeze
        MCP_TOOL_SECRETS = MCP_SECRET_FIELDS
          .merge(transport: MCP_SECRET_FIELDS.merge(MCP_STDIO_SECRET_FIELDS).freeze)
          .freeze
        DOMAIN_SECRET_FIELDS = {value: true}.freeze

        # These endpoints send only the wrapped value. Cover the wire fields in
        # extra_body while keeping the original wrapper protected there too.
        private_class_method def self.wrapped_body_secrets(field, body)
          override = body.merge(field => body).freeze
          {field => body, :request_options => {extra_body: override}.freeze}.freeze
        end

        # The generated models own the wire fields. This SDK policy governs only
        # diagnostics, including the raw nested hash returned before coercion.
        VAULT_SECRETS = %w[Create Rotate]
          .each_with_object({}) do |action, fields|
            vaults = "OpenAI::Models::Beta::Agents::Vaults"
            auth = "#{vaults}::CredentialAuth#{action}Param"
            endpoint = "#{vaults}::McpOauthTokenEndpointAuth#{action}Param"
            client = {client_secret: true}.freeze
            refresh = {refresh_token: true, token_endpoint_auth: client}.freeze
            credentials = {token: true, secret_value: true, access_token: true, refresh: refresh}.freeze
            fields["#{endpoint}::ClientSecretBasic"] = client
            fields["#{endpoint}::ClientSecretPost"] = client
            fields["#{auth}::McpOauth::Refresh"] = refresh
            %w[McpOauth StaticBearer EnvironmentVariable].each { fields["#{auth}::#{_1}"] = credentials }
            params = action == "Create" ? "CredentialCreateParams" : "CredentialUpdateParams"
            fields["#{vaults}::#{params}"] = {auth: credentials}.freeze
          end
          .freeze

        # Cover both raw request hashes and nested models inspected on their own.
        AGENT_ENVIRONMENT_SECRETS = begin
          command = {command: true}.freeze
          file = {data: true}.freeze
          capability = {source: file}.freeze
          hosted = {env: true, setup_commands: command, files: file, plugins: capability, skills: capability}.freeze
          agent = {default_environment: hosted}.freeze
          target = {environment: hosted}.freeze
          schedule = {target: target}.freeze
          beta = "OpenAI::Models::Beta"
          agents = "#{beta}::Agents"
          session = "#{agents}::SessionCreateParams"
          {
            "#{beta}::AgentCreateParams" => agent,
            "#{beta}::AgentUpdateParams" => agent,
            "#{session}::Agent" => agent,
            session => {agent: agent, environment: hosted}.freeze,
            "#{beta}::AgentCreateParams::DefaultEnvironment::OpenAIHosted" => hosted,
            "#{beta}::AgentUpdateParams::DefaultEnvironment::OpenAIHosted" => hosted,
            "#{session}::Agent::DefaultEnvironment::OpenAIHosted" => hosted,
            "#{beta}::EnvironmentParam::OpenAIHosted" => hosted,
            "#{agents}::EnvironmentCreateParams" => target,
            "#{agents}::EnvironmentCreateParams::Environment" => hosted,
            "#{agents}::Environments::TemplateCreateParams" => hosted,
            "#{agents}::Environments::TemplateUpdateParams" => hosted,
            "#{agents}::Environments::FileCreateParams" => wrapped_body_secrets(:hosted_environment_file_param, file),
            "#{agents}::AutomationCreateParams" => wrapped_body_secrets(:create_automation_params, schedule),
            "#{agents}::AutomationUpdateParams" => schedule,
            "#{agents}::AutomationScheduleParam::Once" => schedule,
            "#{agents}::AutomationScheduleParam::Periodic" => schedule,
            "#{agents}::AutomationTargetParam::NewSession" => target,
            "#{beta}::SetupCommandParam" => command,
            "#{beta}::HostedEnvironmentFileParam::Inline" => file,
            "#{beta}::InlineCapabilitySourceParam" => file,
            "#{beta}::HostedPluginParam" => capability,
            "#{beta}::HostedSkillParam::Inline" => capability
          }.freeze
        end

        # Input and output items can still be raw hashes when diagnostics are rendered.
        TOOL_UPDATE_SECRETS = begin
          mask = {image_url: true}.freeze
          image = {input_image_mask: mask}.freeze
          source = {data: true}.freeze
          skill = {source: source}.freeze
          container = {skills: skill}.freeze
          shell = {environment: container}.freeze
          entry = {definition: MCP_SECRET_FIELDS.merge(image, shell).freeze}.freeze
          changes = {add: entry, replace: entry}.freeze
          update = {tools: changes}.freeze
          request = {input: update}.freeze
          response = {output: update}.freeze
          list = {data: update}.freeze
          event = {item: update}.freeze
          fields = {
            "OpenAI::Models::Responses::ResponseCreateParams" => request,
            "OpenAI::Models::Responses::ResponseCompactParams" => request,
            "OpenAI::Models::Responses::InputTokenCountParams" => request,
            "OpenAI::Models::Responses::ResponseItemList" => list,
            "OpenAI::Models::Beta::ResponseCreateParams" => request,
            "OpenAI::Models::Beta::ResponseCompactParams" => request,
            "OpenAI::Models::Beta::Responses::InputTokenCountParams" => request,
            "OpenAI::Models::Beta::Responses::BetaResponseItemList" => list,
            "OpenAI::Models::Beta::BetaResponseInjectEvent" => request
          }
          %w[OpenAI::Models::Responses:: OpenAI::Models::Beta::Beta].each do |prefix|
            fields["#{prefix}ResponsesClientEvent::ResponseCreate"] = request
            fields["#{prefix}Response"] = response
            fields["#{prefix}CompactedResponse"] = response
            fields["#{prefix}ResponseOutputItemAddedEvent"] = event
            fields["#{prefix}ResponseOutputItemDoneEvent"] = event
            fields["#{prefix}FunctionShellTool"] = shell
            fields["#{prefix}ContainerAuto"] = container
            fields["#{prefix}InlineSkill"] = skill
            fields["#{prefix}InlineSkillSource"] = source
            fields["#{prefix}Tool::Mcp"] = MCP_SECRET_FIELDS
            fields["#{prefix}ToolDefinition::Mcp"] = MCP_SECRET_FIELDS
            fields["#{prefix}ResponseToolSearchOutputItemParam::Tool::Mcp"] = MCP_SECRET_FIELDS
            fields["#{prefix}Tool::ImageGeneration"] = image
            fields["#{prefix}Tool::ImageGeneration::InputImageMask"] = mask
            fields["#{prefix}ToolDefinitionEntry"] = entry
            fields["#{prefix}IncrementalToolUpdate"] = changes
            fields["#{prefix}ReplaceToolUpdate"] = changes
            fields["#{prefix}ResponseConfigurationUpdateItem"] = update
            fields["#{prefix}ResponseConfigurationUpdateItemParam"] = update
          end

          fields.freeze
        end

        DIAGNOSTIC_SECRETS = {
          **VAULT_SECRETS,
          **AGENT_ENVIRONMENT_SECRETS,
          **TOOL_UPDATE_SECRETS,
          "OpenAI::Models::Live::McpTool" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Beta::AgentTool::Mcp" => MCP_TOOL_SECRETS,
          "OpenAI::Models::Beta::AgentToolParam::Mcp" => MCP_TOOL_SECRETS,
          "OpenAI::Models::Beta::McpTransportParam::HTTP" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Beta::McpTransportParam::Stdio" => MCP_STDIO_SECRET_FIELDS,
          "OpenAI::Models::Beta::McpTransport::HTTP" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Realtime::RealtimeResponseCreateMcpTool" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Realtime::RealtimeToolsConfigUnion::Mcp" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Realtime::RealtimeSessionCreateResponse::Tool::McpTool" => MCP_SECRET_FIELDS,
          "OpenAI::Models::Admin::Organization::AdminAPIKeyCreateResponse" => {value: true}.freeze,
          # Receiver URLs can contain credentials in the path or query.
          "OpenAI::Models::Admin::Organization::OrganizationWebhookEndpoint" => {url: true}.freeze,
          "OpenAI::Models::Admin::Organization::OrganizationWebhookEndpointWithSecret" => {url: true}.freeze,
          "OpenAI::Models::Admin::Organization::WebhookCreateParams" => {url: true}.freeze,
          "OpenAI::Models::Admin::Organization::WebhookUpdateParams" => {url: true}.freeze,
          "OpenAI::Models::Admin::Organization::Projects::ServiceAccountCreateResponse" => {
            api_key: {value: true}.freeze
          }.freeze,
          "OpenAI::Models::Admin::Organization::Projects::ServiceAccountCreateResponse::APIKey" => {
            value: true
          }.freeze,
          "OpenAI::Models::Admin::Organization::Projects::ServiceAccounts::APIKeyCreateResponse" => {
            value: true
          }.freeze,
          "OpenAI::Models::Realtime::ClientSecretCreateResponse" => {value: true}.freeze,
          "OpenAI::Models::Realtime::RealtimeTranslationClientSecretCreateResponse" => {value: true}.freeze,
          "OpenAI::Models::Beta::ChatKit::ChatSession" => {client_secret: true}.freeze,
          # Raw upload strings can appear before coercion to FilePart or IO.
          "OpenAI::Models::FileCreateParams" => {file: true}.freeze,
          "OpenAI::Models::Containers::FileCreateParams" => {file: true}.freeze,
          "OpenAI::Models::ContentProvenanceCheckCreateParams" => {file: true}.freeze,
          "OpenAI::Models::Uploads::PartCreateParams" => {data: true}.freeze,
          "OpenAI::Models::ImageCreateVariationParams" => {image: true}.freeze,
          "OpenAI::Models::ImageEditReference" => {image_url: true}.freeze,
          "OpenAI::Models::ImageEditParams" => {
            image: true,
            images: {image_url: true}.freeze,
            markup: true,
            mask: true
          }.freeze,
          "OpenAI::Models::Audio::TranscriptionCreateParams" => {file: true}.freeze,
          "OpenAI::Models::Audio::TranslationCreateParams" => {file: true}.freeze,
          "OpenAI::Models::Audio::VoiceConsentCreateParams" => {recording: true}.freeze,
          "OpenAI::Models::Audio::VoiceCreateParams" => wrapped_body_secrets(:body, {audio_sample: true}.freeze),
          "OpenAI::Models::Audio::VoiceCreateParams::Body::AudioSample" => {audio_sample: true}.freeze,
          "OpenAI::Models::SkillCreateParams" => {files: true}.freeze,
          "OpenAI::Models::Skills::VersionCreateParams" => {files: true}.freeze,
          "OpenAI::Models::Responses::ContainerNetworkPolicyDomainSecret" => DOMAIN_SECRET_FIELDS,
          "OpenAI::Models::Beta::BetaContainerNetworkPolicyDomainSecret" => DOMAIN_SECRET_FIELDS
        }.freeze

        private_constant(
          :VAULT_SECRETS,
          :MCP_SECRET_FIELDS,
          :MCP_TOOL_SECRETS,
          :MCP_STDIO_SECRET_FIELDS,
          :AGENT_ENVIRONMENT_SECRETS,
          :TOOL_UPDATE_SECRETS,
          :DOMAIN_SECRET_FIELDS,
          :DIAGNOSTIC_SECRETS
        )

        class << self
          # @api private
          #
          # Assumes superclass fields are totally defined before fields are accessed /
          # defined on subclasses.
          #
          # @param child [Class<OpenAI::Internal::Type::BaseModel>]
          def inherited(child)
            super
            child.known_fields.replace(known_fields)
          end

          # @api private
          #
          # @return [Hash{Symbol=>Hash{Symbol=>Object}}]
          def known_fields = @known_fields ||= {}

          # @api private
          #
          # @return [Hash{Symbol=>Hash{Symbol=>Object}}]
          def fields(state: nil)
            known_fields.transform_values do |field|
              {
                **field.except(:type_fn),
                type: OpenAI::Internal::Type::Converter.resolve_type(field.fetch(:type_fn), state: state)
              }
            end
          end

          # @api private
          #
          # @param name_sym [Symbol]
          #
          # @param required [Boolean]
          #
          # @param type_info [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class]
          #
          # @param spec [Hash{Symbol=>Object}] .
          #
          #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option spec [Proc] :enum
          #
          #   @option spec [Proc] :union
          #
          #   @option spec [Boolean] :"nil?"
          private def add_field(name_sym, required:, type_info:, spec:)
            meta = OpenAI::Internal::Type::Converter.meta_info(type_info, spec)
            case type_info
            in Proc | OpenAI::Internal::Type::Converter | Class
              info = spec
              type_fn = OpenAI::Internal::Type::Converter.type_info(
                spec.empty? ? type_info : {**spec, union: type_info}
              )
            in Hash
              info = type_info
              type_fn = OpenAI::Internal::Type::Converter.type_info(type_info)
            end

            setter = :"#{name_sym}="
            api_name = info.fetch(:api_name, name_sym)
            nilable = info.fetch(:nil?, false)
            const = required && !nilable ? info.fetch(:const, OpenAI::Internal::OMIT) : OpenAI::Internal::OMIT

            [name_sym, setter].each { undef_method(_1) } if known_fields.key?(name_sym)

            known_fields[name_sym] = {
              mode: @mode,
              api_name: api_name,
              required: required,
              nilable: nilable,
              const: const,
              type_fn: type_fn,
              meta: meta
            }

            define_field_accessors(name_sym, setter, type_fn, nilable, required, const)
          end

          # @api private
          #
          # Give the closures their own scope so they don't keep the original
          # field options and other locals from add_field alive.
          private def define_field_accessors(name_sym, setter, type_fn, nilable, required, const)
            define_method(setter) do |value|
              if nil.equal?(value) && nilable
                @coerced.store(name_sym, true)
                @data.store(name_sym, nil)
              else
                target = type_fn.call
                state = OpenAI::Internal::Type::Converter.new_coerce_state(translate_names: false)
                coerced = OpenAI::Internal::Type::Converter.coerce(target, value, state: state)
                error = @coerced.store(name_sym, state.fetch(:error) || true)
                stored = case [target, error]
                in [OpenAI::Internal::Type::Converter | Symbol, nil]
                  coerced
                else
                  value
                end

                @data.store(name_sym, stored)
              end
            end

            define_method(name_sym) do
              target = type_fn.call

              case @coerced[name_sym]
              in true | false if OpenAI::Internal::Type::Converter === target
                @data.fetch(name_sym)
              in ::StandardError => e
                raise(
                  OpenAI::Errors::ConversionError.new(
                    on: self.class,
                    method: __method__,
                    target: target,
                    value: @data.fetch(name_sym),
                    cause: e
                  ),
                  cause: nil
                )
              else
                Kernel.then do
                  value = @data.fetch(name_sym) { const == OpenAI::Internal::OMIT ? nil : const }
                  if (nilable || !required) && nil.equal?(value)
                    nil
                  elsif (String.equal?(target) || Integer.equal?(target) || Float.equal?(target)) && value.is_a?(target)
                    # Converter returns these unchanged. A getter discards the match counters.
                    value
                  else
                    OpenAI::Internal::Type::Converter.coerce(
                      target,
                      value,
                      state: OpenAI::Internal::Type::Converter.new_coerce_state(translate_names: false)
                    )
                  end

                rescue StandardError => e
                  raise(
                    OpenAI::Errors::ConversionError.new(
                      on: self.class,
                      method: __method__,
                      target: target,
                      value: value,
                      cause: e
                    ),
                    cause: nil
                  )
                end
              end
            end
          end

          # @api private
          #
          # @param name_sym [Symbol]
          #
          # @param type_info [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class]
          #
          # @param spec [Hash{Symbol=>Object}] .
          #
          #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option spec [Proc] :enum
          #
          #   @option spec [Proc] :union
          #
          #   @option spec [Boolean] :"nil?"
          def required(name_sym, type_info, spec = {})
            add_field(name_sym, required: true, type_info: type_info, spec: spec)
          end

          # @api private
          #
          # @param name_sym [Symbol]
          #
          # @param type_info [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class]
          #
          # @param spec [Hash{Symbol=>Object}] .
          #
          #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option spec [Proc] :enum
          #
          #   @option spec [Proc] :union
          #
          #   @option spec [Boolean] :"nil?"
          def optional(name_sym, type_info, spec = {})
            add_field(name_sym, required: false, type_info: type_info, spec: spec)
          end

          # @api private
          #
          # `request_only` attributes not excluded from `.#coerce` when receiving responses
          # even if well behaved servers should not send them
          #
          # @param blk [Proc]
          private def request_only(&blk)
            @mode = :dump
            blk.call
          ensure
            @mode = nil
          end

          # @api private
          #
          # `response_only` attributes are omitted from `.#dump` when making requests
          #
          # @param blk [Proc]
          private def response_only(&blk)
            @mode = :coerce
            blk.call
          ensure
            @mode = nil
          end

          # @api public
          #
          # @param other [Object]
          #
          # @return [Boolean]
          def ==(other)
            other.is_a?(Class) && other <= OpenAI::Internal::Type::BaseModel && other.fields == fields
          end

          # @api public
          #
          # @return [Integer]
          def hash = fields.hash
        end

        # @api public
        #
        # @param other [Object]
        #
        # @return [Boolean]
        def ==(other) = self.class == other.class && @data == other.to_h

        # @api public
        #
        # @return [Integer]
        def hash = [self.class, @data].hash

        # The ID of the API request, returned via the `x-request-id` response
        # header. This is only populated on top-level response objects returned
        # by the client.
        #
        # @api public
        #
        # @return [String, nil]
        def _request_id = @last_response&.request_id

        # Metadata from the HTTP response that produced this model. This is
        # only populated on top-level response objects returned by the client.
        #
        # @api public
        #
        # @return [OpenAI::ResponseMetadata, nil]
        attr_reader :last_response

        # @api private
        #
        # @param response [OpenAI::ResponseMetadata]
        # @return [self]
        def _set_last_response(response)
          @last_response = response
          self
        end

        class << self
          # @api private
          #
          # @param value [OpenAI::Internal::Type::BaseModel, Hash{Object=>Object}, Object]
          #
          # @param state [Hash{Symbol=>Object}] .
          #
          #   @option state [Boolean] :translate_names
          #
          #   @option state [Boolean] :strictness
          #
          #   @option state [Hash{Symbol=>Object}] :exactness
          #
          #   @option state [Class<StandardError>] :error
          #
          #   @option state [Integer] :branched
          #
          # @return [self, Object]
          def coerce(value, state:)
            exactness = state.fetch(:exactness)

            if value.is_a?(self)
              exactness[:yes] += 1
              return value
            end

            unless (val = OpenAI::Internal::Util.coerce_hash(value)).is_a?(Hash)
              exactness[:no] += 1
              state[:error] = TypeError.new("#{value.class} can't be coerced into #{Hash}")
              return value
            end

            exactness[:yes] += 1

            keys = val.keys.to_set
            instance = new
            data = instance.to_h
            viability = instance.instance_variable_get(:@coerced)

            # Resolve lazy types in declaration order before converting any child.
            # Keep a shallow snapshot so nested conversions can define new fields
            # without changing this parse. Custom field projections still apply.
            if method(:fields).owner.equal?(OpenAI::Internal::Type::BaseModel.singleton_class)
              definitions = known_fields.dup
              targets = definitions.transform_values do |field|
                OpenAI::Internal::Type::Converter.resolve_type(field.fetch(:type_fn), state: state)
              end
            else
              definitions = fields(state: state)
            end

            definitions.each do |name, field|
              mode = field.fetch(:mode)
              required = field.fetch(:required)
              target = targets ? targets.fetch(name) : field.fetch(:type)
              api_name = field.fetch(:api_name)
              nilable = field.fetch(:nilable)
              const = field.fetch(:const)
              src_name = state.fetch(:translate_names) ? api_name : name
              if state[:request_only] && mode == :coerce
                keys.delete(src_name)
                next
              end

              unless val.key?(src_name)
                if required && mode != :dump && const == OpenAI::Internal::OMIT
                  exactness[nilable ? :maybe : :no] += 1
                else
                  exactness[:yes] += 1
                end

                next
              end

              item = val.fetch(src_name)
              keys.delete(src_name)

              state[:error] = nil
              converted = if nil.equal?(item) && (nilable || !required)
                exactness[nilable ? :yes : :maybe] += 1
                nil
              else
                coerced = OpenAI::Internal::Type::Converter.coerce(target, item, state: state)
                case target
                in OpenAI::Internal::Type::Converter | Symbol
                  coerced
                else
                  item
                end
              end

              viability.store(name, state.fetch(:error) || true)
              data.store(name, converted)
            end

            keys.each { data.store(_1, val.fetch(_1)) }
            instance
          end

          # @api private
          #
          # @param value [self, Object]
          #
          # @param state [Hash{Symbol=>Object}] .
          #
          #   @option state [Boolean] :can_retry
          #
          # @return [Hash{Object=>Object}, Object]
          def dump(value, state:)
            unless (coerced = OpenAI::Internal::Util.coerce_hash(value)).is_a?(Hash)
              return super
            end

            acc = {}

            coerced.each do |key, val|
              name = key.is_a?(String) ? key.to_sym : key
              case (field = known_fields[name])
              in nil
                acc.store(name, super(val, state: state))
              else
                api_name = field.fetch(:api_name)
                mode = field.fetch(:mode)
                type_fn = field.fetch(:type_fn)
                case mode
                in :coerce
                  next
                else
                  target = type_fn.call
                  acc.store(api_name, OpenAI::Internal::Type::Converter.dump(target, val, state: state))
                end
              end
            end

            known_fields.each_value do |field|
              api_name = field.fetch(:api_name)
              mode = field.fetch(:mode)
              const = field.fetch(:const)
              next if mode == :coerce || acc.key?(api_name) || const == OpenAI::Internal::OMIT
              acc.store(api_name, const)
            end

            acc
          end

          # @api private
          #
          # @return [Object]
          def to_sorbet_type
            self
          end
        end

        class << self
          # @api private
          #
          # @param model [OpenAI::Internal::Type::BaseModel]
          # @param convert [Boolean]
          # @param redact_signing_secrets [Boolean]
          #
          # @return [Hash{Symbol=>Object}]
          def recursively_to_h(model, convert:, redact_signing_secrets: false)
            depth = 0
            rec = -> (x, secrets = nil) do
              depth += 1
              # Bound only diagnostic output. Explicit raw conversion must
              # preserve the entire subtree without consuming the Ruby stack.
              if depth > 64
                next "[DEPTH OMITTED]" if redact_signing_secrets
                next copy_deep_data(x) unless convert
              end

              result = case x
              in OpenAI::Internal::Type::BaseModel
                if redact_signing_secrets
                  owner = x.class.ancestors.find { DIAGNOSTIC_SECRETS.key?(_1.name) }
                  secrets = merge_diagnostic_secrets(secrets, DIAGNOSTIC_SECRETS.fetch(owner.name)) if owner
                end

                if convert
                  fields = x.class.known_fields
                  x.to_h.to_h do |key, val|
                    secret = redact_signing_secrets ? diagnostic_secret(secrets, key) : nil
                    if secret == true
                      [key, "[REDACTED]"]
                    else
                      [key, rec.call(fields.key?(key) ? x.public_send(key) : val, secret)]
                    end

                  rescue OpenAI::Errors::ConversionError
                    [key, rec.call(val, secret)]
                  end
                else
                  rec.call(x.to_h, secrets)
                end

              in Hash
                # A raw update can be nested in any event, before model coercion.
                if redact_signing_secrets
                  type = x.fetch(:type, nil) || x.fetch("type", nil)
                  case type
                  when :configuration_update, "configuration_update"
                    if x.key?(:tools) || x.key?("tools")
                      update = TOOL_UPDATE_SECRETS.fetch("OpenAI::Models::Responses::ResponseConfigurationUpdateItem")
                      secrets = merge_diagnostic_secrets(secrets, update)
                    end

                  when :mcp, "mcp"
                    secrets = merge_diagnostic_secrets(secrets, MCP_TOOL_SECRETS)
                  end
                end

                if secrets || (redact_signing_secrets && (x.key?(:domain_secrets) || x.key?("domain_secrets")))
                  x.to_h do |key, val|
                    secret = diagnostic_secret(secrets, key)
                    [key, secret == true ? "[REDACTED]" : rec.call(val, secret)]
                  end
                else
                  x.transform_values(&rec)
                end

              in Array
                if secrets
                  x.map { rec.call(_1, secrets) }
                else
                  x.map(&rec)
                end

              in Pathname | IO | StringIO
                redact_signing_secrets ? "[FILE OMITTED]" : x
              else
                x
              end

              if redact_signing_secrets && result.is_a?(Hash)
                result[:signing_secret] = "[REDACTED]" if result.key?(:signing_secret)
                result["signing_secret"] = "[REDACTED]" if result.key?("signing_secret")
              end

              result
            ensure
              depth -= 1
            end

            rec.call(model)
          end

          private def copy_deep_data(root)
            pending = []
            copies = {}.compare_by_identity
            copy = lambda do |value|
              value = value.to_h if value.is_a?(OpenAI::Internal::Type::BaseModel)
              next value unless value.is_a?(Array) || value.is_a?(Hash)

              copies[value] ||= begin
                target = value.is_a?(Array) ? [] : {}
                pending << [value, target]
                target
              end
            end

            result = copy.call(root)
            until pending.empty?
              source, target = pending.pop
              if source.is_a?(Array)
                source.each { target << copy.call(_1) }
              else
                source.each { |key, child| target[key] = copy.call(child) }
              end
            end

            result
          end

          # A nested model can add redactions without weakening the enclosing policy.
          private def merge_diagnostic_secrets(outer, inner)
            return inner if outer.nil? || outer.equal?(inner)
            return true if outer == true || inner == true

            outer.merge(inner) { |_, left, right| merge_diagnostic_secrets(left, right) }
          end

          private def diagnostic_secret(secrets, key)
            # A containing model can still hold the unconverted array of JSON hashes.
            return DOMAIN_SECRET_FIELDS if key == :domain_secrets || key == "domain_secrets"
            return if secrets.nil?

            if key == :request_options || key == "request_options"
              return secrets.fetch(:request_options) { {extra_body: secrets} }
            end

            secrets[key] || secrets.find { |name, _| name.to_s == key }&.last
          end
        end

        # @api public
        #
        # Returns the raw value associated with the given key, if found. Otherwise, nil is
        # returned.
        #
        # It is valid to lookup keys that are not in the API spec, for example to access
        # undocumented features. This method does not parse response data into
        # higher-level types. Lookup by anything other than a Symbol is an ArgumentError.
        #
        # @param key [Symbol]
        #
        # @return [Object, nil]
        def [](key)
          unless key.instance_of?(Symbol)
            raise ArgumentError.new("Expected symbol key for lookup, got #{key.inspect}")
          end

          @data[key]
        end

        # @api public
        #
        # Returns a Hash of the data underlying this object. O(1)
        #
        # Keys are Symbols and values are the raw values from the response. The return
        # value indicates which values were ever set on the object. i.e. there will be a
        # key in this hash if they ever were, even if the set value was nil.
        #
        # This method is not recursive. The returned value is shared by the object, so it
        # should not be mutated.
        #
        # @return [Hash{Symbol=>Object}]
        def to_h = @data

        alias_method :to_hash, :to_h

        # @api public
        #
        # In addition to the behaviour of `#to_h`, this method will recursively call
        # `#to_h` on nested models.
        #
        # @return [Hash{Symbol=>Object}]
        def deep_to_h = self.class.recursively_to_h(@data, convert: false)

        # @param keys [Array<Symbol>, nil]
        #
        # @return [Hash{Symbol=>Object}]
        #
        # @example
        #   # `comparison_filter` is a `OpenAI::ComparisonFilter`
        #   comparison_filter => {
        #     key: key,
        #     type: type,
        #     value: value
        #   }
        def deconstruct_keys(keys)
          (keys || self.class.known_fields.keys)
            .filter_map do |k|
              unless self.class.known_fields.key?(k)
                next
              end

              [k, public_send(k)]
            end
            .to_h
        end

        # @api public
        #
        # @param a [Object]
        #
        # @return [String]
        def to_json(*a) = OpenAI::Internal::Type::Converter.dump(self.class, self).to_json(*a)

        # @api public
        #
        # @param a [Object]
        #
        # @return [String]
        def to_yaml(*a) = OpenAI::Internal::Type::Converter.dump(self.class, self).to_yaml(*a)

        # Keep transport metadata outside Psych's object serialization path.
        #
        # @api private
        #
        # @param coder [Psych::Coder]
        # @return [void]
        def encode_with(coder)
          coder["data"] = @data
          coder["coerced"] = @coerced
        end

        # Create a new instance of a model.
        #
        # @param data [Hash{Symbol=>Object}, self]
        def initialize(data = {})
          @data = {}
          @coerced = {}
          @last_response = nil
          OpenAI::Internal::Util.coerce_hash!(data).each do
            if self.class.known_fields.key?(_1)
              public_send(:"#{_1}=", _2)
            else
              @data.store(_1, _2)
              @coerced.store(_1, false)
            end
          end
        end

        class << self
          # @api private
          #
          # @param depth [Integer]
          #
          # @return [String]
          def inspect(depth: 0)
            return super() if depth.positive?

            depth = depth.succ
            deferred = fields.transform_values do |field|
              type, required, nilable = field.fetch_values(:type, :required, :nilable)
              inspected = [
                OpenAI::Internal::Type::Converter.inspect(type, depth: depth),
                !required || nilable ? "nil" : nil
              ].compact.join(" | ")
              -> { inspected }.tap { _1.define_singleton_method(:inspect) { call } }
            end

            "#{name}[#{deferred.inspect}]"
          end
        end

        # @api public
        #
        # @return [String]
        def to_s = self.class.recursively_to_h(self, convert: false, redact_signing_secrets: true).to_s

        # @api private
        #
        # @return [String]
        def inspect
          converted = self.class.recursively_to_h(self, convert: true, redact_signing_secrets: true)
          "#<#{self.class}:0x#{object_id.to_s(16)} #{converted}>"
        end

        define_sorbet_constant!(:KnownField) do
          T.type_alias { {mode: T.nilable(Symbol), required: T::Boolean, nilable: T::Boolean} }
        end
      end
    end
  end
end
