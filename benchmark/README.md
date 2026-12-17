# SDK benchmarks

From the repository root with the [development bundle](../CONTRIBUTING.md#setting-up-the-environment), run the same harness in each checkout. No API key, service or mock server is needed.

```sh
mkdir -p tmp
bundle exec ruby benchmark/run.rb > tmp/base.json
# Repeat after applying the change.
bundle exec ruby benchmark/run.rb > tmp/candidate.json
bundle exec ruby benchmark/compare.rb tmp/base.json tmp/candidate.json
```

Pass any number of reports in chronological order. The table shows medians and percentage changes from the first column. An asterisk marks an uncommitted checkout. Missing platform metrics show as `n/a`. A zero or negative baseline has no percentage. For an older base, run the candidate's absolute path to `benchmark/run.rb` from the base checkout using its bundle. The script builds and loads the SDK from the working directory.

The **SDK benchmarks** workflow records each push to main and can also be run manually. Download the `ruby-benchmark-<commit>` artifacts into separate directories and pass their `benchmark.json` files to the comparison command. Keep the raw JSON for history beyond the repository's artifact retention period. These measurements are advisory. Use matching machines, Ruby versions, JIT settings and bundles, and repeat small differences on a quiet host.

## What the report measures

* The release builder runs once in a temporary directory. Sizes include the compressed gem, unpacked file contents and a portable estimate rounding each file up to a 4 KiB block. The estimate excludes directories, dependencies, RubyGems caches and generated documentation.
* Each of seven samples uses a fresh Ruby process after Bundler setup. Set `SAMPLES=1` for a smoke test. Require time excludes VM startup. Live slots measure the increase after a full GC. RSS is the whole process after GC, reported only with Linux procfs.
* CPU milliseconds and allocated Ruby objects are per operation. The synthetic transport exercises one and 100 Responses messages and 16 embeddings with 1,536 coordinates each. Separate measurements isolate serializing request parameters, reading an exact string field and aggregating 100 text blocks.
* The single-block 16 MiB case measures one `output_text` read on an already decoded response. Its RSS change is a point-in-time difference, sensitive to allocator reuse. Mutation and verification run afterwards.
* Reports retain individual samples, revision, UTC time and runtime versions. Bump the schema when changing metric definitions or fixtures so incompatible runs cannot be silently compared.

## Finding allocation sites

```sh
bundle exec ruby benchmark/profile.rb require
bundle exec ruby benchmark/profile.rb responses
```

These separate processes trace objects during startup or one warmed 100-message request. They disable GC during tracing and report the top 25 SDK source locations visible to ObjectSpace. Tracing perturbs performance and omits some VM allocations. Use the uninstrumented report for totals.

## Focused checks

The existing standalone scripts remain available. Run large probes sequentially. Both HTTP examples use a local loopback server. Repeat with `RAW=1` to retain the response body.

```sh
bundle exec ruby benchmark/response_models.rb
bundle exec ruby benchmark/embeddings.rb
bundle exec ruby benchmark/http_json.rb
KIB=65536 SAMPLES=1 ITERATIONS=1 bundle exec ruby benchmark/http_json.rb
MIB=64 bundle exec ruby benchmark/json_response.rb
```

The last command uses a synthetic chunk enumerator. Set `BUFFERED=1` to model a transport that already owns all chunks.
