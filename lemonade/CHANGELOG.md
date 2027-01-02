# Changelog

## 2026.52.0.1

_2026-12-31_

- Built with Go 1.27.5, which fixes known vulnerabilities in the HTTP code this app uses (GO-2026-6859, 7037, 7049, 7051, 7052).

Same Lemonade as 2026.52.0.

## 2026.52.0

_2026-12-24_

## Headline

- llama.cpp, Gufo, and Loom backends now support parallel requests, allowing up to 8 simultaneous inference calls per loaded model.
- Reasoning effort selection is now available across llama.cpp, Gufo, and Loom backends with a native API parameter and a dynamic per-model menu in the GUI.
- API responses include an x_lemonade_context extension with per-request token accounting, showing cached and uncached prompt tokens, slot ID, and per-model context capacity.
- Context auto-sizing now accounts for multi-GPU setups, distributing context across devices for llama.cpp and enabling tensor-parallel context for vLLM on ROCm.
- vLLM on ROCm now offers stable and nightly channels, selected with the rocm_channel setting.

## Breaking Changes

- vLLM on ROCm now defaults to the `stable` channel. Existing vLLM installs are kept as the `nightly` bundle, so the next vLLM install or model load downloads the stable bundle (~10 GB). To keep using your existing bundle, run `lemonade config set rocm_channel=nightly`. See the [vLLM ROCm channels guide](https://lemonade-server.ai/docs/guide/configuration/vllm/#rocm-channels).
- `bin/vllm/rocm` is renamed to `bin/vllm/rocm-nightly` at startup, and `/system-info` now reports separate `rocm-stable` and `rocm-nightly` versions under `vllm`.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.52.0-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server_2026.52.0-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.52.0-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server_2026.52.0-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.52.0-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server-2026.52.0-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.52.0-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server-2026.52.0-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.52.0-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server-2026.52.0-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.52.0-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-server-2026.52.0-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.52.0-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/Lemonade-2026.52.0-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.52.0-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-embeddable-2026.52.0-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.52.0-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-embeddable-2026.52.0-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.52.0-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-embeddable-2026.52.0-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.52.0-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.52.0/lemonade-embeddable-2026.52.0-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `PCAssistSoftware`, `RedFox-Fr`, `anditherobot`, `bitgamma`, `blackdeathdrow`, `dougmaitelli`, `fl0rianr`, `github-actions`, `iswaryaalex`, `meghsat`, `mike2307`, `sreeram-11`, `superm1`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* fix(server, GUI3): Router JSON loading GUI errors by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4445
* feat(server): expose request-scoped context telemetry across LLM backends by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4403
* bump TheNoise, add Ideogram 4.6 by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/4459
* feat(server): parallel requests per backend by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4448
* fix: Allow inference on resident models during other model loads by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4464
* feat(vllm): stable and nightly ROCm channels by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4387
* fix(anthropic): relay prefill heartbeats as ping events in /v1/messages by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4457
* fix(server): quote whole command for cmd.exe in Windows run_command by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4460
* fix(docker): document NPU passthrough and report NPU permission denied by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4463
* make windows build long-path safe by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/4474
* fix(flm): forward FastFlowLM output at the info log level by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4461
* fix(vllm): forward the served model name for user models by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4472
* fix: container download progress display and layout overflow by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4386
* Fix Markdown tables in the configuration guide by `anditherobot` in https://github.com/lemonade-sdk/lemonade/pull/4429
* Launchpad CI: ARM64 builds in the build image, safer upgrade test, keep PPA .debs in the image by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4468
* Tests: wait out Hugging Face rate limits, fix omni image test sampling by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4467
* CI hygiene: time limits, App checks concurrency, Devlab cache check, more apt retries by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4470
* CI: retry the Windows OpenSSL install, pin Python test dependencies by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4471
* fix(GUI3): Reject ctx size filter when the backend doesn't support it by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4479
* feat(docker): support container backends through host Podman by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4388
* Update llama.cpp to b13171 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4487
* Update vLLM ROCm bundle: nightly by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4490
* chore(flm): bump FLM to v1.0.16 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4483
* fix(strata): keep the bundled server keyless when STRATA_API_KEY is set by `blackdeathdrow` in https://github.com/lemonade-sdk/lemonade/pull/4430
* feat(loom): add system backend using loom-serve from PATH by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/4473
* fix(server): fetch /v1/model/info in cloud discovery by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/4311
* feat: add thinking effort support by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4364
* Mirror Strata backend releases to ModelScope by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/4491
* fix(loom): allow bundle memory prewarm size by `dougmaitelli` in https://github.com/lemonade-sdk/lemonade/pull/4419
* feat(app): show model location on the Files tab by `PCAssistSoftware` in https://github.com/lemonade-sdk/lemonade/pull/4476
* test: only assert the test model's own result in test_037 and retry its transient registry errors by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4500
* CI: check the saved PPA debs on both architectures before publishing, pin the stable upgrade baseline by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4495
* fix(auto-tune): account for multi-GPU memory when sizing context by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4443
* fix(bench): remove trailing assistant message from code-debug scenario by `RedFox-Fr` in https://github.com/lemonade-sdk/lemonade/pull/4446
* CI: install PPA-only runtime packages from the build artifact by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4469
* Hide experimental backend models until backend installation by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4512
* bump TheNoise v0.20.1 by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/4518

</details>

## New Contributors
* `dougmaitelli` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4419
* `PCAssistSoftware` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4476
* `RedFox-Fr` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4446

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.51.5...v2026.52.0

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.51.5

_2026-12-22_

## Headline

  - Strata v0.2.13 debuts as an experimental backend with 27 models across Qwen3.6, Flash-Next, Swift, Coder, Unsloth,
  Gyro, and NVFP4 families, on CUDA, ROCm, Metal, and SYCL. Strata backends are also on the ModelScope mirror.
  - FLM v1.0.15 adds Qwen4-35B-A3B (35B MoE vision with tool calling), MiniCPM5, and DFlash 2 drafts on the NPU, and the
  FLM runtime is selectable from the GUI to switch between XRT and HRX builds.
  - Video generation is now selectable in the chat with its own filter tab, and the video progress endpoint reports
  stage, completed, and total.
  - TheNoise v0.20.0 adds the Wan2.2-I2V-A14B-Turbo and H3-Video-Turbo video models, the Fibo-2.0-Edit-Turbo image
  editing model, and the Ideogram-4.6 image model, with Windows CUDA support, long-path-safe Windows installs, and LTX
  models loading again.
  - The router gains a cost classifier and cost_select sugar that ranks candidates by input and output cost, routing to
  the cheapest option.

  ## Breaking Changes

  - Image and video generation no longer upscale by default. Set `upscale: true` in the request to get the previous
  behavior.

  ## Known Issues

  - Upgrading can re-download a full Halogen model when one new file was added (#4478).
  - Loom bundles in `extra_models_dir` update into the default models folder, and deleting them from the GUI shows no
  message. A fix is in review (#4465).

---


## 2026.50.10

_2026-12-09_

> _Maintenance (2026-12-22):_ Upstream's container image for v2026.51.5 failed to build, so no `v2026.51.5` image exists to copy the web UI from and the update check skipped that release without saying so. The check now falls back to the `candidate-v<version>` image when it is the same commit as the release, and fails the daily run when a release has been unusable for over a day.

## Headline

- Qwen4 supported on Loom, Gufo, Halogen, and llama.cpp!
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.10-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server_2026.50.10-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.10-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server_2026.50.10-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.10-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server-2026.50.10-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.10-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server-2026.50.10-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.10-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server-2026.50.10-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.10-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-server-2026.50.10-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.10-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/Lemonade-2026.50.10-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.10-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-embeddable-2026.50.10-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.10-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-embeddable-2026.50.10-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.10-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-embeddable-2026.50.10-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.10-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.10/lemonade-embeddable-2026.50.10-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.50.7...v2026.50.10

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.50.7

_2026-12-06_

## Headline

- Qwen4 supported on Loom and llama.cpp!
- Strix Halo and R9700: for the fastest speeds, use Loom with `lemonade pull Qwen4-35B-A3B-Loom`
- llama.cpp users on all platforms, use `lemonade pull Qwen4-35B-A3B-GGUF`
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.7-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server_2026.50.7-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.7-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server_2026.50.7-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.7-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server-2026.50.7-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.7-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server-2026.50.7-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.7-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server-2026.50.7-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.7-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-server-2026.50.7-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.7-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/Lemonade-2026.50.7-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.7-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-embeddable-2026.50.7-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.7-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-embeddable-2026.50.7-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.7-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-embeddable-2026.50.7-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.7-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.7/lemonade-embeddable-2026.50.7-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.50.5...v2026.50.7

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.50.5

_2026-12-05_

## Headline

- Qwen4 supported on Loom and llama.cpp!
- Strix Halo and R9700: for the fastest speeds, use Loom with `lemonade pull Qwen4-35B-A3B-Loom`
- llama.cpp users on all platforms, use `lemonade pull Qwen4-35B-A3B-GGUF`
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.5-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server_2026.50.5-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.5-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server_2026.50.5-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.5-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server-2026.50.5-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.5-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server-2026.50.5-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.5-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server-2026.50.5-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.5-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-server-2026.50.5-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.5-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/Lemonade-2026.50.5-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.5-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-embeddable-2026.50.5-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.5-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-embeddable-2026.50.5-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.5-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-embeddable-2026.50.5-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.5-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.5/lemonade-embeddable-2026.50.5-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.50.4...v2026.50.5

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---

## 2026.50.4

_2026-12-04 upstream. Not shipped by this app: 2026.50.5 carries its changes._

> Note: this release is a hotfix against v2026.50.3: it fixes support for ModelScope as a backend source.

## Headline

- Qwen4 supported on Loom and llama.cpp!
- Strix Halo and R9700: for the fastest speeds, use Loom with `lemonade pull Qwen4-35B-A3B-Loom`
- llama.cpp users on all platforms, use `lemonade pull Qwen4-35B-A3B-GGUF`
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.4-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server_2026.50.4-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.4-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server_2026.50.4-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.4-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server-2026.50.4-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.4-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server-2026.50.4-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.4-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server-2026.50.4-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.4-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-server-2026.50.4-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.4-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/Lemonade-2026.50.4-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.4-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-embeddable-2026.50.4-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.4-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-embeddable-2026.50.4-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.4-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-embeddable-2026.50.4-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.4-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.4/lemonade-embeddable-2026.50.4-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.50.3...v2026.50.4

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).



---

## 2026.50.3

_2026-12-04 upstream. Not shipped by this app: 2026.50.5 carries its changes._

## Headline

- Qwen4 supported on Loom and llama.cpp!
- Strix Halo and R9700: for the fastest speeds, use Loom with `lemonade pull Qwen4-35B-A3B-Loom`
- llama.cpp users on all platforms, use `lemonade pull Qwen4-35B-A3B-GGUF`
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.3-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server_2026.50.3-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.3-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server_2026.50.3-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.3-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server-2026.50.3-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.3-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server-2026.50.3-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.3-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server-2026.50.3-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.3-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-server-2026.50.3-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.3-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/Lemonade-2026.50.3-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.3-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-embeddable-2026.50.3-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.3-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-embeddable-2026.50.3-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.3-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-embeddable-2026.50.3-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.3-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.3/lemonade-embeddable-2026.50.3-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.50.2...v2026.50.3

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.50.2

_2026-12-04_

## Headline

- Qwen4 supported on Loom v0.3.0! Use it on Windows and Linux for Strix Halo and R9700.
- vLLM for AMD ROCm now supports Instinct MI300X and MI350 GPUs with AMD's portable device-all bundle.
- TheNoise v0.17.0 adds 3D mesh generation with Hunyuan3D-2.1, exporting STL and OBJ formats.
- MCP tools let external clients generate, retrieve, and cancel videos, and the video endpoint accepts a start image for image-to-video workflows.
- A local token usage log records one JSON line per LLM request with daily rollover and configurable retention.

## Breaking Changes

- The `vllm.rocm_bin` config option no longer accepts old `lemonade-sdk/vllm-rocm` GitHub release tags; set it to `builtin` instead.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.50.2-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server_2026.50.2-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.50.2-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server_2026.50.2-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.50.2-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server-2026.50.2-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.50.2-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server-2026.50.2-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.50.2-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server-2026.50.2-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.50.2-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-server-2026.50.2-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.50.2-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/Lemonade-2026.50.2-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.50.2-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-embeddable-2026.50.2-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.50.2-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-embeddable-2026.50.2-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.50.2-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-embeddable-2026.50.2-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.50.2-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.50.2/lemonade-embeddable-2026.50.2-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `fl0rianr`, `github-actions`, `hunhoffe`, `itomek`, `meghsat`, `mike2307`, `mikemikimike`, `ramkrishna2910`, `sreeram-11`, `sunilmehta-si`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* vLLM: install AMD's device-all ROCm bundle instead of lemonade-sdk/vllm-rocm by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4270
* Fix transient LLM judge loading in routing validation by `mikemikimike` in https://github.com/lemonade-sdk/lemonade/pull/4199
* fix(vllm): read the KV cache and waiting metrics vLLM exports by `sunilmehta-si` in https://github.com/lemonade-sdk/lemonade/pull/4239
* fix(server): Auto context size feature: use dedicated and shared memory on AMD iGPUs by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4273
* chore(flm): bump FLM to v1.0.14 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4275
* fix(trellis): correct HTTP error handling and watchdog retrial by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3935
* GUI3: prevent stale Monitor polls from overwriting newer telemetry by `itomek` in https://github.com/lemonade-sdk/lemonade/pull/4257
* feat: add theNoise 3D model support by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4278
* feat(gui): group inference engine variants by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4148
* Update ModelScope checksums for new backend pins by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4291
* fix(server): treat DownloadPolicy::None as downloaded in ModelStore::is_downloaded by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/4290
* fix(server): read max_model_len in cloud discovery by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/4288
* test: check if code is API breaking by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/2141
* fix: use TheNoise job API for image and 3D generation by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4292
* MCP (server): add video tool by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4262
* feat(server): local token usage log (RFC #3694) by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3704
* fix(cli): name the server URL in the could-not-connect error by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/4307
* fix(ollama): apply system and format on /api/generate and format schemas on /api/chat by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/4306
* fix(metrics): rename backend labels that collide with Lemonade's on /metrics by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/4315
* refactor(metrics): name re-exported backend metrics from a per-backend prefix by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/4316
* fix(server): preserve GPU discovery order instead of sorting by VRAM by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4089
* fix(server): guard chat message content extraction against JSON null by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/3983
* Update container backend image pins by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4286
* fix(auto-tune): size the context within the cgroup v2 memory limit by `hunhoffe` in https://github.com/lemonade-sdk/lemonade/pull/4303

</details>

## New Contributors
* `mikemikimike` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4199
* `sunilmehta-si` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4239
* `hunhoffe` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4303

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.49.0...v2026.50.2

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.49.0

_2026-12-03_

**This app:** with `api_key` set, a model that is already downloaded is no longer pulled again on every start. The check for it was sent without the key and refused.

## Headline

- The new AMD Loom backend brings enhanced LLM performance to Strix Halo and Radeon AI PRO R9700, on Windows and Linux. Learn more: https://youtu.be/TlrvGTVDZR0
- Video generation is now available. Wan 2.1 and Wan 2.2 models run on both the stable-diffusion.cpp and TheNoise backends.
- Gufo is now supported on Windows.
- New MCP tools let your MCP clients manage models, check server health, generate audio, and search the web through Lemonade.

## Breaking Changes

- The `--backend cpu` and `--backend hybrid` options are no longer supported; pass `--backend npu` instead.
- All CPU and hybrid model IDs (e.g., Llama-3.2-1B-Instruct-CPU) were removed; use the new NPU model IDs (e.g., Llama-3.2-1B-Instruct-NPU).
- Checkpoint paths changed from onnx-ryzenai format to `*_rai_1.9.0_npu` format.
- `POST /v1/responses` on a router collection now returns 400 when given `previous_response_id`, `conversation`, or `item_reference`.
- `previous_response_id` is now marked as partially supported, since llama.cpp and router collections reject it.
- On Windows, `gufo:rocm` now binds to 127.0.0.1 instead of 0.0.0.0, so other machines can no longer reach it.
- Model REST API calls that set backend arguments (`llamacpp_args`, `whispercpp_args`, `merge_args`) now require the admin API key; the regular API key gets 403.
- `ModelManager` C++ API: `download_model()`, `register_model()`, `register_user_model()`, and `replace_options()` now require an `allow_backend_args` parameter.
- For OpenMOSS models, a non-empty `voice` field now triggers voice design instead of acting as a style instruction, so clients sending `voice=default` will get voice design.
- stable-diffusion.cpp now rejects `output_format=mp4`; use TheNoise for MP4 output.
- Loom model bundles cached before this release without a Quick start record in `info.json` will fail to load.
- The `kDefaultDevice` constant and `BundlePlan::preset` field were removed from the Loom public API.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.49.0-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server_2026.49.0-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.49.0-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server_2026.49.0-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.49.0-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server-2026.49.0-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.49.0-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server-2026.49.0-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.49.0-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server-2026.49.0-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.49.0-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-server-2026.49.0-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.49.0-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/Lemonade-2026.49.0-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.49.0-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-embeddable-2026.49.0-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.49.0-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-embeddable-2026.49.0-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.49.0-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-embeddable-2026.49.0-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.49.0-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.49.0/lemonade-embeddable-2026.49.0-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `Bekhouche`, `anishp55`, `danielholanda`, `fl0rianr`, `francescobozzo`, `github-actions`, `gringus`, `iswaryaalex`, `itomek`, `jeremyfowers`, `meghsat`, `pwilkin`, `sawansri`, `sreeram-11`, `vjanelle`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* RAI 1.9.0 Upgrade  by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/4188
* feat(llamacpp): load a lora checkpoint as a GGUF LoRA adapter by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/4204
* fix(ci): validate sd-cpp auto-updates and flag failed checks by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3975
* fix(ci): make llama.cpp auto-update documentation failures visible by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3965
* Run gufo from gufo-org/toolboxes images by `francescobozzo` in https://github.com/lemonade-sdk/lemonade/pull/4159
* when agent cli is not found print env vars and launch cmd by `anishp55` in https://github.com/lemonade-sdk/lemonade/pull/1951
* fix(auto-tune): correct AMD UMA budgets and preserve CPU offload by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3988
* feat: add jobs for all operations besides chat completion to the job engine by `pwilkin` in https://github.com/lemonade-sdk/lemonade/pull/2766
* feat: read the Hugging Face token file when HF_TOKEN is unset by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4213
* ci: sign Windows embeddable binaries in the same SignPath request as the MSIs by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4219
* fix(flm): forward the flm checkpoint in embeddings() by `gringus` in https://github.com/lemonade-sdk/lemonade/pull/4166
* feat(router): reject previous_response_id on a router collection by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3497
* chore(flm): bump FLM to v1.0.13 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/4067
* fix(server): llamacpp 1-2 /tokenize calls per rule-head classify instead of 4 by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4217
* fix(gui3): Ignore RDP connected GPUs under the monitor tab by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4225
* fix(gui): preserve spaces in freeform backend args by `vjanelle` in https://github.com/lemonade-sdk/lemonade/pull/4153
* fix(models): persist cost metadata through user-model registration by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3518
* Run gufo:rocm natively on Windows from Gufo's release zip by `francescobozzo` in https://github.com/lemonade-sdk/lemonade/pull/4218
* feat: add backend device selection by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4004
* fix(containers): remove a backend's image from its former repository by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/4223
* Add experimental HRX Loom backend  by `danielholanda` in https://github.com/lemonade-sdk/lemonade/pull/4162
* Update llama.cpp to b12633 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4240
* ci: test gufo:rocm on Devlab Dispatch's Strix Halo Windows runners by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4231
* ci: fix the main merge-queue flakes (Launchpad retries, no model re-downloads, App checks race) by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4245
* MCP: model inspection, load and unload via existing server paths by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3319
* Add Inkling 2 Mini by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/4224
* Add automatic model registry selection by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4222
* feat(mcp): add opt-in web search to Lemonade chat by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4209
* Update container backend image pins by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4250
* feat: add conext meter by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4244
* MCP: pull, delete and loaded-model discovery by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4200
* Add backend_source=modelscope to download backends from a ModelScope mirror by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/4154
* ci: raise CI job timeouts that cancel passing runs by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4251
* MCP: server health, system info and backend management by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4202
* Require admin authorization for backend argument overrides by `itomek` in https://github.com/lemonade-sdk/lemonade/pull/4211
* feat(telemetry): emit the routing decision as span attributes by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3501
* Update stable-diffusion.cpp to master-1106-b115a63 and CUDA master-1106-b115a63 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4232
* feat(api): video generation via stable-diffusion.cpp by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3506
* test: stop re-downloading the shared test model in CLI/Endpoints jobs by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4254
* feat: bump OpenMoss engine to 0.2.0 / GUI side by `pwilkin` in https://github.com/lemonade-sdk/lemonade/pull/2838
* Fix weekly runner monitor failing on a removed runner by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4252
* feat(server): add theNoise video model support by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4255
* fix(app): make Loom models easy to add from the GUI by `danielholanda` in https://github.com/lemonade-sdk/lemonade/pull/4241
* feat(models): add Inkling-2-Mini Loom model by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4258
* loom: serve the Quick start each card records instead of hardcoded args by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4214
* MCP: audio generation and text-to-speech by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4203
* Update Lemonade to ROCm 10.2.0 by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4253
* Automate the ModelScope backend mirror and its checksums by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/4247
* ci(bench): nightly schedule dispatches to bench-nightly branch by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/4259
* Update models in place in extra_models_dir and remove superseded snapshots by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4249
* Update ModelScope checksums for new backend pins by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4266
* Fix: ModelScope mirror authentication with whitespace in API token by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4271

</details>

## New Contributors
* `francescobozzo` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4159
* `anishp55` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/1951
* `gringus` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4166
* `vjanelle` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4153

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.48.3...v2026.49.0

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.48.3

_2026-11-26_

## Headline

- Better Ollama compatibility: /api/generate passes images and audio through to the model, /api/show reports speech, decision and audio capabilities and resolves model aliases, and models that can't chat or generate get a clear 400 error instead of a failed load.
- New image models on TheNoise v0.15.0: MOSS-Image and H3-Image.
- Automatic context sizing no longer falls back to 4K context when it misreads available memory.
- FLM NPU backend updated to v1.0.13, with embedding models working on it.
- llama.cpp updated to b12233, ROCm stable to b12223 and ROCm nightly to b1372.

## Breaking Changes

- /api/chat and /api/generate return HTTP 400 instead of 500 for models that can't chat or generate (image generation, embedding and reranking models).
- GET /pull/variants returns HTTP 400 instead of 500 when a repository has no supported model files.
- The TheNoise backend moves from v0.12.1 to v0.15.0, which may change output or memory use for existing image models.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.48.3-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server_2026.48.3-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.48.3-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server_2026.48.3-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.48.3-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server-2026.48.3-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.48.3-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server-2026.48.3-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.48.3-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server-2026.48.3-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.48.3-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-server-2026.48.3-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.48.3-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/Lemonade-2026.48.3-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.48.3-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-embeddable-2026.48.3-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.48.3-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-embeddable-2026.48.3-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.48.3-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-embeddable-2026.48.3-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.48.3-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.48.3/lemonade-embeddable-2026.48.3-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `apollo-2006`, `bitgamma`, `fl0rianr`, `github-actions`, `iswaryaalex`, `itomek`, `jeremyfowers`, `meghsat`, `sreeram-11`, `superm1` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* fix(CI): Porting the SystemOne test model to Laya from Julia by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4156
* repo-manager action: track lemonade-testing's runner instead of pinning by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4151
* Triage Dashboard Additional View by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3807
* fix(ollama): reject models that can't chat or generate before loading them by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4155
* Run linux embedded build on Ubuntu 24.04 by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/4140
* feat(ollama): report speech and decision capabilities in /api/show by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4160
* fix(ollama): end failed /api/chat and /api/generate streams with an error line by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4157
* Fix TheNoise custom image model registration by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4138
* fix(ollama): pass images and audio through /api/generate and report audio by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4163
* fix(ollama): resolve model aliases in /api/show by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4158
* fix(docs): only re-commit API examples whose response shape changed by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4114
* fix(gui): Updating the ModelScope assets to GUI3 by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4135
* Update llama.cpp to b12233 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4118
* fix(server): Fixes the autotune falling back to 4k context on iGPU and NPUs by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4182
* ci: skip expensive jobs for small docs-only PRs by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/2889
* fix: keep WebSocket API keys out of URLs by `itomek` in https://github.com/lemonade-sdk/lemonade/pull/4141
* Bump TheNoise to v0.15.0, add MOSS-Image and H3-Image by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/4187
* server: return 400 for repos with no supported model files by `apollo-2006` in https://github.com/lemonade-sdk/lemonade/pull/3673

</details>

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.47.1...v2026.48.3

---

> Windows installers and embeddable binaries are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.47.1

_2026-11-18_

> _Maintenance (2026-11-19):_ Updates are less exposed to a failing Ubuntu server. On 2026-11-19 that server was failing and an update sat at "installing 0%" for 19 minutes. The build now downloads about 4.5 MB from it instead of 34 MB, reuses that step between Lemonade versions, and switches to a mirror when the server does not answer. Nothing in the running app changes and no rebuild is needed.

> _App changes:_ No change to how the app works. This is the first release here since 2026.45.3, so the notes for 2026.46.2 follow below. The container backends added in 2026.46.2 need an AMD Strix Halo GPU and Podman or Docker beside the server; in this app they are listed as unsupported and nothing else changes. The `ctx_size` option is now described for what `0` does: it selects Lemonade's Auto tune, which on the CPU gives 4096 tokens in this release rather than a larger window, so the default stays 8192. The bundled llama.cpp moves from b11846 to b12109.

## Headline

- MTP speculative decoding is automatically enabled on supported HRX models for faster inference.
- Conversation-scoped image references enable multi-image editing and direct Vision LLM analysis within a chat.

## Breaking Changes

- Setting LEMONADE_ADMIN_API_KEY to an empty string no longer bypasses authentication; a valid LEMONADE_API_KEY must be provided for API and metrics routes.
- The `/files` endpoint now returns one entry per shard for multi-shard GGUF models in extra_models_dir instead of a single aggregated entry; clients expecting a single response must handle multiple entries.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.47.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server_2026.47.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.47.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server_2026.47.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.47.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server-2026.47.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.47.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server-2026.47.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.47.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server-2026.47.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.47.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-server-2026.47.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.47.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/Lemonade-2026.47.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.47.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-embeddable-2026.47.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.47.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-embeddable-2026.47.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.47.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-embeddable-2026.47.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.47.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.47.1/lemonade-embeddable-2026.47.1-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `AaronStGeorge`, `Bekhouche`, `DigitalFlow`, `MrAnayDongre`, `danielholanda`, `festeraeb`, `fl0rianr`, `github-actions`, `jeremyfowers`, `julianxhokaxhiu`, `meghsat`, `pwilkin`, `sawansri`, `sreeram-11`, `superm1` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Add gfx117x ROCm targets by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/4057
* Fixes the GUI3 banner in the news page by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3959
* docs(api): re-record API examples for llama.cpp b12109 by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4064
* Add GUI overhaul video to news page by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4058
* feat(backend): FLM 1.0.11 decision models support by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4037
* test(mcp): cover model aliases in gateway tool calls by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3536
* fix(images): prevent loading on-demand upscalers by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4047
* fix(gui3): show CPU usage on macOS and KV cache usage on all platforms by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4069
* feat(gui): add image download and user message copy actions by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4062
* Add Phoronix Lemonade 2026.45.3 article to news page by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4075
* feat(gui): add Halogen, Gufo, DwarfStar4 and TheNoise backend logos by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4072
* Gate NVIDIA CUDA backends on a missing or outdated driver by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4066
* feat(backends): Add description and author metadata to backends for display in the CLI and GUI by `danielholanda` in https://github.com/lemonade-sdk/lemonade/pull/4059
* Update container backend image pins by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/4083
* Add LFM3-1.7B and LFM3-VL-2B by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/4044
* fix(gui): add multi GPU monitor by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4025
* feat(gui): add conversation image references and direct Vision LLM analysis by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4082
* feat(hrx): Enable MPT + add MTP capable model by `AaronStGeorge` in https://github.com/lemonade-sdk/lemonade/pull/4014
* Beacon fixes: share the beacon port, escape the hostname by `festeraeb` in https://github.com/lemonade-sdk/lemonade/pull/4094
* fix(test): Fix build for MSVC (Visual Studio 2026) by `julianxhokaxhiu` in https://github.com/lemonade-sdk/lemonade/pull/4109
* fix(gui): pack backend cards into an aligned grid by `danielholanda` in https://github.com/lemonade-sdk/lemonade/pull/4084
* Fix unhelpful API key error in the CLI by `MrAnayDongre` in https://github.com/lemonade-sdk/lemonade/pull/4103
* test: remove network and cleanup flakiness from Ollama, Whisper and endpoint tests by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4116
* fix(server): prevent auth bypass with an empty admin API key by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4122
* fix(models): list every shard in model file inventory by `pwilkin` in https://github.com/lemonade-sdk/lemonade/pull/4108
* test: wait for DirectoryWatcher detection instead of fixed sleeps by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4117
* Add GGUF zero-shot routers on llama.cpp: encoder in llama-server, rule head in lemond by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4096
* Fix rpm creation issues on OpenSUSE by `DigitalFlow` in https://github.com/lemonade-sdk/lemonade/pull/4091
* ci: harden workflows against tzdata hangs, artifact upload errors and unprovisioned runners by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/4115
* fix(docs/api): describe optional image generation metadata by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4125
* fix(gui3): Upgrading banners to GUI3 by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4130

</details>

## New Contributors
* `MrAnayDongre` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4103
* `DigitalFlow` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4091

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.46.2...v2026.47.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---

## 2026.46.2

_2026-11-11 upstream. Not shipped by this app: 2026.47.1 carries its changes._

## Headline

- Container backends are now supported! Learn more: https://youtu.be/zfFuFRdyWgg
- Adds the Halogen container backend and 5 containers from Strix Halo Toolboxes: Gufo, strix-llama.cpp, nathanw, rocmfpx, and DwarfStar4.
- Benchmark results can now be submitted from `lemonade bench` to the public leaderboard with a single `--submit` flag, and a claim link lets others verify your setup.
- New classification and decision-model capabilities: zero-shot text classification via `POST /v1/classify` with a `labels` parameter, and SystemOne decision models for typed, image-based, or score-based questions. Learn more: https://youtu.be/NgxD12AX81M
- CUDA support added to TheNoise image generation engine.

## Breaking Changes

- The native backend for DwarfStar4 has been replaced by the container backend. 
- `image_defaults` and `audio_defaults` are no longer returned in the `/models` API response; their values are now nested under `recipe_options`, so clients reading the old keys will find them absent.
- A new `user_configurable` boolean flag on backend descriptor options may expose technical knobs such as `soft_pixel_cap`, `pcm_sample_rate`, and `pcm_channels` to users — filter on this flag to hide internal settings.
- FLM v1.0.11 returns `max_tokens` exactly as requested rather than `max_tokens+1`, so chat completions that relied on the extra token will now stop one token early.
- FLM v1.0.11 streams token usage counts only when `stream_options.include_usage` is set; without it, the `/api/v1/stats` endpoint records no token counts or throughput for FLM streams.
- FLM v1.0.11 returns 400 for previously-accepted invalid fields including invalid `tool_choice`, forced tool calls on small Qwen3 models (up to 1.7B), conversation history on `*-flash` models, and requests with no messages or prompt.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.46.2-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server_2026.46.2-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.46.2-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server_2026.46.2-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.46.2-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server-2026.46.2-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.46.2-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server-2026.46.2-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.46.2-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server-2026.46.2-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.46.2-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-server-2026.46.2-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.46.2-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/Lemonade-2026.46.2-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.46.2-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-embeddable-2026.46.2-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.46.2-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-embeddable-2026.46.2-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.46.2-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-embeddable-2026.46.2-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.46.2-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.46.2/lemonade-embeddable-2026.46.2-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `Zorro-Zhang`, `bitgamma`, `fl0rianr`, `iswaryaalex`, `jeremyfowers`, `kenvandine`, `meghsat`, `mike2307`, `pwilkin` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* add --submit/--submit-file to bench by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3284
* fix(gui): missing translation gaps by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3990
* fix(app): use server sync for individual and bulk model updates by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3957
* grabbing rocm versions per build by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3996
* fix(gui): show chat readiness and automatic backend install progress by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3992
* Adding zero-shot classifier support by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3952
* feat(backends): add TheNoise CUDA support by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4001
* fix(app): support Firefox chatbot sidebar prompts by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3973
* fix(gui3): Chat showing the wrong model after loading one from the Models tab (issue #4011) by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4013
* fix(server): add missing backend args by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4021
* fix(server): Turning off saved chats will retain the already saved chat sessions by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4012
* fix(gui3): honor saved ctx_size when loading custom models (#4019) by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/4020
* fix(server): apply default_model_source to built-in model downloads by `Zorro-Zhang` in https://github.com/lemonade-sdk/lemonade/pull/4002
* fix(gui3): Fixed bugs in Model load banners by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/4030
* refactor(models): list every model file in server_models.json by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4041
* chore: bump pwilkin backend versions by `pwilkin` in https://github.com/lemonade-sdk/lemonade/pull/3993
* feat(images): support optional upscale factor for TheNoise by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4046
* feat(backends): run container backends through ContainerManager, starting with llamacpp:nathanw by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3709
* feat(ds4): move ds4:rocm to a container backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3710
* feat(rocmfpx): add the ROCm FPX container backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3711
* feat(halogen): add the Halogen Flash container backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3712
* ci: keep container backend images on the newest build of their tags by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3713
* ci: Add cuda backend validation for llama.cpp on Linux using self-hosted amd64 and arm64 runners by `kenvandine` in https://github.com/lemonade-sdk/lemonade/pull/3714
* fix(gui): align chat toolbar controls (#4051) by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/4053
* feat(llamacpp): add the halobox container backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4029
* feat(gufo): add the Gufo container backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/4031
* Add SystemOne decision models: /v1/systemone, GGUF zero-shot on /v1/classify, and the systemone router classifier by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3956
* Remove `image_defaults` and `audio_defaults` by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/4049

</details>

## New Contributors
* `Zorro-Zhang` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/4002

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.45.3...v2026.46.2

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.45.3

_2026-11-05_

> _Maintenance (2026-11-07):_ Much faster on a Raspberry Pi CM5: a fresh prompt on LFM2.5-230M went from about 33 to about 58 tokens per second, using better llama.cpp thread settings. All other hardware keeps upstream's defaults. The new `llamacpp_args` option sets your own flags on any hardware and replaces server-wide flags set in the Web UI. Requests over 32 MiB are no longer cut off when memory is on. Rebuild the app to get these changes.

> _App changes:_ The sidebar panel now runs upstream's redesigned web app, adapted to ingress by a small script instead of patches to its bundles. The bundled glibc now comes from Ubuntu 26.04, because this release's amd64 `lemond` needs glibc 2.43. Per-model sampler defaults and the API docs at `/api/v1/docs` are now included. Startup no longer re-pulls a model that is already downloaded.

## Headline

- The Lemonade desktop app and web ui are completely redesigned with built-in tools, an all-new model manager, a visual router policy editor, Chinese localization, mobile web ui, an LLM telemetry viewer, and much more.
- Watch a deep dive of the new GUI here: https://youtu.be/mg2PqmRujMo
- The HTTP server is rebuilt on a route-class architecture with consistent errors and generated API docs.
- New models: K2-Horizon family (0.9B to MoVA-36B-A4B) and Flint.

## Breaking Changes

- GET requests to POST-only paths (`slots/{id}`, `jobs/{id}/pause`, `jobs/{id}/interrupt`, `jobs/{id}/resume`, `models/register`) return 405 instead of 404.
- A request without a `model` field returns the same error, "Missing model field in request", on every model route (`chat/completions`, `completions`, `embeddings`, `responses`, `rerank`).
- Form-encoded requests with invalid field types (for example, a non-numeric `temperature` on transcription) return 400 instead of 500.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.45.3-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server_2026.45.3-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.45.3-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server_2026.45.3-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.45.3-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server-2026.45.3-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.45.3-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server-2026.45.3-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.45.3-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server-2026.45.3-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.45.3-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-server-2026.45.3-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.45.3-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/Lemonade-2026.45.3-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.45.3-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-embeddable-2026.45.3-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.45.3-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-embeddable-2026.45.3-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.45.3-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-embeddable-2026.45.3-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.45.3-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.45.3/lemonade-embeddable-2026.45.3-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `bitgamma`, `fl0rianr`, `github-actions`, `iswaryaalex`, `jeremyfowers`, `lucbruni-amd`, `meghsat`, `mike2307`, `ramkrishna2910`, `ramkrishs`, `sawansri` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Test that model-optional classify keeps a routing helper's residency by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3850
* docs: add the server architecture spec by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3762
* GUI3 into Main by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3834
* Fully refactor the HTTP server: route classes, core components, generated API docs by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3771
* docs: add ModelManager spec by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3768
* fix: name the gpt-oss-20b checkpoint file by `lucbruni-amd` in https://github.com/lemonade-sdk/lemonade/pull/3939
* fix(server): invalidate backend status cache after implicit installs by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3926
* fix(docs): key recorded API examples on the recipe's Vulkan pin only by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3946
* Adding GRG Halo device into the allow list by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3954
* fix(bench): select context size per scenario by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3942
* docs: transcribe the policy for adding a new backend by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3925
* fix(ci): resolve ROCm llama.cpp architecture source correctly by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3950
* fix(server): report unavailable ttft/tps as null when the backend reports no timing by `mike2307` in https://github.com/lemonade-sdk/lemonade/pull/3955
* fix(web): prevent webpack from parsing vendored model-viewer by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3938
* fix(app): preserve composer mode during microphone dictation by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3951
* chore(app): rename Dashboard to Monitor by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3934
* fix(gui): restore browser-local API key persistence by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3967
* fix(app): model report shared GPU memory correctly by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3944
* fix(cli): distinguish a closed connection from a server that is not running by `ramkrishs` in https://github.com/lemonade-sdk/lemonade/pull/3972
* Update llama.cpp to b11846 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/3964
* fix(gui3): keep mobile conversation sheet hidden with reduced motion by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3962
* Model Manager refactoring by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3828
* CI(GUI): fix flaky A34 test - wait for mobile sheet before drag assertion by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3981
* test(app): add light theme contrast checks and fix accessibility issues by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3948
* fix(app): consume navigation query params on route changes by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3978
* Add Flint-GGUF by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/3940
* chore(app): make browser chat persistant by default by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3984
* add pi to mkdocs nav by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3989
* fix(gui): sync model backend warnings after backend updates by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3977
* models: add K2-Horizon llama.cpp catalog entries by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3985
* fix(auto-tune): never refuse a load over a context estimate by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3986
* (docs): Update Release Guide  by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3979

</details>

## New Contributors
* `lucbruni-amd` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3939
* `ramkrishs` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3972

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.44.1...v2026.45.3

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.44.1

_2026-10-29_

## Headline

- `lemonade launch pi` gains MCP and code mode, so pi can call Lemonade tools such as image generation.
- sd-cpp ROCm is back on Windows, with GPU detection fixed so image generation no longer falls back to CPU.
- LFM2.5-24B-A2B joins the model registry.

## Breaking Changes

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.44.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server_2026.44.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.44.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server_2026.44.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.44.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server-2026.44.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.44.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server-2026.44.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.44.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server-2026.44.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.44.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-server-2026.44.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.44.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/Lemonade-2026.44.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.44.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-embeddable-2026.44.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.44.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-embeddable-2026.44.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.44.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-embeddable-2026.44.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.44.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.44.1/lemonade-embeddable-2026.44.1-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `QuTosh`, `bernardogv`, `fl0rianr`, `iswaryaalex`, `jeremyfowers`, `meghsat`, `sawansri`, `sreeram-11`, `superm1`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Fixes 3267: Model delete keeps files on the disk by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3765
* fix(ci): avoid SIGPIPE race in launchpad upgrade assertions by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/3860
* Add conformance tests (phase 2: model-backed) by `QuTosh` in https://github.com/lemonade-sdk/lemonade/pull/2865
* Add LFM2.5-24B-A2B by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/3866
* chore(flm): bump FLM to v1.0.9 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3873
* ci: group inference suites by runner class to reduce handoffs by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/3861
* fix(auto-tune): improve context sizing to avoid GPU memory pressure by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3862
* Roll back FLM to 1.0.7 release by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3903
* Restore sdcpp rocm support on Windows by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/3718
* docs: extra_models_dir under /home needs a drop-in on deb/rpm by `bernardogv` in https://github.com/lemonade-sdk/lemonade/pull/3895
* Improve `lemonade launch pi` integration by `sawansri` in https://github.com/lemonade-sdk/lemonade/pull/3786
* fix(backends): resolve a *_bin directory to the binary inside it by `bernardogv` in https://github.com/lemonade-sdk/lemonade/pull/3893
* ci: publish news posts to the website as soon as they merge by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3884
* fix(server): report AMD GPU usage and VRAM on Windows by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3872
* fix(ci): stop Hugging Face rate limits from failing model pulls by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/3859
* (ci) : Adding halo box backend benchmarking support by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3715
* News: auto-BKC vision blog post by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3846
* News: edit auto-opt blog based on feedback by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3921
* [v2026.44] fix(auto-tune): never refuse a load over a context estimate (backport #3986) by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3994

</details>

## New Contributors
* `bernardogv` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3895

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.43.3...v2026.44.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.43.3

_2026-10-22_

> _Maintenance (2026-10-22):_ Built with Go 1.27.3 (`go 1.27.3` in `go.mod`, `golang:1.27.3-alpine` builder). This includes Go's denylist for the compromised eMudhra intermediates (CVE-2026-111943), as a second check beside the CA bundle.

> _Maintenance (2026-10-22):_ The image now requires `ca-certificates-bundle>=20261020-r0` and `ca-certificates>=20261020-r0`, Alpine's bundle without the root behind the compromised eMudhra intermediates (CVE-2026-111943).

## Headline

- TheNoise image backend promoted to Core tier for ROCm on AMD GPUs across Linux and Windows.
- Image editing now accepts multiple reference images with automatic size selection and lossless passthrough.
- Live inference metrics added to GET /v1/stats, showing active requests and estimated tokens per second.
- AMD GPU utilization and VRAM telemetry now reported on Windows alongside NVIDIA in system-stats.

## Breaking Changes

- GET /api/v1/system-stats now reports gpu_percent and vram_gb for the primary GPU by total memory instead of the GPU with the highest utilization — on multi-GPU systems these fields will show different values, requiring updates to dashboards and alerting rules.
- Models gated behind a guest-tier backend are now hidden from GET /v1/models?show_all=true and return model_not_supported on pull until the guest backend is installed — existing setups relying on those models being visible will no longer see them.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.43.3-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server_2026.43.3-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.43.3-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server_2026.43.3-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.43.3-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server-2026.43.3-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.43.3-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server-2026.43.3-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.43.3-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server-2026.43.3-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.43.3-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-server-2026.43.3-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.43.3-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/Lemonade-2026.43.3-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.43.3-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-embeddable-2026.43.3-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.43.3-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-embeddable-2026.43.3-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.43.3-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-embeddable-2026.43.3-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.43.3-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.43.3/lemonade-embeddable-2026.43.3-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `bitgamma`, `fl0rianr`, `jeremyfowers`, `joshuacox`, `sreeram-11`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* refactor(server): run backend servers through ServerProcess and NativeProcess by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3705
* fix(server): support multi-reference image editing by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3801
* fix(config): read the distro defaults override from lemond's own install prefix by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3775
* feat(images): add per-model edit size caps and Qwen-Image-2.1 Turbo INT8 by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3803
* fix(models): preserve catalog identities in extra_models_dir by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3805
* fix(models): prevent duplicate discovery of incomplete shards by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3811
* docs: add systemd start step to the Arch install page by `joshuacox` in https://github.com/lemonade-sdk/lemonade/pull/3784
* ci: bump auto-labeler to Claude Haiku 5.5 by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3774
* feat(backends): label each backend with a tier and a format by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3706
* Update Lemonade to ROCm 10.1.0 by `sreeram-11` in https://github.com/lemonade-sdk/lemonade/pull/3821
* chore(flm): bump FLM to v1.0.8 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3810
* Build cpp-httplib once instead of in every file that includes it by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3837
* fix(server): report NVIDIA GPU and VRAM usage by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3282
* mark TheNoise as Core-tier by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3826
* test: pre-pull server_llm.py's models and cover implicit pull on inference by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3839
* lemonade bench: add prefill TPS by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3759
* Add AnythingLLM and Phoronix Lemonade 11.9 articles to news page by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3836
* fix(server): expose live inference throughput across backends by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3791
* test: isolate every C++ test from the real config dir by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3612

</details>

## New Contributors
* `joshuacox` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3784

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.42.1...v2026.43.3

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.42.1

_2026-10-15_

## Headline

- Streaming requests no longer hang when a client disconnects mid-request.
- Windows support added for TheNoise (ROCm) via a bundled portable CPython interpreter.
- `extra_models_dir` now correctly import models from Hugging Face style cache directories. 
- Qwen3.8-27B support for FLM

## Breaking Changes

- The FastFlowLM NPU model hy-mt2:1.8b was renamed to hy-mt2-flash:1.8b; update any configs or scripts that reference the old tag.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.42.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server_2026.42.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.42.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server_2026.42.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.42.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server-2026.42.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.42.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server-2026.42.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.42.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server-2026.42.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.42.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-server-2026.42.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.42.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/Lemonade-2026.42.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.42.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-embeddable-2026.42.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.42.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-embeddable-2026.42.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.42.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-embeddable-2026.42.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.42.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.42.1/lemonade-embeddable-2026.42.1-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `AaronStGeorge`, `bitgamma`, `github-actions`, `jeremyfowers`, `julianxhokaxhiu`, `ramkrishna2910` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Auto-install specified backends with `lemonade bench` by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3690
* test: remove flaky test_000b_retired_endpoints_removed by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3720
* Add Windows support for TheNoise by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3666
* Don't fail HTTPS requests on Windows when cert revocation status is unknown by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3716
* fix(models): group shard files at the extra_models_dir root by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3656
* fix(server): watch extra_models_dir's nested folders on Linux and macOS by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3726
* docs(models): specify extra_models_dir behavior in the custom model guide by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3633
* test(models): describe extra_models_dir layouts declaratively by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3634
* feat(hrx): bump hrx to b99 + add 26 models by `AaronStGeorge` in https://github.com/lemonade-sdk/lemonade/pull/3723
* chore(backends): bump FastFlowLM to v1.0.7 by `julianxhokaxhiu` in https://github.com/lemonade-sdk/lemonade/pull/3744
* fix(http): make download stall timeouts follow global_timeout by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3730
* fix(models): give a shared folder name to one model in both forms by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3657
* Change evaluation date for AI content policy by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3760
* bump TheNoise version by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3750
* feat(models): support Hugging Face and ModelScope caches in extra_models_dir by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3635
* fix(tray): make --spawn-server a no-op on macOS by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3756
* docs: add the container backends spec by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3697
* Update llama.cpp to b11393 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/3754

</details>

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.41.1...v2026.42.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.41.1

_2026-10-08_

## Headline

- ROCm backends move to ROCm 10 for llama.cpp, whisper.cpp, stable-diffusion.cpp, ThinkSound, TRELLIS, and ACE-Step.
- Non-streaming requests now stop as soon as the client disconnects, so an abandoned request no longer ties up the server.
- Kokoro TTS fixes four British English voices and one French voice that returned short fixed-length audio.
- Configuration now rejects unknown backend keys instead of silently ignoring them.

## Breaking Changes

- ROCm backends now use ROCm 10. The first ROCm model load after upgrading downloads the new runtime (about 2.6 GB).
- lemonade config set now rejects unknown backend keys, for example flm.flm_bin.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.41.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server_2026.41.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.41.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server_2026.41.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.41.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server-2026.41.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.41.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server-2026.41.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.41.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server-2026.41.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.41.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-server-2026.41.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.41.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/Lemonade-2026.41.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.41.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-embeddable-2026.41.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.41.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-embeddable-2026.41.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.41.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-embeddable-2026.41.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.41.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.41.1/lemonade-embeddable-2026.41.1-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `RaulMermans`, `abn`, `bitgamma`, `jeremyfowers`, `pwilkin`, `ramkrishna2910`, `superm1` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* docs: Add missing macOS user install config path by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3467
* feat(tray): add --spawn-server to natively supervise a local lemond by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3304
* Fix repository documentation links and published docs paths by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3665
* Default release.py to unsigned tags by `superm1` with `Copilot` in https://github.com/lemonade-sdk/lemonade/pull/3660
* Move stable diffusion back to our fork and move to ROCm 10 by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3649
* docs: link website-only pages to the website, revert marketplace link rewriting by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3667
* Filter qwen3.6-moe-35b-a3b-FLM on Windows systems under 64 GB RAM by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3675
* fix(server): propagate non-streaming request cancellation to backends by `abn` in https://github.com/lemonade-sdk/lemonade/pull/2898
* Update REPO_MANAGER_VERSION to v1.0.4 by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3692
* fix: change deprecated --no-mmap option to --load-mode none for llama.cpp by `pwilkin` in https://github.com/lemonade-sdk/lemonade/pull/3559
* fix(config): reject invalid backend-specific keys by `RaulMermans` in https://github.com/lemonade-sdk/lemonade/pull/3684
* bump Kokoro by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3695
* docs: add a spec writing guide under docs/dev/specs by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3687

</details>

## New Contributors
* `RaulMermans` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3684

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.40.0...v2026.41.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.40.0

_2026-10-02_

## Headline

- Streaming models now run on AMD integrated GPUs by sizing against the APU GTT pool instead of the fixed VRAM carve-out, enabling model streaming on hardware previously unsupported.
- Junie by JetBrains is a new launch agent available via `lemonade launch junie`, with profile generation and integration documentation.
- Cloud provider context window and completion token limits are now parsed from model metadata and surfaced on `GET /v1/models`.
- AMD GPU entries in `GET /api/v1/system-info` show a marketing name (e.g. "AMD Radeon RX 9070 XT (gfx1201)") instead of a raw numeric code.

## Breaking Changes

- 'openmoss:rocm' and `sd-cpp:rocm` temporarily removed while we work on a couple of bugs.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.40.0-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server_2026.40.0-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.40.0-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server_2026.40.0-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.40.0-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server-2026.40.0-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.40.0-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server-2026.40.0-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.40.0-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server-2026.40.0-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.40.0-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-server-2026.40.0-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.40.0-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/Lemonade-2026.40.0-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.40.0-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-embeddable-2026.40.0-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.40.0-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-embeddable-2026.40.0-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.40.0-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-embeddable-2026.40.0-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.40.0-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.40.0/lemonade-embeddable-2026.40.0-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `abn`, `apollo-2006`, `atirna`, `bong-water-water-bong`, `fl0rianr`, `jeremyfowers`, `mashan555`, `noamsto`, `superm1`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* docs(embeddable): update packaging-time bundling limitations by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3548
* Report the AMD GPU marketing name on Linux by `apollo-2006` in https://github.com/lemonade-sdk/lemonade/pull/3601
* fix(server): size streaming models against APU GTT pool, not VRAM carve-out (#3377) by `bong-water-water-bong` in https://github.com/lemonade-sdk/lemonade/pull/3502
* fix: dispatch image upscaling through backend capabilities by `atirna` in https://github.com/lemonade-sdk/lemonade/pull/3511
* feat(models): add Ornith 1.5 9B and 35B A3B to the catalogue by `noamsto` in https://github.com/lemonade-sdk/lemonade/pull/3564
* Don't run inference backend jobs on release branch builds by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3604
* fix(server): drop the lookup-miss registry reload by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3613
* Remove OpenMOSS ROCm support on all operating systems by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3615
* feat(server): parse and propagate cloud model token limits by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3568
* refactor(mcp): make tool definitions declarative by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3619
* fix: support mbedTLS 4 on Arch Linux by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3188
* chore(backends): bump FastFlowLM to v1.0.6 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3623
* Add Junie by JetBrains support to lemonade launch by `mashan555` in https://github.com/lemonade-sdk/lemonade/pull/3621
* Remove sd-cpp ROCm support on Windows by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3616
* docs: add stable platform install pages by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/2923
* ci(docs): check heading anchors by replacing markdown-link-check with lychee by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3632
* docs(models): name the custom model guide's sections after their topics by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3640
* ci: test PPA package upgrade path (config + model persistence) by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3396

</details>

## New Contributors
* `atirna` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3511
* `mashan555` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3621

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v2026.39.1...v2026.40.0

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 2026.39.1

_2026-09-26_

## Headline

- TheNoise updated to 0.7.1 with support for image editing and additional AMD GPUs: gfx103X, gfx110X, and gfx120X.
- `allowed_origins` now accepts `:*` wildcard ports and `*.domain` subdomain patterns for local development and homelab setups.
- New `/v1/docs` endpoint serves browsable API reference documentation with a JSON index and individual markdown pages.
- Configurable VRAM auto-eviction via `auto_evict` and `auto_evict_threshold_pct`, with prompt cache now preserved during soft-idle transitions.
- Prerelease candidate builds available for early testing via GitHub prereleases under `candidate-v<version>` tags and the Docker `candidate` image tag.

## Breaking Changes

- Version format changed from `X.Y.Z` to `YYYY.WW.N` or `YYYY.WW.0~<count>.<hash>`; tools and scripts that parse `--version` output or compare version strings must be updated.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_2026.39.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server_2026.39.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_2026.39.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server_2026.39.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-2026.39.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server-2026.39.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-2026.39.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server-2026.39.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-2026.39.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server-2026.39.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-2026.39.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-server-2026.39.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-2026.39.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/Lemonade-2026.39.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-2026.39.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-embeddable-2026.39.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-2026.39.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-embeddable-2026.39.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-2026.39.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-embeddable-2026.39.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-2026.39.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v2026.39.1/lemonade-embeddable-2026.39.1-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `AaronStGeorge`, `Bekhouche`, `GabrielReusRodriguez`, `SlawomirNowaczyk`, `Yigtwxx`, `abn`, `anditherobot`, `antmikinka`, `bitgamma`, `fl0rianr`, `github-actions`, `iswaryaalex`, `jamespthomas`, `jeremyfowers`, `kenvandine`, `meghsat`, `noamsto`, `popey`, `sofiageo`, `superm1`, `wariobot09`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* fix(server): streaming stall window follows global_timeout (#3386) by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3477
* ci(hrx): bump hrx + add llama-3.1 8b ci coverage by `AaronStGeorge` in https://github.com/lemonade-sdk/lemonade/pull/3503
* feat: update FLM to v1.0.4 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3482
* Switch to bundler module resolution for tsconfig by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3186
* server(mcp): revert internal mcp client code (from PR 2605) by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3498
* Minor follow-up cleanup to #3330 by `SlawomirNowaczyk` in https://github.com/lemonade-sdk/lemonade/pull/3444
* fix(routing): don't drop the whole router policy over one hardware-filtered classifier by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3414
* ci(vllm): keep the HF model cache outside the workspace by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3345
* update image endpoints documentation by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3358
* fix: name the gpt-oss-120b checkpoint instead of globbing by `noamsto` in https://github.com/lemonade-sdk/lemonade/pull/3496
* feat(server): support wildcard port and host matching in allowed origins by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3470
* Remove the Linux Distro Builds ci job by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3524
* Use the selected GPU for context auto-tuning by `popey` in https://github.com/lemonade-sdk/lemonade/pull/3018
* Fix incompatible GGUF results in model search by `popey` in https://github.com/lemonade-sdk/lemonade/pull/3198
* docs: add Interviewer app integration guide by `antmikinka` in https://github.com/lemonade-sdk/lemonade/pull/1375
* feat(flm): resolve FLM model source from default_model_source by `wariobot09` in https://github.com/lemonade-sdk/lemonade/pull/2841
* fix(security): pin vendored model-viewer bundle to verified upstream by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/2709
* Fix(#3479) Added auto_evict vars to defaults.json and updated doc by `GabrielReusRodriguez` in https://github.com/lemonade-sdk/lemonade/pull/3488
* Use pkgconfig to find libdrm_amdgpu by `jamespthomas` in https://github.com/lemonade-sdk/lemonade/pull/3516
* Bump FastFlowLM (flm) NPU backend version to v1.0.5 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3533
* policy: Overhaul the contribution guidelines by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3521
* feat(server): serve bundled API docs at /docs by `anditherobot` in https://github.com/lemonade-sdk/lemonade/pull/3347
* [ci][hrx-backend] Adds Backend regression testing on HRX experimental backend by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3480
* Update stable-diffusion.cpp to master-843-462d675 and CUDA master-841-017cc8e by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/3513
* [cloud][fix] Relay caller session continuity headers upstream by `SlawomirNowaczyk` in https://github.com/lemonade-sdk/lemonade/pull/3510
* ci: pin every self-hosted runs-on list to an architecture label by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3552
* Serve example HTML demos over localhost instead of opening from disk by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3547
* docs(guide): fix allowed origins rendering and structure by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3538
* ci: enable tool calling testing for llamacpp and FLM  by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3550
* docs: update windows prerequisites by `sofiageo` in https://github.com/lemonade-sdk/lemonade/pull/3443
* fix(server): report backend streams that end without any SSE event by `Yigtwxx` in https://github.com/lemonade-sdk/lemonade/pull/3448
* fix(server): stop erasing llama.cpp slots on soft-idle downsize #2961 by `meghsat` in https://github.com/lemonade-sdk/lemonade/pull/3565
* implement `/images/edit` in TheNoise by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3494
* Release to candidate PPA not stable PPA by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3529
* Implement new version handling scheme by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3539
* ci: publish release branch builds as GitHub prereleases by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3579
* ci: create the weekly release branch on a schedule by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3580
* ci: publish release branch builds to the candidate Docker tag by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3581
* Adjust release.md for new release process by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3553
* docs(website): keep release candidates out of the homepage carousel by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3588
* tools/version.py: fall back to a dated placeholder outside a git work tree by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3589
* Moved the snap release candidate trigger from the repo-manager workflow by `kenvandine` in https://github.com/lemonade-sdk/lemonade/pull/3584
* ci: run repo-manager from the workflows, with its state in lemonade-testing by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3593
* Update llama.cpp to b10825 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/3512
* Change the release cutoff to Wednesday 16:00 UTC (and make it DRY) by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3600

</details>

## New Contributors
* `antmikinka` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/1375
* `jamespthomas` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3516

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v11.9.0...v2026.39.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 11.9.0

_2026-09-03_

> _Maintenance (2026-09-03):_ adapted to this release's breaking changes,
> verified against a running 11.9.0 server.
>
> - **Browser origins:** the app now writes `allowed_origins` into
>   `config.json` instead of setting the deprecated `LEMONADE_ALLOWED_ORIGINS`
>   variable, so the start-up warning this release added is gone. The app's
>   own origin check (the `allowed_origins` option, your Home Assistant
>   address, this device's addresses) is unchanged.
> - **Extra models folder:** files in `chat/`, `embeddings/` and `reranking/`
>   under `/share/lemonade_models` are now listed one per file with that type;
>   the old folder name still resolves. The app creates the three folders, and
>   the docs now cover this plus two things that were already true: models are
>   listed under their bare file name, and new files appear without a restart.
>
> Also in this release: `lemond` no longer appends an unrotated log file inside
> the container, and slow prompt processing times out after 600 s instead of
> 120 s.
>
> This update auto-merged because the migration check reads only upstream's
> Migration wiki page, which has no 11.9.0 entry. A second check now reads the
> release's Breaking Changes section and blocks auto-merge when it names
> something this app's code uses.

## Headline

- This quality release fixes two top bugs: `allowed_origins` no longer blocks remote use, and the fixed 120s prefill timeout is now a 600s default that is configurable via `global_timeout`.
- A new experimental `llamacpp-hrx` backend runs AMD's HRX runtime in early access on AMD gfx1100/gfx1151 GPUs on Linux.
- The pinned llama.cpp backend version was updated to add `Qwen3-Next` support.
- Models placed in `chat/`, `embeddings/`, and `reranking/` subfolders of `extra_models_dir` are now classified by type and listed individually.

## Breaking Changes

- `extra_models_dir` models in reserved folders (`chat/`, `embeddings/`, `reranking/`) are now listed individually per file instead of as a single `extra.<directory>` model; legacy `extra.chat`/`extra.embeddings`/`extra.reranking` IDs still resolve as hidden aliases to the first file alphabetically.
- The `LEMONADE_ALLOWED_ORIGINS` environment variable is deprecated in favor of the `allowed_origins` config/CLI option and auto-migrates at startup with a warning; migrate to the new option, as the environment variable is only supported temporarily.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_11.9.0-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server_11.9.0-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_11.9.0-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server_11.9.0-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-11.9.0-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server-11.9.0-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-11.9.0-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server-11.9.0-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-11.9.0-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server-11.9.0-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-11.9.0-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-server-11.9.0-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-11.9.0-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/Lemonade-11.9.0-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-11.9.0-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-embeddable-11.9.0-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-11.9.0-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-embeddable-11.9.0-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-11.9.0-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-embeddable-11.9.0-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-11.9.0-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.9.0/lemonade-embeddable-11.9.0-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `AaronStGeorge`, `Bekhouche`, `GabrielReusRodriguez`, `Geramy`, `abn`, `anditherobot`, `bitgamma`, `fl0rianr`, `github-actions`, `jeremyfowers`, `kenvandine`, `superm1`, `vaibhav8a`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Update FLM version to 1.0.3 by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3381
* Add checkpoints to bench output by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3359
* feat(logging): add log rotation and transition default server posture to stdout/stderr by `abn` in https://github.com/lemonade-sdk/lemonade/pull/2864
* server: fix MTP draft companion handling by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3368
* docs: fix typo maintainance -> maintenance by `vaibhav8a` in https://github.com/lemonade-sdk/lemonade/pull/3383
* fix: recover cache and models lost by 11.8.0 FHS split (#3387) by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3393
* ci(sdcpp): run the CPU validation leg only on schedule/workflow_dispatch by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3406
* test(gpu-hang): scale request timeouts to the model-operation budget by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3366
* feat(backends): hrx backend [experimental] by `AaronStGeorge` in https://github.com/lemonade-sdk/lemonade/pull/3374
* fix(routing): llm classifier no longer treats has_tools as risk by `Bekhouche` in https://github.com/lemonade-sdk/lemonade/pull/3330
* fix(test): pre-download the model in test_gpu_hang_retry before the timed load by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3408
* fix(server): classify extra models using reserved directories: chat, embeddings, reranking instead of treating all model as chat by `anditherobot` in https://github.com/lemonade-sdk/lemonade/pull/3333
* fix(server): join the directory watcher before ModelManager members die by `Geramy` in https://github.com/lemonade-sdk/lemonade/pull/3453
* Update llama.cpp to b10723 by `github-actions`[bot] in https://github.com/lemonade-sdk/lemonade/pull/3452
* Fix(#3336) improve validate llamacpp.py by `GabrielReusRodriguez` in https://github.com/lemonade-sdk/lemonade/pull/3379
* fix(ci): resolve the newest llama.cpp nightly tag instead of /releases/latest by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3450
* ci(sdcpp): raise lemond global_timeout to 3600s for validation legs by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3404
* fix(server): log unauthorized origin rejections by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3418
* ci(distro): retry transient mirror and HF fetch failures by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3365
* chore: Version bump to 11.9 by `kenvandine` in https://github.com/lemonade-sdk/lemonade/pull/3454
* fix(server): allow same-origin HTTP requests matching request Host by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3419
* feat(server): add allowed_origins to global configuration schema by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3420

</details>

## New Contributors
* `vaibhav8a` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3383
* `AaronStGeorge` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3374

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v11.8.1...v11.9.0

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 11.8.1

_2026-08-30_

> _App note:_ Lemonade 11.8.0 moved its config dir from `~/.cache/lemonade` to
> `~/.config/lemonade`. The app now writes options to the new path and moves
> your existing `config.json` there on first start — settings, installed
> backends and registered models all carry over. Downloaded models stay where
> they were.

## Headline

- Systemd upgrades now recover config and downloaded backends and keep already-downloaded models in place, fixing the 11.8.0 FHS-split regression that misplaced them.

For any users that tried to recover from breakage; please see https://github.com/lemonade-sdk/lemonade/wiki/Migration#v117x--v1180---v1181 for guidance.

## Breaking Changes

- The systemd `HF_HOME=/var/cache/huggingface` redirect was removed, so HuggingFace models now resolve under `/var/lib/lemonade/.cache/huggingface` (HOME-based) instead of `/var/cache/huggingface`.
- Ubuntu 25.10 packaging was dropped now that it is EOL and is no longer a supported package target.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_11.8.1-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server_11.8.1-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_11.8.1-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server_11.8.1-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-11.8.1-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server-11.8.1-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-11.8.1-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server-11.8.1-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-11.8.1-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server-11.8.1-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-11.8.1-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-server-11.8.1-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-11.8.1-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/Lemonade-11.8.1-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-11.8.1-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-embeddable-11.8.1-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-11.8.1-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-embeddable-11.8.1-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-11.8.1-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-embeddable-11.8.1-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-11.8.1-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.8.1/lemonade-embeddable-11.8.1-macos-arm64.tar.gz) |

---

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v11.8.0...v11.8.1

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 11.7.0

_2026-08-21_

## Headline

- A new `POST /v1/models/register` endpoint registers or updates `user.*` model definitions without downloading any files.
- New `GET/POST/DELETE /v1/models/{id}/options` endpoints save, inspect, and reset per-model recipe options without loading the model, with per-load transient overrides.
- New `GET /v1/stats` and Prometheus `/metrics` endpoints report prefix-cache effectiveness and router route-switch counters.
- The built-in catalog adds the Qwen3.8-27B and NVIDIA Nemotron 3.5 Lightning 30B-A3B GGUF models and the Z-Image-Turbo image model.
- Lemonade can now be installed on Windows with `winget` and on macOS with a Homebrew cask.

## Breaking Changes

- `POST /pull` now returns 400 and registers nothing when a model definition names an unservable or contradictory deployment mode; such labels are no longer silently normalized.
- Stored `user_models.json` entries that violate the new deployment-mode label rule are now skipped at startup with an error instead of being repaired.
- Removed the deprecated `Lite Collection` and `Ultra Collection` model registry entries.
- `/v1/audio/transcriptions` now returns raw text bodies for `text`/`srt`/`vtt` instead of a JSON `{text: ...}` wrapper, and returns 400 for unsupported `response_format` values.
- The TheNoise image backend no longer accepts per-request `upscale` and `lora_dir` recipe options; `lora_dir` is now set server-wide in `config.json` and `upscale` is only honored as a passed-through request parameter.
- `lemonade launch opencode` now emits a `limit` object (`limit.context`/`limit.output`) instead of a top-level `contextWindow` field.
- The `no_broadcast` config key is replaced by an inverted `broadcast` boolean, auto-migrated on load.
- An existing but unreadable `extra_models_dir` now returns 400 on `/internal/set` instead of being silently applied.

## Lemonade Server

| Operating System | Downloads |
|------------------|-----------|
| **Windows** | [lemonade.msi](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade.msi) |
| **Ubuntu 24.04+** | [Launchpad PPA](https://launchpad.net/~lemonade-team/+archive/ubuntu/stable) |
| **Debian 13 (x86_64)** | [lemonade-server_11.7.0-debian13_amd64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server_11.7.0-debian13_amd64.deb) |
| **Debian 13 (ARM64)** | [lemonade-server_11.7.0-debian13_arm64.deb](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server_11.7.0-debian13_arm64.deb) |
| **Fedora 43 (x86_64)** | [lemonade-server-11.7.0-fc43.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server-11.7.0-fc43.x86_64.rpm) |
| **Fedora 43 (ARM64)** | [lemonade-server-11.7.0-fc43.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server-11.7.0-fc43.aarch64.rpm) |
| **Fedora 44 (x86_64)** | [lemonade-server-11.7.0-fc44.x86_64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server-11.7.0-fc44.x86_64.rpm) |
| **Fedora 44 (ARM64)** | [lemonade-server-11.7.0-fc44.aarch64.rpm](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-server-11.7.0-fc44.aarch64.rpm) |
| **macOS** | [Lemonade-11.7.0-Darwin.pkg](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/Lemonade-11.7.0-Darwin.pkg) |

> **Other platforms?** See our [Installation Options](https://lemonade-server.ai/docs/guide/install/) for [Docker](https://lemonade-server.ai/docs/guide/install/docker/), [Snap](https://lemonade-server.ai/docs/guide/install/ubuntu/#__tabbed_2_3), [Arch](https://lemonade-server.ai/docs/guide/install/arch/), [Debian](https://lemonade-server.ai/docs/guide/install/), and more.

## Embeddable Lemonade

Portable binaries for bundling into your own installer. Run `lemond ./` as a subprocess.

| Platform | Download |
|----------|----------|
| **Ubuntu x64** | [lemonade-embeddable-11.7.0-ubuntu-x64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-embeddable-11.7.0-ubuntu-x64.tar.gz) |
| **Ubuntu arm64** | [lemonade-embeddable-11.7.0-ubuntu-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-embeddable-11.7.0-ubuntu-arm64.tar.gz) |
| **Windows x64** | [lemonade-embeddable-11.7.0-windows-x64.zip](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-embeddable-11.7.0-windows-x64.zip) |
| **macOS arm64** | [lemonade-embeddable-11.7.0-macos-arm64.tar.gz](https://github.com/lemonade-sdk/lemonade/releases/download/v11.7.0/lemonade-embeddable-11.7.0-macos-arm64.tar.gz) |

---

## What's Changed

Thanks `SlawomirNowaczyk`, `abn`, `anditherobot`, `bitgamma`, `blackdeathdrow`, `bong-water-water-bong`, `fl0rianr`, `ianbmacdonald`, `iswaryaalex`, `jeremyfowers`, `kenvandine`, `mzyy94`, `osimarr`, `popey`, `ramkrishna2910`, `superm1`, `yelliver`, `zaneni6` for your awesome contributions to this release!

<details>
<summary>Click to expand changelog</summary>

* Bump TheNoise to version v0.1.2 by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3079
* docs(backends): drop the model catalog tables from the backend reference by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3103
* fix(alias): report the real reason for alias validation failures by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/3111
* feat(server): add model registration endpoint by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3118
* Debian packaging improvements by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3039
* docs: add winget and Homebrew install to homepage quickstart by `yelliver` in https://github.com/lemonade-sdk/lemonade/pull/2970
* Trigger snap release candidate build from release branches by `kenvandine` in https://github.com/lemonade-sdk/lemonade/pull/2908
* fix(server): compare artifacts, not commit SHAs, when checking for model updates by `blackdeathdrow` in https://github.com/lemonade-sdk/lemonade/pull/3073
* fix(server): normalize thinking controls for llama.cpp by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3132
* fix: stop request during prefill now possible by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3133
* ci: stop building unused targets in the validate workflows by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3052
* fix(server): harden extra models directory handling by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3105
* Fix #1833: Improve transcription response format compatibility by `anditherobot` in https://github.com/lemonade-sdk/lemonade/pull/2088
* ci: stop pinning lite validation legs to the 128gb runner by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3139
* feat(models): add an explicit `chat` label by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3099
* feat(telemetry): capture prefix-cache effectiveness (cache_n, cached_tokens) and route-switch counts by `ramkrishna2910` in https://github.com/lemonade-sdk/lemonade/pull/2968
* Update FLM version by `zaneni6` in https://github.com/lemonade-sdk/lemonade/pull/3144
* Backend Battle Nightly Regression by `iswaryaalex` in https://github.com/lemonade-sdk/lemonade/pull/3069
* Remove emoji from FAQ title by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3154
* Manage per-model recipe options without loading by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3110
* Enable % used context on opencode side panel by `osimarr` in https://github.com/lemonade-sdk/lemonade/pull/1725
* feat(server,cli): add discovery and broadcast controls with config decoupling by `abn` in https://github.com/lemonade-sdk/lemonade/pull/3135
* fix(packaging): add AppStream MetaInfo files for desktop entries by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3123
* fix(flm): correctly report downloaded model size by `mzyy94` in https://github.com/lemonade-sdk/lemonade/pull/3166
* Minor refactor of new gate code  by `SlawomirNowaczyk` in https://github.com/lemonade-sdk/lemonade/pull/2971
* update TheNoise v0.2.1 by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3171
* fix(flm): stop re-pulling already-downloaded models on every load by `mzyy94` in https://github.com/lemonade-sdk/lemonade/pull/3167
* feat: flag comment slop in a pre-commit rule, and run pre-commit in CI by `ianbmacdonald` in https://github.com/lemonade-sdk/lemonade/pull/2689
* add lemonade version to benchmark results by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3173
* feat(server): support transient null overrides on load by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3172
* fix(macos): reduce log directory permissions to prevent privilege esc… by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/2625
* docs: add pull request template by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/2551
* fix(npu): pre-reject NPU loads when auto-tune can only reserve fallback ctx (#1151) by `bong-water-water-bong` in https://github.com/lemonade-sdk/lemonade/pull/3164
* models: add Qwen3.8 and Nemotron 3.5 GGUF by `yelliver` in https://github.com/lemonade-sdk/lemonade/pull/3177
* Fix pre-commit JSON validation issues by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/3179
* docs: fix multi-file checkpoint rendering by `yelliver` in https://github.com/lemonade-sdk/lemonade/pull/3174
* Remove some MTP default flags by `bitgamma` in https://github.com/lemonade-sdk/lemonade/pull/3187
* ci: wire server eviction tests into CI by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3015
* ci: run watchdog lifecycle tests in backend CI by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3021
* test: replace Python system info replicas with C++ coverage by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3020
* fix(server): let load args override saved args by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3204
* refactor(server): drop load_command from the options endpoint by `jeremyfowers` in https://github.com/lemonade-sdk/lemonade/pull/3199
* fix(test): new watchdog test concurrency issue by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/3201
* fix(pre-commit): make comment-slop runnable on Windows by `blackdeathdrow` in https://github.com/lemonade-sdk/lemonade/pull/3208
* Update to ROCm 7.14 by `superm1` in https://github.com/lemonade-sdk/lemonade/pull/2768
* Fix stale gfx90X-dcgpu TheRock URL mapping for gfx908/gfx90a by `kenvandine` in https://github.com/lemonade-sdk/lemonade/pull/3196
* test: add concurrent chat completion coverage by `fl0rianr` in https://github.com/lemonade-sdk/lemonade/pull/2060
* Fail startup when one resolved address cannot bind by `popey` in https://github.com/lemonade-sdk/lemonade/pull/3197
* fix(ci): resolve test flakes across C++ store, python test harness, and workflows by `abn` in https://github.com/lemonade-sdk/lemonade/pull/2805

</details>

## New Contributors
* `yelliver` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/2970
* `zaneni6` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3144
* `mzyy94` made their first contribution in https://github.com/lemonade-sdk/lemonade/pull/3166

**Full Changelog**: https://github.com/lemonade-sdk/lemonade/compare/v11.6.0...v11.7.0

---

> Windows installers are signed. Free code signing provided by [SignPath.io](https://signpath.io), certificate by [SignPath Foundation](https://signpath.org). See our [Code Signing Policy](https://github.com/lemonade-sdk/lemonade#code-signing-policy).

---


## 11.5.1

_2026-07-31_

> _Maintenance (2026-08-03):_ fixed the panel opening normally but failing on
> every action — "Failed to load model", chat that never sends.
>
> Lemonade only accepts requests from web addresses it recognises, and Home
> Assistant's own address has to be one of them. The add-on looked that address
> up too early in the boot, before Home Assistant was running, so on most
> restarts it never got one. Restarting the add-on by hand fixed it, which is
> why the problem came and went.
>
> The lookup now happens once Home Assistant is up, and refreshes afterwards,
> so it survives a reboot and picks up a changed address without a restart.
> Refused addresses are logged, so if this ever happens again the add-on log
> tells you exactly what to put in the new `allowed_origins` option (now
> documented in DOCS.md — mainly needed for Nabu Casa remote access).
>
> Internally, the bridge process now always runs, since it performs this check.
> Memory and speech-to-text are unchanged and still off unless you enable them.

> _Maintenance (2026-08-03, follow-up):_ fixed the same 403 when opening Home
> Assistant by IP, e.g. `https://192.0.2.10:8123`, while the normal address
> worked fine.
>
> The add-on knew the device's addresses but only trusted them over plain
> `http`. Home Assistant is usually served over `https`, and addresses are
> matched exactly, so the secure form was refused. Both are now accepted.
>
> Address discovery also moved into the running add-on and refreshes, so a new
> IP from your router no longer needs a restart to be trusted.

## Headline

- `lemonade bench` adds an image-generation benchmark mode with capability-aware scenario and model filtering, response capture, and a new `--timeout` flag.
- The Router Builder gains a Test Prompt tab, backed by a new `POST /routing/validate` endpoint, that runs a routing policy against a sample prompt and shows the decision, a step-by-step trace, and a decision-tree view.
- Ten MiniCPM text and vision GGUF models from ModelScope join the built-in llama.cpp catalog.
- Tool-calling requests to llama.cpp with large JSON schema bounds are now accepted, working around a grammar limit that previously rejected valid tool calls.

## Breaking Changes

- llama.cpp non-streaming responses now return the requested or registered model id in the `model` field instead of the local `.gguf` absolute path.
- Registered and imported collections (`user.*`/`extra.*`) now list under their canonical prefixed id on `/v1/models`, Ollama `/api/tags`, and MCP `lemonade_list_models`.
- `auto` backe

---







## 11.5.0

_2026-07-25_

> _Maintenance (2026-07-26):_ **Lemonade can now be your Home Assistant speech-to-text engine, and the helper service is renamed.** Turn on "Enable speech-to-text" and Lemonade appears in Settings > Voice assistants under Speech-to-text, next to options like faster-whisper — discovered automatically, with nothing to type in. Combined with the Ollama integration for the conversation agent and Piper for the voice, that completes a fully local voice assistant: nothing leaves the house.
>
> Defaults to **Moonshine-Small-Streaming**, chosen by measurement on a Raspberry Pi CM5: it made about half as many mistakes as the Tiny model on noisy audio and was both faster *and* more accurate than Medium, while still transcribing quicker than real time. Download the model from the Web UI first. The model is kept loaded by default so the first command after a quiet spell does not wait several seconds for it to load.
>
> Text-to-speech is deliberately **not** offered — this hardware has no supported engine (measured: the only candidate ran about twice as slow as real time, against Piper's four-times-faster-than-real-time), and advertising one would put a broken entry in your dropdown. Keep using Piper.
>
> The helper service that fronts Lemonade is renamed from `memproxy` to **`ha-lemonade-bridge`**: it long ago stopped being only a memory proxy, and now also repairs the Web UI for ingress, handles browser origins, and serves speech-to-text. No user-visible settings changed as a result. Speech-to-text is off by default, so nothing changes until you turn it on.

> _Maintenance (2026-07-26, follow-up):_ **Fix speech-to-text and other ONNX models failing to load.** Loading Moonshine failed with `Failed to load model: moonshine-server failed to start or become ready`, and the real cause was two directories down in the log: `moonshine-server: error while loading shared libraries: libdl.so.2`, exit 127. glibc 2.34 merged `libdl`, `libpthread` and `librt` into the main C library and now ships them only as small compatibility stubs. Lemonade's own server does not reference them, so they never entered the bundled library set — but the backends Lemonade downloads at runtime do (`moonshine-server` needs libdl and libpthread; the ONNX runtime also needs librt). All five stubs are now bundled, ~121 KB, unblocking Moonshine speech-to-text and every ONNX-based model. Rebuild the app to pick this up.

> _Maintenance (2026-07-26):_ **Make the Web UI actually usable: fix chat returning 403, the ingress panel stuck on "connecting", and the Android app redirecting to the Play Store.** Three separate upstream behaviours, all invisible from the API side.
>
> **1. `403 {"error": "Origin not allowed"}` when chatting.** `lemond` only accepts requests from Origins it recognises — sound protection against a random website driving your LLM API via DNS rebinding, but its built-in defaults cover `localhost`/`127.0.0.1` only. Every Home Assistant route in fails: direct LAN access sends `http://<device-ip>:13305`, and the ingress panel (including the Companion app) sends Home Assistant's own URL. GETs pass, so the model list loaded and only chatting broke, which made it look like a chat bug rather than an Origin check. The add-on now derives the allowlist at startup and exports it as `LEMONADE_ALLOWED_ORIGINS`: Home Assistant's `internal_url`/`external_url`, plus every host address at both the add-on's *published* port (reaching this Web UI directly) and Home Assistant's own port (reaching HA by IP or `homeassistant.local` rather than by its configured URL, which makes the panel carry that origin instead). A new `allowed_origins` option covers anything else, e.g. a custom domain. Requires the new `homeassistant_api` permission to read the HA URLs. This is not the API key; the check applies with no key set.
>
> **2. Ingress panel stuck on "connecting", with an empty log view.** In browser mode the app sets its API base to `window.location.origin` — origin only, no path. Under ingress the page lives at `/api/hassio_ingress/<token>/web-app/`, so every API call and the log-stream WebSocket went to the Home Assistant frontend root and never reached the add-on. (The log view is a WebSocket, which is why it failed identically.) A small shim now publishes the correct base — origin plus the ingress prefix, and the bare origin on direct access — and the bundle prefers it.
>
> **3. Android redirected to the Google Play store.** The app's entry module redirects on any Android user-agent, and the branch it skips is the one that mounts the UI — so the panel never rendered at all in the Companion app. Home Assistant only supplies the user-agent; Chrome on Android does the same, so no Companion setting could fix it. The shim hides the "Android" token so the app mounts, leaving "Mobile Safari" intact so it still knows it is on a phone.
>
> Both patches assert their anchors matched and **fail the build** otherwise, since upstream ships often and a silently-skipped patch would quietly restore the bug. Rebuild the app to pick these up.

> _Maintenance (2026-07-25, follow-up):_ **Fix the ingress panel rendering blank.** The `ingress_entry` added below was written `/web-app/`, with a leading slash. Supervisor appends that to a base URL that already ends in one, and the ingress proxy prepends another when forwarding, so the add-on received `//web-app/…`. `lemond` tolerates the doubled slash on the directory route (`//web-app/` → 200) but not on asset paths (`//web-app/renderer.bundle.js` → 404), so the panel fetched its HTML and then rendered nothing, with the 404 visible only in the browser console. The value is now `web-app/` — no leading slash, trailing slash retained (the app references its assets relatively, so it still needs that one).

> _Maintenance (2026-07-25):_ **Ship the actual Web UI.** The app copied only `resources/static/` out of upstream's image — the "Lemonade Server" landing page — and not `resources/web-app/`, which is the chat application itself, served at `/web-app/`. The result looked like a working UI: the root page loaded, nothing 404'd in the log, and the panel showed a plausible page. But the application was absent from the image entirely, `/web-app/` returned 404, and nothing on the landing page links to it, so there was no way to notice from inside the UI. Both directories are now copied, and `ingress_entry: /web-app` points the panel at the application instead of the landing page (its assets are referenced relatively, so it works behind ingress path prefixing). Adds ~4.5 MB. Rebuild the app to pick this up.

### Initial release

- Initial Home Assistant app for Lemonade
- Serves local LLMs over OpenAI-, Ollama- and Anthropic-compatible APIs on port 13305
- Works with Home Assistant's built-in Ollama integration as a conversation agent
- Downloads and preloads Liquid AI's LFM2.5-230M on first start by default
- CPU inference via llama.cpp, suitable for Home Assistant Yellow / Green (CM5)
- Ingress support for sidebar integration
- Scans `/share/lemonade_models` for GGUF files you drop in yourself, listed under their filename
- Optional long-term memory backed by the MuninnDB app (`memory_enabled`, off by default)
- Can also serve a text-embedding model for MuninnDB (`embedding_model_name`, off by default)
- Models, backends and settings persist under `/data/lemonade`
- Automatic version update checks

> _Fix (2026-07-25):_ **Web UI returned "index.html not found" on a fresh
> install.** The upstream "embeddable" archive this app builds from ships the
> binaries and JSON resources but no web assets, so the server answered every
> API call correctly while the ingress panel 404'd. The UI is now copied from
> upstream's container image at the matching version tag. The smoke test opens
> the UI so this cannot ship again.

#### Long-term memory

Optionally pairs with the MuninnDB app to remember conversations across
sessions and recall relevant ones later. Off by default; when off, nothing is
added between Home Assistant and the model. If MuninnDB is missing, unreachable
or slow, answers are served without memory rather than failing.

#### Packaging notes

Built on the repo-standard Alpine base with a bundled glibc runtime, since
upstream ships glibc-only binaries. Context size defaults to 8192 to match
Home Assistant. See CLAUDE.md for the packaging details.
