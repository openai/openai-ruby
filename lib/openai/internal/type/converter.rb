# frozen_string_literal: true

module OpenAI
  module Internal
    module Type
      # @api private
      module Converter
        extend OpenAI::Internal::Util::SorbetRuntimeSupport

        # rubocop:disable Lint/UnusedMethodArgument

        # @api private
        #
        # @param value [Object]
        #
        # @param state [Hash{Symbol=>Object}] .
        #
        #   @option state [Boolean] :translate_names
        #
        #   @option state [Boolean] :strictness
        #
        #   @option state [Hash{Symbol=>Object}] :exactness
        #
        #   @option state [Class<StandardError>] :error
        #
        #   @option state [Integer] :branched
        #
        # @return [Object]
        def coerce(value, state:) = (raise NotImplementedError)

        # @api private
        #
        # @param value [Object]
        #
        # @param state [Hash{Symbol=>Object}] .
        #
        #   @option state [Boolean] :can_retry
        #
        # @return [Object]
        def dump(value, state:)
          case value
          in Array
            value.map { OpenAI::Internal::Type::Unknown.dump(_1, state: state) }
          in Hash
            value.transform_values { OpenAI::Internal::Type::Unknown.dump(_1, state: state) }
          in OpenAI::Internal::Type::BaseModel
            value.class.dump(value, state: state)
          in StringIO
            value.string
          in Pathname | IO
            state[:can_retry] = false if value.is_a?(IO)
            OpenAI::FilePart.new(value)
          in OpenAI::FilePart
            state[:can_retry] = false if value.content.is_a?(IO)
            value
          else
            value
          end
        end

        # @api private
        #
        # @param depth [Integer]
        #
        # @return [String]
        def inspect(depth: 0)
          super()
        end

        # rubocop:enable Lint/UnusedMethodArgument

        class << self
          # @api private
          #
          # @param spec [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class] .
          #
          #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option spec [Proc] :enum
          #
          #   @option spec [Proc] :union
          #
          #   @option spec [Boolean] :"nil?"
          #
          # @return [Proc]
          def type_info(spec)
            case spec
            in Proc
              spec
            in Hash
              # A literal false or nil still takes precedence over an enum or union.
              type_info(spec.fetch(:const) { spec.fetch(:enum) { spec.fetch(:union, nil) } })
            in true | false
              -> { OpenAI::Internal::Type::Boolean }
            in OpenAI::Internal::Type::Converter | Class | Symbol
              -> { spec }
            in NilClass | Integer | Float
              -> { spec.class }
            end
          end

          # @api private
          #
          # @param type_info [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class] .
          #
          #   @option type_info [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option type_info [Proc] :enum
          #
          #   @option type_info [Proc] :union
          #
          #   @option type_info [Boolean] :"nil?"
          #
          # @param spec [Hash{Symbol=>Object}, Proc, OpenAI::Internal::Type::Converter, Class] .
          #
          #   @option spec [NilClass, TrueClass, FalseClass, Integer, Float, Symbol] :const
          #
          #   @option spec [Proc] :enum
          #
          #   @option spec [Proc] :union
          #
          #   @option spec [Boolean] :"nil?"
          #
          # @return [Hash{Symbol=>Object}]
          def meta_info(type_info, spec)
            meta = {}
            meta.merge!(type_info) if Hash === type_info
            meta.merge!(spec) if Hash === spec
            meta.delete(:const)
            meta.delete(:enum)
            meta.delete(:union)
            meta.delete(:nil?)
            meta
          end

          # @api private
          #
          # @param translate_names [Boolean]
          #
          # @param request_only [Boolean] Exclude fields omitted by the request serializer.
          #
          # @return [Hash{Symbol=>Object}]
          def new_coerce_state(translate_names: true, request_only: false, memoize: false)
            {
              translate_names: translate_names,
              request_only: request_only,
              strictness: true,
              exactness: {yes: 0, no: 0, maybe: 0},
              error: nil,
              branched: 0,
              memo: memoize ? {}.compare_by_identity : nil
            }
          end

          # @api private
          # Scope identity caching to one decoded value. Recursive union alternatives
          # can revisit the same child through multiple candidate types.
          def coerce_structured(target, value)
            coerce(target, value, state: new_coerce_state(memoize: true))
          end

          # @api private
          # Resolve lazy schema types once within an opted-in parse.
          def resolve_type(type_fn, state: nil)
            return type_fn.call unless state && state[:memo]
            cache = state[:memo][:resolved_types] ||= {}.compare_by_identity
            cache.fetch(type_fn) { cache[type_fn] = type_fn.call }
          end

          # @api private
          #
          # Based on `target`, transform `value` into `target`, to the extent possible:
          #
          # 1. if the given `value` conforms to `target` already, return the given `value`
          # 2. if it's possible and safe to convert the given `value` to `target`, then the
          #    converted value
          # 3. otherwise, the given `value` unaltered
          #
          # The coercion process is subject to improvement between minor release versions.
          # See https://docs.pydantic.dev/latest/concepts/unions/#smart-mode
          #
          # @param target [OpenAI::Internal::Type::Converter, Class]
          #
          # @param value [Object]
          #
          # @param state [Hash{Symbol=>Object}] The `strictness` is one of `true`, `false`. This informs the coercion strategy
          # when we have to decide between multiple possible conversion targets:
          #
          # - `true`: the conversion must be exact, with minimum coercion.
          # - `false`: the conversion can be approximate, with some coercion.
          #
          # The `exactness` is `Hash` with keys being one of `yes`, `no`, or `maybe`. For
          # any given conversion attempt, the exactness will be updated based on how closely
          # the value recursively matches the target type:
          #
          # - `yes`: the value can be converted to the target type with minimum coercion.
          # - `maybe`: the value can be converted to the target type with some reasonable
          #   coercion.
          # - `no`: the value cannot be converted to the target type.
          #
          # See implementation below for more details.
          #
          #   @option state [Boolean] :translate_names
          #
          #   @option state [Boolean] :strictness
          #
          #   @option state [Hash{Symbol=>Object}] :exactness
          #
          #   @option state [Class<StandardError>] :error
          #
          #   @option state [Integer] :branched
          #
          # @return [Object]
          def coerce(target, value, state: OpenAI::Internal::Type::Converter.new_coerce_state)
            if state[:memo] &&
                target.is_a?(OpenAI::Internal::Type::Converter) &&
                (value.is_a?(Hash) || value.is_a?(Array))
              return coerce_cached(target, value, state: state)
            end

            exactness = state.fetch(:exactness)

            case target
            in OpenAI::Internal::Type::Converter
              return target.coerce(value, state: state)
            in Class
              if value.is_a?(target)
                exactness[:yes] += 1
                return value
              end

              case target
              in -> { _1 <= NilClass }
                exactness[nil.equal?(value) ? :yes : :maybe] += 1
                return nil
              in -> { _1 <= Integer }
                case value
                in Integer
                  exactness[:yes] += 1
                  return value
                else
                  Kernel.then do
                    # Wire text is decimal. `Integer(str)` would read a leading `0` as
                    # octal and `0x`/`0b` as other bases, so "010" became 8 and "08"
                    # failed outright. Non-strings keep the unbased call, which accepts
                    # Float and other numerics that reject an explicit base.
                    coerced = value.is_a?(String) ? Integer(value, 10) : Integer(value)
                    return coerced.tap { exactness[:maybe] += 1 }
                  rescue ArgumentError, TypeError => e
                    state[:error] = e
                  end
                end

              in -> { _1 <= Float }
                if value.is_a?(Numeric)
                  exactness[:yes] += 1
                  return Float(value)
                else
                  Kernel.then do
                    return Float(value).tap { exactness[:maybe] += 1 }
                  rescue ArgumentError, TypeError => e
                    state[:error] = e
                  end
                end

              in -> { _1 <= String }
                case value
                in String | Symbol | Numeric
                  exactness[value.is_a?(Numeric) ? :maybe : :yes] += 1
                  return value.to_s
                in StringIO
                  exactness[:yes] += 1
                  return value.string
                else
                  state[:error] = TypeError.new("#{value.class} can't be coerced into #{String}")
                end

              in -> { _1 <= Symbol }
                if value.is_a?(String)
                  exactness[:yes] += 1
                  return value.to_sym
                end

              in -> { _1 <= Date || _1 <= Time }
                Kernel.then do
                  return target.parse(value).tap { exactness[:yes] += 1 }
                rescue ArgumentError, TypeError => e
                  state[:error] = e
                end

              in -> { _1 <= StringIO } if value.is_a?(String)
                exactness[:yes] += 1
                return StringIO.new(value.b)
              else
              end

            in Symbol
              case value
              in Symbol | String
                if value.to_sym == target
                  exactness[:yes] += 1
                  return target
                else
                  exactness[:maybe] += 1
                  return value
                end
              else
                message = "cannot convert non-matching #{value.class} into #{target.inspect}"
                state[:error] = ArgumentError.new(message)
              end
            else
            end

            exactness[:no] += 1
            value
          end

          # @api private
          # Reuse converter/value pairs within one parse, including recursive collections.
          # Identity keys avoid recursively hashing model and converter definitions.
          def coerce_cached(target, value, state:)
            converters = state.fetch(:memo)
            values = converters[target] ||= {}.compare_by_identity
            outcomes = values[value] ||= {}
            key = state.values_at(:translate_names, :request_only, :strictness, :error)
            exactness = state.fetch(:exactness)
            if (cached = outcomes[key])
              parsed, delta, error, branched = cached
              delta.each { exactness[_1] += _2 }
              state[:error] = error
              state[:branched] += branched
              return parsed
            end

            before = exactness.dup
            branched = state.fetch(:branched)
            parsed = target.coerce(value, state: state)
            delta = exactness.to_h { |name, count| [name, count - before.fetch(name)] }
            outcomes[key] = [parsed, delta, state[:error], state[:branched] - branched]
            parsed
          end

          # @api private
          #
          # Coerces a value while isolating its error from sibling coercions.
          #
          # @param target [OpenAI::Internal::Type::Converter, Class]
          #
          # @param value [Object]
          #
          # @param state [Hash{Symbol=>Object}]
          #
          # @return [Array(Object, StandardError, nil)]
          def coerce_with_error(target, value, state:)
            previous_error = state.fetch(:error)
            state[:error] = nil
            coerced = coerce(target, value, state: state)
            [coerced, state.fetch(:error)]
          ensure
            state[:error] = previous_error
          end

          # @api private
          #
          # @param target [OpenAI::Internal::Type::Converter, Class]
          #
          # @param value [Object]
          #
          # @param state [Hash{Symbol=>Object}] .
          #
          #   @option state [Boolean] :can_retry
          #
          # @return [Object]
          def dump(target, value, state: {can_retry: true})
            case target
            in OpenAI::Internal::Type::Converter
              target.dump(value, state: state)
            else
              OpenAI::Internal::Type::Unknown.dump(value, state: state)
            end
          end

          # @api private
          #
          # @param target [Object]
          # @param depth [Integer]
          #
          # @return [String]
          def inspect(target, depth:)
            case target
            in OpenAI::Internal::Type::Converter
              target.inspect(depth: depth.succ)
            else
              target.inspect
            end
          end
        end

        define_sorbet_constant!(:Input) do
          T.type_alias { T.any(OpenAI::Internal::Type::Converter, T::Class[T.anything]) }
        end

        define_sorbet_constant!(:CoerceState) do
          T.type_alias do
            {
              translate_names: T::Boolean,
              request_only: T::Boolean,
              strictness: T::Boolean,
              exactness: {yes: Integer, no: Integer, maybe: Integer},
              error: T.nilable(StandardError),
              branched: Integer,
              memo: T.nilable(T::Hash[T.untyped, T.untyped])
            }
          end
        end

        define_sorbet_constant!(:DumpState) do
          T.type_alias { {can_retry: T::Boolean} }
        end
      end
    end
  end
end
