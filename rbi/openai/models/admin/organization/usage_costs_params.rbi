# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class UsageCostsParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::UsageCostsParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Start time (Unix seconds) of the query time range, inclusive.
          sig { returns(Integer) }
          attr_accessor :start_time

          # Return only costs for these API keys.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :api_key_ids

          sig { params(api_key_ids: T::Array[String]).void }
          attr_writer :api_key_ids

          # Width of each time bucket in response. Currently only `1d` is supported, default
          # to `1d`.
          sig { returns(T.nilable(OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::OrSymbol)) }
          attr_reader :bucket_width

          sig { params(bucket_width: OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::OrSymbol).void }
          attr_writer :bucket_width

          # End time (Unix seconds) of the query time range, exclusive.
          sig { returns(T.nilable(Integer)) }
          attr_reader :end_time

          sig { params(end_time: Integer).void }
          attr_writer :end_time

          # Group the costs by the specified fields. Supported fields include `project_id`,
          # `user_id`, `line_item`, `api_key_id`, `api_source`, and `completion_window`.
          # Support for combining `user_id` with `project_id` grouping or the `project_ids`
          # filter depends on the organization and requested time range. Unsupported
          # combinations return HTTP 400. When grouped by `api_source`, results use
          # `agents_api` for attributed Agents API activity and `unlabeled` for all other
          # activity. Without source grouping, `api_source` is null. When grouped by
          # `completion_window`, results use `2h`, `8h`, or `unlabeled` when no known or
          # applicable window is available. Without window grouping, `completion_window` is
          # null. Unlabeled does not imply Standard traffic. The field may be omitted when
          # completion-window reporting is unavailable. Batch's 24h window and legacy Flex
          # scheduling are not included. Existing line item names and exact-name filters are
          # unchanged. Keep the same grouping and filters when following `next_page`.
          sig { returns(T.nilable(T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::OrSymbol])) }
          attr_reader :group_by

          sig { params(group_by: T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::OrSymbol]).void }
          attr_writer :group_by

          # A limit on the number of buckets to be returned. Limit can range between 1 and
          # 180, and the default is 7.
          sig { returns(T.nilable(Integer)) }
          attr_reader :limit

          sig { params(limit: Integer).void }
          attr_writer :limit

          # Return only costs for these exact line item names. Each value must match the
          # complete `line_item` value, for example `gpt-6.2-astra, input_tokens`.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :line_items

          sig { params(line_items: T::Array[String]).void }
          attr_writer :line_items

          # A cursor for use in pagination. Corresponding to the `next_page` field from the
          # previous response.
          sig { returns(T.nilable(String)) }
          attr_reader :page

          sig { params(page: String).void }
          attr_writer :page

          # Return only costs for these projects.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :project_ids

          sig { params(project_ids: T::Array[String]).void }
          attr_writer :project_ids

          sig do
            params(

              start_time: Integer,

              api_key_ids: T::Array[String],

              bucket_width: OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::OrSymbol,

              end_time: Integer,

              group_by: T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::OrSymbol],

              limit: Integer,

              line_items: T::Array[String],

              page: String,

              project_ids: T::Array[String],

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Start time (Unix seconds) of the query time range, inclusive.
            start_time:,

            # Return only costs for these API keys.
            api_key_ids: nil,

            # Width of each time bucket in response. Currently only `1d` is supported, default
            # to `1d`.
            bucket_width: nil,

            # End time (Unix seconds) of the query time range, exclusive.
            end_time: nil,

            # Group the costs by the specified fields. Supported fields include `project_id`,
            # `user_id`, `line_item`, `api_key_id`, `api_source`, and `completion_window`.
            # Support for combining `user_id` with `project_id` grouping or the `project_ids`
            # filter depends on the organization and requested time range. Unsupported
            # combinations return HTTP 400. When grouped by `api_source`, results use
            # `agents_api` for attributed Agents API activity and `unlabeled` for all other
            # activity. Without source grouping, `api_source` is null. When grouped by
            # `completion_window`, results use `2h`, `8h`, or `unlabeled` when no known or
            # applicable window is available. Without window grouping, `completion_window` is
            # null. Unlabeled does not imply Standard traffic. The field may be omitted when
            # completion-window reporting is unavailable. Batch's 24h window and legacy Flex
            # scheduling are not included. Existing line item names and exact-name filters are
            # unchanged. Keep the same grouping and filters when following `next_page`.
            group_by: nil,

            # A limit on the number of buckets to be returned. Limit can range between 1 and
            # 180, and the default is 7.
            limit: nil,

            # Return only costs for these exact line item names. Each value must match the
            # complete `line_item` value, for example `gpt-6.2-astra, input_tokens`.
            line_items: nil,

            # A cursor for use in pagination. Corresponding to the `next_page` field from the
            # previous response.
            page: nil,

            # Return only costs for these projects.
            project_ids: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                start_time: Integer,
                api_key_ids: T::Array[String],
                bucket_width: OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::OrSymbol,
                end_time: Integer,
                group_by: T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::OrSymbol],
                limit: Integer,
                line_items: T::Array[String],
                page: String,
                project_ids: T::Array[String],
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Width of each time bucket in response. Currently only `1d` is supported, default
          # to `1d`.
          module BucketWidth
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::UsageCostsParams::BucketWidth) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BUCKET_WIDTH_1D = T.let(:"1d", OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Admin::Organization::UsageCostsParams::BucketWidth::TaggedSymbol])
            }
            def self.values
            end
          end

          module GroupBy
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::UsageCostsParams::GroupBy) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PROJECT_ID = T.let(:project_id, OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol)
            USER_ID = T.let(:user_id, OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol)
            LINE_ITEM = T.let(:line_item, OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol)
            API_KEY_ID = T.let(:api_key_id, OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol)
            API_SOURCE = T.let(:api_source, OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol)
            COMPLETION_WINDOW = T.let(
              :completion_window,
              OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol
            )

            sig { override.returns(T::Array[OpenAI::Admin::Organization::UsageCostsParams::GroupBy::TaggedSymbol]) }
            def self.values
            end
          end

        end

      end

    end

  end
end
