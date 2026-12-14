# frozen_string_literal: true

module OpenAI
  module Providers
    # @api private
    module Bedrock
      SERVICES = {mantle: "bedrock-mantle", runtime: "bedrock"}.freeze
      AWS_REGION_PATTERN = /\A[a-z]{2,8}(?:-[a-z0-9]+)+-\d+\z/
      AUTH_HEADERS = %w[authorization].freeze
      SIGNING_HEADERS = %w[authorization x-amz-content-sha256 x-amz-date x-amz-security-token].freeze
      BEARER_AUTH_MARKER = :openai_bedrock_bearer
      SIGV4_AUTH_MARKER = :openai_bedrock_sigv4
      MISSING_REGION_MESSAGE = "Bedrock requires an AWS region. Pass `region` to `bedrock(...)`, or set `AWS_REGION` " \
        "or `AWS_DEFAULT_REGION`."
      MISSING_CREDENTIALS_MESSAGE = "Could not find credentials for Bedrock. Pass a bearer credential or AWS credentials " \
        "to `bedrock(...)`, set `AWS_BEARER_TOKEN_BEDROCK`, or configure the default AWS credential chain."
      CREDENTIAL_RESOLUTION_MESSAGE = "Failed to resolve AWS credentials for Bedrock. Verify your AWS profile, environment " \
        "variables, or runtime identity configuration and try again."
      NON_REPLAYABLE_BODY_MESSAGE = "Bedrock SigV4 authentication requires a replayable request body. Buffer the body " \
        "before sending or use bearer authentication."
      MISSING_DEPENDENCY_MESSAGE = "Bedrock AWS authentication requires optional AWS dependencies. Add `gem \"aws-sdk-core\"` " \
        "to your Gemfile, run `bundle install`, and try again."
      PARTIAL_STATIC_CREDENTIALS_MESSAGE = "Static AWS credentials require both `access_key_id` and `secret_access_key`. " \
        "A `session_token` may only be used with both."
      AMBIGUOUS_AWS_AUTH_MESSAGE = "Bedrock authentication is ambiguous. Configure exactly one explicit AWS mode: " \
        "static credentials, profile, or credential provider."
      AMBIGUOUS_AUTH_MESSAGE = "Bedrock authentication is ambiguous. Configure exactly one explicit mode: bearer " \
        "credential, static AWS credentials, profile, or credential provider."

      class Definition
        attr_reader :name

        def initialize(
          endpoint:,
          region:,
          base_url:,
          bearer_provider:,
          profile:,
          access_key_id:,
          secret_access_key:,
          session_token:,
          credentials_provider:,
          default_chain:
        )
          @name = "bedrock"
          @endpoint = endpoint
          @region = region&.freeze
          @base_url = base_url&.freeze
          @bearer_provider = bearer_provider
          @profile = profile&.freeze
          @access_key_id = access_key_id&.freeze
          @secret_access_key = secret_access_key&.freeze
          @session_token = session_token&.freeze
          @credentials_provider = credentials_provider
          @default_chain = default_chain
        end

        def configure
          if @bearer_provider
            base_url = Bedrock.resolve_base_url(@base_url, @region, endpoint: @endpoint)
            Bedrock.validate_canonical_endpoint!(base_url, @endpoint, @region)
            auth = BearerAuth.new(token_provider: @bearer_provider, base_url: base_url)
          else
            Bedrock.load_aws!
            region = @region || Bedrock.profile_region(@profile)
            raise ArgumentError, MISSING_REGION_MESSAGE if region.nil?
            Bedrock.validate_region!(region)

            base_url = Bedrock.resolve_base_url(@base_url, region, endpoint: @endpoint)
            Bedrock.validate_canonical_endpoint!(base_url, @endpoint, region)
            credentials = if @access_key_id
              Aws::Credentials.new(@access_key_id, @secret_access_key, @session_token)
            elsif @credentials_provider
              CustomCredentialsProvider.new(@credentials_provider)
            elsif @profile
              ProfileCredentialsProvider.new(@profile, region: region)
            else
              DefaultCredentialsProvider.new
            end

            auth = SigV4Auth.new(
              endpoint: @endpoint,
              region: region,
              base_url: base_url,
              credentials_provider: credentials,
              default_chain: @default_chain
            )
          end

          OpenAI::Internal::Provider::Runtime.new(
            name: name,
            base_url: base_url,
            prepare_request: lambda do |request|
              url = request.fetch(:url)
              if @base_url.nil? && @endpoint == :mantle && use_openai_inference_path?(request)
                url = url.dup
                url.path = "/openai#{url.path}"
                request = request.merge(url: url)
              end

              auth.prepare_request(request)
            end,
            authentication_headers: AUTH_HEADERS
          )
        end

        private def use_openai_inference_path?(request)
          unless request[:method] == :post &&
              %w[/v1/responses /v1/chat/completions].include?(request.fetch(:url).path)
            return false
          end

          model = request[:provider_request_model]
          return false unless model.is_a?(String)

          # Match the UTF-8 model ID sent by the JSON encoder, even for UTF-16 input.
          model = model.encode("UTF-8") unless model.encoding.ascii_compatible?
          # Mantle serves GPT OSS, including Safeguard, on the default /v1 path.
          model.start_with?("openai.gpt-") && !model.start_with?("openai.gpt-oss-")
        end
      end

      class BearerAuth
        def initialize(token_provider:, base_url:)
          @token_provider = token_provider
          @base_url = URI(base_url)
        end

        def prepare_request(request)
          Bedrock.validate_origin!(request.fetch(:url), @base_url, action: "authenticate")
          headers = Bedrock.provider_headers(request, marker: BEARER_AUTH_MARKER)
          token = resolve_token

          request.merge(
            headers: headers.merge("authorization" => "Bearer #{token}"),
            provider_auth: BEARER_AUTH_MARKER
          )
        end

        private def resolve_token
          token = @token_provider.call
          unless token.is_a?(String) && !token.strip.empty?
            raise(
              OpenAI::Errors::Error,
              "The Bedrock bearer credential provider must return a non-empty string."
            )
          end

          token
        rescue OpenAI::Errors::Error
          raise
        rescue StandardError => e
          raise OpenAI::Errors::Error.new("Failed to resolve a bearer credential for Bedrock."), cause: e
        end
      end

      class SigV4Auth
        def initialize(endpoint:, region:, base_url:, credentials_provider:, default_chain:)
          @endpoint = endpoint
          @region = region
          @base_url = URI(base_url)
          @default_chain = default_chain
          @signer = Aws::Sigv4::Signer.new(
            unsigned_headers: ["proxy-authorization"],
            service: SERVICES.fetch(endpoint),
            region: region,
            credentials_provider: credentials_provider
          )
        end

        def prepare_request(request)
          url = request.fetch(:url)
          Bedrock.validate_origin!(url, @base_url, action: "sign")
          Bedrock.validate_endpoint_region!(url, @region, endpoint: @endpoint)
          body = request[:body]
          unless body.nil? || body.is_a?(String)
            raise OpenAI::Errors::Error, NON_REPLAYABLE_BODY_MESSAGE
          end

          headers = Bedrock.provider_headers(request, marker: SIGV4_AUTH_MARKER)
          SIGNING_HEADERS.each { headers.delete(_1) }
          signature = sign_request(
            http_method: request.fetch(:method).to_s.upcase,
            url: url.to_s,
            headers: headers,
            body: body
          )

          request.merge(
            headers: OpenAI::Internal::Util.normalized_headers(headers, signature.headers),
            follow_redirects: false,
            provider_auth: SIGV4_AUTH_MARKER
          )
        end

        private def sign_request(**options)
          @signer.sign_request(**options)
        rescue OpenAI::Errors::Error
          raise
        rescue StandardError => e
          message = if @default_chain
            MISSING_CREDENTIALS_MESSAGE
          else
            CREDENTIAL_RESOLUTION_MESSAGE
          end

          raise OpenAI::Errors::Error.new(message), cause: e
        end
      end

      class CustomCredentialsProvider
        def initialize(provider) = @provider = provider

        def credentials
          value = @provider.respond_to?(:call) ? @provider.call : @provider.credentials
          value = value.credentials if !value.respond_to?(:access_key_id) && value.respond_to?(:credentials)
          Bedrock.validate_credentials!(value)
        rescue OpenAI::Errors::Error
          raise
        rescue StandardError => e
          raise OpenAI::Errors::Error.new(CREDENTIAL_RESOLUTION_MESSAGE), cause: e
        end
      end

      class DefaultCredentialsProvider
        def initialize
          @mutex = Mutex.new
          @provider = nil
        end

        def credentials
          provider = @mutex.synchronize { @provider ||= Aws::CredentialProviderChain.new.resolve }
          raise OpenAI::Errors::Error, MISSING_CREDENTIALS_MESSAGE unless provider
          Bedrock.validate_credentials!(provider.credentials)
        end
      end

      class ProfileCredentialsProvider
        def initialize(profile, region:)
          @profile = profile
          @region = region
          @mutex = Mutex.new
          @provider = nil
        end

        def credentials
          provider = @mutex.synchronize { @provider ||= resolve }
          Bedrock.validate_credentials!(provider.credentials)
        rescue OpenAI::Errors::Error
          raise
        rescue StandardError => e
          raise OpenAI::Errors::Error.new(CREDENTIAL_RESOLUTION_MESSAGE), cause: e
        end

        private def resolve
          config = Aws.shared_config
          if config.config_enabled?
            provider = config.assume_role_web_identity_credentials_from_config(
              profile: @profile,
              region: @region
            )
            return provider if provider&.set?

            provider = config.sso_credentials_from_config(profile: @profile)
            return provider if provider&.set?

            provider = config.assume_role_credentials_from_config(profile: @profile, region: @region)
            return provider if provider&.set?
          end

          begin
            provider = Aws::SharedCredentials.new(profile_name: @profile)
            return provider if provider.set?
          rescue Aws::Errors::NoSuchProfileError
            nil
          end

          if config.config_enabled?
            if config.respond_to?(:login_credentials_from_config)
              provider = config.login_credentials_from_config(profile: @profile, region: @region)
              return provider if provider&.set?
            end

            process = config.credential_process(profile: @profile)
            if process
              provider = Aws::ProcessCredentials.new([process])
              return provider if provider.set?
            end
          end

          raise OpenAI::Errors::Error, CREDENTIAL_RESOLUTION_MESSAGE
        end
      end

      class << self
        def load_aws!
          require("aws-sdk-core")
          require("aws-sigv4")

        rescue LoadError => e
          raise OpenAI::Errors::Error.new(MISSING_DEPENDENCY_MESSAGE), cause: e
        end

        def resolve_base_url(base_url, region, endpoint:)
          return base_url if base_url
          raise ArgumentError, MISSING_REGION_MESSAGE if region.nil?

          if endpoint == :runtime
            suffix, = runtime_dns_suffixes(region)
            "https://bedrock-runtime.#{region}.#{suffix}/openai/v1"
          else
            "https://bedrock-mantle.#{region}.api.aws/v1"
          end
        end

        def runtime_dns_suffixes(region)
          case region
          when /\Acn-/
            ["amazonaws.com.cn", "api.amazonwebservices.com.cn"]
          when /\Aeusc-/
            ["amazonaws.eu", "api.amazonwebservices.eu"]
          when /\Aus-iso-/
            ["c2s.ic.gov", "api.aws.ic.gov"]
          when /\Aus-isob-/
            ["sc2s.sgov.gov", "api.aws.scloud"]
          when /\Aeu-isoe-/
            ["cloud.adc-e.uk", "api.cloud-aws.adc-e.uk"]
          when /\Aus-isof-/
            ["csp.hci.ic.gov", "api.aws.hci.ic.gov"]
          else
            ["amazonaws.com", "api.aws"]
          end
        end

        def parse_endpoint_hostname(hostname)
          service, region, *suffix_parts = hostname.delete_suffix(".").downcase.split(".")
          suffix = suffix_parts.join(".")

          if service == "bedrock-mantle" && region&.match?(/\A[a-z0-9-]+\z/) && suffix == "api.aws"
            return {endpoint: :mantle, region: region}
          end

          if %w[bedrock-runtime bedrock-runtime-fips].include?(service) &&
              region &&
              runtime_dns_suffixes(region).include?(suffix)
            return {endpoint: :runtime, region: region}
          end

          nil
        end

        def validate_canonical_endpoint!(base_url, endpoint, region)
          uri = URI(base_url)
          canonical = parse_endpoint_hostname(uri.host)
          return unless canonical

          unless uri.is_a?(URI::HTTPS)
            raise ArgumentError, "Canonical Amazon Bedrock endpoints require HTTPS."
          end

          if canonical.fetch(:endpoint) != endpoint
            raise(
              ArgumentError,
              "The Bedrock #{canonical.fetch(:endpoint)} hostname does not match the " \
                "selected `#{endpoint}` endpoint."
            )
          end

          return if region.nil? || canonical.fetch(:region) == region

          raise(
            ArgumentError,
            "The Bedrock endpoint region `#{canonical.fetch(:region)}` does not match the " \
              "configured AWS region `#{region}`."
          )
        end

        def validate_region!(region)
          return if AWS_REGION_PATTERN.match?(region)

          raise(
            ArgumentError,
            "The Bedrock AWS `region` is invalid. Use a standard AWS region such as `us-east-1`."
          )
        end

        def normalize_endpoint(endpoint)
          return nil if endpoint.nil?
          return endpoint.to_sym if endpoint == "mantle" || endpoint == "runtime"
          return endpoint if endpoint == :mantle || endpoint == :runtime

          raise ArgumentError, "The Bedrock `endpoint` must be either `mantle` or `runtime`."
        end

        def normalize_base_url(base_url)
          uri = URI(base_url)
          unless uri.is_a?(URI::HTTP) && uri.host
            raise ArgumentError, "The Bedrock `base_url` must be an absolute HTTP or HTTPS URL."
          end

          uri.path = uri.path.sub(%r{/responses(?:/.*)?\z}, "")
          uri.path = "" if uri.path == "/"
          uri.to_s.sub(%r{/\z}, "")
        rescue URI::InvalidURIError => e
          message = "The Bedrock `base_url` must be an absolute HTTP or HTTPS URL."
          raise ArgumentError.new(message), cause: e
        end

        def profile_region(profile)
          configured_profile = profile || ENV["AWS_PROFILE"] || ENV["AWS_DEFAULT_PROFILE"] || "default"
          region = Aws.shared_config.region(profile: configured_profile)
          normalize_optional_string(region)
        rescue StandardError => e
          raise OpenAI::Errors::Error.new(CREDENTIAL_RESOLUTION_MESSAGE), cause: e
        end

        def provider_headers(request, marker:)
          headers = request.fetch(:headers).dup
          if request[:provider_auth] == marker
            headers.delete("authorization")
          elsif headers.key?("authorization")
            raise(
              OpenAI::Errors::Error,
              "Bedrock provider authentication cannot be combined with a custom `Authorization` header."
            )
          end

          headers
        end

        def validate_origin!(url, base_url, action:)
          return if OpenAI::Internal::Util.uri_origin(url) == OpenAI::Internal::Util.uri_origin(base_url)
          message = "Refusing to #{action} a Bedrock request for an origin other than the configured " \
            "provider URL."
          raise(
            OpenAI::Errors::Error,
            message
          )
        end

        def validate_endpoint_region!(url, region, endpoint:)
          canonical = parse_endpoint_hostname(url.host)
          return unless canonical

          if canonical.fetch(:endpoint) != endpoint
            raise(
              OpenAI::Errors::Error,
              "The Bedrock #{canonical.fetch(:endpoint)} hostname does not match the " \
                "selected `#{endpoint}` endpoint."
            )
          end

          endpoint_region = canonical.fetch(:region)
          return if endpoint_region == region
          message = "The Bedrock endpoint region `#{endpoint_region}` does not match the SigV4 " \
            "region `#{region}`."
          raise(
            OpenAI::Errors::Error,
            message
          )
        end

        def validate_credentials!(credentials)
          access_key_id = credentials&.access_key_id
          secret_access_key = credentials&.secret_access_key
          session_token = credentials&.session_token if credentials.respond_to?(:session_token)
          valid = access_key_id.is_a?(String) &&
            !access_key_id.strip.empty? &&
            secret_access_key.is_a?(String) &&
            !secret_access_key.strip.empty? &&
            (session_token.nil? || (session_token.is_a?(String) && !session_token.strip.empty?))
          return credentials if valid
          raise OpenAI::Errors::Error, CREDENTIAL_RESOLUTION_MESSAGE
        end

        def normalize_optional_string(value)
          return nil if value.nil?
          return nil unless value.is_a?(String)
          normalized = value.strip
          normalized unless normalized.empty?
        end
      end
    end

    class << self
      # Configure the standard OpenAI client for Amazon Bedrock Mantle or Runtime.
      #
      # Authentication precedence is an explicit bearer or AWS mode, then
      # AWS_BEARER_TOKEN_BEDROCK, then the standard AWS credential chain.
      #
      # @param endpoint [String, Symbol, nil] Bedrock endpoint family. Defaults to
      #   Mantle unless a canonical Runtime `base_url` is supplied.
      #
      # @param region [String, nil] AWS signing region. Defaults to `AWS_REGION`,
      #   `AWS_DEFAULT_REGION`, or the selected profile's configured region.
      #
      # @param base_url [String, nil] Bedrock API root. Defaults to
      #   `AWS_BEDROCK_BASE_URL` or the selected regional Bedrock endpoint.
      #
      # @param api_key [String, nil] Explicit Bedrock bearer credential. Passing
      #   `nil` explicitly skips the `AWS_BEARER_TOKEN_BEDROCK` fallback.
      #
      # @param token_provider [#call, nil] Callable returning a fresh bearer
      #   credential before each request attempt.
      #
      # @param access_key_id [String, nil] Explicit AWS access key ID. Must be
      #   paired with `secret_access_key`.
      #
      # @param secret_access_key [String, nil] Explicit AWS secret access key.
      #
      # @param session_token [String, nil] Optional session token for explicit
      #   temporary AWS credentials.
      #
      # @param profile [String, nil] Explicit AWS shared-config profile.
      #
      # @param credentials_provider [#credentials, #call, nil] Refreshable AWS
      #   credentials provider. A callable must return an AWS credential identity.
      #
      # @return [OpenAI::Provider]
      def bedrock(
        endpoint: nil,
        region: nil,
        base_url: OpenAI::Internal::OMIT,
        api_key: OpenAI::Internal::OMIT,
        token_provider: nil,
        access_key_id: nil,
        secret_access_key: nil,
        session_token: nil,
        profile: nil,
        credentials_provider: nil
      )
        normalized_endpoint = Bedrock.normalize_endpoint(endpoint)
        normalized_region = Bedrock.normalize_optional_string(region)
        if !region.nil? && normalized_region.nil?
          raise ArgumentError, "The Bedrock AWS `region` must not be empty."
        end

        Bedrock.validate_region!(normalized_region) if normalized_region

        normalized_profile = Bedrock.normalize_optional_string(profile)
        if !profile.nil? && normalized_profile.nil?
          raise ArgumentError, "The Bedrock AWS `profile` must not be empty."
        end

        configured_base_url = if base_url.equal?(OpenAI::Internal::OMIT)
          Bedrock.normalize_optional_string(ENV["AWS_BEDROCK_BASE_URL"])
        elsif base_url.nil?
          nil
        else
          normalized = Bedrock.normalize_optional_string(base_url)
          raise ArgumentError, "The Bedrock `base_url` must not be empty." unless normalized
          normalized
        end

        configured_base_url = Bedrock.normalize_base_url(configured_base_url) if configured_base_url
        canonical_endpoint = if configured_base_url
          Bedrock.parse_endpoint_hostname(URI(configured_base_url).host)
        end

        resolved_endpoint = normalized_endpoint || canonical_endpoint&.fetch(:endpoint) || :mantle

        has_access_key = !access_key_id.nil?
        has_secret_key = !secret_access_key.nil?
        if has_access_key != has_secret_key || (!session_token.nil? && !has_access_key)
          raise ArgumentError, Bedrock::PARTIAL_STATIC_CREDENTIALS_MESSAGE
        end

        normalized_access_key_id = Bedrock.normalize_optional_string(access_key_id)
        normalized_secret_access_key = Bedrock.normalize_optional_string(secret_access_key)
        normalized_session_token = Bedrock.normalize_optional_string(session_token)
        if has_access_key && [normalized_access_key_id, normalized_secret_access_key].any?(&:nil?)
          raise(
            ArgumentError,
            "Static AWS credentials require non-empty `access_key_id` and `secret_access_key` values."
          )
        end

        if !session_token.nil? && normalized_session_token.nil?
          raise ArgumentError, "A static AWS `session_token` must not be empty when provided."
        end

        explicit_api_key = !api_key.equal?(OpenAI::Internal::OMIT) && !api_key.nil?
        normalized_api_key = Bedrock.normalize_optional_string(api_key)
        if explicit_api_key && normalized_api_key.nil?
          raise ArgumentError, "The Bedrock bearer credential must not be empty."
        end

        if explicit_api_key && !token_provider.nil?
          raise(
            ArgumentError,
            "The `api_key` and `token_provider` options are mutually exclusive. Configure only one."
          )
        end

        if !token_provider.nil? && !token_provider.respond_to?(:call)
          raise ArgumentError, "The Bedrock `token_provider` must respond to `call`."
        end

        if !credentials_provider.nil? &&
            !credentials_provider.respond_to?(:call) &&
            !credentials_provider.respond_to?(:credentials)
          raise(
            ArgumentError,
            "The Bedrock `credentials_provider` must respond to `call` or `credentials`."
          )
        end

        explicit_bearer = explicit_api_key || !token_provider.nil?
        aws_modes = [has_access_key, !normalized_profile.nil?, !credentials_provider.nil?].count(true)
        if aws_modes > 1
          raise ArgumentError, Bedrock::AMBIGUOUS_AWS_AUTH_MESSAGE
        end

        if explicit_bearer && aws_modes.positive?
          raise ArgumentError, Bedrock::AMBIGUOUS_AUTH_MESSAGE
        end

        skip_environment_bearer = !api_key.equal?(OpenAI::Internal::OMIT) && api_key.nil?
        environment_bearer = !explicit_bearer &&
          aws_modes.zero? &&
          !skip_environment_bearer &&
          !Bedrock.normalize_optional_string(ENV["AWS_BEARER_TOKEN_BEDROCK"]).nil?
        bearer_provider = if explicit_api_key
          normalized_api_key.freeze
          -> { normalized_api_key }
        elsif !token_provider.nil?
          token_provider
        elsif environment_bearer
          lambda do
            token = ENV["AWS_BEARER_TOKEN_BEDROCK"] ||
              raise(OpenAI::Errors::Error, Bedrock::MISSING_CREDENTIALS_MESSAGE)
            Bedrock.normalize_optional_string(token) || token
          end
        end

        if normalized_region.nil? && (bearer_provider.nil? || configured_base_url.nil?)
          normalized_region = Bedrock.normalize_optional_string(ENV["AWS_REGION"]) ||
            Bedrock.normalize_optional_string(ENV["AWS_DEFAULT_REGION"])
          Bedrock.validate_region!(normalized_region) if normalized_region
        end

        if configured_base_url
          Bedrock.validate_canonical_endpoint!(configured_base_url, resolved_endpoint, normalized_region)
        end

        if bearer_provider && configured_base_url.nil? && normalized_region.nil?
          raise ArgumentError, Bedrock::MISSING_REGION_MESSAGE
        end

        definition = Bedrock::Definition.new(
          endpoint: resolved_endpoint,
          region: normalized_region,
          base_url: configured_base_url,
          bearer_provider: bearer_provider,
          profile: normalized_profile,
          access_key_id: normalized_access_key_id,
          secret_access_key: normalized_secret_access_key,
          session_token: normalized_session_token,
          credentials_provider: credentials_provider,
          default_chain: aws_modes.zero?
        )
        OpenAI::Internal::Provider.create(definition)
      end
    end
  end
end
