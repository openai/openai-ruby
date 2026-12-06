# frozen_string_literal: true

module OpenAI
  module Models
    # @see OpenAI::Resources::Images#edit
    #
    # @see OpenAI::Resources::Images#edit_stream_raw
    class ImageEditParams < OpenAI::Internal::Type::BaseModel
      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      # @!attribute image
      #   The image(s) to edit. Must be a supported image file or an array of images.
      #
      #   For the GPT image models (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or
      #   `jpg` file less than 50MB. You can provide up to 16 images.
      #   `chatgpt-image-latest` follows the same input constraints as GPT image models.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      #   @return [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      required :image, union: -> { OpenAI::ImageEditParams::Image }

      # @!attribute prompt
      #   A text description of the desired image(s). The maximum length is 32000
      #   characters for the GPT image models.
      #
      #   @return [String]
      required :prompt, String

      # @!attribute background
      #   Allows to set transparency for the background of the generated image(s). Must be
      #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #   the model will automatically determine the best background for the image.
      #
      #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #   set the output format to `png` or `webp`.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::Background, nil]
      optional :background, enum: -> { OpenAI::ImageEditParams::Background }, nil?: true

      # @!attribute complexity
      #   Computation spent planning the image, independently of rendering quality. Uses
      #   the image model's configured default when omitted. For SVG output, controls the
      #   reference image, independently of the SVG author's reasoning.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::Complexity, nil]
      optional :complexity, enum: -> { OpenAI::ImageEditParams::Complexity }, nil?: true

      # @!attribute frame_count
      #   Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #   9 when omitted. Only supported with output_format=gif. The requested size must
      #   satisfy the selected model's GIF size limits. GIF output does not support
      #   streaming, partial images, masks, or custom output compression. Requires access
      #   to the GIF preview for the selected model.
      #
      #   @return [Integer, nil]
      optional :frame_count, Integer, nil?: true

      # @!attribute frame_duration_ms
      #   Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #   GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #   per frame. Only supported with output_format=gif.
      #
      #   @return [Integer, nil]
      optional :frame_duration_ms, Integer, nil?: true

      # @!attribute input_fidelity
      #   Control how much effort the model will exert to match the style and features,
      #   especially facial features, of input images. Supports `high` and `low` on
      #   `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit
      #   this parameter. Defaults to `low` on supported models.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      optional :input_fidelity, enum: -> { OpenAI::ImageEditParams::InputFidelity }, nil?: true

      # @!attribute markup
      #   A transparent PNG overlaid on the first image to guide the edit. Must match that
      #   image's dimensions after orientation and contain transparent pixels. Supports
      #   GPT Image 2.5. Cannot be combined with mask.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      #   @return [Pathname, StringIO, IO, String, OpenAI::FilePart, nil]
      optional :markup, OpenAI::Internal::Type::FileInput

      # @!attribute mask
      #   An additional image whose fully transparent areas (e.g. where alpha is zero)
      #   indicate where `image` should be edited. If there are multiple images provided,
      #   the mask will be applied on the first image. Must be a valid PNG file, less than
      #   4MB, and have the same dimensions as `image`.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      #   @return [Pathname, StringIO, IO, String, OpenAI::FilePart, nil]
      optional :mask, OpenAI::Internal::Type::FileInput

      # @!attribute model
      #   The GPT image model to use for image editing (`gpt-image-1-mini`,
      #   `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #   `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #   `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`,
      #   `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`, or `chatgpt-image-latest`).
      #
      #   `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #   `gpt-image-2.5-flare` instead.
      #
      #   @return [String, Symbol, OpenAI::Models::ImageModel, nil]
      optional :model, union: -> { OpenAI::ImageEditParams::Model }, nil?: true

      # @!attribute moderation
      #   Controls content filtering for GPT Image edits. Use `auto` for standard
      #   filtering or `low` for less restrictive filtering.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::Moderation, nil]
      optional :moderation, enum: -> { OpenAI::ImageEditParams::Moderation }

      # @!attribute n
      #   The number of images to generate. Must be between 1 and 10.
      #
      #   @return [Integer, nil]
      optional :n, Integer, nil?: true

      # @!attribute output_compression
      #   The compression level (0-100%) for the generated images. This parameter is only
      #   supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #   defaults to 100.
      #
      #   @return [Integer, nil]
      optional :output_compression, Integer, nil?: true

      # @!attribute output_format
      #   The format in which the generated images are returned. This parameter is only
      #   supported for the GPT image models. The default value is `png`. SVG output
      #   requires a supported image model and project access.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::OutputFormat, nil]
      optional :output_format, enum: -> { OpenAI::ImageEditParams::OutputFormat }, nil?: true

      # @!attribute partial_images
      #   The number of partial images to generate. This parameter is used for streaming
      #   responses that return partial images. Value must be between 0 and 3. When set to
      #   0, the response will be a single image sent in one streaming event.
      #
      #   Note that the final image may be sent before the full number of partial images
      #   are generated if the full image is generated more quickly.
      #
      #   @return [Integer, nil]
      optional :partial_images, Integer, nil?: true

      # @!attribute quality
      #   The quality of the image that will be generated for GPT image models. The GPT
      #   image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and
      #   `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support
      #   `xhigh` and `max`. Defaults to `auto`.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      optional :quality, enum: -> { OpenAI::ImageEditParams::Quality }, nil?: true

      # @!attribute response_format
      #   @deprecated
      #
      #   Legacy response format parameter for retired image models. Unsupported for GPT
      #   image models, which always return base64-encoded images.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditParams::ResponseFormat, nil]
      optional :response_format, enum: -> { OpenAI::ImageEditParams::ResponseFormat }, nil?: true

      # @!attribute safety_identifier
      #   A stable identifier for an end user in your organization, used for safety
      #   monitoring and abuse detection. Hash a username or email address to avoid
      #   sending identifying information. A non-empty value takes precedence over the
      #   deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #   when available.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @return [String, nil]
      optional :safety_identifier, String, nil?: true

      # @!attribute size
      #   The size of the generated images. Defaults to `auto`. For `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as
      #   `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be
      #   divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1.
      #   Resolutions above `2560x1440` are experimental, and the maximum supported
      #   resolution is `3840x2160`. The requested size must also satisfy the model's
      #   current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and
      #   `1024x1536` are supported by the GPT image models; `auto` is supported for
      #   models that allow automatic sizing.
      #
      #   @return [String, Symbol, OpenAI::Models::ImageEditParams::Size, nil]
      optional :size, union: -> { OpenAI::ImageEditParams::Size }, nil?: true

      # @!attribute svg
      #   Selects the author model and reasoning effort for `output_format=svg`. Supply
      #   `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
      #   SVG output requires `n=1` and cannot use streaming, partial images, or output
      #   compression. Use multipart fields such as `svg[model]`.
      #
      #   @return [OpenAI::Models::ImageEditParams::Svg, nil]
      optional :svg, -> { OpenAI::ImageEditParams::Svg }, nil?: true

      # @!attribute user
      #   @deprecated
      #
      #   Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #   backward compatibility and is used when `safety_identifier` is omitted, null, or
      #   empty.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @return [String, nil]
      optional :user, String

      # @!method initialize(image:, prompt:, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, input_fidelity: nil, markup: nil, mask: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, svg: nil, user: nil, request_options: {})
      #   @param image [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      #     The image(s) to edit. Must be a supported image file or an array of images.
      #
      #     For the GPT image models (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #     `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #     `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #     `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or
      #     `jpg` file less than 50MB. You can provide up to 16 images.
      #     `chatgpt-image-latest` follows the same input constraints as GPT image models.
      #
      #     `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #     metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #     content type.
      #
      #   @param prompt [String]
      #     A text description of the desired image(s). The maximum length is 32000
      #     characters for the GPT image models.
      #
      #   @param background [Symbol, OpenAI::Models::ImageEditParams::Background, nil]
      #     Allows to set transparency for the background of the generated image(s). Must be
      #     one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #     the model will automatically determine the best background for the image.
      #
      #     `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #     snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #     backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #     `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #     set the output format to `png` or `webp`.
      #
      #   @param complexity [Symbol, OpenAI::Models::ImageEditParams::Complexity, nil]
      #     Computation spent planning the image, independently of rendering quality. Uses
      #     the image model's configured default when omitted. For SVG output, controls the
      #     reference image, independently of the SVG author's reasoning.
      #
      #   @param frame_count [Integer, nil]
      #     Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #     9 when omitted. Only supported with output_format=gif. The requested size must
      #     satisfy the selected model's GIF size limits. GIF output does not support
      #     streaming, partial images, masks, or custom output compression. Requires access
      #     to the GIF preview for the selected model.
      #
      #   @param frame_duration_ms [Integer, nil]
      #     Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #     GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #     per frame. Only supported with output_format=gif.
      #
      #   @param input_fidelity [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      #     Control how much effort the model will exert to match the style and features,
      #     especially facial features, of input images. Supports `high` and `low` on
      #     `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit
      #     this parameter. Defaults to `low` on supported models.
      #
      #   @param markup [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #     A transparent PNG overlaid on the first image to guide the edit. Must match that
      #     image's dimensions after orientation and contain transparent pixels. Supports
      #     GPT Image 2.5. Cannot be combined with mask.
      #
      #     `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #     metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #     content type.
      #
      #   @param mask [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #     An additional image whose fully transparent areas (e.g. where alpha is zero)
      #     indicate where `image` should be edited. If there are multiple images provided,
      #     the mask will be applied on the first image. Must be a valid PNG file, less than
      #     4MB, and have the same dimensions as `image`.
      #
      #     `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #     metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #     content type.
      #
      #   @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #     The GPT image model to use for image editing (`gpt-image-1-mini`,
      #     `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #     `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #     `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`,
      #     `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`, or `chatgpt-image-latest`).
      #
      #     `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #     `gpt-image-2.5-flare` instead.
      #
      #   @param moderation [Symbol, OpenAI::Models::ImageEditParams::Moderation]
      #     Controls content filtering for GPT Image edits. Use `auto` for standard
      #     filtering or `low` for less restrictive filtering.
      #
      #   @param n [Integer, nil]
      #     The number of images to generate. Must be between 1 and 10.
      #
      #   @param output_compression [Integer, nil]
      #     The compression level (0-100%) for the generated images. This parameter is only
      #     supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #     defaults to 100.
      #
      #   @param output_format [Symbol, OpenAI::Models::ImageEditParams::OutputFormat, nil]
      #     The format in which the generated images are returned. This parameter is only
      #     supported for the GPT image models. The default value is `png`. SVG output
      #     requires a supported image model and project access.
      #
      #   @param partial_images [Integer, nil]
      #     The number of partial images to generate. This parameter is used for streaming
      #     responses that return partial images. Value must be between 0 and 3. When set to
      #     0, the response will be a single image sent in one streaming event.
      #
      #     Note that the final image may be sent before the full number of partial images
      #     are generated if the full image is generated more quickly.
      #
      #   @param quality [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      #     The quality of the image that will be generated for GPT image models. The GPT
      #     image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and
      #     `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support
      #     `xhigh` and `max`. Defaults to `auto`.
      #
      #   @param response_format [Symbol, OpenAI::Models::ImageEditParams::ResponseFormat, nil]
      #     Legacy response format parameter for retired image models. Unsupported for GPT
      #     image models, which always return base64-encoded images.
      #
      #   @param safety_identifier [String, nil]
      #     A stable identifier for an end user in your organization, used for safety
      #     monitoring and abuse detection. Hash a username or email address to avoid
      #     sending identifying information. A non-empty value takes precedence over the
      #     deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #     when available.
      #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @param size [String, Symbol, OpenAI::Models::ImageEditParams::Size, nil]
      #     The size of the generated images. Defaults to `auto`. For `gpt-image-2`,
      #     `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #     `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #     `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as
      #     `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be
      #     divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1.
      #     Resolutions above `2560x1440` are experimental, and the maximum supported
      #     resolution is `3840x2160`. The requested size must also satisfy the model's
      #     current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and
      #     `1024x1536` are supported by the GPT image models; `auto` is supported for
      #     models that allow automatic sizing.
      #
      #   @param svg [OpenAI::Models::ImageEditParams::Svg, nil]
      #     Selects the author model and reasoning effort for `output_format=svg`. Supply
      #     `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
      #     SVG output requires `n=1` and cannot use streaming, partial images, or output
      #     compression. Use multipart fields such as `svg[model]`.
      #
      #   @param user [String]
      #     Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #     backward compatibility and is used when `safety_identifier` is omitted, null, or
      #     empty.
      #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

      # The image(s) to edit. Must be a supported image file or an array of images.
      #
      # For the GPT image models (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      # `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      # `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      # `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or
      # `jpg` file less than 50MB. You can provide up to 16 images.
      # `chatgpt-image-latest` follows the same input constraints as GPT image models.
      module Image
        extend OpenAI::Internal::Type::Union

        variant OpenAI::Internal::Type::FileInput

        variant -> { OpenAI::Models::ImageEditParams::Image::StringArray }

        # @!method self.variants
        #   @return [Array(StringIO, Array<StringIO>)]

        # @type [OpenAI::Internal::Type::Converter]
        StringArray = OpenAI::Internal::Type::ArrayOf[OpenAI::Internal::Type::FileInput]
      end

      # Allows to set transparency for the background of the generated image(s). Must be
      # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      # the model will automatically determine the best background for the image.
      #
      # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      # snapshots, support `opaque` and `transparent` backgrounds. Transparent
      # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      # set the output format to `png` or `webp`.
      module Background
        extend OpenAI::Internal::Type::Enum

        TRANSPARENT = :transparent
        OPAQUE = :opaque
        AUTO = :auto

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Computation spent planning the image, independently of rendering quality. Uses
      # the image model's configured default when omitted. For SVG output, controls the
      # reference image, independently of the SVG author's reasoning.
      module Complexity
        extend OpenAI::Internal::Type::Enum

        LOW = :low
        MEDIUM = :medium
        HIGH = :high

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Control how much effort the model will exert to match the style and features,
      # especially facial features, of input images. Supports `high` and `low` on
      # `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit
      # this parameter. Defaults to `low` on supported models.
      module InputFidelity
        extend OpenAI::Internal::Type::Enum

        HIGH = :high
        LOW = :low

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The GPT image model to use for image editing (`gpt-image-1-mini`,
      # `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`,
      # `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      # `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`,
      # `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`, or `chatgpt-image-latest`).
      #
      # `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      # `gpt-image-2.5-flare` instead.
      module Model
        extend OpenAI::Internal::Type::Union

        variant String

        # The GPT image model to use for image editing
        # (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
        # `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
        # `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`,
        # `gpt-image-2.5-flare-2026-09-08`, `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`,
        # or `chatgpt-image-latest`).
        #
        # `gpt-image-1` was shut down on October 23, 2026. Use
        # `gpt-image-2.5-sunburst` or `gpt-image-2.5-flare` instead.
        variant enum: -> { OpenAI::ImageModel }

        # @!method self.variants
        #   @return [Array(String, Symbol, OpenAI::Models::ImageModel)]
      end

      # Controls content filtering for GPT Image edits. Use `auto` for standard
      # filtering or `low` for less restrictive filtering.
      module Moderation
        extend OpenAI::Internal::Type::Enum

        AUTO = :auto
        LOW = :low

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The format in which the generated images are returned. This parameter is only
      # supported for the GPT image models. The default value is `png`. SVG output
      # requires a supported image model and project access.
      module OutputFormat
        extend OpenAI::Internal::Type::Enum

        PNG = :png
        WEBP = :webp
        JPEG = :jpeg
        GIF = :gif
        SVG = :svg

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The quality of the image that will be generated for GPT image models. The GPT
      # image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and
      # `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support
      # `xhigh` and `max`. Defaults to `auto`.
      module Quality
        extend OpenAI::Internal::Type::Enum

        LOW = :low
        MEDIUM = :medium
        HIGH = :high
        XHIGH = :xhigh
        MAX = :max
        AUTO = :auto
        # @deprecated This quality was only supported by retired DALL·E models. Use a GPT image
        # quality instead.
        STANDARD = :standard

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @deprecated
      #
      # Legacy response format parameter for retired image models. Unsupported for GPT
      # image models, which always return base64-encoded images.
      module ResponseFormat
        extend OpenAI::Internal::Type::Enum

        URL = :url
        B64_JSON = :b64_json

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The size of the generated images. Defaults to `auto`. For `gpt-image-2`,
      # `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      # `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      # `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as
      # `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be
      # divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1.
      # Resolutions above `2560x1440` are experimental, and the maximum supported
      # resolution is `3840x2160`. The requested size must also satisfy the model's
      # current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and
      # `1024x1536` are supported by the GPT image models; `auto` is supported for
      # models that allow automatic sizing.
      module Size
        extend OpenAI::Internal::Type::Union

        variant String

        variant const: -> { OpenAI::Models::ImageEditParams::Size::SIZE_1024X1024 }

        variant const: -> { OpenAI::Models::ImageEditParams::Size::SIZE_1536X1024 }

        variant const: -> { OpenAI::Models::ImageEditParams::Size::SIZE_1024X1536 }

        variant const: -> { OpenAI::Models::ImageEditParams::Size::AUTO }

        variant const: -> { OpenAI::Models::ImageEditParams::Size::SIZE_256X256 }

        variant const: -> { OpenAI::Models::ImageEditParams::Size::SIZE_512X512 }

        # @!method self.variants
        #   @return [Array(String, Symbol)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(String, OpenAI::ImageEditParams::Size::TaggedSymbol) }
        end

        # @!group

        SIZE_1024X1024 = :"1024x1024"
        SIZE_1536X1024 = :"1536x1024"
        SIZE_1024X1536 = :"1024x1536"
        AUTO = :auto
        # @deprecated This legacy size suggestion is retained for SDK compatibility. Check the
        # selected GPT image model's supported sizes.
        SIZE_256X256 = :"256x256"
        # @deprecated This legacy size suggestion is retained for SDK compatibility. Check the
        # selected GPT image model's supported sizes.
        SIZE_512X512 = :"512x512"

        # @!endgroup
      end

      class Svg < OpenAI::Internal::Type::BaseModel
        # @!attribute model
        #
        #   @return [String, nil]
        optional :model, String

        # @!attribute reasoning
        #   Reasoning effort for SVG authoring. When omitted, uses the author model's
        #   default in both Images and Responses.
        #
        #   @return [OpenAI::Models::ImageEditParams::Svg::Reasoning, nil]
        optional :reasoning, -> { OpenAI::ImageEditParams::Svg::Reasoning }, nil?: true

        # @!method initialize(model: nil, reasoning: nil)
        #   Selects the author model and reasoning effort for `output_format=svg`. Supply
        #   `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
        #   SVG output requires `n=1` and cannot use streaming, partial images, or output
        #   compression. Use multipart fields such as `svg[model]`.
        #
        #   @param model [String]
        #
        #   @param reasoning [OpenAI::Models::ImageEditParams::Svg::Reasoning, nil]
        #     Reasoning effort for SVG authoring. When omitted, uses the author model's
        #     default in both Images and Responses.

        # @see OpenAI::Models::ImageEditParams::Svg#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute effort
          #   Controls how much effort the model should spend on reasoning for this request.
          #
          #   @return [Symbol, OpenAI::Models::ImageEditParams::Svg::Reasoning::Effort, nil]
          optional :effort, enum: -> { OpenAI::ImageEditParams::Svg::Reasoning::Effort }

          # @!method initialize(effort: nil)
          #   Reasoning effort for SVG authoring. When omitted, uses the author model's
          #   default in both Images and Responses.
          #
          #   @param effort [Symbol, OpenAI::Models::ImageEditParams::Svg::Reasoning::Effort]
          #     Controls how much effort the model should spend on reasoning for this request.

          # Controls how much effort the model should spend on reasoning for this request.
          #
          # @see OpenAI::Models::ImageEditParams::Svg::Reasoning#effort
          module Effort
            extend OpenAI::Internal::Type::Enum

            NONE = :none
            MINIMAL = :minimal
            LOW = :low
            MEDIUM = :medium
            HIGH = :high
            XHIGH = :xhigh
            MAX = :max

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
