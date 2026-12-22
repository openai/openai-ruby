# typed: strong

module OpenAI
  module Resources

    # Given a prompt and/or an input image, the model will generate a new image.
    class Images

      # Image variations retired on May 12, 2026. Requests return HTTP 410. Use
      # [image edits](https://developers.openai.com/api/reference/resources/images/methods/edit)
      # with `gpt-image-2.6-flare`, a source image and a prompt describing the
      # variation. Decode `data[0].b64_json` to save the image. The schemas below
      # describe the historical contract.
      sig {
        params(
          image: OpenAI::Internal::FileInput,
          model: T.nilable(T.any(String, OpenAI::ImageModel::OrSymbol)),
          n: T.nilable(Integer),
          response_format: T.nilable(OpenAI::ImageCreateVariationParams::ResponseFormat::OrSymbol),
          size: T.nilable(OpenAI::ImageCreateVariationParams::Size::OrSymbol),
          user: String,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::ImagesResponse)
      }
      def create_variation(
        # The image to use as the basis for the variation(s). Must be a valid PNG file,
        # less than 4MB, and square.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        image:,
        # The legacy model used by the retired image variations endpoint. This endpoint no
        # longer accepts requests.
        model: nil,
        # The number of images to generate. Must be between 1 and 10.
        n: nil,
        # The format in which the generated images are returned. Must be one of `url` or
        # `b64_json`. URLs are only valid for 60 minutes after the image has been
        # generated.
        response_format: nil,
        # The size of the generated images. Must be one of `256x256`, `512x512`, or
        # `1024x1024`.
        size: nil,
        # A unique identifier representing your end-user, which can help OpenAI to monitor
        # and detect abuse.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,
        request_options: {}
      )
      end

      # See {OpenAI::Resources::Images#edit_stream_raw} for streaming counterpart.
      #
      # Creates an edited or extended image given one or more source images and a
      # prompt. This endpoint supports GPT Image models.
      sig {
        params(
          prompt: String,
          background: T.nilable(OpenAI::ImageEditParams::Background::OrSymbol),
          complexity: T.nilable(OpenAI::ImageEditParams::Complexity::OrSymbol),
          encrypted_edit_state: String,
          frame_count: T.nilable(Integer),
          frame_duration_ms: T.nilable(Integer),
          image: OpenAI::ImageEditParams::Image::Variants,
          images: T::Array[OpenAI::ImageEditReference::OrHash],
          input_fidelity: T.nilable(OpenAI::ImageEditParams::InputFidelity::OrSymbol),
          markup: OpenAI::Internal::FileInput,
          mask: OpenAI::Internal::FileInput,
          model: T.nilable(T.any(String, OpenAI::ImageModel::OrSymbol)),
          moderation: OpenAI::ImageEditParams::Moderation::OrSymbol,
          n: T.nilable(Integer),
          output_compression: T.nilable(Integer),
          output_format: T.nilable(OpenAI::ImageEditParams::OutputFormat::OrSymbol),
          partial_images: T.nilable(Integer),
          previous_request_id: String,
          quality: T.nilable(OpenAI::ImageEditParams::Quality::OrSymbol),
          response_format: T.nilable(OpenAI::ImageEditParams::ResponseFormat::OrSymbol),
          safety_identifier: T.nilable(String),
          size: T.nilable(T.any(String, OpenAI::ImageEditParams::Size::OrSymbol)),
          store: T::Boolean,
          svg: T.nilable(OpenAI::ImageEditParams::Svg::OrHash),
          user: String,
          stream: T.noreturn,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::ImagesResponse)
      }
      def edit(
        # A text description of the desired image(s). The maximum length is 32000
        # characters for the GPT image models.
        prompt:,
        # Allows to set transparency for the background of the generated image(s). Must be
        # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
        # the model will automatically determine the best background for the image.
        #
        # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
        # snapshots, support `opaque` and `transparent` backgrounds. Transparent
        # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
        # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
        # set the output format to `png` or `webp`.
        background: nil,
        # Computation spent planning the image, independently of rendering quality. Uses
        # the image model's configured default when omitted. For SVG output, controls the
        # reference image, independently of the SVG author's reasoning.
        complexity: nil,
        # To help preserve details, send the latest image and its edit state unchanged.
        # Put that image first.
        encrypted_edit_state: nil,
        # Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
        # 9 when omitted. Only supported with output_format=gif. The requested size must
        # satisfy the selected model's GIF size limits. GIF output does not support
        # streaming, partial images, masks, or custom output compression. Requires access
        # to the GIF preview for the selected model.
        frame_count: nil,
        # Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
        # GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
        # per frame. Only supported with output_format=gif.
        frame_duration_ms: nil,
        # Supply up to 16 input images. Each must be a PNG, WebP, or JPEG file smaller
        # than 50 MB.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        image: nil,
        # The images to edit. This field is required unless you continue a stored edit
        # with `previous_request_id`. For a standard edit, you can provide up to 16 images
        # as URLs, base64 data URLs, or file IDs.
        images: nil,
        # Legacy control for matching the style and features of input images. Omit this
        # parameter for GPT Image 2 and later.
        input_fidelity: nil,
        # A transparent PNG overlaid on the first image to guide the edit. Must match that
        # image's dimensions after orientation and contain transparent pixels. Supported
        # by GPT Image 2.5 and 2.6. Cannot be combined with `mask`.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        markup: nil,
        # An additional image whose fully transparent areas (e.g. where alpha is zero)
        # indicate where `image` should be edited. If there are multiple images provided,
        # the mask will be applied on the first image. Must be a valid PNG file, less than
        # 4MB, and have the same dimensions as `image`.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        mask: nil,
        # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
        # fine detail. Specify the model explicitly.
        model: nil,
        # Controls content filtering for GPT Image edits. Use `auto` for standard
        # filtering or `low` for less restrictive filtering.
        moderation: nil,
        # The number of images to generate. Must be between 1 and 10.
        n: nil,
        # The compression level (0-100%) for the generated images. This parameter is only
        # supported for the GPT image models with the `webp` or `jpeg` output formats, and
        # defaults to 100.
        output_compression: nil,
        # The format in which the generated images are returned. This parameter is only
        # supported for the GPT image models. The default value is `png`. SVG output
        # requires a supported image model and project access.
        output_format: nil,
        # The number of partial images to generate. This parameter is used for streaming
        # responses that return partial images. Value must be between 0 and 3. When set to
        # 0, the response will be a single image sent in one streaming event.
        #
        # Note that the final image may be sent before the full number of partial images
        # are generated if the full image is generated more quickly.
        partial_images: nil,
        # To continue a stored edit in the same project, use the value of its
        # `x-request-id` response header. Send a new `prompt` in a JSON request. Omit
        # `images` to reuse the stored images. Your organization must have access to
        # stored edits. If Zero Data Retention (ZDR) applies to your organization or
        # project, the API ignores `previous_request_id` and requires `images`.
        previous_request_id: nil,
        # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
        # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
        quality: nil,
        # Legacy response format parameter for retired image models. Unsupported for GPT
        # image models, which always return base64-encoded images.
        response_format: nil,
        # A stable identifier for an end user in your organization, used for safety
        # monitoring and abuse detection. Hash a username or email address to avoid
        # sending identifying information. A non-empty value takes precedence over the
        # deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
        # when available.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        safety_identifier: nil,
        # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
        # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
        # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
        # support custom sizes until their scheduled shutdown on February 10, 2027. Both
        # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
        # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
        # 2.5, resolutions above `2560x1440` are experimental.
        size: nil,
        # Set `store` to `true` to save this JSON edit for use with `previous_request_id`.
        #
        # When stored edits are enabled, the API saves eligible first edits on
        # `gpt-image-2.6-sunburst` and edits with `previous_request_id` by default. Set
        # `store` to `false` to skip saving this edit. Request IDs in a sequence expire 30
        # days after the first saved edit.
        #
        # If Zero Data Retention (ZDR) applies to your organization or project, the API
        # ignores `store` and does not save the edit.
        store: nil,
        # Selects the author model and reasoning effort for `output_format=svg`. Supply
        # `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
        # SVG output requires `n=1` and cannot use streaming, partial images, or output
        # compression. Use multipart fields such as `svg[model]`.
        svg: nil,
        # Deprecated: use `safety_identifier` instead. This parameter remains accepted for
        # backward compatibility and is used when `safety_identifier` is omitted, null, or
        # empty.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,
        # There is no need to provide `stream:`. Instead, use `#edit_stream_raw` or
        # `#edit` for streaming and non-streaming use cases, respectively.
        stream: false,
        request_options: {}
      )
      end

      # See {OpenAI::Resources::Images#edit} for non-streaming counterpart.
      #
      # Creates an edited or extended image given one or more source images and a
      # prompt. This endpoint supports GPT Image models.
      sig {
        params(
          prompt: String,
          background: T.nilable(OpenAI::ImageEditParams::Background::OrSymbol),
          complexity: T.nilable(OpenAI::ImageEditParams::Complexity::OrSymbol),
          encrypted_edit_state: String,
          frame_count: T.nilable(Integer),
          frame_duration_ms: T.nilable(Integer),
          image: OpenAI::ImageEditParams::Image::Variants,
          images: T::Array[OpenAI::ImageEditReference::OrHash],
          input_fidelity: T.nilable(OpenAI::ImageEditParams::InputFidelity::OrSymbol),
          markup: OpenAI::Internal::FileInput,
          mask: OpenAI::Internal::FileInput,
          model: T.nilable(T.any(String, OpenAI::ImageModel::OrSymbol)),
          moderation: OpenAI::ImageEditParams::Moderation::OrSymbol,
          n: T.nilable(Integer),
          output_compression: T.nilable(Integer),
          output_format: T.nilable(OpenAI::ImageEditParams::OutputFormat::OrSymbol),
          partial_images: T.nilable(Integer),
          previous_request_id: String,
          quality: T.nilable(OpenAI::ImageEditParams::Quality::OrSymbol),
          response_format: T.nilable(OpenAI::ImageEditParams::ResponseFormat::OrSymbol),
          safety_identifier: T.nilable(String),
          size: T.nilable(T.any(String, OpenAI::ImageEditParams::Size::OrSymbol)),
          store: T::Boolean,
          svg: T.nilable(OpenAI::ImageEditParams::Svg::OrHash),
          user: String,
          stream: T.noreturn,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Internal::Stream[OpenAI::ImageEditStreamEvent::Variants])
      }
      def edit_stream_raw(
        # A text description of the desired image(s). The maximum length is 32000
        # characters for the GPT image models.
        prompt:,
        # Allows to set transparency for the background of the generated image(s). Must be
        # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
        # the model will automatically determine the best background for the image.
        #
        # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
        # snapshots, support `opaque` and `transparent` backgrounds. Transparent
        # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
        # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
        # set the output format to `png` or `webp`.
        background: nil,
        # Computation spent planning the image, independently of rendering quality. Uses
        # the image model's configured default when omitted. For SVG output, controls the
        # reference image, independently of the SVG author's reasoning.
        complexity: nil,
        # To help preserve details, send the latest image and its edit state unchanged.
        # Put that image first.
        encrypted_edit_state: nil,
        # Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
        # 9 when omitted. Only supported with output_format=gif. The requested size must
        # satisfy the selected model's GIF size limits. GIF output does not support
        # streaming, partial images, masks, or custom output compression. Requires access
        # to the GIF preview for the selected model.
        frame_count: nil,
        # Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
        # GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
        # per frame. Only supported with output_format=gif.
        frame_duration_ms: nil,
        # Supply up to 16 input images. Each must be a PNG, WebP, or JPEG file smaller
        # than 50 MB.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        image: nil,
        # The images to edit. This field is required unless you continue a stored edit
        # with `previous_request_id`. For a standard edit, you can provide up to 16 images
        # as URLs, base64 data URLs, or file IDs.
        images: nil,
        # Legacy control for matching the style and features of input images. Omit this
        # parameter for GPT Image 2 and later.
        input_fidelity: nil,
        # A transparent PNG overlaid on the first image to guide the edit. Must match that
        # image's dimensions after orientation and contain transparent pixels. Supported
        # by GPT Image 2.5 and 2.6. Cannot be combined with `mask`.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        markup: nil,
        # An additional image whose fully transparent areas (e.g. where alpha is zero)
        # indicate where `image` should be edited. If there are multiple images provided,
        # the mask will be applied on the first image. Must be a valid PNG file, less than
        # 4MB, and have the same dimensions as `image`.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        mask: nil,
        # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
        # fine detail. Specify the model explicitly.
        model: nil,
        # Controls content filtering for GPT Image edits. Use `auto` for standard
        # filtering or `low` for less restrictive filtering.
        moderation: nil,
        # The number of images to generate. Must be between 1 and 10.
        n: nil,
        # The compression level (0-100%) for the generated images. This parameter is only
        # supported for the GPT image models with the `webp` or `jpeg` output formats, and
        # defaults to 100.
        output_compression: nil,
        # The format in which the generated images are returned. This parameter is only
        # supported for the GPT image models. The default value is `png`. SVG output
        # requires a supported image model and project access.
        output_format: nil,
        # The number of partial images to generate. This parameter is used for streaming
        # responses that return partial images. Value must be between 0 and 3. When set to
        # 0, the response will be a single image sent in one streaming event.
        #
        # Note that the final image may be sent before the full number of partial images
        # are generated if the full image is generated more quickly.
        partial_images: nil,
        # To continue a stored edit in the same project, use the value of its
        # `x-request-id` response header. Send a new `prompt` in a JSON request. Omit
        # `images` to reuse the stored images. Your organization must have access to
        # stored edits. If Zero Data Retention (ZDR) applies to your organization or
        # project, the API ignores `previous_request_id` and requires `images`.
        previous_request_id: nil,
        # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
        # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
        quality: nil,
        # Legacy response format parameter for retired image models. Unsupported for GPT
        # image models, which always return base64-encoded images.
        response_format: nil,
        # A stable identifier for an end user in your organization, used for safety
        # monitoring and abuse detection. Hash a username or email address to avoid
        # sending identifying information. A non-empty value takes precedence over the
        # deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
        # when available.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        safety_identifier: nil,
        # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
        # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
        # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
        # support custom sizes until their scheduled shutdown on February 10, 2027. Both
        # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
        # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
        # 2.5, resolutions above `2560x1440` are experimental.
        size: nil,
        # Set `store` to `true` to save this JSON edit for use with `previous_request_id`.
        #
        # When stored edits are enabled, the API saves eligible first edits on
        # `gpt-image-2.6-sunburst` and edits with `previous_request_id` by default. Set
        # `store` to `false` to skip saving this edit. Request IDs in a sequence expire 30
        # days after the first saved edit.
        #
        # If Zero Data Retention (ZDR) applies to your organization or project, the API
        # ignores `store` and does not save the edit.
        store: nil,
        # Selects the author model and reasoning effort for `output_format=svg`. Supply
        # `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
        # SVG output requires `n=1` and cannot use streaming, partial images, or output
        # compression. Use multipart fields such as `svg[model]`.
        svg: nil,
        # Deprecated: use `safety_identifier` instead. This parameter remains accepted for
        # backward compatibility and is used when `safety_identifier` is omitted, null, or
        # empty.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,
        # There is no need to provide `stream:`. Instead, use `#edit_stream_raw` or
        # `#edit` for streaming and non-streaming use cases, respectively.
        stream: true,
        request_options: {}
      )
      end

      # See {OpenAI::Resources::Images#generate_stream_raw} for streaming counterpart.
      #
      # Creates an image given a prompt using a GPT Image model.
      # [Learn more](https://developers.openai.com/api/docs/guides/images-vision).
      sig {
        params(
          prompt: String,
          background: T.nilable(OpenAI::ImageGenerateParams::Background::OrSymbol),
          complexity: T.nilable(OpenAI::ImageGenerateParams::Complexity::OrSymbol),
          frame_count: T.nilable(Integer),
          frame_duration_ms: T.nilable(Integer),
          model: T.nilable(T.any(String, OpenAI::ImageModel::OrSymbol)),
          moderation: T.nilable(OpenAI::ImageGenerateParams::Moderation::OrSymbol),
          n: T.nilable(Integer),
          output_compression: T.nilable(Integer),
          output_format: T.nilable(OpenAI::ImageGenerateParams::OutputFormat::OrSymbol),
          partial_images: T.nilable(Integer),
          quality: T.nilable(OpenAI::ImageGenerateParams::Quality::OrSymbol),
          response_format: T.nilable(OpenAI::ImageGenerateParams::ResponseFormat::OrSymbol),
          safety_identifier: T.nilable(String),
          size: T.nilable(T.any(String, OpenAI::ImageGenerateParams::Size::OrSymbol)),
          style: T.nilable(OpenAI::ImageGenerateParams::Style::OrSymbol),
          svg: T.nilable(OpenAI::ImageGenerateParams::Svg::OrHash),
          user: String,
          stream: T.noreturn,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::ImagesResponse)
      }
      def generate(
        # A text description of the desired image(s). The maximum length is 32000
        # characters.
        prompt:,
        # Allows to set transparency for the background of the generated image(s). Must be
        # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
        # the model will automatically determine the best background for the image.
        #
        # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
        # snapshots, support `opaque` and `transparent` backgrounds. Transparent
        # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
        # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
        # set the output format to `png` or `webp`.
        background: nil,
        # Computation spent planning the image, independently of rendering quality. Uses
        # the image model's configured default when omitted. For SVG output, controls the
        # reference image, independently of the SVG author's reasoning.
        complexity: nil,
        # Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
        # 9 when omitted. Only supported with output_format=gif. The requested size must
        # satisfy the selected model's GIF size limits. GIF output does not support
        # streaming, partial images, masks, or custom output compression. Requires access
        # to the GIF preview for the selected model.
        frame_count: nil,
        # Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
        # GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
        # per frame. Only supported with output_format=gif.
        frame_duration_ms: nil,
        # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
        # fine detail. Specify the model explicitly.
        model: nil,
        # Control the content-moderation level for images generated by the GPT image
        # models. Must be either `low` for less restrictive filtering or `auto` (default
        # value).
        moderation: nil,
        # The number of images to generate. Must be between 1 and 10.
        n: nil,
        # The compression level (0-100%) for the generated images. This parameter is only
        # supported for the GPT image models with the `webp` or `jpeg` output formats, and
        # defaults to 100.
        output_compression: nil,
        # The format in which the generated images are returned. This parameter is only
        # supported for the GPT image models.
        output_format: nil,
        # The number of partial images to generate. This parameter is used for streaming
        # responses that return partial images. Value must be between 0 and 3. When set to
        # 0, the response will be a single image sent in one streaming event.
        #
        # Note that the final image may be sent before the full number of partial images
        # are generated if the full image is generated more quickly.
        partial_images: nil,
        # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
        # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
        quality: nil,
        # Legacy response format parameter for retired image models. Unsupported for GPT
        # image models, which always return base64-encoded images.
        response_format: nil,
        # A stable identifier for an end user in your organization, used for safety
        # monitoring and abuse detection. Hash a username or email address to avoid
        # sending identifying information. A non-empty value takes precedence over the
        # deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
        # when available.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        safety_identifier: nil,
        # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
        # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
        # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
        # support custom sizes until their scheduled shutdown on February 10, 2027. Both
        # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
        # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
        # 2.5, resolutions above `2560x1440` are experimental.
        size: nil,
        # Legacy style parameter for retired image models. Unsupported for GPT image
        # models; describe the desired style in the prompt instead.
        style: nil,
        # Selects the model and reasoning effort used to author SVG output. Requires
        # output_format=svg and access to SVG model selection. When model selection is
        # enabled, supply svg.model. When model selection is disabled, omit this object.
        # The top-level model selects the image model that creates the reference image.
        # SVG generation requires n=1 and does not support streaming, partial images,
        # prompt_rewriter, or output_compression.
        svg: nil,
        # Deprecated: use `safety_identifier` instead. This parameter remains accepted for
        # backward compatibility and is used when `safety_identifier` is omitted, null, or
        # empty.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,
        # There is no need to provide `stream:`. Instead, use `#generate_stream_raw` or
        # `#generate` for streaming and non-streaming use cases, respectively.
        stream: false,
        request_options: {}
      )
      end

      # See {OpenAI::Resources::Images#generate} for non-streaming counterpart.
      #
      # Creates an image given a prompt using a GPT Image model.
      # [Learn more](https://developers.openai.com/api/docs/guides/images-vision).
      sig {
        params(
          prompt: String,
          background: T.nilable(OpenAI::ImageGenerateParams::Background::OrSymbol),
          complexity: T.nilable(OpenAI::ImageGenerateParams::Complexity::OrSymbol),
          frame_count: T.nilable(Integer),
          frame_duration_ms: T.nilable(Integer),
          model: T.nilable(T.any(String, OpenAI::ImageModel::OrSymbol)),
          moderation: T.nilable(OpenAI::ImageGenerateParams::Moderation::OrSymbol),
          n: T.nilable(Integer),
          output_compression: T.nilable(Integer),
          output_format: T.nilable(OpenAI::ImageGenerateParams::OutputFormat::OrSymbol),
          partial_images: T.nilable(Integer),
          quality: T.nilable(OpenAI::ImageGenerateParams::Quality::OrSymbol),
          response_format: T.nilable(OpenAI::ImageGenerateParams::ResponseFormat::OrSymbol),
          safety_identifier: T.nilable(String),
          size: T.nilable(T.any(String, OpenAI::ImageGenerateParams::Size::OrSymbol)),
          style: T.nilable(OpenAI::ImageGenerateParams::Style::OrSymbol),
          svg: T.nilable(OpenAI::ImageGenerateParams::Svg::OrHash),
          user: String,
          stream: T.noreturn,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Internal::Stream[OpenAI::ImageGenStreamEvent::Variants])
      }
      def generate_stream_raw(
        # A text description of the desired image(s). The maximum length is 32000
        # characters.
        prompt:,
        # Allows to set transparency for the background of the generated image(s). Must be
        # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
        # the model will automatically determine the best background for the image.
        #
        # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
        # snapshots, support `opaque` and `transparent` backgrounds. Transparent
        # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
        # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
        # set the output format to `png` or `webp`.
        background: nil,
        # Computation spent planning the image, independently of rendering quality. Uses
        # the image model's configured default when omitted. For SVG output, controls the
        # reference image, independently of the SVG author's reasoning.
        complexity: nil,
        # Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
        # 9 when omitted. Only supported with output_format=gif. The requested size must
        # satisfy the selected model's GIF size limits. GIF output does not support
        # streaming, partial images, masks, or custom output compression. Requires access
        # to the GIF preview for the selected model.
        frame_count: nil,
        # Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
        # GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
        # per frame. Only supported with output_format=gif.
        frame_duration_ms: nil,
        # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
        # fine detail. Specify the model explicitly.
        model: nil,
        # Control the content-moderation level for images generated by the GPT image
        # models. Must be either `low` for less restrictive filtering or `auto` (default
        # value).
        moderation: nil,
        # The number of images to generate. Must be between 1 and 10.
        n: nil,
        # The compression level (0-100%) for the generated images. This parameter is only
        # supported for the GPT image models with the `webp` or `jpeg` output formats, and
        # defaults to 100.
        output_compression: nil,
        # The format in which the generated images are returned. This parameter is only
        # supported for the GPT image models.
        output_format: nil,
        # The number of partial images to generate. This parameter is used for streaming
        # responses that return partial images. Value must be between 0 and 3. When set to
        # 0, the response will be a single image sent in one streaming event.
        #
        # Note that the final image may be sent before the full number of partial images
        # are generated if the full image is generated more quickly.
        partial_images: nil,
        # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
        # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
        quality: nil,
        # Legacy response format parameter for retired image models. Unsupported for GPT
        # image models, which always return base64-encoded images.
        response_format: nil,
        # A stable identifier for an end user in your organization, used for safety
        # monitoring and abuse detection. Hash a username or email address to avoid
        # sending identifying information. A non-empty value takes precedence over the
        # deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
        # when available.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        safety_identifier: nil,
        # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
        # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
        # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
        # support custom sizes until their scheduled shutdown on February 10, 2027. Both
        # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
        # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
        # 2.5, resolutions above `2560x1440` are experimental.
        size: nil,
        # Legacy style parameter for retired image models. Unsupported for GPT image
        # models; describe the desired style in the prompt instead.
        style: nil,
        # Selects the model and reasoning effort used to author SVG output. Requires
        # output_format=svg and access to SVG model selection. When model selection is
        # enabled, supply svg.model. When model selection is disabled, omit this object.
        # The top-level model selects the image model that creates the reference image.
        # SVG generation requires n=1 and does not support streaming, partial images,
        # prompt_rewriter, or output_compression.
        svg: nil,
        # Deprecated: use `safety_identifier` instead. This parameter remains accepted for
        # backward compatibility and is used when `safety_identifier` is omitted, null, or
        # empty.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,
        # There is no need to provide `stream:`. Instead, use `#generate_stream_raw` or
        # `#generate` for streaming and non-streaming use cases, respectively.
        stream: true,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: OpenAI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end

  end
end
