# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Usage#costs
        class UsageCostsParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute start_time
          #   Start time (Unix seconds) of the query time range, inclusive.
          #
          #   @return [Integer]
          required :start_time, Integer

          # @!attribute api_key_ids
          #   Return only costs for these API keys.
          #
          #   @return [Array<String>, nil]
          optional :api_key_ids, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute api_source
          #   Filter by product attribution. agents_api selects activity attributed to Agents;
          #   unlabeled selects all other activity this endpoint reports, including missing or
          #   unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          #   to include all eligible sources.
          #
          #   @return [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::APISource, nil]
          optional :api_source, enum: -> { OpenAI::Admin::Organization::UsageCostsParams::APISource }

          # @!attribute bucket_width
          #   Width of each time bucket in response. Currently only `1d` is supported, default
          #   to `1d`.
          #
          #   @return [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::BucketWidth, nil]
          optional :bucket_width, enum: -> { OpenAI::Admin::Organization::UsageCostsParams::BucketWidth }

          # @!attribute end_time
          #   End time (Unix seconds) of the query time range, exclusive.
          #
          #   @return [Integer, nil]
          optional :end_time, Integer

          # @!attribute group_by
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
          #   @return [Array<Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::GroupBy>, nil]
          optional(
            :group_by,
            -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Admin::Organization::UsageCostsParams::GroupBy] }
          )

          # @!attribute limit
          #   A limit on the number of buckets to be returned. Limit can range between 1 and
          #   180, and the default is 7.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute line_items
          #   Return only costs for these exact line item names. Each value must match the
          #   complete `line_item` value, for example `gpt-6.3-astra, input_tokens`.
          #
          #   @return [Array<String>, nil]
          optional :line_items, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute model_families
          #   Filter by exact billing reporting-family names. Pass one name or repeat
          #   model_families[] for multiple names; any listed name may match, and other
          #   filters still apply. Unknown nonempty names match no records. Omit for all
          #   families. Empty strings, empty arrays, and empty array entries are invalid.
          #   Wildcards, aliases, and a selector for the null family are not supported.
          #
          #   @return [String, Symbol, Array<String, Symbol>, OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies, nil]
          optional :model_families, union: -> { OpenAI::Admin::Organization::UsageCostsParams::ModelFamilies }

          # @!attribute page
          #   A cursor for use in pagination. Corresponding to the `next_page` field from the
          #   previous response.
          #
          #   @return [String, nil]
          optional :page, String

          # @!attribute project_ids
          #   Return only costs for these projects.
          #
          #   @return [Array<String>, nil]
          optional :project_ids, OpenAI::Internal::Type::ArrayOf[String]

          # @!method initialize(start_time:, api_key_ids: nil, api_source: nil, bucket_width: nil, end_time: nil, group_by: nil, limit: nil, line_items: nil, model_families: nil, page: nil, project_ids: nil, request_options: {})
          #   @param start_time [Integer]
          #     Start time (Unix seconds) of the query time range, inclusive.
          #
          #   @param api_key_ids [Array<String>]
          #     Return only costs for these API keys.
          #
          #   @param api_source [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::APISource]
          #     Filter by product attribution. agents_api selects activity attributed to Agents;
          #     unlabeled selects all other activity this endpoint reports, including missing or
          #     unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          #     to include all eligible sources.
          #
          #   @param bucket_width [Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::BucketWidth]
          #     Width of each time bucket in response. Currently only `1d` is supported, default
          #     to `1d`.
          #
          #   @param end_time [Integer]
          #     End time (Unix seconds) of the query time range, exclusive.
          #
          #   @param group_by [Array<Symbol, OpenAI::Models::Admin::Organization::UsageCostsParams::GroupBy>]
          #     Group the costs by the specified fields. Supported fields include `project_id`,
          #     `user_id`, `line_item`, `api_key_id`, `model_family`, `api_source`, and
          #     `completion_window`. Support for combining `user_id` with `project_id` grouping
          #     or the `project_ids` filter depends on the organization and requested time
          #     range. Unsupported combinations return HTTP 400. When grouped by `api_source`,
          #     results use `agents_api` for attributed Agents API activity and `unlabeled` for
          #     all other activity. Without source grouping, `api_source` is null. When grouped
          #     by `model_family`, results include the billing reporting-family label. Charges
          #     without a mapping remain in the null family group so totals still reconcile.
          #     Without family grouping, `model_family` is null, including when a family filter
          #     is used. Family names may be added over time; clients should accept names they
          #     do not recognize. When grouped by `completion_window`, results use `2h`, `8h`,
          #     or `unlabeled` when no known or applicable window is available. Without window
          #     grouping, `completion_window` is null. Unlabeled does not imply Standard
          #     traffic. The field may be omitted when completion-window reporting is
          #     unavailable. Batch's 24h window and legacy Flex scheduling are not included.
          #     Existing line item names and exact-name filters are unchanged. Keep the same
          #     grouping and filters when following `next_page`.
          #
          #   @param limit [Integer]
          #     A limit on the number of buckets to be returned. Limit can range between 1 and
          #     180, and the default is 7.
          #
          #   @param line_items [Array<String>]
          #     Return only costs for these exact line item names. Each value must match the
          #     complete `line_item` value, for example `gpt-6.3-astra, input_tokens`.
          #
          #   @param model_families [String, Symbol, Array<String, Symbol>, OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies]
          #     Filter by exact billing reporting-family names. Pass one name or repeat
          #     model_families[] for multiple names; any listed name may match, and other
          #     filters still apply. Unknown nonempty names match no records. Omit for all
          #     families. Empty strings, empty arrays, and empty array entries are invalid.
          #     Wildcards, aliases, and a selector for the null family are not supported.
          #
          #   @param page [String]
          #     A cursor for use in pagination. Corresponding to the `next_page` field from the
          #     previous response.
          #
          #   @param project_ids [Array<String>]
          #     Return only costs for these projects.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          # Filter by product attribution. agents_api selects activity attributed to Agents;
          # unlabeled selects all other activity this endpoint reports, including missing or
          # unknown attribution. Unlabeled does not necessarily mean Direct API usage. Omit
          # to include all eligible sources.
          module APISource
            extend OpenAI::Internal::Type::Enum

            AGENTS_API = :agents_api
            UNLABELED = :unlabeled

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Width of each time bucket in response. Currently only `1d` is supported, default
          # to `1d`.
          module BucketWidth
            extend OpenAI::Internal::Type::Enum

            BUCKET_WIDTH_1D = :"1d"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          module GroupBy
            extend OpenAI::Internal::Type::Enum

            PROJECT_ID = :project_id
            USER_ID = :user_id
            LINE_ITEM = :line_item
            API_KEY_ID = :api_key_id
            MODEL_FAMILY = :model_family
            API_SOURCE = :api_source
            COMPLETION_WINDOW = :completion_window

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Filter by exact billing reporting-family names. Pass one name or repeat
          # model_families[] for multiple names; any listed name may match, and other
          # filters still apply. Unknown nonempty names match no records. Omit for all
          # families. Empty strings, empty arrays, and empty array entries are invalid.
          # Wildcards, aliases, and a selector for the null family are not supported.
          module ModelFamilies
            extend OpenAI::Internal::Type::Union

            variant String

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_5_5 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_5_4 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_5_2 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_5_1 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_5 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_4_1 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::GPT_4O }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::O3 }

            variant const: -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::O4_MINI }

            variant -> { OpenAI::Models::Admin::Organization::UsageCostsParams::ModelFamilies::CostModelFamilyArray }

            # @!method self.variants
            #   @return [Array(String, Symbol, Array<String, Symbol>)]

            # @type [OpenAI::Internal::Type::Converter]
            CostModelFamilyArray = OpenAI::Internal::Type::ArrayOf[
              union: -> { OpenAI::Admin::Organization::CostModelFamily }
            ]

            define_sorbet_constant!(:Variants) do
              T.type_alias do
                T.any(
                  String,
                  OpenAI::Admin::Organization::UsageCostsParams::ModelFamilies::TaggedSymbol,
                  T::Array[OpenAI::Admin::Organization::CostModelFamily::Variants]
                )
              end
            end

            # @!group

            GPT_5_5 = :"gpt-5.5"
            GPT_5_4 = :"gpt-5.4"
            GPT_5_2 = :"gpt-5.2"
            GPT_5_1 = :"gpt-5.1"
            GPT_5 = :"gpt-5"
            GPT_4_1 = :"gpt-4.1"
            GPT_4O = :"gpt-4o"
            O3 = :o3
            O4_MINI = :"o4-mini"

            # @!endgroup
          end
        end
      end
    end
  end
end
