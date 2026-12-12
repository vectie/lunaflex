# LunaFlex Product Contract

## Component Class and Maturity

- Module: `vectie/lunaflex`
- Version: `0.1.0` (`core_version() == "0.1.0"`, `core_abi_version() == 1`)
- License: Apache-2.0
- Target: MoonBit native (`preferred_target = "native"`)
- Component class: compile-time linked native transformer inference core library
- Maturity: extracted v0.1.0 core from LunaFlux commit `adbd19e1104c3348923f426f7830e31b6c7f6a8a`

LunaFlex links directly into host MoonBit projects at compile time without dynamic library loading. The root package exposes `core_version`, `core_abi_version`, `core_capabilities`, and `is_core_compatible` so host builds and startup checks can reject incompatible core envelopes early.

## Owned Responsibilities

LunaFlex owns the narrow, deterministic inference core across four one-way dependency layers:

1. Primitives (`internal/*`, `runtime/approved_fs*`): narrow native wrappers, canonical SHA-256 hashing, JSON bounds guards, CUDA private ABI bindings, device collective interop primitives, and approved filesystem capability checks.
2. Admission and immutable plans (`config/*`, `contracts/inference`, `model/*`, `tokenizer/*`, `kernels/*`, `device`): bounded tokenizer and model config admission, safetensors validation, dense BF16 Llama weight binding, numeric contracts, content-addressed AOT kernel catalogs and launch contracts, and explicit CUDA device resource ownership.
3. Token-step state transitions (`kv/*`, `prefix/radix`, `sampling`, `scheduler/core`): generational paged-KV block tables and page allocators, compressed radix prefix reuse, deterministic sampling, and continuous-batching scheduler state.
4. Execution and functional smoke (`engine/*`, `diagnostics/smoke`, `cmd/lunaflex_smoke`): static device memory/plan/profile/executor wiring, worker protocol types, CPU reference execution, and the deterministic tiny-Llama smoke binary.

## Excluded Responsibilities

The following concerns stay outside `vectie/lunaflex` in host projects or separate packages:

- HTTP servers and OpenAI-compatible API adapters
- Process supervision, worker lifecycle orchestration, and fleet policy
- OCI packaging, deployment promotion, and release evidence pipelines
- Multi-GPU execution, tensor parallelism, and NCCL collectives
- Quantized execution paths (`FP8`, `I8`)
- Mistral-specific model configuration support
- Performance benchmarking and physical-CUDA kernel qualification campaigns

## Current Capability Matrix

| Capability (`CoreCapability`) | Status | Scope in v0.1.0 |
| --- | --- | --- |
| `DenseBf16` | Supported | Dense BF16 Llama-family model plans, weight binding, and execution contracts |
| `SingleCudaDevice` | Supported | Single CUDA device ownership behind a private `lunaflex_` native ABI |
| `ContinuousBatching` | Supported | Deterministic continuous-batching scheduler state transitions in `scheduler/core` |
| `PagedKvMetadata` | Supported | Generational paged-KV block tables, device layouts, and page allocation metadata |
| `PrefixReuse` | Supported | Compressed radix-tree prefix matching and KV block reuse in `prefix/radix` |
| `AotExecution` | Supported | Content-addressed AOT kernel artifacts, catalogs, and static launch contracts |
| CPU Reference Execution | Supported | Deterministic CPU reference graph in `engine/reference` and `kernels/reference` for correctness checks |
| Multi-GPU / Quantization (`FP8`, `I8`) | Out of scope | Intentionally dropped during extraction from LunaFlux |
| Serving / Deployment / OCI | Out of scope | Owned by higher-level host projects outside this repository |

## Quick Start and Verification Commands

Run the deterministic tiny-Llama functional smoke test:

~~~sh
moon run --target native cmd/lunaflex_smoke
~~~

This command builds a BF16 Llama plan, admits a safetensors fixture, executes the CPU reference graph, runs greedy sampling, and emits three tokens.

Run the full repository validation boundary:

~~~sh
moon info
moon fmt
moon check --target native --deny-warn
moon test --target native --deny-warn
~~~

## Boundaries and Limitations

- One-way dependency direction: lower layers (`internal/*`, admission packages) never depend on token-step state or `engine/*`.
- Hot-path discipline: token-step execution must not perform filesystem access, cryptography, artifact admission, model-family discovery, or unbounded allocation.
- Linear GPU ownership: CUDA device resources require explicit close or abort operations from their owning package.
- Nominal type ownership: consumers should adopt owning LunaFlex package boundaries directly instead of translating between duplicate LunaFlux and LunaFlex types on the token-step path.
- Symbol and digest compatibility: private native symbols use the `lunaflex_` prefix to avoid link collisions with LunaFlux, while canonical byte-domain strings retain the `lunaflux.` prefix so plan, numeric-contract, and artifact digests remain stable.
- Verification scope: `cmd/lunaflex_smoke` verifies deterministic functional correctness on the CPU reference path. Throughput benchmarks and physical-CUDA qualification run in external harnesses.
