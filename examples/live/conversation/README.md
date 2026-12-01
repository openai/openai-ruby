# Live browser assets

These files are the browser frontend of `../conversation.rb`, not a separate
static website. They need the Ruby session endpoint; opening `index.html` directly
will not work. No JavaScript build or package installation is needed.

From this directory in the checkout:

```sh
bundle install
bundle exec ruby ../conversation.rb
```

Supply `OPENAI_API_KEY` and open http://127.0.0.1:4567. Allow the microphone,
start a conversation, and use Stop to finalize it. To copy this application,
copy `conversation.rb` and this entire asset folder together; install `openai`,
`async-http`, and `async-websocket`. See [the application README](../README.md)
for model settings, lifecycle guarantees, and live acceptance checks.

Offline browser tests: `node --test test/examples/live/conversation.test.mjs`
from the repository root. These use browser API doubles, not real live media.
