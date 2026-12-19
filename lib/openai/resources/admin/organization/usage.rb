# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Usage
          # Get audio speeches usage details for the organization.
          #
          # @overload audio_speeches(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageAudioSpeechesParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageAudioSpeechesParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageAudioSpeechesResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageAudioSpeechesParams
          def audio_speeches(params)
            parsed, options = OpenAI::Admin::Organization::UsageAudioSpeechesParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/audio_speeches",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageAudioSpeechesResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get audio transcriptions usage details for the organization.
          #
          # @overload audio_transcriptions(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsParams
          def audio_transcriptions(params)
            parsed, options = OpenAI::Admin::Organization::UsageAudioTranscriptionsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/audio_transcriptions",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageAudioTranscriptionsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get code interpreter sessions usage details for the organization.
          #
          # @overload code_interpreter_sessions(start_time:, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, page: nil, project_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsParams
          def code_interpreter_sessions(params)
            parsed, options = OpenAI::Admin::Organization::UsageCodeInterpreterSessionsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/code_interpreter_sessions",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageCodeInterpreterSessionsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get completions usage details for the organization.
          #
          # @overload completions(start_time:, api_key_ids: nil, api_source: nil, batch: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param api_source [Symbol, OpenAI::Models::Admin::Organization::UsageCompletionsParams::APISource]
          #   Filter by product attribution. agents_api selects activity attributed to Agents;
          #   unlabeled selects all other activity this endpoint reports, including missing or
          #   unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          #   to include all eligible sources.
          #
          # @param batch [Boolean]
          #   If `true`, return batch jobs only. If `false`, return non-batch jobs only. By
          #   default, return both.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageCompletionsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageCompletionsParams::GroupBy>]
          #   Group the usage data by the specified fields. Supported fields include
          #   `project_id`, `user_id`, `api_key_id`, `model`, `batch`, `service_tier`,
          #   `api_source`, `completion_window` or any combination of them. When grouped by
          #   `api_source`, results use `agents_api` for attributed Agents API activity and
          #   `unlabeled` for all other activity. Without source grouping, `api_source` is
          #   null. When grouped by `completion_window`, results use `2h`, `8h`, or
          #   `unlabeled` when no known or applicable window is available. Without window
          #   grouping, `completion_window` is null. Unlabeled does not imply Standard
          #   traffic. The field may be omitted when completion-window reporting is
          #   unavailable. Completion window is separate from `service_tier`; Batch's 24h
          #   window and legacy Flex scheduling are not included. Keep the same grouping and
          #   filters when following `next_page`.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageCompletionsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageCompletionsParams
          def completions(params)
            parsed, options = OpenAI::Admin::Organization::UsageCompletionsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/completions",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageCompletionsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get costs details for the organization.
          #
          # @overload costs(start_time:, api_key_ids: nil, api_source: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, line_items: nil, model_families: nil, page: nil, project_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only costs for these API keys.
          #
          # @param api_source [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::APISource]
          #   Filter by product attribution. agents_api selects activity attributed to Agents;
          #   unlabeled selects all other activity this endpoint reports, including missing or
          #   unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          #   to include all eligible sources.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::BucketWidth]
          #   Width of each time bucket in response. Currently only `1d` is supported, default
          #   to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::GroupBy>]
          #   Group the costs by the specified fields. Supported fields include `project_id`,
          #   `user_id`, `line_item`, `api_key_id`, `model_family`, `api_source`, and
          #   `completion_window`. Support for combining `user_id` with `project_id` grouping
          #   or the `project_ids` filter depends on the organization and requested time
          #   range. Unsupported combinations return HTTP 400. When grouped by `api_source`,
          #   results use `agents_api` for attributed Agents API activity and `unlabeled` for
          #   all other activity. Without source grouping, `api_source` is null. When grouped
          #   by `model_family`, results include the billing reporting-family label. Charges
          #   without a mapping remain in the null family group so totals still reconcile.
          #   Without family grouping, `model_family` is null, including when a family filter
          #   is used. Family names may be added over time; clients should accept names they
          #   do not recognize. When grouped by `completion_window`, results use `2h`, `8h`,
          #   or `unlabeled` when no known or applicable window is available. Without window
          #   grouping, `completion_window` is null. Unlabeled does not imply Standard
          #   traffic. The field may be omitted when completion-window reporting is
          #   unavailable. Batch's 24h window and legacy Flex scheduling are not included.
          #   Existing line item names and exact-name filters are unchanged. Keep the same
          #   grouping and filters when following `next_page`.
          #
          # @param limit [Integer]
          #   A limit on the number of buckets to be returned. Limit can range between 1 and
          #   180, and the default is 7.
          #
          # @param line_items [Array<String>]
          #   Return only costs for these exact line item names. Each value must match the
          #   complete `line_item` value, for example `gpt-6.3-astra, input_tokens`.
          #
          # @param model_families [String, Symbol, Array<String, Symbol>, OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies]
          #   Filter by exact billing reporting-family names. Pass one name or repeat
          #   model_families[] for multiple names; any listed name may match, and other
          #   filters still apply. Unknown nonempty names match no records. Omit for all
          #   families. Empty strings, empty arrays, and empty array entries are invalid.
          #   Wildcards, aliases, and a selector for the null family are not supported.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only costs for these projects.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageCostsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageCostsParams
          def costs(params)
            parsed, options = OpenAI::Admin::Organization::UsageCostsParams.dump_request(params)
            parsed.delete(:model_families) if parsed[:model_families].nil?
            if parsed[:model_families].is_a?(::Array) && parsed[:model_families].length < 1
              raise ::ArgumentError, "model_families must contain at least 1 item(s)"
            end

            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/costs",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageCostsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get Decisions API usage details for the organization.
          #
          # @overload decisions(start_time:, api_key_ids: nil, batch: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>, nil]
          #   Return only usage for these API keys.
          #
          # @param batch [Boolean, nil]
          #   If `true`, return batch jobs only. If `false`, return non-batch jobs only. By
          #   default, return both.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageDecisionsParams::BucketWidth, nil]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer, nil]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageDecisionsParams::GroupBy>, nil]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model`, `batch`, `service_tier`,
          #   `api_source` or any combination of them. When grouped by `api_source`, results
          #   use `agents_api` for attributed Agents API activity and `unlabeled` for all
          #   other activity. Without source grouping, `api_source` is null.
          #
          # @param limit [Integer, nil]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>, nil]
          #   Return only usage for these models.
          #
          # @param page [String, nil]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>, nil]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>, nil]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageDecisionsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageDecisionsParams
          def decisions(params)
            parsed, options = OpenAI::Admin::Organization::UsageDecisionsParams.dump_request(params)
            # Nil optional filters mean unset; empty query values fail backend parsing.
            query = OpenAI::Internal::Util.encode_query_params(parsed.compact)
            @client.request(
              method: :get,
              path: "organization/usage/decisions",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageDecisionsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get embeddings usage details for the organization.
          #
          # @overload embeddings(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageEmbeddingsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageEmbeddingsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageEmbeddingsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageEmbeddingsParams
          def embeddings(params)
            parsed, options = OpenAI::Admin::Organization::UsageEmbeddingsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/embeddings",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageEmbeddingsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get file search calls usage details for the organization.
          #
          # @overload file_search_calls(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, page: nil, project_ids: nil, user_ids: nil, vector_store_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageFileSearchCallsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageFileSearchCallsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `vector_store_id` or any combination of
          #   them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param vector_store_ids [Array<String>]
          #   Return only usage for these vector stores.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageFileSearchCallsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageFileSearchCallsParams
          def file_search_calls(params)
            parsed, options = OpenAI::Admin::Organization::UsageFileSearchCallsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/file_search_calls",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageFileSearchCallsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get images usage details for the organization.
          #
          # @overload images(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, sizes: nil, sources: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageImagesParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageImagesParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model`, `size`, `source` or any
          #   combination of them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param sizes [Array<Symbol, OpenAI::Models::Admin::Organization::UsageImagesParams::Size>]
          #   Return only usages for these image sizes. Possible values are `256x256`,
          #   `512x512`, `1024x1024`, `1792x1792`, `1024x1792` or any combination of them.
          #
          # @param sources [Array<Symbol, OpenAI::Models::Admin::Organization::UsageImagesParams::Source>]
          #   Return only usages for these sources. Possible values are `image.generation`,
          #   `image.edit`, `image.variation` or any combination of them.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageImagesResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageImagesParams
          def images(params)
            parsed, options = OpenAI::Admin::Organization::UsageImagesParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/images",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageImagesResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get moderations usage details for the organization.
          #
          # @overload moderations(start_time:, api_key_ids: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageModerationsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageModerationsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model` or any combination of them.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageModerationsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageModerationsParams
          def moderations(params)
            parsed, options = OpenAI::Admin::Organization::UsageModerationsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/moderations",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageModerationsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get vector stores usage details for the organization.
          #
          # @overload vector_stores(start_time:, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, page: nil, project_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageVectorStoresParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageVectorStoresParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageVectorStoresResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageVectorStoresParams
          def vector_stores(params)
            parsed, options = OpenAI::Admin::Organization::UsageVectorStoresParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/vector_stores",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageVectorStoresResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # Get web search calls usage details for the organization.
          #
          # @overload web_search_calls(start_time:, api_key_ids: nil, bucket_width: nil, context_levels: nil, end_time: nil, group_by: nil, limit: nil, models: nil, page: nil, project_ids: nil, user_ids: nil, request_options: {})
          #
          # @param start_time [Integer]
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          # @param api_key_ids [Array<String>]
          #   Return only usage for these API keys.
          #
          # @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageWebSearchCallsParams::BucketWidth]
          #   Width of each time bucket in response. Currently `1m`, `1h` and `1d` are
          #   supported, default to `1d`.
          #
          # @param context_levels [Array<Symbol, OpenAI::Models::Admin::Organization::UsageWebSearchCallsParams::ContextLevel>]
          #   Return only web search usage for these context levels.
          #
          # @param end_time [Integer]
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          # @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageWebSearchCallsParams::GroupBy>]
          #   Group the usage data by the specified fields. Support fields include
          #   `project_id`, `user_id`, `api_key_id`, `model`, `context_level`, `api_source` or
          #   any combination of them. When grouped by `api_source`, results use `agents_api`
          #   for attributed Agents API activity and `unlabeled` for all other activity.
          #   Without source grouping, `api_source` is null.
          #
          # @param limit [Integer]
          #   Specifies the number of buckets to return.
          #
          #   - `bucket_width=1d`: default: 7, max: 31
          #   - `bucket_width=1h`: default: 24, max: 168
          #   - `bucket_width=1m`: default: 60, max: 1440
          #
          # @param models [Array<String>]
          #   Return only usage for these models.
          #
          # @param page [String]
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          # @param project_ids [Array<String>]
          #   Return only usage for these projects.
          #
          # @param user_ids [Array<String>]
          #   Return only usage for these users.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Admin::Organization::UsageWebSearchCallsResponse]
          #
          # @see OpenAI::Models::Admin::Organization::UsageWebSearchCallsParams
          def web_search_calls(params)
            parsed, options = OpenAI::Admin::Organization::UsageWebSearchCallsParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "organization/usage/web_search_calls",
              query: query,
              model: OpenAI::Models::Admin::Organization::UsageWebSearchCallsResponse,
              security: {admin_api_key_auth: true},
              options: options
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
