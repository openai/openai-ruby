# typed: strong

module OpenAI
  module Models

    BetaResponseFunctionWebSearch = Beta::BetaResponseFunctionWebSearch

    module Beta

      class BetaResponseFunctionWebSearch < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseFunctionWebSearch,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique ID of the web search tool call.
        sig { returns(String) }
        attr_accessor :id

        # An object describing the specific action taken in this web search call. Includes
        # details on how the model used the web (search, open_page, find_in_page).
        sig {
          returns(
            T.any(
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::OpenPage,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::FindInPage
            )
          )
        }
        attr_accessor :action

        # The status of the web search tool call.
        sig { returns(OpenAI::Beta::BetaResponseFunctionWebSearch::Status::OrSymbol) }
        attr_accessor :status

        # The type of the web search tool call. Always `web_search_call`.
        sig { returns(Symbol) }
        attr_accessor :type

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseFunctionWebSearch::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseFunctionWebSearch::Agent::OrHash)).void }
        attr_writer :agent

        sig {
          returns(
            T.nilable(
              T::Array[
                T.any(
                  OpenAI::Beta::BetaResponseFunctionWebSearch::Result::TextResult,
                  OpenAI::Beta::BetaResponseFunctionWebSearch::Result::ImageResult
                )
              ]
            )
          )
        }
        attr_accessor :results

        # The results of a web search tool call. See the
        # [web search guide](https://developers.openai.com/api/docs/guides/tools-web-search)
        # for more information.
        sig do
          params(

            id: String,

            action: T.any(
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::OrHash,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::OpenPage::OrHash,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::FindInPage::OrHash
            ),

            status: OpenAI::Beta::BetaResponseFunctionWebSearch::Status::OrSymbol,

            agent: T.nilable(OpenAI::Beta::BetaResponseFunctionWebSearch::Agent::OrHash),

            results: T.nilable(
              T::Array[
                T.any(
                  OpenAI::Beta::BetaResponseFunctionWebSearch::Result::TextResult::OrHash,
                  OpenAI::Beta::BetaResponseFunctionWebSearch::Result::ImageResult::OrHash
                )
              ]
            ),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the web search tool call.
          id:,

          # An object describing the specific action taken in this web search call. Includes
          # details on how the model used the web (search, open_page, find_in_page).
          action:,

          # The status of the web search tool call.
          status:,

          # The agent that produced this item.
          agent: nil,

          results: nil,

          # The type of the web search tool call. Always `web_search_call`.

          type: :web_search_call
        )
        end

        sig do
          override.returns(
            {
              id: String,
              action: T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search,
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::OpenPage,
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::FindInPage
              ),
              status: OpenAI::Beta::BetaResponseFunctionWebSearch::Status::OrSymbol,
              type: Symbol,
              agent: T.nilable(OpenAI::Beta::BetaResponseFunctionWebSearch::Agent),
              results: T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::BetaResponseFunctionWebSearch::Result::TextResult,
                    OpenAI::Beta::BetaResponseFunctionWebSearch::Result::ImageResult
                  )
                ]
              )
            }
          )
        end
        def to_hash
        end

        # An object describing the specific action taken in this web search call. Includes
        # details on how the model used the web (search, open_page, find_in_page).
        module Action
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::OpenPage,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Action::FindInPage
            )
          }

          class Search < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search,
                OpenAI::Internal::AnyHash
              )
            end

            # The action type.
            sig { returns(Symbol) }
            attr_accessor :type

            # The search queries.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :queries

            sig { params(queries: T::Array[String]).void }
            attr_writer :queries

            # The search query.
            sig { returns(T.nilable(String)) }
            attr_reader :query

            sig { params(query: String).void }
            attr_writer :query

            # The sources used in the search.
            sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::Source])) }
            attr_reader :sources

            sig {
              params(sources: T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::Source::OrHash])
                .void
            }
            attr_writer :sources

            # Action type "search" - Performs a web search query.
            sig do
              params(

                queries: T::Array[String],

                query: String,

                sources: T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::Source::OrHash],

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The search queries.
              queries: nil,

              # The search query.
              query: nil,

              # The sources used in the search.
              sources: nil,

              # The action type.

              type: :search
            )
            end

            sig do
              override.returns(
                {
                  type: Symbol,
                  queries: T::Array[String],
                  query: String,
                  sources: T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::Source]
                }
              )
            end
            def to_hash
            end

            class Source < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Search::Source,
                  OpenAI::Internal::AnyHash
                )
              end

              # The type of source. Always `url`.
              sig { returns(Symbol) }
              attr_accessor :type

              # The URL of the source.
              sig { returns(String) }
              attr_accessor :url

              # A source used in the search.
              sig do
                params(

                  url: String,

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The URL of the source.
                url:,

                # The type of source. Always `url`.

                type: :url
              )
              end

              sig do
                override.returns(
                  {type: Symbol, url: String}
                )
              end
              def to_hash
              end

            end
          end

          class OpenPage < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::OpenPage,
                OpenAI::Internal::AnyHash
              )
            end

            # The action type.
            sig { returns(Symbol) }
            attr_accessor :type

            # The URL opened by the model.
            sig { returns(T.nilable(String)) }
            attr_accessor :url

            # Action type "open_page" - Opens a specific URL from search results.
            sig do
              params(

                url: T.nilable(String),

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The URL opened by the model.
              url: nil,

              # The action type.

              type: :open_page
            )
            end

            sig do
              override.returns(
                {type: Symbol, url: T.nilable(String)}
              )
            end
            def to_hash
            end

          end

          class FindInPage < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Action::FindInPage,
                OpenAI::Internal::AnyHash
              )
            end

            # The pattern or text to search for within the page.
            sig { returns(String) }
            attr_accessor :pattern

            # The action type.
            sig { returns(Symbol) }
            attr_accessor :type

            # The URL of the page searched for the pattern.
            sig { returns(String) }
            attr_accessor :url

            # Action type "find_in_page": Searches for a pattern within a loaded page.
            sig do
              params(

                pattern: String,

                url: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The pattern or text to search for within the page.
              pattern:,

              # The URL of the page searched for the pattern.
              url:,

              # The action type.

              type: :find_in_page
            )
            end

            sig do
              override.returns(
                {pattern: String, type: Symbol, url: String}
              )
            end
            def to_hash
            end

          end

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Action::Variants]) }
          def self.variants
          end

        end

        # The status of the web search tool call.
        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseFunctionWebSearch::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol)
          SEARCHING = T.let(:searching, OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol)
          FAILED = T.let(:failed, OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Status::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseFunctionWebSearch::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The canonical name of the agent that produced this item.
          sig { returns(String) }
          attr_accessor :agent_name

          # The agent that produced this item.
          sig do
            params(

              agent_name: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The canonical name of the agent that produced this item.

            agent_name:
          )
          end

          sig do
            override.returns(
              {agent_name: String}
            )
          end
          def to_hash
          end

        end

        module Result
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(
              OpenAI::Beta::BetaResponseFunctionWebSearch::Result::TextResult,
              OpenAI::Beta::BetaResponseFunctionWebSearch::Result::ImageResult
            )
          }

          class TextResult < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Result::TextResult,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(Symbol) }
            attr_accessor :type

            # The snippet of the webpage result.
            sig { returns(T.nilable(String)) }
            attr_reader :snippet

            sig { params(snippet: String).void }
            attr_writer :snippet

            # The title of the webpage result.
            sig { returns(T.nilable(String)) }
            attr_reader :title

            sig { params(title: String).void }
            attr_writer :title

            # The URL of the webpage result.
            sig { returns(T.nilable(String)) }
            attr_reader :url

            sig { params(url: String).void }
            attr_writer :url

            sig do
              params(

                snippet: String,

                title: String,

                url: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The snippet of the webpage result.
              snippet: nil,

              # The title of the webpage result.
              title: nil,

              # The URL of the webpage result.
              url: nil,

              type: :text_result
            )
            end

            sig do
              override.returns(
                {type: Symbol, snippet: String, title: String, url: String}
              )
            end
            def to_hash
            end

          end

          class ImageResult < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseFunctionWebSearch::Result::ImageResult,
                OpenAI::Internal::AnyHash
              )
            end

            # An optional caption describing the image result.
            sig { returns(T.nilable(String)) }
            attr_accessor :caption

            # The canonical image URL for the result.
            sig { returns(String) }
            attr_accessor :image_url

            # The source website that published the image.
            sig { returns(String) }
            attr_accessor :source_website_url

            # An optional thumbnail URL for the image result.
            sig { returns(T.nilable(String)) }
            attr_accessor :thumbnail_url

            # The result type. Always `image_result`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Indexed original image height in pixels, when available. May differ from the
            # current asset.
            sig { returns(T.nilable(Integer)) }
            attr_reader :image_height

            sig { params(image_height: Integer).void }
            attr_writer :image_height

            # Indexed original image width in pixels, when available. May differ from the
            # current asset.
            sig { returns(T.nilable(Integer)) }
            attr_reader :image_width

            sig { params(image_width: Integer).void }
            attr_writer :image_width

            # Indexed thumbnail height in pixels, when available. May differ from the current
            # asset.
            sig { returns(T.nilable(Integer)) }
            attr_reader :thumbnail_height

            sig { params(thumbnail_height: Integer).void }
            attr_writer :thumbnail_height

            # Indexed thumbnail width in pixels, when available. May differ from the current
            # asset.
            sig { returns(T.nilable(Integer)) }
            attr_reader :thumbnail_width

            sig { params(thumbnail_width: Integer).void }
            attr_writer :thumbnail_width

            sig do
              params(

                caption: T.nilable(String),

                image_url: String,

                source_website_url: String,

                thumbnail_url: T.nilable(String),

                image_height: Integer,

                image_width: Integer,

                thumbnail_height: Integer,

                thumbnail_width: Integer,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # An optional caption describing the image result.
              caption:,

              # The canonical image URL for the result.
              image_url:,

              # The source website that published the image.
              source_website_url:,

              # An optional thumbnail URL for the image result.
              thumbnail_url:,

              # Indexed original image height in pixels, when available. May differ from the
              # current asset.
              image_height: nil,

              # Indexed original image width in pixels, when available. May differ from the
              # current asset.
              image_width: nil,

              # Indexed thumbnail height in pixels, when available. May differ from the current
              # asset.
              thumbnail_height: nil,

              # Indexed thumbnail width in pixels, when available. May differ from the current
              # asset.
              thumbnail_width: nil,

              # The result type. Always `image_result`.

              type: :image_result
            )
            end

            sig do
              override.returns(
                {
                  caption: T.nilable(String),
                  image_url: String,
                  source_website_url: String,
                  thumbnail_url: T.nilable(String),
                  type: Symbol,
                  image_height: Integer,
                  image_width: Integer,
                  thumbnail_height: Integer,
                  thumbnail_width: Integer
                }
              )
            end
            def to_hash
            end

          end

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseFunctionWebSearch::Result::Variants]) }
          def self.variants
          end

        end

      end

    end

  end
end
