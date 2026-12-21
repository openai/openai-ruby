# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class UsageCompletionsParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::UsageCompletionsParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Start time (Unix seconds) of the query time range, inclusive.
          sig { returns(Integer) }
          attr_accessor :start_time

          # Return only usage for these API keys.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :api_key_ids

          sig { params(api_key_ids: T::Array[String]).void }
          attr_writer :api_key_ids

          # Filter by product attribution. agents_api selects activity attributed to Agents;
          # unlabeled selects all other activity this endpoint reports, including missing or
          # unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          # to include all eligible sources.
          sig { returns(T.nilable(OpenAI::Admin::Organization::UsageCompletionsParams::APISource::OrSymbol)) }
          attr_reader :api_source

          sig { params(api_source: OpenAI::Admin::Organization::UsageCompletionsParams::APISource::OrSymbol).void }
          attr_writer :api_source

          # If `true`, return batch jobs only. If `false`, return non-batch jobs only. By
          # default, return both.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :batch

          sig { params(batch: T::Boolean).void }
          attr_writer :batch

          # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          # supported, default to `1d`.
          sig { returns(T.nilable(OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::OrSymbol)) }
          attr_reader :bucket_width

          sig { params(bucket_width: OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::OrSymbol).void }
          attr_writer :bucket_width

          # End time (Unix seconds) of the query time range, exclusive.
          sig { returns(T.nilable(Integer)) }
          attr_reader :end_time

          sig { params(end_time: Integer).void }
          attr_writer :end_time

          # Group the usage data by the specified fields. Supported fields include
          # `project_id`, `user_id`, `api_key_id`, `model`, `batch`, `service_tier`,
          # `api_source`, `completion_window` or any combination of them. When grouped by
          # `api_source`, results use `agents_api` for attributed Agents API activity and
          # `unlabeled` for all other activity. Without source grouping, `api_source` is
          # null. When grouped by `completion_window`, results use `2h`, `8h`, or
          # `unlabeled` when no known or applicable window is available. Without window
          # grouping, `completion_window` is null. Unlabeled does not imply Standard
          # traffic. The field may be omitted when completion-window reporting is
          # unavailable. Completion window is separate from `service_tier`; Batch's 24h
          # window and legacy Flex scheduling are not included. Keep the same grouping and
          # filters when following `next_page`.
          sig { returns(T.nilable(T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::OrSymbol])) }
          attr_reader :group_by

          sig {
            params(group_by: T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::OrSymbol]).void
          }
          attr_writer :group_by

          # Specifies the number of buckets to return.
          #
          # - `bucket_width=1d`: default: 7, max: 31
          # - `bucket_width=1h`: default: 24, max: 168
          # - `bucket_width=1m`: default: 60, max: 1440
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Return only usage for these models.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :models

          sig { params(models: T::Array[String]).void }
          attr_writer :models

          # A cursor for use in pagination. Corresponding to the `next_page` field from the
          # previous response.
          sig { returns(T.nilable(String)) }
          attr_reader :page

          sig { params(page: String).void }
          attr_writer :page

          # Return only usage for these projects.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :project_ids

          sig { params(project_ids: T::Array[String]).void }
          attr_writer :project_ids

          # Return only usage for these users.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :user_ids

          sig { params(user_ids: T::Array[String]).void }
          attr_writer :user_ids

          sig do
            params(

              start_time: Integer,

              api_key_ids: T::Array[String],

              api_source: OpenAI::Admin::Organization::UsageCompletionsParams::APISource::OrSymbol,

              batch: T::Boolean,

              bucket_width: OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::OrSymbol,

              end_time: Integer,

              group_by: T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::OrSymbol],

              limit: Integer,

              models: T::Array[String],

              page: String,

              project_ids: T::Array[String],

              user_ids: T::Array[String],

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,

            # Return only usage for these API keys.
            api_key_ids: nil,

            # Filter by product attribution. agents_api selects activity attributed to Agents;
            # unlabeled selects all other activity this endpoint reports, including missing or
            # unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
            # to include all eligible sources.
            api_source: nil,

            # If `true`, return batch jobs only. If `false`, return non-batch jobs only. By
            # default, return both.
            batch: nil,

            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,

            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,

            # Group the usage data by the specified fields. Supported fields include
            # `project_id`, `user_id`, `api_key_id`, `model`, `batch`, `service_tier`,
            # `api_source`, `completion_window` or any combination of them. When grouped by
            # `api_source`, results use `agents_api` for attributed Agents API activity and
            # `unlabeled` for all other activity. Without source grouping, `api_source` is
            # null. When grouped by `completion_window`, results use `2h`, `8h`, or
            # `unlabeled` when no known or applicable window is available. Without window
            # grouping, `completion_window` is null. Unlabeled does not imply Standard
            # traffic. The field may be omitted when completion-window reporting is
            # unavailable. Completion window is separate from `service_tier`; Batch's 24h
            # window and legacy Flex scheduling are not included. Keep the same grouping and
            # filters when following `next_page`.
            group_by: nil,

            # Specifies the number of buckets to return.
            #
            # - `bucket_width=1d`: default: 7, max: 31
            # - `bucket_width=1h`: default: 24, max: 168
            # - `bucket_width=1m`: default: 60, max: 1440
            limit: nil,

            # Return only usage for these models.
            models: nil,

            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,

            # Return only usage for these projects.
            project_ids: nil,

            # Return only usage for these users.
            user_ids: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                start_time: Integer,
                api_key_ids: T::Array[String],
                api_source: OpenAI::Admin::Organization::UsageCompletionsParams::APISource::OrSymbol,
                batch: T::Boolean,
                bucket_width: OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::OrSymbol,
                end_time: Integer,
                group_by: T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::OrSymbol],
                limit: Integer,
                models: T::Array[String],
                page: String,
                project_ids: T::Array[String],
                user_ids: T::Array[String],
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Filter by product attribution. agents_api selects activity attributed to Agents;
          # unlabeled selects all other activity this endpoint reports, including missing or
          # unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          # to include all eligible sources.
          module APISource
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Admin::Organization::UsageCompletionsParams::APISource)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AGENTS_API = T.let(
              :agents_api,
              OpenAI::Admin::Organization::UsageCompletionsParams::APISource::TaggedSymbol
            )
            UNLABELED = T.let(:unlabeled, OpenAI::Admin::Organization::UsageCompletionsParams::APISource::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::APISource::TaggedSymbol])
            }
            def self.values
            end
          end

          # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          # supported, default to `1d`.
          module BucketWidth
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BUCKET_WIDTH_1M = T.let(
              :"1m",
              OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::TaggedSymbol
            )
            BUCKET_WIDTH_1H = T.let(
              :"1h",
              OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::TaggedSymbol
            )
            BUCKET_WIDTH_1D = T.let(
              :"1d",
              OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::BucketWidth::TaggedSymbol])
            }
            def self.values
            end
          end

          module GroupBy
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PROJECT_ID = T.let(:project_id, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            USER_ID = T.let(:user_id, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            API_KEY_ID = T.let(:api_key_id, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            MODEL = T.let(:model, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            BATCH = T.let(:batch, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            SERVICE_TIER = T.let(
              :service_tier,
              OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol
            )
            API_SOURCE = T.let(:api_source, OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol)
            COMPLETION_WINDOW = T.let(
              :completion_window,
              OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Admin::Organization::UsageCompletionsParams::GroupBy::TaggedSymbol])
            }
            def self.values
            end
          end

        end

      end

    end

  end
end
