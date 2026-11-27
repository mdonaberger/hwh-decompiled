# H-05 — Document one reproducible build and run path

**Depends on:** H-04, L-01

## Why

Research flags and ad hoc build commands currently encode important behavior outside the documented interface. A maintainer needs a clean path from the four NE binaries and local assets to `work/arm64build/hwh16`, and a separate explicit path for diagnostics.

## Background the implementer needs

`work/build_arm64_sp.sh` is the full build reference and `work/build_incr.sh FILE…` is the incremental reference. The full build uses gnu17, GNU89 inline semantics, optimization, and the existing `RECOMP_IRQ`, `RECOMP_WATCH_SP`, and `RECOMP_WATCH_MEM` definitions. The retained sidecar gate is `cargo test -p hwh-tts --release`. Runtime inputs live under `iso_extract/`, `extracted/`, `golden/`, and `port/crates/hwh-tts`; binaries locate the repository using `HWH_ROOT` or upward discovery.

## Do

Rewrite the developer run instructions around clean configuration, full build, incremental build, sidecar build, normal launch, headless launch, and deterministic measurement launch. State required local dependencies and architecture assumptions without claiming unsupported platforms. Separate normal operation from every research override listed in `H-07`; no forced path may be part of the default certified command. Document output locations, log locations, exit behavior, and how to select a play. Reference `M-01` for the deterministic drive contract instead of inventing a second capture interface.

## Done when

A fresh implementer can follow one documented route without reading shell history; every referenced file and environment variable exists or is marked for its introducing ticket; default launch uses no behavior-changing research override; and clean and incremental builds produce the same expected executable interface.

## Verify

After the implementation tickets land, run the documented clean build and a minimal normal launch on the owner's M1 target, then compare against the incremental build contract. For this roadmap task, perform only static path and command validation. Do not present historical timings as current measurements.

## Risks / unknowns

External compiler, Metal, sidecar, and asset dependencies must be enumerated from actual scripts before documentation is declared complete. Headless success is not visual or speech acceptance.
