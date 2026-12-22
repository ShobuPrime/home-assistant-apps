# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Home Assistant App for [Lemonade](https://lemonade-server.ai/), a
local LLM server that exposes OpenAI-, Ollama- and Anthropic-compatible APIs.
Its purpose in this repo is to give Home Assistant a private, on-device
conversation agent — Home Assistant's built-in **Ollama** integration talks to
it directly, no custom integration required.

The app uses Home Assistant's S6-overlay init system and follows standard HA
app conventions.

## Essential Commands

### Building and Testing
```bash
# Build the app locally (auto-detects architecture)
./build.sh

# Test the app locally
docker run --rm -it -p 13305:13305 -v lemon-data:/data \
    local/{arch}-addon-local_lemonade:{version}

# Full smoke test with a mock Supervisor (from repo root)
.github/scripts/smoke-test.sh lemonade local/amd64-addon-local_lemonade:11.5.0
```

### Version Management
```bash
# Check for updates (from repo root)
APP_PATH=lemonade CHECK_ONLY=true JSON_OUTPUT=true bash .github/scripts/update-lemonade.sh
```

## Lemonade Version Scheme

Weekly releases, numbered `YYYY.WW.N` since the 2026.39 cycle (ISO year, ISO
week of the stable release, build number on that week's release branch;
`11.9.0` was the last `X.Y.Z`). Upstream's process
(`docs/dev/release.md`): a `release-v<year>.<week>` branch is cut every
Wednesday 16:00 UTC, every push to it publishes a **prerelease** tagged
`candidate-v<version>`, and a human promotes the tested candidate by pushing a
plain `v<version>` tag on the same commit — the stable release. Weeks can be
skipped; numbers are never reused. Dev builds read `YYYY.WW.0~<count>.<hash>`
and are never tagged.

