# H-04 — Put lift and build provenance under reproducible control

**Depends on:** H-01

## Why

The current executable depends on generated C, build scripts, vendored pcrecomp behavior, and runtime files whose provenance is not yet a clean, reproducible source-control contract. Hand-editing or copying one generated tree would make later diffs meaningless.

## Background the implementer needs

The generated lift has 102 files under `work/recomp/src/`, a separate `work/recomp/src.good/`, runtime headers under `work/recomp/runtime/`, and a 957,616-byte `work/recomp/mem_image.bin`. `work/build_arm64_sp.sh` compiles `work/recomp/src/*.c`, all `recomp/hal/*.c`, `recomp/game.c`, and selected app/presenter sources. It hard-codes the repository absolute path, invokes `../pcrecomp`, and swaps `work/arm64build.$$` into place only after a successful link. The pcrecomp pin is `7c07a0b`, with patches in `tools/pcrecomp-patches/` and guard `tools/check-pcrecomp-pin.sh`. `UNLOCK.EXE` is not lifted.

## Do

Inventory which lift inputs, generated outputs, scripts, binary images, maps, and runtime headers must be tracked, regenerated, or deliberately ignored. Record the NE input hashes, pcrecomp pin and patch set, generator arguments, entry seeds, memory-image provenance, and the relationship between `src/` and `src.good/`. Make build paths repository-relative or rooted through the existing `HWH_ROOT` convention. Add a machine-readable manifest if needed by `L-01`; do not assume the previously attempted `work/recomp/manifest.json` exists. Keep generated `segNNN.c` files read-only to humans and preserve the rule that fixes land in generator, map, patch, or HAL layers as appropriate.

## Done when

A clean checkout contains every non-derived input needed by `L-01`; derived files have an explicit regeneration rule; source-control status distinguishes intentional generated artifacts from noise; no build script depends on the owner's absolute checkout path; and the provenance record identifies every NE binary and asset container used by the build.

## Verify

Use the reproducibility and clean-lift checks defined in `L-01`, plus `tools/check-pcrecomp-pin.sh`. Confirm the tracked inventory statically before running the lift. Compare generated output by digest across two clean generations without editing either output tree.

## Risks / unknowns

Committing large derived files is a repository-policy choice, not a substitute for reproducibility. If an input cannot be redistributed, record the exact required local path and hash rather than checking in a substitute. `src.good/` is not automatically authoritative merely because of its name.
