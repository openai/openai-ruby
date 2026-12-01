# Record, transcribe, and play audio examples

Requires Ruby 3.3+ and `OPENAI_API_KEY` in your environment. Requests use your
API project and incur usage charges. Run each script as a separate process;
schema constants in different scripts are intentionally independent.

From this directory in the SDK checkout:

```sh
bundle install
bundle exec ruby record_and_play.rb
```

Bundler finds the repository Gemfile automatically. To copy this folder into
another project, install `openai` and the optional dependencies listed below,
and run `ruby record_and_play.rb`. The examples load the installed gem with `require "openai"`.
To test unreleased SDK code, use this checkout's bundle.

Install FFmpeg and FFplay and grant microphone/speaker access before running.
The program records five seconds, uploads that recording to `gpt-transcribe`,
prints its transcript, and plays the original recording. No files are retained.
Playback is your recorded voice, not generated speech. The former Speech API
call was removed because its model is deprecated.

This program is excluded from ordinary live runs because it opens local devices.
For automated testing with synthetic devices, supply a WAV file saying
“local audio test” and run from the repository root:

```sh
OPENAI_AUDIO_TEST_WAV=/absolute/path/speech.wav bundle exec ruby scripts/test-local-audio-examples.rb
```

The harness invokes this actual program with real transcription and FFmpeg,
using the WAV as its input device and a dummy audio output. It checks the
transcript and process exit. A successful dummy playback does not prove that
physical speakers work. Keep fixture audio synthetic and outside the repository.
