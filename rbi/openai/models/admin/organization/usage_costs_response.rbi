# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class UsageCostsResponse < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Models::Admin::Organization::UsageCostsResponse,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data]) }
          attr_accessor :data

          sig { returns(T::Boolean) }
          attr_accessor :has_more

          sig { returns(T.nilable(String)) }
          attr_accessor :next_page

          sig { returns(Symbol) }
          attr_accessor :object

          sig do
            params(

              data: T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::OrHash],

              has_more: T::Boolean,

              next_page: T.nilable(String),

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            data:,

            has_more:,

            next_page:,

            object: :page
          )
          end

          sig do
            override.returns(
              {
                data: T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data],
                has_more: T::Boolean,
                next_page: T.nilable(String),
                object: Symbol
              }
            )
          end
          def to_hash
          end

          class Data < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Models::Admin::Organization::UsageCostsResponse::Data,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(Integer) }
            attr_accessor :end_time

            sig { returns(Symbol) }
            attr_accessor :object

            sig { returns(T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::Variants]) }
            attr_accessor :results

            sig { returns(Integer) }
            attr_accessor :start_time

            sig do
              params(

                end_time: Integer,

                results: T::Array[
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageEmbeddingsResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageModerationsResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageImagesResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioSpeechesResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioTranscriptionsResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageVectorStoresResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCodeInterpreterSessionsResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageFileSearchesResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::OrHash,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::OrHash
                  )
                ],

                start_time: Integer,

                object: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              end_time:,

              results:,

              start_time:,

              object: :bucket
            )
            end

            sig do
              override.returns(
                {
                  end_time: Integer,
                  object: Symbol,
                  results: T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::Variants],
                  start_time: Integer
                }
              )
            end
            def to_hash
            end

            # The aggregated completions usage details of the specific time bucket.
            module Result
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageEmbeddingsResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageModerationsResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageImagesResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioSpeechesResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioTranscriptionsResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageVectorStoresResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCodeInterpreterSessionsResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageFileSearchesResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult,
                  OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult
                )
              }

              class OrganizationUsageCompletionsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The aggregated number of input tokens used, including cached and cache-write
                # tokens. This includes text, audio, and image tokens. For customers subscribed to
                # Scale Tier, this includes Scale Tier tokens.
                sig { returns(Integer) }
                attr_accessor :input_tokens

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # The aggregated number of output tokens used across text, audio, and image
                # outputs. For customers subscribed to Scale Tier, this includes Scale Tier
                # tokens.
                sig { returns(Integer) }
                attr_accessor :output_tokens

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::TaggedSymbol
                    )
                  )
                }
                attr_accessor :api_source

                # When `group_by=batch`, this field tells whether the grouped usage result is
                # batch or not.
                sig { returns(T.nilable(T::Boolean)) }
                attr_accessor :batch

                sig { returns(T.nilable(String)) }
                attr_accessor :completion_window

                # The aggregated number of uncached audio input tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_audio_tokens

                sig { params(input_audio_tokens: Integer).void }
                attr_writer :input_audio_tokens

                # The aggregated number of input tokens written to the cache with a 12-hour
                # retention period.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cache_write_12h_tokens

                sig { params(input_cache_write_12h_tokens: Integer).void }
                attr_writer :input_cache_write_12h_tokens

                # The aggregated number of input tokens written to the cache with a 30-minute
                # retention period. May be absent or null for older responses.
                sig { returns(T.nilable(Integer)) }
                attr_accessor :input_cache_write_30m_tokens

                # The aggregated number of input tokens written to the cache across 30-minute and
                # 12-hour retention periods.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cache_write_tokens

                sig { params(input_cache_write_tokens: Integer).void }
                attr_writer :input_cache_write_tokens

                # The aggregated number of cached audio input tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cached_audio_tokens

                sig { params(input_cached_audio_tokens: Integer).void }
                attr_writer :input_cached_audio_tokens

                # The aggregated number of cached image input tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cached_image_tokens

                sig { params(input_cached_image_tokens: Integer).void }
                attr_writer :input_cached_image_tokens

                # The aggregated number of cached text input tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cached_text_tokens

                sig { params(input_cached_text_tokens: Integer).void }
                attr_writer :input_cached_text_tokens

                # The aggregated number of cached input tokens used across text, audio, and image
                # inputs. For customers subscribed to Scale Tier, this includes Scale Tier tokens.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_cached_tokens

                sig { params(input_cached_tokens: Integer).void }
                attr_writer :input_cached_tokens

                # The aggregated number of uncached image input tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_image_tokens

                sig { params(input_image_tokens: Integer).void }
                attr_writer :input_image_tokens

                # The aggregated number of uncached text input tokens used, excluding cache-write
                # tokens.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_text_tokens

                sig { params(input_text_tokens: Integer).void }
                attr_writer :input_text_tokens

                # The aggregated number of uncached input tokens used across text, audio, and
                # image inputs, excluding cache-write tokens.
                sig { returns(T.nilable(Integer)) }
                attr_reader :input_uncached_tokens

                sig { params(input_uncached_tokens: Integer).void }
                attr_writer :input_uncached_tokens

                # When `group_by=model`, this field provides the model name of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # The aggregated number of audio output tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :output_audio_tokens

                sig { params(output_audio_tokens: Integer).void }
                attr_writer :output_audio_tokens

                # The aggregated number of image output tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :output_image_tokens

                sig { params(output_image_tokens: Integer).void }
                attr_writer :output_image_tokens

                # The aggregated number of text output tokens used.
                sig { returns(T.nilable(Integer)) }
                attr_reader :output_text_tokens

                sig { params(output_text_tokens: Integer).void }
                attr_writer :output_text_tokens

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=service_tier`, this field provides the service tier of the
                # grouped usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :service_tier

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated completions usage details of the specific time bucket.
                sig do
                  params(

                    input_tokens: Integer,

                    num_model_requests: Integer,

                    output_tokens: Integer,

                    api_key_id: T.nilable(String),

                    api_source: T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::OrSymbol
                    ),

                    batch: T.nilable(T::Boolean),

                    completion_window: T.nilable(String),

                    input_audio_tokens: Integer,

                    input_cache_write_12h_tokens: Integer,

                    input_cache_write_30m_tokens: T.nilable(Integer),

                    input_cache_write_tokens: Integer,

                    input_cached_audio_tokens: Integer,

                    input_cached_image_tokens: Integer,

                    input_cached_text_tokens: Integer,

                    input_cached_tokens: Integer,

                    input_image_tokens: Integer,

                    input_text_tokens: Integer,

                    input_uncached_tokens: Integer,

                    model: T.nilable(String),

                    output_audio_tokens: Integer,

                    output_image_tokens: Integer,

                    output_text_tokens: Integer,

                    project_id: T.nilable(String),

                    service_tier: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The aggregated number of input tokens used, including cached and cache-write
                  # tokens. This includes text, audio, and image tokens. For customers subscribed to
                  # Scale Tier, this includes Scale Tier tokens.
                  input_tokens:,

                  # The count of requests made to the model.
                  num_model_requests:,

                  # The aggregated number of output tokens used across text, audio, and image
                  # outputs. For customers subscribed to Scale Tier, this includes Scale Tier
                  # tokens.
                  output_tokens:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                  # activity and `unlabeled` includes all records without published source
                  # attribution, including historical and unknown origins. Unlabeled does not imply
                  # direct API usage. Without source grouping, this field is null.
                  api_source: nil,

                  # When `group_by=batch`, this field tells whether the grouped usage result is
                  # batch or not.
                  batch: nil,

                  completion_window: nil,

                  # The aggregated number of uncached audio input tokens used.
                  input_audio_tokens: nil,

                  # The aggregated number of input tokens written to the cache with a 12-hour
                  # retention period.
                  input_cache_write_12h_tokens: nil,

                  # The aggregated number of input tokens written to the cache with a 30-minute
                  # retention period. May be absent or null for older responses.
                  input_cache_write_30m_tokens: nil,

                  # The aggregated number of input tokens written to the cache across 30-minute and
                  # 12-hour retention periods.
                  input_cache_write_tokens: nil,

                  # The aggregated number of cached audio input tokens used.
                  input_cached_audio_tokens: nil,

                  # The aggregated number of cached image input tokens used.
                  input_cached_image_tokens: nil,

                  # The aggregated number of cached text input tokens used.
                  input_cached_text_tokens: nil,

                  # The aggregated number of cached input tokens used across text, audio, and image
                  # inputs. For customers subscribed to Scale Tier, this includes Scale Tier tokens.
                  input_cached_tokens: nil,

                  # The aggregated number of uncached image input tokens used.
                  input_image_tokens: nil,

                  # The aggregated number of uncached text input tokens used, excluding cache-write
                  # tokens.
                  input_text_tokens: nil,

                  # The aggregated number of uncached input tokens used across text, audio, and
                  # image inputs, excluding cache-write tokens.
                  input_uncached_tokens: nil,

                  # When `group_by=model`, this field provides the model name of the grouped usage
                  # result.
                  model: nil,

                  # The aggregated number of audio output tokens used.
                  output_audio_tokens: nil,

                  # The aggregated number of image output tokens used.
                  output_image_tokens: nil,

                  # The aggregated number of text output tokens used.
                  output_text_tokens: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=service_tier`, this field provides the service tier of the
                  # grouped usage result.
                  service_tier: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.completions.result"
                )
                end

                sig do
                  override.returns(
                    {
                      input_tokens: Integer,
                      num_model_requests: Integer,
                      object: Symbol,
                      output_tokens: Integer,
                      api_key_id: T.nilable(String),
                      api_source: T.nilable(
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::TaggedSymbol
                      ),
                      batch: T.nilable(T::Boolean),
                      completion_window: T.nilable(String),
                      input_audio_tokens: Integer,
                      input_cache_write_12h_tokens: Integer,
                      input_cache_write_30m_tokens: T.nilable(Integer),
                      input_cache_write_tokens: Integer,
                      input_cached_audio_tokens: Integer,
                      input_cached_image_tokens: Integer,
                      input_cached_text_tokens: Integer,
                      input_cached_tokens: Integer,
                      input_image_tokens: Integer,
                      input_text_tokens: Integer,
                      input_uncached_tokens: Integer,
                      model: T.nilable(String),
                      output_audio_tokens: Integer,
                      output_image_tokens: Integer,
                      output_text_tokens: Integer,
                      project_id: T.nilable(String),
                      service_tier: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                module APISource
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  AGENTS_API = T.let(
                    :agents_api,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::TaggedSymbol
                  )
                  UNLABELED = T.let(
                    :unlabeled,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCompletionsResult::APISource::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class OrganizationUsageEmbeddingsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageEmbeddingsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The aggregated number of input tokens used.
                sig { returns(Integer) }
                attr_accessor :input_tokens

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `model`, the resolved model identifier for this usage bucket. It
                # can differ from the alias used in the request. Otherwise this field is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated embeddings usage details of the specific time bucket.
                sig do
                  params(

                    input_tokens: Integer,

                    num_model_requests: Integer,

                    api_key_id: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The aggregated number of input tokens used.
                  input_tokens:,

                  # The count of requests made to the model.
                  num_model_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `model`, the resolved model identifier for this usage bucket. It
                  # can differ from the alias used in the request. Otherwise this field is null.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.embeddings.result"
                )
                end

                sig do
                  override.returns(
                    {
                      input_tokens: Integer,
                      num_model_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageModerationsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageModerationsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The aggregated number of input tokens used.
                sig { returns(Integer) }
                attr_accessor :input_tokens

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `model`, the resolved model identifier for this usage bucket. It
                # can differ from the alias used in the request. Otherwise this field is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated moderations usage details of the specific time bucket.
                sig do
                  params(

                    input_tokens: Integer,

                    num_model_requests: Integer,

                    api_key_id: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The aggregated number of input tokens used.
                  input_tokens:,

                  # The count of requests made to the model.
                  num_model_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `model`, the resolved model identifier for this usage bucket. It
                  # can differ from the alias used in the request. Otherwise this field is null.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.moderations.result"
                )
                end

                sig do
                  override.returns(
                    {
                      input_tokens: Integer,
                      num_model_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageImagesResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageImagesResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The number of images processed.
                sig { returns(Integer) }
                attr_accessor :images

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `model`, the resolved model identifier for this usage bucket. It
                # can differ from the alias used in the request. Otherwise this field is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=size`, this field provides the image size of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :size

                # When `group_by=source`, this field provides the source of the grouped usage
                # result, possible values are `image.generation`, `image.edit`, `image.variation`.
                sig { returns(T.nilable(String)) }
                attr_accessor :source

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated images usage details of the specific time bucket.
                sig do
                  params(

                    images: Integer,

                    num_model_requests: Integer,

                    api_key_id: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    size: T.nilable(String),

                    source: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The number of images processed.
                  images:,

                  # The count of requests made to the model.
                  num_model_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `model`, the resolved model identifier for this usage bucket. It
                  # can differ from the alias used in the request. Otherwise this field is null.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=size`, this field provides the image size of the grouped usage
                  # result.
                  size: nil,

                  # When `group_by=source`, this field provides the source of the grouped usage
                  # result, possible values are `image.generation`, `image.edit`, `image.variation`.
                  source: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.images.result"
                )
                end

                sig do
                  override.returns(
                    {
                      images: Integer,
                      num_model_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      size: T.nilable(String),
                      source: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageAudioSpeechesResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioSpeechesResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The number of characters processed.
                sig { returns(Integer) }
                attr_accessor :characters

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `model`, the resolved model identifier for this usage bucket. It
                # can differ from the alias used in the request. Otherwise this field is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated audio speeches usage details of the specific time bucket.
                sig do
                  params(

                    characters: Integer,

                    num_model_requests: Integer,

                    api_key_id: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The number of characters processed.
                  characters:,

                  # The count of requests made to the model.
                  num_model_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `model`, the resolved model identifier for this usage bucket. It
                  # can differ from the alias used in the request. Otherwise this field is null.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.audio_speeches.result"
                )
                end

                sig do
                  override.returns(
                    {
                      characters: Integer,
                      num_model_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageAudioTranscriptionsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageAudioTranscriptionsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The count of requests made to the model.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # The number of seconds processed.
                sig { returns(Integer) }
                attr_accessor :seconds

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `model`, the resolved model identifier for this usage bucket. It
                # can differ from the alias used in the request. Otherwise this field is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated audio transcriptions usage details of the specific time bucket.
                sig do
                  params(

                    num_model_requests: Integer,

                    seconds: Integer,

                    api_key_id: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The count of requests made to the model.
                  num_model_requests:,

                  # The number of seconds processed.
                  seconds:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `model`, the resolved model identifier for this usage bucket. It
                  # can differ from the alias used in the request. Otherwise this field is null.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.audio_transcriptions.result"
                )
                end

                sig do
                  override.returns(
                    {
                      num_model_requests: Integer,
                      object: Symbol,
                      seconds: Integer,
                      api_key_id: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageVectorStoresResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageVectorStoresResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(Symbol) }
                attr_accessor :object

                # The vector stores usage in bytes.
                sig { returns(Integer) }
                attr_accessor :usage_bytes

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # The aggregated vector stores usage details of the specific time bucket.
                sig do
                  params(

                    usage_bytes: Integer,

                    project_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The vector stores usage in bytes.
                  usage_bytes:,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  object: :"organization.usage.vector_stores.result"
                )
                end

                sig do
                  override.returns(
                    {object: Symbol, usage_bytes: Integer, project_id: T.nilable(String)}
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageCodeInterpreterSessionsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageCodeInterpreterSessionsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The number of code interpreter sessions.
                sig { returns(Integer) }
                attr_accessor :num_sessions

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # The aggregated code interpreter sessions usage details of the specific time
                # bucket.
                sig do
                  params(

                    num_sessions: Integer,

                    project_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The number of code interpreter sessions.
                  num_sessions:,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  object: :"organization.usage.code_interpreter_sessions.result"
                )
                end

                sig do
                  override.returns(
                    {num_sessions: Integer, object: Symbol, project_id: T.nilable(String)}
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageFileSearchesResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageFileSearchesResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The count of file search calls.
                sig { returns(Integer) }
                attr_accessor :num_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # When `group_by=vector_store_id`, this field provides the vector store ID of the
                # grouped usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :vector_store_id

                # The aggregated file search calls usage details of the specific time bucket.
                sig do
                  params(

                    num_requests: Integer,

                    api_key_id: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    vector_store_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The count of file search calls.
                  num_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  # When `group_by=vector_store_id`, this field provides the vector store ID of the
                  # grouped usage result.
                  vector_store_id: nil,

                  object: :"organization.usage.file_searches.result"
                )
                end

                sig do
                  override.returns(
                    {
                      num_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String),
                      vector_store_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

              end

              class OrganizationUsageWebSearchesResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The count of model requests.
                sig { returns(Integer) }
                attr_accessor :num_model_requests

                # The count of web search calls.
                sig { returns(Integer) }
                attr_accessor :num_requests

                sig { returns(Symbol) }
                attr_accessor :object

                # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::TaggedSymbol
                    )
                  )
                }
                attr_accessor :api_source

                # When `group_by=context_level`, this field provides the search context size of
                # the grouped usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :context_level

                # When `group_by=model`, this field provides the model name of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # usage result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=user_id`, this field provides the user ID of the grouped usage
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated web search calls usage details of the specific time bucket.
                sig do
                  params(

                    num_model_requests: Integer,

                    num_requests: Integer,

                    api_key_id: T.nilable(String),

                    api_source: T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::OrSymbol
                    ),

                    context_level: T.nilable(String),

                    model: T.nilable(String),

                    project_id: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The count of model requests.
                  num_model_requests:,

                  # The count of web search calls.
                  num_requests:,

                  # When `group_by=api_key_id`, this field provides the API key ID of the grouped
                  # usage result.
                  api_key_id: nil,

                  # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                  # activity and `unlabeled` includes all records without published source
                  # attribution, including historical and unknown origins. Unlabeled does not imply
                  # direct API usage. Without source grouping, this field is null.
                  api_source: nil,

                  # When `group_by=context_level`, this field provides the search context size of
                  # the grouped usage result.
                  context_level: nil,

                  # When `group_by=model`, this field provides the model name of the grouped usage
                  # result.
                  model: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # usage result.
                  project_id: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped usage
                  # result.
                  user_id: nil,

                  object: :"organization.usage.web_searches.result"
                )
                end

                sig do
                  override.returns(
                    {
                      num_model_requests: Integer,
                      num_requests: Integer,
                      object: Symbol,
                      api_key_id: T.nilable(String),
                      api_source: T.nilable(
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::TaggedSymbol
                      ),
                      context_level: T.nilable(String),
                      model: T.nilable(String),
                      project_id: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                module APISource
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  AGENTS_API = T.let(
                    :agents_api,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::TaggedSymbol
                  )
                  UNLABELED = T.let(
                    :unlabeled,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationUsageWebSearchesResult::APISource::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class OrganizationCostsResult < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(Symbol) }
                attr_accessor :object

                # The monetary value in its associated currency.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::Amount
                    )
                  )
                }
                attr_reader :amount

                sig {
                  params(
                    amount: OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::Amount::OrHash
                  )
                    .void
                }
                attr_writer :amount

                # When `group_by=api_key_id`, this field provides the API Key ID of the grouped
                # costs result.
                sig { returns(T.nilable(String)) }
                attr_accessor :api_key_id

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::TaggedSymbol
                    )
                  )
                }
                attr_accessor :api_source

                # The background completion window for this result. When group_by includes
                # completion_window, the value is 2h, 8h, or unlabeled if the window is unknown or
                # does not apply. Otherwise, the value is null.
                sig { returns(T.nilable(String)) }
                attr_accessor :completion_window

                # When `group_by=line_item`, this field provides the line item of the grouped
                # costs result.
                sig { returns(T.nilable(String)) }
                attr_accessor :line_item

                # Cost at the list prices in effect when the usage occurred, before discounts and
                # incentives. Includes signed adjustments. Null for buckets before December 17,
                # 2026 (UTC).
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::ListAmount::OrHash
                    )
                  )
                }
                attr_accessor :list_amount

                # The model associated with the billed product, including purchased capacity. This
                # may differ from the model ID used in a request, including fine-tuned model IDs.
                # Null when line_item is null or a model association is unavailable or not
                # applicable.
                sig { returns(T.nilable(String)) }
                attr_accessor :model

                # Billing reporting-family label when grouped by model_family. Null for charges
                # without a mapping, or when not grouped by family, even if filtered. New labels
                # may be added, and some labels describe non-model charges.
                sig { returns(T.nilable(String)) }
                attr_accessor :model_family

                # When `group_by=project_id`, this field provides the project ID of the grouped
                # costs result.
                sig { returns(T.nilable(String)) }
                attr_accessor :project_id

                # When `group_by=line_item`, this field provides the quantity of the grouped costs
                # result.
                sig { returns(T.nilable(Float)) }
                attr_accessor :quantity

                # The unit of the `quantity` value. If no single supported unit applies to the
                # result, this field is `null`.
                sig { returns(T.nilable(T.any(String, OpenAI::Admin::Organization::CostQuantityUnit::OrSymbol))) }
                attr_accessor :quantity_unit

                # The billed token category: `input`, `output`, `input_cached`,
                # `input_cache_write_30m`, `input_cache_write_12h`, or `total`. For inference
                # charges, `input` excludes separately billed cache reads and writes. For Scale
                # Tier purchases, these categories describe purchased capacity. Null when
                # line_item is null or when the category is unknown or inapplicable. Additional
                # values may be introduced in the future.
                sig { returns(T.nilable(String)) }
                attr_accessor :token_type

                # When `group_by=user_id`, this field provides the user ID of the grouped costs
                # result.
                sig { returns(T.nilable(String)) }
                attr_accessor :user_id

                # The aggregated costs details of the specific time bucket.
                sig do
                  params(

                    amount: OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::Amount::OrHash,

                    api_key_id: T.nilable(String),

                    api_source: T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::OrSymbol
                    ),

                    completion_window: T.nilable(String),

                    line_item: T.nilable(String),

                    list_amount: T.nilable(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::ListAmount::OrHash
                    ),

                    model: T.nilable(String),

                    model_family: T.nilable(String),

                    project_id: T.nilable(String),

                    quantity: T.nilable(Float),

                    quantity_unit: T.nilable(T.any(String, OpenAI::Admin::Organization::CostQuantityUnit::OrSymbol)),

                    token_type: T.nilable(String),

                    user_id: T.nilable(String),

                    object: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The monetary value in its associated currency.
                  amount: nil,

                  # When `group_by=api_key_id`, this field provides the API Key ID of the grouped
                  # costs result.
                  api_key_id: nil,

                  # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                  # activity and `unlabeled` includes all records without published source
                  # attribution, including historical and unknown origins. Unlabeled does not imply
                  # direct API usage. Without source grouping, this field is null.
                  api_source: nil,

                  # The background completion window for this result. When group_by includes
                  # completion_window, the value is 2h, 8h, or unlabeled if the window is unknown or
                  # does not apply. Otherwise, the value is null.
                  completion_window: nil,

                  # When `group_by=line_item`, this field provides the line item of the grouped
                  # costs result.
                  line_item: nil,

                  # Cost at the list prices in effect when the usage occurred, before discounts and
                  # incentives. Includes signed adjustments. Null for buckets before December 17,
                  # 2026 (UTC).
                  list_amount: nil,

                  # The model associated with the billed product, including purchased capacity. This
                  # may differ from the model ID used in a request, including fine-tuned model IDs.
                  # Null when line_item is null or a model association is unavailable or not
                  # applicable.
                  model: nil,

                  # Billing reporting-family label when grouped by model_family. Null for charges
                  # without a mapping, or when not grouped by family, even if filtered. New labels
                  # may be added, and some labels describe non-model charges.
                  model_family: nil,

                  # When `group_by=project_id`, this field provides the project ID of the grouped
                  # costs result.
                  project_id: nil,

                  # When `group_by=line_item`, this field provides the quantity of the grouped costs
                  # result.
                  quantity: nil,

                  # The unit of the `quantity` value. If no single supported unit applies to the
                  # result, this field is `null`.
                  quantity_unit: nil,

                  # The billed token category: `input`, `output`, `input_cached`,
                  # `input_cache_write_30m`, `input_cache_write_12h`, or `total`. For inference
                  # charges, `input` excludes separately billed cache reads and writes. For Scale
                  # Tier purchases, these categories describe purchased capacity. Null when
                  # line_item is null or when the category is unknown or inapplicable. Additional
                  # values may be introduced in the future.
                  token_type: nil,

                  # When `group_by=user_id`, this field provides the user ID of the grouped costs
                  # result.
                  user_id: nil,

                  object: :"organization.costs.result"
                )
                end

                sig do
                  override.returns(
                    {
                      object: Symbol,
                      amount: OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::Amount,
                      api_key_id: T.nilable(String),
                      api_source: T.nilable(
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::TaggedSymbol
                      ),
                      completion_window: T.nilable(String),
                      line_item: T.nilable(String),
                      list_amount: T.nilable(
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::ListAmount::OrHash
                      ),
                      model: T.nilable(String),
                      model_family: T.nilable(String),
                      project_id: T.nilable(String),
                      quantity: T.nilable(Float),
                      quantity_unit: T.nilable(T.any(String, OpenAI::Admin::Organization::CostQuantityUnit::OrSymbol)),
                      token_type: T.nilable(String),
                      user_id: T.nilable(String)
                    }
                  )
                end
                def to_hash
                end

                class Amount < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::Amount,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # Lowercase ISO-4217 currency e.g. "usd"
                  sig { returns(T.nilable(String)) }
                  attr_reader :currency

                  sig { params(currency: String).void }
                  attr_writer :currency

                  # The numeric value of the cost.
                  sig { returns(T.nilable(Float)) }
                  attr_reader :value

                  sig { params(value: Float).void }
                  attr_writer :value

                  # The monetary value in its associated currency.
                  sig do
                    params(

                      currency: String,

                      value: Float
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # Lowercase ISO-4217 currency e.g. "usd"
                    currency: nil,

                    # The numeric value of the cost.

                    value: nil
                  )
                  end

                  sig do
                    override.returns(
                      {currency: String, value: Float}
                    )
                  end
                  def to_hash
                  end

                end

                # When grouped by `api_source`, `agents_api` identifies attributed Agents API
                # activity and `unlabeled` includes all records without published source
                # attribution, including historical and unknown origins. Unlabeled does not imply
                # direct API usage. Without source grouping, this field is null.
                module APISource
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  AGENTS_API = T.let(
                    :agents_api,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::TaggedSymbol
                  )
                  UNLABELED = T.let(
                    :unlabeled,
                    OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::APISource::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end

                class ListAmount < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::OrganizationCostsResult::ListAmount,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(String) }
                  attr_accessor :currency

                  sig { returns(Float) }
                  attr_accessor :value

                  # Cost at the list prices in effect when the usage occurred, before discounts and
                  # incentives. Includes signed adjustments. Null for buckets before December 17,
                  # 2026 (UTC).
                  sig do
                    params(

                      currency: String,

                      value: Float
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    currency:,

                    value:
                  )
                  end

                  sig do
                    override.returns(
                      {currency: String, value: Float}
                    )
                  end
                  def to_hash
                  end

                end
              end

              sig {
                override.returns(
                  T::Array[OpenAI::Models::Admin::Organization::UsageCostsResponse::Data::Result::Variants]
                )
              }
              def self.variants
              end

            end
          end

        end

      end

    end

  end
end