The app version tracks the stable upstream version exactly. The update script
uses `releases/latest`, which excludes prereleases, so candidates are never
proposed. Everything downstream is format-agnostic — checked on 2026-09-20
against `candidate-v2026.39.1`, whose commit shipped unchanged as stable
`v2026.39.1` (#38): `sort -V` and Home Assistant's AwesomeVersion
both order `11.9.0 < 2026.39.1`, pr-validate's version regex accepts it, the
embeddable archives keep the `lemonade-embeddable-<version>-ubuntu-<arch>`
name and the ghcr tag stays `v<version>`. Nothing in this app parses
`lemond --version` output (the Dockerfile only execs it).

Upstream is a **C++** project as of v10: `lemond` (the server) and `lemonade`
(the CLI). Older documentation describing a Python/pip package is out of date.

## Architecture and Key Components

### Directory Structure
- **`/rootfs/etc/cont-init.d/`**: S6 init — creates `/data/lemonade` and merges
  app options into Lemonade's `config.json`
- **`/rootfs/etc/services.d/lemonade/`**: the `lemond` server
- **`/rootfs/etc/services.d/lemonade-provision/`**: one-shot that registers,
  downloads and preloads the configured model once the server is live
- **`/rootfs/usr/local/bin/lemonade`**: wrapper that sets `LD_LIBRARY_PATH`
  before running the real CLI

### Critical Files
- **`config.yaml`**: version, ingress on 13305, options schema
- **`build.yaml`**: base images per architecture
- **`Dockerfile`**: an Ubuntu `glibc-provider` stage and the Alpine runtime
- **`apparmor.txt`**: security profile

### Architecture Support
- `amd64` (x86_64)
- `aarch64` (arm64)

### Port Configuration
- **13305** (published): Web UI, OpenAI/Ollama/Anthropic APIs, and the realtime
  WebSocket. Everything is on one port, which is what makes ingress work. Owned
  by `ha-lemonade-bridge`, not by lemond.
- **13306** (loopback only): lemond itself, behind the bridge. Never published.
- **10600** (internal): Wyoming speech-to-text, only when `stt_enabled`.

## Development Guidelines

### THE glibc-on-musl ARRANGEMENT — read before touching the Dockerfile

Upstream ships **no musl build**. `lemond` is a glibc binary, and — more
importantly — the llama.cpp backends Lemonade downloads *at runtime* from
`ggml-org/llama.cpp` are glibc builds too. Building Lemonade from source
against musl would therefore not be enough; the runtime-fetched backend would
still need glibc.

So the image stays on the repo-standard Alpine base and bundles a glibc
closure:

1. Stage `lemonade-archive` (the app's base image) downloads the Lemonade
   "embeddable" archive. Stage `glibc-provider` (`ubuntu:26.04`) copies the
   `ldd` closure of `lemond` + `lemonade` into `/glibc/lib`, plus the ELF
   loader.
2. The Alpine runtime stage copies that to `/opt/glibc/lib` and puts the loader
   at the exact path baked into the binaries (`/lib64/ld-linux-x86-64.so.2` on
   amd64, `/lib/ld-linux-aarch64.so.1` on aarch64).

Rules that follow from this:

- **The donor's glibc must cover what `lemond` and its downloaded backends were
  linked against, and that moves.** 2026.45.3's amd64 `lemond` needed GLIBC_2.43
  (built on `ubuntu-latest`) against 2.38 on arm64, with nothing in the release
  notes. 2026.47.1 pinned the amd64 job to `ubuntu-24.04` and both need 2.38;
  the `ort-server` backend needs 2.39. Hence Ubuntu 26.04 (2.43). The build
  fails on a mismatch for `lemond`; a backend only fails when it starts.
  `readelf -d` will not show it, only `readelf -V`.
- **`libgomp1` must be copied explicitly.** Every llama.cpp build links OpenMP,
  but those binaries do not exist at build time so `ldd` cannot discover the
  dependency. Without it, model loading fails with
  `libgomp.so.1: cannot open shared object file` (exit 127) while `lemond`
  itself looks perfectly healthy — a genuinely confusing failure mode.
- **Never export `LD_LIBRARY_PATH` globally.** Alpine's own curl/jq/bashio would
  resolve glibc's `libz`/`libssl` and break. It is set per-exec in the S6 run
  script and in the `lemonade` CLI wrapper. `llama-server` is spawned by
  `lemond` and inherits it, which is exactly what it needs.
- The closure is computed with `ldd`, not hand-listed, so a new upstream
  dependency cannot silently go missing.
- **The Ubuntu package step is small on purpose** (root CLAUDE.md "A distro's
  package server at build time"): no `ARG` in the `glibc-provider` stage,
  `main` only, apt's mirror list, and no curl there. A library from outside
  `main` needs its component added to the sources line. A new mirror must be
  plain http (the image has no CA certificates) and carry both architectures:
  check `dists/resolute-updates/main/binary-arm64/Packages.xz` on it.

### The web app under ingress

`ha-addon-shim.js` (in `rootfs/`) is the only change to upstream's web app, and
it does nothing outside `/api/hassio_ingress/<token>`. See `UPDATE_GUIDE.md`.
Do not go back to patching bundles: the client's code moves between releases
(about 14 chunks in 2026.45.3, `startup-chat.bundle.js` in 2026.47.1).

The build and smoke test cannot prove the panel works. To check an upstream UI
change, put a prefix-stripping proxy in front of the image, open
`/api/hassio_ingress/<token>/web-app/#/monitor/logs` in a browser, and look for
requests outside the prefix. `/favicon.ico` is expected. Run a control with the
shim removed, or a clean result proves nothing. Put the proxy's own origin in
`allowed_origins` first: the origin gate otherwise refuses the log WebSocket
and the panel reads "Not connected to log stream", which is the test, not the UI.

### AppArmor: signals must be receivable

The profile uses `signal (send,receive),` — **not** the
`signal (send) set=(kill,term,int,hup,cont),` line most other apps in this repo
use. AppArmor mediates signal *delivery* as well as sending; with send-only
permission the confined `lemond` never receives s6's SIGTERM, skips its
graceful shutdown, and the container is SIGKILLed after the grace period
(exit 137).

Verified locally on an identical image: send-only → 12.7 s / exit 137 with no
cleanup logged; send+receive → 6.9 s / exit 0 with the full s6 shutdown
sequence.

### Model naming

Models registered by this app live in Lemonade's `user.*` namespace, and the
two APIs spell them differently:

- OpenAI API and Web UI: `user.LFM2.5-230M`
- Ollama API (what Home Assistant sees): `LFM2.5-230M:latest`

Both forms are accepted by `/api/chat`. Documentation should quote the Ollama
form when talking about the Home Assistant integration.

Models discovered from `extra_models_dir` are listed under their **bare file
name without the extension** — `embeddings/embed-one.gguf` → `embed-one`
(`embed-one:latest` over the Ollama API). The `extra.` prefix in upstream's
`Extra-Models-Dir-Spec.md` is the canonical id: `extra.embed-one` and
`embed-one` both resolve, but the model list and the HA Ollama dropdown show
the bare name. Verified on 11.9.0 with eight drop-ins; the smoke test asserts
it.

Since 11.9.0 the top-level folder sets the type: files directly in `chat/`,
`embeddings/` or `reranking/` are listed one per file with that label; a
folder nested inside one of them inherits the type and is listed as one model
named after the folder (`embeddings/nested/deep.gguf` → `nested`, label
`embeddings`); the root and any other folder mean chat (`Embedding/`, wrong
case, is an ordinary folder). Any other folder holding GGUF files is one model
named after the folder, which is how sharded and multimodal models work. The
pre-11.9.0 folder id still resolves as a hidden alias (`extra.embeddings` and
`embeddings` both 200).

Files added after boot are picked up by lemond's directory watcher without a
restart (verified: listed within 15 s). cont-init creates the three reserved
folders empty so the convention is visible over Samba; an empty folder is not
listed. Document this with a multi-file example — a single placeholder like
`my-model.gguf` reads as though every discovered model gets one fixed name.

### The memory proxy (`ha-lemonade-bridge/`)

A small Go reverse proxy giving Lemonade long-term memory in MuninnDB. Stdlib
only — no third-party modules, matching the repo's Go convention.

**Port layout is decided once**, in `cont-init.d/lemonade.sh`, written to
`/run/lemonade/runtime.env`, and unconditional:

```
Home Assistant ──► ha-lemonade-bridge :13305 ──► lemond 127.0.0.1:13306
```

**The bridge always runs**, even with memory and speech-to-text off. This
reverses the old "never run a pass-through proxy" rule: the bridge is also the
browser-Origin gate, and that job cannot be done at container start because the
ingress origin is Home Assistant's own URL, which only Core knows — and
Supervisor starts us before Core. Only something in the request path can hold a
list that corrects itself once Core answers. See the root CLAUDE.md section
"Home Assistant Core is NOT running when your app's init script runs".

Memory and STT remain independently gated *inside* the bridge. "Off" means no
memory lookups and no Wyoming listener, not a removed process. Stop time is
unchanged: 9 s, exit 0.

A bonus: the old "off" path had to *delete* `/etc/services.d/lemonade-bridge`
in cont-init, because a legacy service that exits during startup wedges S6
shutdown (measured: `docker stop` hung past 120 s, exit 137). A service that
always runs cannot hit that.

### The origin gate (`origins.go`)

Checked per request against two halves:

| half | source |
|------|--------|
| static | the user's `allowed_origins`, from cont-init via `BRIDGE_ALLOWED_ORIGINS` |
| derived | everything discoverable — host addresses (`/network/info`), published port (`/addons/self/info`), HA's URLs (`/core/api/config`) — refreshed by `watch()` |

`watch()` fetches each source independently and keeps the last good value, so
Core being down during boot does not also drop the host addresses. Those come
from Supervisor, which is necessarily up because it started us.

**Emit both `http://` and `https://` for every address.** Home Assistant is
commonly served over TLS and matching is exact, so an http-only list 403s
anyone reaching HA at `https://<ip>:8123` while the configured URL works. Safe:
an attacker's page carries its own origin, so trusting the device's own
addresses grants nothing to anyone not already serving from Home Assistant.

- **No `Origin` header passes.** HA's Ollama integration, the provisioning
  script and curl all send none; only browsers are being constrained.
- **Exact match** on scheme+host+port. `null` is a value, not an absence.
- **The 403 body is byte-identical to lemond's**, so existing clients behave
  the same.
- **Rejections log the origin.** Their absence is what made this slow to
  diagnose on a live device.

**lemond runs with `allowed_origins: "*"` in its config.json** and is bound to
loopback. Safe because the bridge is its only client and gates first — and the
wildcard is what keeps CORS correct: with `*`, lemond echoes the request origin
in `Access-Control-Allow-Origin` rather than a literal `*` (verified on
11.9.0), so cross-origin clients keep working with no CORS code here. The
smoke test asserts wildcard and loopback together; either alone is a hole.

The wildcard is written by cont-init's config.json merge, not the environment:
lemond 11.9.0 deprecated `LEMONADE_ALLOWED_ORIGINS`, copies it into
config.json itself if set, and warns on every start until it is unset. The
smoke test fails if the variable is in lemond's environment or the warning is
logged. 11.9.0 also added a zero-config same-origin rule (Origin equal to
`Host`, when `Host` is one of lemond's own interface addresses); it never
applies here — lemond's own addresses are the container's, not the device's,
and an explicit allowlist disables the rule anyway — so the bridge stays the
only gate.

**GETs are not exempt** — a comment claimed so for months. `GET /api/v1/health`
with a disallowed origin returns 403. The Web UI renders anyway because
navigations and asset loads send no `Origin`; only fetch/XHR/WebSocket do.
Hence "the page works, every action fails".

Hard requirements, all covered by tests in `ha-lemonade-bridge/proxy_test.go`:

- **Fail open, always.** Memory being missing, unreachable, slow or erroring
  must never change the response the client gets. A circuit breaker (3 strikes,
  60 s cooldown) keeps an absent MuninnDB from costing a dial timeout per turn.
- **Never replace the system prompt** — append to it. Home Assistant puts the
  exposed-entity list and tool definitions there; replacing it breaks Assist.
  `TestInjectSystemPreservesExistingPrompt` guards this.
- **Relay streams byte-for-byte and flush per line.** Buffering would destroy
  the token-by-token experience. Capture is a side effect of relaying, never a
  precondition for it.
- **Only chat endpoints are inspected** (`/v1/chat/completions`,
  `/api/v1/chat/completions`, `/api/chat`). Everything else — web UI, `/live`,
  `/api/tags`, `/mcp`, WebSocket upgrades — goes through `httputil.ReverseProxy`
  untouched.
- **Unknown request fields must survive.** The body is decoded to
  `map[string]any` and only `messages` is rewritten, so `tools`,
  `response_format` and any future field round-trip intact.

Both API flavours share one code path because OpenAI and Ollama both use a
top-level `messages` array; they differ only in where the reply sits in the
response (`choices[0].message` vs `message`), handled in `messages.go`.

### Stop timings are load-bearing (HAOS updates and backups)

Home Assistant stops the container for every HAOS update and every backup that
includes app data, so a stop that truncates is a routine-operation failure, not
an edge case. Two values must move together:

| Setting | Where | Value | Default |
|---------|-------|-------|---------|
| `timeout` | `config.yaml` | 30 | 10 (Supervisor `ATTR_TIMEOUT`) |
| `S6_SERVICES_GRACETIME` / `S6_KILL_FINISH_MAXTIME` | `Dockerfile` | 20000 | 3000 / 5000 |

`timeout` must stay **above** the S6 gracetime, or the Supervisor kills the
container while S6 is still waiting.

Measured on this image: start → `/live` ~1.5s, warm start → model ready ~3.7s,
clean stop **9-13s**. The stop is dominated by fixed waits in `lemond` (a 2s
"GPU driver cleanup" pause plus a second unload pass); evicting the model
itself is ~0.1s, so a bigger model does **not** make it much slower. Do not
"optimise" the timeout down on the assumption that stops are fast.

**The failure mode is silent.** With the S6 gracetime too low, S6 kills the
server mid-cleanup and the container still exits 0 — nothing in the exit code
reveals it. The only signal is `s6-svwait: fatal: timed out` in the log, which
`smoke-test.sh` now greps for and fails on.

### Context size and tool calling — verified facts

Two things that look like they should work a certain way, and don't:

- **`options.num_ctx` from the Ollama API is ignored while the model is loaded,
  and applied when that request is what loads it.** Sending `num_ctx: 2048`
  against a model loaded at 8192 changes nothing (HTTP 200, no reload). After
  an unload, the same request loads the model at 2048; with no `num_ctx` it
  loads at the app's `ctx_size` (run on 2026.47.1). So `ctx_size` sets the
  window for whatever this app preloads, and Home Assistant's own value takes
  over whenever its request finds the model evicted. Both default to 8192
  (`DEFAULT_NUM_CTX`), which is why this stays invisible. Do not document
  per-request `num_ctx` as resizing a loaded model.
- **A prompt longer than the window is rejected, not truncated.** At a 2048
  window a 7226-token request returned HTTP 500 over the Ollama API (what Home
  Assistant uses) and 400 `context_length_exceeded` over the OpenAI API, both
  with `request (7226 tokens) exceeds the available context size (2048
  tokens)` (2026.47.1, llama.cpp b12109). A too-small window is an outage for
  Assist, not a quality loss.
- **"Auto tune context size" (`ctx_size: -1`, app option `0`) is 4096 on the
  CPU, not "as much as fits".** `auto_tune.h` gets a memory total only from an
  Apple Silicon device, an AMD iGPU or an AMD dGPU's GTT; a CPU model on
  anything else has none, so `resolve_auto_ctx_size` returns
  `AUTO_CTX_FALLBACK` (4096; 8192 for embedding models). Same code in 2026.45.3
  and 2026.47.1. Run on 2026.47.1 with the option at `0`: `memory undetectable,
  returning 4096`, then `--ctx-size 4096`, with and without GPU sysfs visible.
  So it halves this app's default, and the Web UI checkbox does the same per
  model (per-model options survive restarts). **2026.48 changes this**: their
  PR #4182 (in `candidate-v2026.48.0`) adds a physical-RAM branch, so auto then
  sizes from free RAM up to the model's full window (128000 for LFM2.5,
  262144 for LFM3), gigabytes of KV cache. No gate flags either behaviour.
  Measure on the device before defaulting it on.
- **Tool calling works far better than an earlier note here claimed.** That note
  said the 230M model "rarely uses it" and answered in prose even with
  `tool_choice: "required"`. That was wrong, and the cause was the test: those
  probes sent tools with **no system prompt**. Measured properly on-device
  (26 runs at temp 0, plus 10 repeats per utterance at temp 0.8):

  | Condition | Tool call emitted |
  |-----------|-------------------|
  | tools, no system prompt | ~40% — otherwise claims it has no such capability |
  | tools + HA Assist system prompt | 80-100% |
  | + `tool_choice: "required"` | 100% |

  Action selection is near-perfect (23/23 correct on-vs-off, and 0/5 false
  tool calls on a non-control utterance like "what's the weather?").

  **The real limitation is argument grounding, not tool emission.** If the
  utterance does not contain the device's registered name, the model invents a
  plausible label ("Smart Plug") and HA's matcher rejects it — 0/20 correct at
  temp 0.8 for colloquial phrasing, and listing the entities in the system
  prompt does not fix it. A JSON-schema `enum` on the argument does **not**
  constrain it either; this llama.cpp build's `--jinja` grammar does not enforce
  enum on argument values. Anything dispatching these tool calls should
  fuzzy-match `name` against exposed entities rather than trusting it.

  Never benchmark tool calling without a system prompt — that is what produced
  the wrong conclusion the first time.

### Performance on the CM5 — measured 2026-11-07

Compare like with like before calling something a regression: check `in=` on
lemond's `Telemetry` log line. Decode speed depends on context size, not just
settings. These are LFM2.5-230M Q4_K_M, llama.cpp b11846. 2026.47.1 bundles
b12109, which has not been measured.

| Context | 4 threads (upstream default) | `--threads 2 --threads-batch 4 --poll 0 --poll-batch 50` |
|---|---|---|
| Fresh "hello" | 29-37 t/s | 57-61 t/s (58-64 through lemond + bridge) |
| ~2,200 tokens | 20-24 t/s | 23-25 t/s |
| ~4,300 tokens | 14-15 t/s | 15-16 t/s |

- Fewer decode threads are faster here because thread synchronisation costs more
  than the small per-token work gains. 1.2B gained too (9.3 to 11.9 t/s). 1 thread
  is worse past short contexts. `cont-init.d/lemonade.sh` applies the flags through
  lemond's `llamacpp.args` only when `/proc/cpuinfo`'s `Model` line names a CM5.
  Nothing else was measured, including the Pi 5. Docker hides the device tree, so
  `/proc/device-tree/model` is not readable in the container. The app owns
  `llamacpp.args`: the option or CM5 default overwrites it on every start, and
  empty clears it.
- `--flash-attn` is not the lever: `auto` already behaves like `on`, and `off`
  trades prefill for decode. Liquid's 42 t/s used `-fa 1`, probably with
  `llama-bench`, whose decode test starts from a near-empty context.
- **Do not move per-turn text out of the system prompt to save the prompt cache.**
  Templates render tools after the system prompt, so a changing memory block or
  timestamp forces the tools and history to be reprocessed. It looks like an easy
  win, and it costs Assist correct tool calls (6 commands x 5 seeds, temp 0.8):

  | Placement | Correct |
  |---|---|
  | Nothing added, or timestamp in system prompt (today) | 30/30 |
  | Timestamp after the user text | 28/30 |
  | Timestamp + memory notes in system prompt (today) | 25/30 |
  | Own system message before the last user turn | 20/30 |
  | Notes after the user text | 18/30 |
  | Notes before the user text | 9/30 |

- `--ubatch-size` sets the cache floor: a follow-up reprocesses about that many
  tokens (512: 3.9s, 128: 1.1s), with no measured cost to full prefill. Do not set
  it in `llamacpp.args`: that also reaches embedding models, which need each input
  to fit in one ubatch.
- Sustained load reaches 85°C and clocks start to dip, so let the CPU cool to the
  same temperature between benchmark runs. `--prio 2` fails to start in the
  container.

### Container backends (2026.46.2+) are not wired up, on purpose

Six backends ship as OCI images instead of binaries: `llamacpp:nathanw`,
`llamacpp:halobox`, `rocmfpx:rocm`, `gufo:rocm`, `ds4:rocm`, `halogen:rocm`.
Upstream's design is `docs/dev/specs/container-backends.md` in their repo.

- **Nothing here can run one.** All six are gated to Linux with an AMD Strix
  Halo iGPU (`gfx1151`) and their images are `linux/amd64` only. On this app
  they report `unsupported` / `Unsupported GPU` in `/api/v1/system-info` and
  lemond never looks for a container tool. Verified on 2026.47.1.
- **HAOS rules out five of the six even on a Strix Halo.** Its x86-64 kernel is
  built without `CONFIG_HSA_AMD`, so there is no `/dev/kfd` and no ROCm. Only
  `llamacpp:nathanw` (Vulkan, `/dev/dri`) could work.
- **lemond expects to run on the host.** It shells out to `podman` or `docker`,
  bind-mounts model files by the paths it sees itself, and with Docker dials the
  backend at its address on a per-container `--internal` network. From inside
  this container, the host socket would get paths that do not exist on the host
  and a network lemond cannot reach, and it costs Protection mode and the
  security rating (8 to 1). A nested engine needs privileges Supervisor does
  not grant.
- **Revisit when** upstream ships running container backends from its own
  Docker image (their PR #4189), or adds a backend for hardware HAOS supports.

### Configuration Handling

`config.json` lives at `$HOME/.config/lemonade/config.json` — lemond 11.8.0
moved the config dir out of `.cache/lemonade` (XDG split; resolution order
`STATE_DIRECTORY` → `$XDG_CONFIG_HOME/lemonade` → `$HOME/.config/lemonade`).
lemond migrates legacy files only when the new path is missing, and cont-init
runs before lemond, so cont-init moves the legacy `config.json` itself before
writing anything. The cache dir (`.cache/lemonade`, downloaded backends) and
the HF model cache (`.cache/huggingface`) did not move.

App options are the source of truth. `cont-init.d/lemonade.sh` **merges** them
into `config.json` with `jq`, asserting only the keys the app exposes
(`host`, `port`, `log_level`, `ctx_size`, `max_loaded_models`,
`extra_models_dir`, `llamacpp.backend`, `llamacpp.<backend>_bin`,
`telemetry.enabled`) plus `allowed_origins: "*"` (see "The origin gate"), and
preserving everything else the user or Lemonade wrote there. Do not overwrite
the file wholesale — that would discard installed backends and per-model
recipe options on every restart.

`lemond`'s command line is `--host`, `--port`, `--version`, the 11.9.0 logging
flags (`--log-file`, `--log-max-size-mb`, `--log-max-files`),
`--[no-]broadcast` and positional cache/config dirs; everything else goes
through `config.json`. Leave `log_file` at its default `auto`: since 11.9.0
that means stdout/stderr only, where 11.8.x also appended an unrotated
`lemonade-server.log` under `/run/lemonade/lemonade/` in the container's
writable layer.

### Version Updates
When updating version:
1. Update `ARG LEMONADE_VERSION` and `ARG LEMONADE_WEBUI_TAG` in Dockerfile
2. Update `version` in config.yaml
3. Update both in build.yaml args
4. Test on at least one architecture before committing

Watch for upstream renaming release assets — the app installs
`lemonade-embeddable-<version>-ubuntu-{arm64,x64}.tar.gz`, and the update
script verifies that asset exists before proposing a bump.

The web UI is not in that archive; the `webui` stage copies it out of
upstream's image, tag `LEMONADE_WEBUI_TAG`. That is `v<version>` unless
upstream's image build for the release tag failed, as it did for 2026.51.5
(an apt error upstream, never re-run). Then the script uses
`candidate-v<version>`, and only if the two git tags name the same commit,
which upstream's promotion guarantees for a real release. With neither, it
skips the release, and after 24 hours the daily run fails rather than going
green: 2026.51.5 was skipped for six days by a run that reported success.

Upstream documents breaking path/layout changes per release on the migration
page: https://github.com/lemonade-sdk/lemonade/wiki/Migration. The update
workflow checks it automatically on every bump via
`.github/scripts/check-lemonade-migration.sh`: the PR gets `needs-review`
(blocking auto-merge) when the page documents a migration anywhere in the
range **(current, target]** — not just at the target, because a PR that skips
releases still crosses the boundaries in between — or when the page cannot be
fetched. Series mentions (`v11.7.x`) count as their whole interval, which
over-flags the "from" side of a heading; that bias is deliberate (a spurious
review costs a glance, a missed migration costs a device). When it fires:

- The page describes the **systemd packaging's** point of view. Translate to
  this container: HOME=/data/lemonade, no CACHE_DIRECTORY / STATE_DIRECTORY /
  HF_HOME set.
- Do not trust its scope claims — verify against lemond's path resolution
  source (`src/cpp/server/utils/platform/path_linux.cpp`, `path_utils.cpp`).
  Its "embedded installs are unaffected" note on the 11.8.0 config-dir move
  was wrong for Linux: the XDG split applies to any Linux process, and the
  smoke test caught the add-on's options being orphaned.

A second gate reads the release's own **Breaking Changes** section
(`.github/scripts/check-lemonade-breaking.sh`): the backtick-quoted
identifiers in it — env vars, config keys, paths, flags — are searched for,
verbatim and whole-word, in the files that depend on lemond's behaviour
(`config.yaml`, `rootfs/`, `Dockerfile`, `apparmor.txt`, the bridge, the smoke
test; not the docs, which mention far more than the app relies on). A hit adds
`needs-review`, with the identifier, the files and upstream's sentence in the
PR body. Added after 11.9.0 deprecated `LEMONADE_ALLOWED_ORIGINS` — set here on
every boot — with nothing on the Migration page, so the PR body carried the
breaking change and auto-merged. Upstream lists breaking changes on every
release and about five bumps in six name something this app uses, so expect a
glance most times; that is the same trade the migration check makes.

A third gate, inline in the workflow, flags when the leading version component
jumps by more than one (`11.9.0 → 2026.39.1`; a skipped major would too) and
puts a checklist in the PR body: whole-range notes, HA ordering, Dockerfile
URL/tag layout, this file's "Lemonade Version Scheme". It exists because the
two gates above only catch the calver switch by luck — the 2026.39 notes happen
to name `--version`, which the Dockerfile uses.

All three gates only cover what upstream writes down and names; the smoke test
remains the backstop for the rest. Expect a flagged PR most weeks now that
releases are weekly.

### Testing Checklist
- Build completes successfully
- `lemond --version` runs in the build (proves glibc closure is complete)
- Service starts and `/live` returns `{"status":"ok"}`
- Model downloads, loads, and answers a chat completion
- Ollama `/api/tags` lists the model
- Container stops with exit code 0 **while confined by apparmor.txt**
- Ingress access works through the Home Assistant sidebar
- Data persists across restarts

## Important Notes

- **Never commit changes** to version numbers without testing
- **Ingress** works because Lemonade serves the UI, the APIs and the WebSocket
  all on port 13305 (`ingress_stream: true` handles the upgrade)
- **First start downloads ~200 MB** (llama.cpp backend + default model). The
  `HEALTHCHECK` uses a 120 s start period to accommodate this.

## Common Issues and Troubleshooting

### Issue: model loads fine but the app is SIGKILLed on stop

**Symptoms:** exit code 137, no "Cleanup complete" in the log

**Cause:** AppArmor signal rule missing `receive`

**Solution:** ensure `apparmor.txt` has `signal (send,receive),`

### Issue: `llama-server` exits 127 right after the backend downloads

**Symptoms:** `error while loading shared libraries: <lib>`

**Cause:** the bundled glibc closure is missing a library the runtime-fetched
llama.cpp build needs

**Solution:** add the package to the `glibc-provider` stage and copy the
library explicitly, the way `libgomp1` is handled
