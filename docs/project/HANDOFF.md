# Engineering Handoff

This document records the active entry points, native verification commands, and recurring engineering constraints for `vectie/lunaflex` (`v0.1.0`, `preferred_target = "native"`).

## Entry Points

- `lunaflex.mbt`: Root compile-time contract exposing `core_version`, `core_abi_version`, `core_capabilities`, and `is_core_compatible`.
- `cmd/lunaflex_smoke`: Deterministic tiny-Llama functional smoke binary that builds a BF16 Llama plan, admits a safetensors fixture, runs the CPU reference graph, and generates three tokens via greedy sampling.
- `diagnostics/smoke`: Shared smoke verification helpers backing `cmd/lunaflex_smoke`.
- `internal/*` and `runtime/approved_fs*`: Low-level native wrappers, canonical SHA-256 hashing, JSON bounds guards, private CUDA ABI bindings, collective interop primitives, and approved filesystem capability checks.
- `config/*`, `contracts/inference`, `model/*`, `tokenizer/*`, `kernels/*`, and `device`: Startup admission, safetensors validation, dense BF16 Llama weight binding, numeric contracts, content-addressed AOT kernel catalogs, and single-device CUDA ownership.
- `kv/*`, `prefix/radix`, `sampling`, and `scheduler/core`: Token-step state transitions for generational paged-KV metadata, compressed radix prefix reuse, deterministic sampling, and continuous batching.
- `engine/*`: Static device memory, plan, profile, executor wiring, worker protocol types, and the CPU reference engine.

## Build and Verification

Run the deterministic functional smoke test first:

```sh
moon run --target native cmd/lunaflex_smoke
```

Complete every phase boundary with the full native check and test sequence:

```sh
moon info
moon fmt
moon check --target native --deny-warn
moon test --target native --deny-warn
```

Inspect any `.mbti` diff produced by `moon info` before committing to confirm that public package interfaces changed only where intended.

## Operational and Development Notes

- **Dependency direction**: Preserve the four-layer one-way rule from [Architecture](../ARCHITECTURE.md). Lower layers (`internal/*`, admission, and plan packages) must never import token-step packages or `engine/*`.
- **Symbol vs digest prefixes**: Keep private native C symbols prefixed with `lunaflex_` so LunaFlex and LunaFlux can coexist in one process without link collisions. Leave canonical byte-domain strings on the `lunaflux.` prefix because renaming them invalidates plan, numeric-contract, and artifact digests (see [Provenance](../PROVENANCE.md)).
- **Hot-path invariants**: Token-step scheduling and execution paths must stay free of filesystem I/O, cryptography, artifact admission, model-family discovery, and steady-state heap allocation.
- **Explicit GPU cleanup**: CUDA device resources use linear ownership and must be released through explicit close or abort paths in their owning package.
- **Scope boundary**: Keep HTTP servers, OpenAI adapters, process supervision, OCI packaging, NCCL, tensor parallelism, FP8/I8 quantization, and Mistral-specific configs out of this repository (see [Product Contract](../PRODUCT_CONTRACT.md)).
- **Qualification split**: `cmd/lunaflex_smoke` checks deterministic CPU reference correctness. Throughput benchmarks and physical-CUDA kernel qualification run in external harnesses.
