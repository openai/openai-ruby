# typed: strong

module OpenAI
  module Internal
    module Transport
      # @api private
      class BaseClient
        extend OpenAI::Internal::Util::SorbetRuntimeSupport

        abstract!

        RequestComponents = T.type_alias do
          {
            method: Symbol,
            path: T.any(String, T::Array[String]),
            query: T.nilable(
              T::Hash[String, T.nilable(T.any(T::Array[String], String))]
            ),
            headers: T.nilable(
              T::Hash[
                String,
                T.nilable(
                  T.any(
                    String,
                    Integer,
                    T::Array[T.nilable(T.any(String, Integer))]
                  )
                )
              ]
            ),
            body: T.nilable(T.anything),
            unwrap: T.nilable(
              T.any(
                Symbol,
                Integer,
                T::Array[T.any(Symbol, Integer)],
                T.proc.params(arg0: T.anything).returns(T.anything)
              )
            ),
            page: T.nilable(
              T::Class[
                OpenAI::Internal::Type::BasePage[
                  OpenAI::Internal::Type::BaseModel
                ]
              ]
            ),
            stream: T.nilable(
              T::Class[
                OpenAI::Internal::Type::BaseStream[
                  T.anything,
                  OpenAI::Internal::Type::BaseModel
                ]
              ]
            ),
            stream_mode: T.nilable(Symbol),
            model: T.nilable(OpenAI::Internal::Type::Converter::Input),
            security: T.nilable(T::Hash[Symbol, T::Boolean]),
            options: T.nilable(OpenAI::RequestOptions::OrHash)
          }
        end

        RequestInput = T.type_alias do
          {
            method: Symbol,
            url: URI::Generic,
            headers: T::Hash[String, String],
            body: T.anything,
            max_retries: Integer,
            timeout: T.nilable(Float)
          }
        end

        # from whatwg fetch spec
        MAX_REDIRECTS = 20

        PLATFORM_HEADERS = T::Hash[String, String]

        class << self
          sig { params(name: T.any(String, Symbol)).returns(T::Boolean) }
          def cross_origin_header?(name)
          end

          # @api private
          sig do
            params(
              req: OpenAI::Internal::Transport::BaseClient::RequestComponents
            )
              .void
          end
          def validate!(req)
          end

          # @api private
          sig do
            params(status: Integer, headers: T::Hash[String, String]).returns(
              T::Boolean
            )
          end
          def should_retry?(status, headers:)
          end

          # @api private
          sig { params(body: T.untyped).returns(T::Boolean) }
          def request_body_replayable?(body)
          end

          # @api private
          sig do
            params(
              request: OpenAI::Internal::Transport::BaseClient::RequestInput,
              status: Integer,
              response_headers: T::Hash[String, String]
            )
              .returns(OpenAI::Internal::Transport::BaseClient::RequestInput)
          end
          def follow_redirect(request, status:, response_headers:)
          end

          # @api private
          sig do
            params(
              status: T.any(Integer, OpenAI::Errors::APIConnectionError),
              stream: T.nilable(T::Enumerable[String])
            )
              .void
          end
          def reap_connection!(status, stream:)
          end
        end

        sig { returns(URI::Generic) }
        attr_reader :base_url

        sig { returns(T.nilable(Float)) }
        attr_reader :timeout

        sig { returns(Integer) }
        attr_reader :max_retries

        sig { returns(Float) }
        attr_reader :initial_retry_delay

        sig { returns(Float) }
        attr_reader :max_retry_delay

        sig { returns(T::Hash[String, String]) }
        attr_reader :headers

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_header

        sig { returns(T.untyped) }
        attr_reader :logger

        sig { returns(Symbol) }
        attr_reader :log_level

        sig do
          returns(T.nilable(T.proc.params(event: OpenAI::RetryEvent).void))
        end

        attr_reader :on_retry

        sig { returns(T.nilable(T.proc.params(event: OpenAI::CallFinishedEvent).void)) }
        attr_reader :on_call_finished

        # @api private
        sig { returns(T.untyped) }
        attr_reader :requester

        # @api private
        sig do
          params(
            base_url: String,
            timeout: T.nilable(Float),
            max_retries: Integer,
            initial_retry_delay: Float,
            max_retry_delay: Float,
            headers: T::Hash[
              String,
              T.nilable(
                T.any(
                  String,
                  Integer,
                  T::Array[T.nilable(T.any(String, Integer))]
                )
              )
            ],
            idempotency_header: T.nilable(String),
            http_client: T.untyped,
            logger: T.untyped,
            log_level: T.nilable(T.any(Symbol, String)),
            on_retry: T.nilable(T.proc.params(event: OpenAI::RetryEvent).void),
            on_call_finished: T.nilable(T.proc.params(event: OpenAI::CallFinishedEvent).void)
          )
            .returns(T.attached_class)
        end
        def self.new(
          base_url:,
          timeout: 0.0,
          max_retries: 0,
          initial_retry_delay: 0.0,
          max_retry_delay: 0.0,
          headers: {},
          idempotency_header: nil,
          http_client: nil,
          logger: nil,
          log_level: nil,
          on_retry: nil,
          on_call_finished: nil
        )
        end

        # @api private
        sig { overridable.returns(T::Hash[String, String]) }
        private def auth_headers
        end

        # @api private
        sig do
          overridable
            .params(
              request: OpenAI::Internal::Transport::BaseClient::RequestInput,
              redirect_count: Integer,
              retry_count: Integer
            )
            .returns(OpenAI::Internal::Transport::BaseClient::RequestInput)
        end
        private def prepare_request(request, redirect_count:, retry_count:)
        end

        # @api private
        sig do
          overridable
            .params(
              request: OpenAI::Internal::Transport::BaseClient::RequestInput,
              original_request: OpenAI::Internal::Transport::BaseClient::RequestInput
            )
            .returns(OpenAI::Internal::Transport::BaseClient::RequestInput)
        end
        private def validate_prepared_request(request, original_request:)
        end

        # @api private
        sig { returns(String) }
        private def user_agent
        end

        # @api private
        sig { returns(String) }
        private def generate_idempotency_key
        end

        # @api private
        sig do
          overridable
            .params(
              req: OpenAI::Internal::Transport::BaseClient::RequestComponents,
              opts: OpenAI::Internal::AnyHash
            )
            .returns(OpenAI::Internal::Transport::BaseClient::RequestInput)
        end
        private def build_request(req, opts)
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput
          )
            .returns(T::Boolean)
        end
        private def request_replayable?(request)
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput,
            error: OpenAI::Errors::APIConnectionError
          )
            .returns(T::Boolean)
        end
        private def request_retryable_after_connection_error?(request, error:)
        end

        # @api private
        sig do
          params(
            headers: T::Hash[String, String],
            retry_count: Integer,
            rate_limited: T::Boolean
          )
            .returns([Float, Symbol, T.nilable(Float), T.nilable(Time)])
        end
        private def retry_plan(headers, retry_count:, rate_limited: false)
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput,
            deadline: T.nilable(Float),
            hint: T.any(Numeric, Time)
          )
            .returns(T.nilable(Numeric))
        end
        private def admitted_retry_delay(request, deadline, hint)
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput,
            delay: Float
          )
            .returns(Float)
        end
        private def retry_wait(request, delay)
        end

        # @api private
        sig do
          overridable
            .params(
              request: OpenAI::Internal::Transport::BaseClient::RequestInput,
              delay: Float
            )
            .void
        end
        private def validate_retry_delay!(request, delay:)
        end

        # @api private
        sig do
          params(url: URI::Generic, response: OpenAI::HTTPClient::Response)
            .returns(OpenAI::Errors::APIStatusError)
        end
        private def status_error(url, response)
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput,
            redirect_count: Integer,
            retry_count: Integer,
            send_retry_header: T::Boolean,
            context_provider: T.proc.returns(OpenAI::Internal::Logging::Context)
          )
            .returns(OpenAI::HTTPClient::Response)
        end
        def send_request(
          request,
          redirect_count:,
          retry_count:,
          send_retry_header:,
          &context_provider
        )
        end

        # @api private
        sig do
          params(
            request: OpenAI::Internal::Transport::BaseClient::RequestInput,
            log_context: OpenAI::Internal::Logging::Context,
            redirect_count: Integer,
            retry_count: Integer,
            send_retry_header: T::Boolean,
            context_provider: T.proc.returns(OpenAI::Internal::Logging::Context)
          )
            .returns(T.any(OpenAI::HTTPClient::Response, Symbol))
        end
        private def send_attempt(
          request,
          log_context,
          redirect_count:,
          retry_count:,
          send_retry_header:,
          &context_provider
        )
        end

        # Execute the request specified by `req`. This is the method that all resource
        # methods call into.
        #
        # @overload request(method, path, query: {}, headers: {}, body: nil, unwrap: nil, page: nil, stream: nil, stream_mode: nil, model: OpenAI::Internal::Type::Unknown, security: {bearer_auth: true, admin_api_key_auth: true}, options: {})
        sig do
          params(
            method: Symbol,
            path: T.any(String, T::Array[String]),
            query: T.nilable(
              T::Hash[String, T.nilable(T.any(T::Array[String], String))]
            ),
            headers: T.nilable(
              T::Hash[
                String,
                T.nilable(
                  T.any(
                    String,
                    Integer,
                    T::Array[T.nilable(T.any(String, Integer))]
                  )
                )
              ]
            ),
            body: T.nilable(T.anything),
            unwrap: T.nilable(
              T.any(
                Symbol,
                Integer,
                T::Array[T.any(Symbol, Integer)],
                T.proc.params(arg0: T.anything).returns(T.anything)
              )
            ),
            page: T.nilable(
              T::Class[
                OpenAI::Internal::Type::BasePage[
                  OpenAI::Internal::Type::BaseModel
                ]
              ]
            ),
            stream: T.nilable(
              T::Class[
                OpenAI::Internal::Type::BaseStream[
                  T.anything,
                  OpenAI::Internal::Type::BaseModel
                ]
              ]
            ),
            stream_mode: T.nilable(Symbol),
            model: T.nilable(OpenAI::Internal::Type::Converter::Input),
            security: T.nilable(T::Hash[Symbol, T::Boolean]),
            options: T.nilable(OpenAI::RequestOptions::OrHash)
          )
            .returns(T.anything)
        end
        def request(
          method,
          path,
          query: {},
          headers: {},
          body: nil,
          unwrap: nil,
          page: nil,
          stream: nil,
          stream_mode: nil,
          model: OpenAI::Internal::Type::Unknown,
          security: {bearer_auth: true, admin_api_key_auth: true},
          options: {}
        )
        end

        # @api private
        sig {
          params(
            req: T.untyped,
            on_response: T.nilable(T.proc.returns(T.untyped)),
            blk: T.proc.params(chunk: String).returns(T.untyped)
          )
            .void
        }
        def request_streaming_body(req, on_response = nil, &blk)
        end

        # @api private
        sig do
          params(
            req: OpenAI::Internal::Transport::BaseClient::RequestComponents,
            on_response: T.nilable(
              T.proc.params(response: OpenAI::HTTPClient::Response, url: URI::Generic, response_url: URI::Generic).void
            ),
            blk: T.proc.params(url: URI::Generic, response: OpenAI::HTTPClient::Response).returns(T.anything)
          )
            .returns(T.anything)
        end
        private def perform_request(req, on_response: nil, &blk)
        end

        # @api private
        sig do
          params(
            req: OpenAI::Internal::Transport::BaseClient::RequestComponents,
            url: URI::Generic,
            response: OpenAI::HTTPClient::Response
          )
            .returns(T.anything)
        end
        private def parse_response(req, url:, response:)
        end

        # @api private
        sig { returns(String) }
        def inspect
        end
      end
    end
  end
end
