# frozen_string_literal: true

source "https://rubygems.org", cooldown: 7

gemspec

group :development do
  gem "rake"
  gem "rbs"
  gem "rubocop"
  # Later Sorbet requires T::Module, which older customer typecheckers cannot parse.
  gem "sorbet", "< 0.6.12760"
  gem "steep"
  gem "syntax_tree"
  gem "syntax_tree-rbs", github: "ruby-syntax-tree/syntax_tree-rbs", ref: "247832988a850b8df050cf207f652872fda49973"
end

group :development, :test do
  gem "async"
  gem "async-websocket"
  gem "cgi"
  # JSON 3 rejects options passed by protocol-websocket and legacy JSON test fixtures.
  gem "json", "< 4"
  gem "minitest", "~> 6.1"
  gem "minitest-hooks", ">= 1.5.4"
  gem "minitest-mock", "~> 5.27"
  gem "minitest-proveit"
  gem "rbi", "~> 0.5.0"
  gem "sorbet-runtime"
  # Required directly by realtime network invariant tests.
  gem "traces"
  gem "webmock"
end
