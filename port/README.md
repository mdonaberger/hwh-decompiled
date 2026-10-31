# Hollywood High — clean Rust port (P0)

A fresh port of Hollywood High (Theatrix Interactive, 1996) authored from
`decomp/` + repo docs only. This workspace is the *only* non-frozen tree;
`decomp/`, `extracted/`, `iso_extract/`, `golden/`, `keygen/`, `scripts/`
and `hollywood-asset-dumper/` are read-only inputs.

## Layout

```
port/
├── Cargo.toml               # workspace, resolver = "2"
├── PROGRESS.md              # per-function ledger (root PLAN.md:49 convention)
├── crates/
│   ├── hwh-assets/          # P0 asset-law crate: .RF, Im08/PackBits, clut 999 +
│   │                        #   palette realization, snd→WAV, indexed-PNG oracle
│   │                        #   codec. ZERO external deps.
│   ├── hwh-hhi/             # P1 play-format crate: .hhi parse (Header/Char/
│   │                        #   Chunk/Map per the seg-11c0 scanf law), opcode
│   │                        #   scan, byte-exact re-serialization. ZERO
│   │                        #   external deps.
│   ├── hwh-logic/           # P1 dispatch crate: the MAIN16 game-logic band —
│   │                        #   engine state (scene, actor table), opcode
│   │                        #   dispatch (ops 5/7/9/18 events+shots,
│   │                        #   1/2/3/4/13/15/16/19 actionset, 8/12/14 opaque
│   │                        #   passthrough), frame-verified character→cel
│   │                        #   resolution, golden-anchored tick timeline,
│   │                        #   headless `hwh-play` player. ZERO external
│   │                        #   deps (workspace siblings only).
│   ├── hwh-host/            # P1 engine-host crate: 640×455 index framebuffer
│   │                        #   + realized palette, FUN_10f0 blit family,
│   │                        #   op-18/3/15 placement, z-order compositor,
│   │                        #   WM_TIMER 30 Hz integer pump, cap-100 rect
│   │                        #   pool, HeadlessHost + frame sink. ZERO
│   │                        #   external deps (workspace siblings only).
│   └── hwh-app/             # P0 window demo (bin hwh-scene). The only crate
│                            #   allowed window/audio deps (winit + softbuffer).
└── tools/                   # P2 goldendiff (placeholder)
```

## The provenance law

Every ported module opens with:

```rust
// law: <carrier path>:<lines> (FUN_<seg>_<off> if known)
```

- Carriers are `hollywood-asset-dumper/src/*.rs` (the repo's own verified
  implementation, `README.md:55,90`) and `decomp/src/**` (behavioral law,
  MD5-proven per `decomp/README.md:9-17`).
- FUN ids are per-binary: `FUN_10f0_*`/`FUN_10f8_*` live in HH16.EXE,
  `FUN_10c0_0667` (ResProxyLoad) in MAIN16.DLL, `FUN_1098_015b` (WmTimer)
  in HH16.EXE. Where the decomp annotation is missing or empty, the module
  header says so explicitly (see `rf.rs`, `palette.rs`, `snd.rs`).
- The Borland RTL band is linked-not-authored (`decomp/src/BCPP-STYLE.md:15-20`)
  and is deliberately NOT ported.

## Build / test / run

```sh
cd port
cargo build --workspace --release
cargo test -p hwh-assets --release          # oracle gates vs extracted/ fixtures
cargo run -p hwh-assets --release --bin hwh-assets-verify   # full-corpus sweep
cargo test -p hwh-hhi --release             # parse-law + round-trip gates
cargo run -p hwh-hhi --release --bin hwh-hhi-verify         # 7-fixture round-trip sweep
cargo test -p hwh-host --release            # blit/placement/compositor/pump/pool gates
cargo run -p hwh-host --release --bin hwh-host-check        # P1 oracle self-check (demo.hhi op-18)
cargo run -p hwh-host --release --bin hwh-host-check -- --screenshot /tmp/p1-host-frame.png
cargo test -p hwh-logic --release           # dispatch/timeline/pool/corpus gates
cargo run -p hwh-logic --release --bin hwh-play -- demo.hhi --first-shot-check
cargo run -p hwh-logic --release --bin hwh-play -- demo.hhi --frames /tmp/p1-frames
cargo run -p hwh-app --release --bin hwh-scene              # window demo
cargo run -p hwh-app --release --bin hwh-scene -- --self-check
cargo run -p hwh-app --release --bin hwh-scene -- --screenshot /tmp/p0.png
```

Tests and binaries locate the decompiled repo root through `HWH_ROOT`
(defaults to the cargo workspace's grandparent layout).

## Dependency policy

`hwh-assets` (and later `hwh-hhi`, `hwh-logic`, `hwh-tts` trait) are
dependency-free; only `hwh-app` takes `winit`/`softbuffer` (root
`PLAN.md` §Architecture). No PRNG, no wall-clock in gameplay paths
(`PLAN.md:25-31`); the 30 Hz pump is the `FUN_1098_015b` WM_TIMER analogue.
