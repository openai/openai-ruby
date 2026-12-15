# frozen_string_literal: true

require "stringio"
require "timeout"

require_relative "../../examples/realtime/websocket_transcription"
require_relative "../../examples/realtime/websocket_voice_turn"

module RealtimeSmoke
  # These are smoke fixture limits, not SDK/API payload limits.
  class Audio
    DEADLINE = 60
    INPUT_BYTES = 6 * 24_000 * 2
    OUTPUT_TOKENS = 128
    SPEECH = "Say hello."

    class SpeechBuffer < StringIO
      def write(bytes)
        raise "Synthetic fixture outside smoke bounds" if size + bytes.bytesize > INPUT_BYTES

        super
      end
    end

    def initialize(client:, deadline: DEADLINE)
      @client = client
      @deadline = deadline
    end

    def run
      Timeout.timeout(@deadline) do
        File.open(File::NULL, "wb") do |sink|
          pcm = synthetic_speech(sink)
          OpenAI::Examples::Realtime::WebSocketTranscription.run(
            client: @client,
            input: StringIO.new(pcm),
            model: "gpt-transcribe",
            output: sink
          )
          voice(pcm, sink)
          nil
        end
      end
    end

    private def synthetic_speech(sink)
      @client.realtime.connect(model: "gpt-realtime-2.1-mini", reconnect: false) do |connection|
        connection.response.create(
          output_modalities: [:audio],
          audio: {output: {format: {type: :"audio/pcm", rate: 24_000}, voice: "marin"}},
          instructions: "Read the user text aloud verbatim. Do not answer it or add a preamble.",
          input: [{type: :message, role: :user, content: [{type: :input_text, text: SPEECH}]}],
          max_output_tokens: OUTPUT_TOKENS
        )
        SpeechBuffer.open("".b) do |speech|
          OpenAI::Examples::Realtime::WebSocketVoiceTurn.stream_response(
            connection,
            audio_output: speech,
            output: sink
          )
          raise "Synthetic fixture outside smoke bounds" if speech.size < 4_800 || speech.size.odd?

          speech.string
        end
      end
    end

    private def wait_for_commit(connection)
      connection.each do |event|
        case event
        when OpenAI::Realtime::InputAudioBufferCommittedEvent
          return true
        when OpenAI::Realtime::RealtimeErrorEvent
          raise "Realtime API error"
        end
      end

      raise "Voice input was not committed"
    end

    private def voice(pcm, sink)
      @client.realtime.connect(model: "gpt-realtime-2.1", reconnect: false) do |connection|
        connection.session.update(
          type: :realtime,
          output_modalities: [:audio],
          instructions: "Say hello briefly.",
          max_output_tokens: OUTPUT_TOKENS,
          tools: [],
          audio: {
            input: {format: {type: :"audio/pcm", rate: 24_000}, turn_detection: nil},
            output: {format: {type: :"audio/pcm", rate: 24_000}, voice: "marin"}
          }
        )
        pcm.bytes.each_slice(9_600) do |chunk|
          connection.input_audio_buffer.append_bytes(chunk.pack("C*"))
        end

        connection.input_audio_buffer.commit
        wait_for_commit(connection)
        connection.response.create(max_output_tokens: OUTPUT_TOKENS)
        OpenAI::Examples::Realtime::WebSocketVoiceTurn.stream_response(
          connection,
          audio_output: sink,
          output: sink
        )
      end
    end
  end
end
