# typed: strong

module OpenAI
  module Models

    BetaResponseVideoFrameOptions = Beta::BetaResponseVideoFrameOptions

    module Beta

      class BetaResponseVideoFrameOptions < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoFrameOptions,
            OpenAI::Internal::AnyHash
          )
        end

        # The requested frame sampling rate in frames per second.
        sig { returns(Float) }
        attr_accessor :fps

        # A rectangle in full-resolution display pixels measured from the top-left corner
        # of the source. Apply the crop before resizing.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Crop)) }
        attr_reader :crop

        sig { params(crop: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Crop::OrHash)).void }
        attr_writer :crop

        # The output frame dimensions in pixels after cropping.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Size)) }
        attr_reader :size

        sig { params(size: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Size::OrHash)).void }
        attr_writer :size

        # Frame sampling, resizing, and crop options for a video read.
        sig do
          params(

            fps: Float,

            crop: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Crop::OrHash),

            size: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Size::OrHash)
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The requested frame sampling rate in frames per second.
          fps:,

          # A rectangle in full-resolution display pixels measured from the top-left corner
          # of the source. Apply the crop before resizing.
          crop: nil,

          # The output frame dimensions in pixels after cropping.

          size: nil
        )
        end

        sig do
          override.returns(
            {
              fps: Float,
              crop: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Crop),
              size: T.nilable(OpenAI::Beta::BetaResponseVideoFrameOptions::Size)
            }
          )
        end
        def to_hash
        end

        class Crop < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoFrameOptions::Crop,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Integer) }
          attr_accessor :height

          sig { returns(Integer) }
          attr_accessor :width

          sig { returns(Integer) }
          attr_accessor :x

          sig { returns(Integer) }
          attr_accessor :y_

          # A rectangle in full-resolution display pixels measured from the top-left corner
          # of the source. Apply the crop before resizing.
          sig do
            params(

              height: Integer,

              width: Integer,

              x: Integer,

              y_: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            height:,

            width:,

            x:,

            y_:
          )
          end

          sig do
            override.returns(
              {height: Integer, width: Integer, x: Integer, y_: Integer}
            )
          end
          def to_hash
          end

        end

        class Size < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoFrameOptions::Size,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Integer) }
          attr_accessor :height

          sig { returns(Integer) }
          attr_accessor :width

          # The output frame dimensions in pixels after cropping.
          sig do
            params(

              height: Integer,

              width: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            height:,

            width:
          )
          end

          sig do
            override.returns(
              {height: Integer, width: Integer}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
