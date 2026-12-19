# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaWebSearchPreviewTool < OpenAI::Internal::Type::BaseModel
        # @!attribute type
        #   The type of the web search tool. One of `web_search_preview` or
        #   `web_search_preview_2025_03_11`.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::Type]
        required :type, enum: -> { OpenAI::Beta::BetaWebSearchPreviewTool::Type }

        # @!attribute search_content_types
        #   Response only. Omit this field when using `web_search_preview` or
        #   `web_search_preview_2025_03_11`. To choose which content types to search, use
        #   `web_search`.
        #
        #   @return [Array<Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::SearchContentType>, nil]
        optional(
          :search_content_types,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::BetaWebSearchPreviewTool::SearchContentType] }
        )

        # @!attribute search_context_size
        #   High level guidance for the amount of context window space to use for the
        #   search. One of `low`, `medium`, or `high`. `medium` is the default.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::SearchContextSize, nil]
        optional :search_context_size, enum: -> { OpenAI::Beta::BetaWebSearchPreviewTool::SearchContextSize }

        # @!attribute user_location
        #   The approximate location of the user. If omitted or null, defaults to the United
        #   States. To avoid this fallback, pass `{"type": "approximate"}` without location
        #   fields. To localize results, provide the relevant location fields.
        #
        #   @return [OpenAI::Models::Beta::BetaWebSearchPreviewTool::UserLocation, nil]
        optional :user_location, -> { OpenAI::Beta::BetaWebSearchPreviewTool::UserLocation }, nil?: true

        # @!method initialize(type:, search_content_types: nil, search_context_size: nil, user_location: nil)
        #   This tool searches the web for relevant results to use in a response. Learn more
        #   about the
        #   [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        #
        #   @param type [Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::Type]
        #     The type of the web search tool. One of `web_search_preview` or
        #     `web_search_preview_2025_03_11`.
        #
        #   @param search_content_types [Array<Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::SearchContentType>]
        #     Response only. Omit this field when using `web_search_preview` or
        #     `web_search_preview_2025_03_11`. To choose which content types to search, use
        #     `web_search`.
        #
        #   @param search_context_size [Symbol, OpenAI::Models::Beta::BetaWebSearchPreviewTool::SearchContextSize]
        #     High level guidance for the amount of context window space to use for the
        #     search. One of `low`, `medium`, or `high`. `medium` is the default.
        #
        #   @param user_location [OpenAI::Models::Beta::BetaWebSearchPreviewTool::UserLocation, nil]
        #     The approximate location of the user. If omitted or null, defaults to the United
        #     States. To avoid this fallback, pass `{"type": "approximate"}` without location
        #     fields. To localize results, provide the relevant location fields.

        # The type of the web search tool. One of `web_search_preview` or
        # `web_search_preview_2025_03_11`.
        #
        # @see OpenAI::Models::Beta::BetaWebSearchPreviewTool#type
        module Type
          extend OpenAI::Internal::Type::Enum

          WEB_SEARCH_PREVIEW = :web_search_preview
          WEB_SEARCH_PREVIEW_2025_03_11 = :web_search_preview_2025_03_11

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        module SearchContentType
          extend OpenAI::Internal::Type::Enum

          TEXT = :text
          IMAGE = :image

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # High level guidance for the amount of context window space to use for the
        # search. One of `low`, `medium`, or `high`. `medium` is the default.
        #
        # @see OpenAI::Models::Beta::BetaWebSearchPreviewTool#search_context_size
        module SearchContextSize
          extend OpenAI::Internal::Type::Enum

          LOW = :low
          MEDIUM = :medium
          HIGH = :high

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaWebSearchPreviewTool#user_location
        class UserLocation < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of location approximation. Always `approximate`.
          #
          #   @return [Symbol, :approximate]
          required :type, const: :approximate

          # @!attribute city
          #   Free text input for the city of the user, e.g. `San Francisco`.
          #
          #   @return [String, nil]
          optional :city, String, nil?: true

          # @!attribute country
          #   The two-letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1) of
          #   the user, e.g. `US`.
          #
          #   @return [String, nil]
          optional :country, String, nil?: true

          # @!attribute region
          #   Free text input for the region of the user, e.g. `California`.
          #
          #   @return [String, nil]
          optional :region, String, nil?: true

          # @!attribute timezone
          #   The [IANA timezone](https://timeapi.io/documentation/iana-timezones) of the
          #   user, e.g. `America/Los_Angeles`.
          #
          #   @return [String, nil]
          optional :timezone, String, nil?: true

          # @!method initialize(city: nil, country: nil, region: nil, timezone: nil, type: :approximate)
          #   The approximate location of the user. If omitted or null, defaults to the United
          #   States. To avoid this fallback, pass `{"type": "approximate"}` without location
          #   fields. To localize results, provide the relevant location fields.
          #
          #   @param city [String, nil]
          #     Free text input for the city of the user, e.g. `San Francisco`.
          #
          #   @param country [String, nil]
          #     The two-letter [ISO country code](https://en.wikipedia.org/wiki/ISO_3166-1) of
          #     the user, e.g. `US`.
          #
          #   @param region [String, nil]
          #     Free text input for the region of the user, e.g. `California`.
          #
          #   @param timezone [String, nil]
          #     The [IANA timezone](https://timeapi.io/documentation/iana-timezones) of the
          #     user, e.g. `America/Los_Angeles`.
          #
          #   @param type [Symbol, :approximate]
          #     The type of location approximation. Always `approximate`.
        end
      end
    end

    BetaWebSearchPreviewTool = Beta::BetaWebSearchPreviewTool
  end
end
