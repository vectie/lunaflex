# LunaFlex Documentation

Use this index to locate the product contract, architecture rules, extraction provenance, and engineering handoff notes for `vectie/lunaflex`.

## Core Documents

- [README (English)](../README.md): Repository overview, owned boundary, and quick validation commands.
- [README (Chinese)](../README_CN.md): Chinese overview of module scope, compile-time integration, and verification steps.
- [Product Contract](PRODUCT_CONTRACT.md): Module metadata (`v0.1.0`, ABI version `1`), capability matrix, owned and excluded responsibilities, and integration boundaries.
- [Architecture](ARCHITECTURE.md): Four-layer one-way package dependency rules, hot-path invariants, and compile-time consumer integration.
- [Provenance](PROVENANCE.md): Source commit extracted from LunaFlux, symbol and byte-domain prefix decisions, and dropped feature boundaries.
- [Engineering Handoff](project/HANDOFF.md): Code entry points, native verification commands, and day-to-day development pitfalls.

## Reading Order

New contributors can start with [README](../README.md) and [Product Contract](PRODUCT_CONTRACT.md) to confirm what belongs in LunaFlex. Package-level changes should follow the dependency direction in [Architecture](ARCHITECTURE.md) and the operational notes in [Engineering Handoff](project/HANDOFF.md).
