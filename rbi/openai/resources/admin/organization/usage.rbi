# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Usage

          # Get audio speeches usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageAudioSpeechesParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageAudioSpeechesParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageAudioSpeechesResponse)
          }
          def audio_speeches(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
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

          # Get audio transcriptions usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageAudioTranscriptionsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageAudioTranscriptionsParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsResponse)
          }
          def audio_transcriptions(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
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

          # Get code interpreter sessions usage details for the organization.
          sig {
            params(
              start_time: Integer,
              bucket_width: OpenAI::Admin::Organization::UsageCodeInterpreterSessionsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageCodeInterpreterSessionsParams::GroupBy::OrSymbol],
              limit: Integer,
              page: String,
              project_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsResponse)
          }
          def code_interpreter_sessions(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`.
            group_by: nil,
            # Specifies the number of buckets to return.
            #
            # - `bucket_width=1d`: default: 7, max: 31
            # - `bucket_width=1h`: default: 24, max: 168
            # - `bucket_width=1m`: default: 60, max: 1440
            limit: nil,
            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,
            # Return only usage for these projects.
            project_ids: nil,
            request_options: {}
          )
          end

          # Get completions usage details for the organization.
          sig {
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
              .returns(OpenAI::Models::Admin::Organization::UsageCompletionsResponse)
          }
          def completions(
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

          # Get costs details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              api_source: OpenAI::Admin::Organization::UsageCostsParams::APISource::OrSymbol,
              bucket_width: OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::OrSymbol],
              limit: Integer,
              line_items: T::Array[String],
              model_families: OpenAI::Admin::Organization::UsageCostsParams::ModelFamilies::Variants,
              page: String,
              project_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageCostsResponse)
          }
          def costs(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only costs for these API keys.
            api_key_ids: nil,
            # Filter by product attribution. agents_api selects activity attributed to Agents;
            # unlabeled selects all other activity this endpoint reports, including missing or
            # unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
            # to include all eligible sources.
            api_source: nil,
            # Width of each time bucket in response. Currently only `1d` is supported, default
            # to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the costs by the specified fields. Supported fields include `project_id`,
            # `user_id`, `line_item`, `api_key_id`, `model_family`, `api_source`, and
            # `completion_window`. Support for combining `user_id` with `project_id` grouping
            # or the `project_ids` filter depends on the organization and requested time
            # range. Unsupported combinations return HTTP 400. When grouped by `api_source`,
            # results use `agents_api` for attributed Agents API activity and `unlabeled` for
            # all other activity. Without source grouping, `api_source` is null. When grouped
            # by `model_family`, results include the billing reporting-family label. Charges
            # without a mapping remain in the null family group so totals still reconcile.
            # Without family grouping, `model_family` is null, including when a family filter
            # is used. Family names may be added over time; clients should accept names they
            # do not recognize. When grouped by `completion_window`, results use `2h`, `8h`,
            # or `unlabeled` when no known or applicable window is available. Without window
            # grouping, `completion_window` is null. Unlabeled does not imply Standard
            # traffic. The field may be omitted when completion-window reporting is
            # unavailable. Batch's 24h window and legacy Flex scheduling are not included.
            # Existing line item names and exact-name filters are unchanged. Keep the same
            # grouping and filters when following `next_page`.
            group_by: nil,
            # A limit on the number of buckets to be returned. Limit can range between 1 and
            # 180, and the default is 7.
            limit: nil,
            # Return only costs for these exact line item names. Each value must match the
            # complete `line_item` value, for example `gpt-6.3-astra, input_tokens`.
            line_items: nil,
            # Filter by exact billing reporting-family names. Pass one name or repeat
            # model_families[] for multiple names; any listed name may match, and other
            # filters still apply. Unknown nonempty names match no records. Omit for all
            # families. Empty strings, empty arrays, and empty array entries are invalid.
            # Wildcards, aliases, and a selector for the null family are not supported.
            model_families: nil,
            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,
            # Return only costs for these projects.
            project_ids: nil,
            request_options: {}
          )
          end

          # Get Decisions API usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T.nilable(T::Array[String]),
              batch: T.nilable(T::Boolean),
              bucket_width: T.nilable(OpenAI::Admin::Organization::UsageDecisionsParams::BucketWidth::OrSymbol),
              end_time: T.nilable(Integer),
              group_by: T.nilable(T::Array[OpenAI::Admin::Organization::UsageDecisionsParams::GroupBy::OrSymbol]),
              limit: T.nilable(Integer),
              models: T.nilable(T::Array[String]),
              page: T.nilable(String),
              project_ids: T.nilable(T::Array[String]),
              user_ids: T.nilable(T::Array[String]),
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageDecisionsResponse)
          }
          def decisions(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # If `true`, return batch jobs only. If `false`, return non-batch jobs only. By
            # default, return both.
            batch: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model`, `batch`, `service_tier`,
            # `api_source` or any combination of them. When grouped by `api_source`, results
            # use `agents_api` for attributed Agents API activity and `unlabeled` for all
            # other activity. Without source grouping, `api_source` is null.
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

          # Get embeddings usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageEmbeddingsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageEmbeddingsParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageEmbeddingsResponse)
          }
          def embeddings(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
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

          # Get file search calls usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageFileSearchCallsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageFileSearchCallsParams::GroupBy::OrSymbol],
              limit: Integer,
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              vector_store_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageFileSearchCallsResponse)
          }
          def file_search_calls(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `vector_store_id` or any combination of
            # them.
            group_by: nil,
            # Specifies the number of buckets to return.
            #
            # - `bucket_width=1d`: default: 7, max: 31
            # - `bucket_width=1h`: default: 24, max: 168
            # - `bucket_width=1m`: default: 60, max: 1440
            limit: nil,
            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,
            # Return only usage for these projects.
            project_ids: nil,
            # Return only usage for these users.
            user_ids: nil,
            # Return only usage for these vector stores.
            vector_store_ids: nil,
            request_options: {}
          )
          end

          # Get images usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageImagesParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageImagesParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              sizes: T::Array[OpenAI::Admin::Organization::UsageImagesParams::Size::OrSymbol],
              sources: T::Array[OpenAI::Admin::Organization::UsageImagesParams::Source::OrSymbol],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageImagesResponse)
          }
          def images(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model`, `size`, `source` or any
            # combination of them.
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
            # Return only usages for these image sizes. Possible values are `256x256`,
            # `512x512`, `1024x1024`, `1792x1792`, `1024x1792` or any combination of them.
            sizes: nil,
            # Return only usages for these sources. Possible values are `image.generation`,
            # `image.edit`, `image.variation` or any combination of them.
            sources: nil,
            # Return only usage for these users.
            user_ids: nil,
            request_options: {}
          )
          end

          # Get moderations usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageModerationsParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageModerationsParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageModerationsResponse)
          }
          def moderations(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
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

          # Get vector stores usage details for the organization.
          sig {
            params(
              start_time: Integer,
              bucket_width: OpenAI::Admin::Organization::UsageVectorStoresParams::BucketWidth::OrSymbol,
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageVectorStoresParams::GroupBy::OrSymbol],
              limit: Integer,
              page: String,
              project_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageVectorStoresResponse)
          }
          def vector_stores(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`.
            group_by: nil,
            # Specifies the number of buckets to return.
            #
            # - `bucket_width=1d`: default: 7, max: 31
            # - `bucket_width=1h`: default: 24, max: 168
            # - `bucket_width=1m`: default: 60, max: 1440
            limit: nil,
            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,
            # Return only usage for these projects.
            project_ids: nil,
            request_options: {}
          )
          end

          # Get web search calls usage details for the organization.
          sig {
            params(
              start_time: Integer,
              api_key_ids: T::Array[String],
              bucket_width: OpenAI::Admin::Organization::UsageWebSearchCallsParams::BucketWidth::OrSymbol,
              context_levels: T::Array[OpenAI::Admin::Organization::UsageWebSearchCallsParams::ContextLevel::OrSymbol],
              end_time: Integer,
              group_by: T::Array[OpenAI::Admin::Organization::UsageWebSearchCallsParams::GroupBy::OrSymbol],
              limit: Integer,
              models: T::Array[String],
              page: String,
              project_ids: T::Array[String],
              user_ids: T::Array[String],
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Models::Admin::Organization::UsageWebSearchCallsResponse)
          }
          def web_search_calls(
            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,
            # Return only usage for these API keys.
            api_key_ids: nil,
            # Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
            # supported, default to `1d`.
            bucket_width: nil,
            # Return only web search usage for these context levels.
            context_levels: nil,
            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,
            # Group the usage data by the specified fields. Support fields include
            # `project_id`, `user_id`, `api_key_id`, `model`, `context_level`, `api_source` or
            # any combination of them. When grouped by `api_source`, results use `agents_api`
            # for attributed Agents API activity and `unlabeled` for all other activity.
            # Without source grouping, `api_source` is null.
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

          # @api private
          sig { params(client: OpenAI::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end

      end

    end

  end
end
