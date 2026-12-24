# typed: strong

module OpenAI
  module Models

    # Controls how much the model reasons. Lower effort can reduce latency and
    # reasoning token use. Supported values and defaults depend on the model and API.
    # Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
    # `max`.
    #
    # The schema lists `medium` as the default. If you omit this field, the model's
    # default can be `none`. If you need `medium`, set it explicitly when supported. A
    # client that inserts `medium` can enable reasoning and cause the API to reject a
    # custom `temperature` or `top_p`.
    #
    # When creating a response, use `reasoning.effort`. In Chat Completions, use
    # `reasoning_effort`. The same model can accept `max` on Responses and reject it
    # on Chat Completions. Chat Completions can reject an explicit `null`. See the
    # [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
    module ReasoningEffort
      extend OpenAI::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ReasoningEffort) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      NONE = T.let(:none, OpenAI::ReasoningEffort::TaggedSymbol)
      MINIMAL = T.let(:minimal, OpenAI::ReasoningEffort::TaggedSymbol)
      LOW = T.let(:low, OpenAI::ReasoningEffort::TaggedSymbol)
      MEDIUM = T.let(:medium, OpenAI::ReasoningEffort::TaggedSymbol)
      HIGH = T.let(:high, OpenAI::ReasoningEffort::TaggedSymbol)
      XHIGH = T.let(:xhigh, OpenAI::ReasoningEffort::TaggedSymbol)
      MAX = T.let(:max, OpenAI::ReasoningEffort::TaggedSymbol)

      sig { override.returns(T::Array[OpenAI::ReasoningEffort::TaggedSymbol]) }
      def self.values
      end
    end

  end
end
