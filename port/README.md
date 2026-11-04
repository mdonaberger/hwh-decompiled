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
│   ├── rustvoicetts/        # RustVoiceTTS — the SVTTS playground GUI (bin
│   │                        #   rustvoicetts): text box + Speak/Stop driving
│   │                        #   hwh_tts::sv::SvEngine through cpal (one
│   │                        #   utterance at a time), the 20 Win16
│   │                        #   personalities, the Hollywood High cast row
│   │                        #   (demo.hhi voiceType → SVSETPERSONALITY row:
│   │                        #   Narrator 2/Gary 7/Lilly 11/Matt 5/Dr X 18),
│   │                        #   rate/pitch sliders through the MIT param
│   │                        #   model (rate 20..500 nat 150, pitch
│   │                        #   10..2000), waveform+spectrum painter, Save
│   │                        #   WAV, --nogui smoke gate. GUI/audio deps
│   │                        #   (eframe + cpal) confined to this manifest.
│   └── hwh-app/             # P0 window demo (bin hwh-scene). Window/audio
│                            #   deps (winit + softbuffer) — rustvoicetts
│                            #   is the second GUI/audio consumer (eframe +
│                            #   cpal).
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

## The SVTTS surface (`hwh-tts`)

The Win16 SoftVoice engine contract, reconstructed as data + protocol —
the drop-in specification any voice engine satisfies. Built 2026-11-01
(org run 20261101-1852, lane L5; readout:
`.omc/org/20261101-1852/readouts/L5-task-svtts-surface.md`).

**Grounded in the real binaries** (repo-root `svtts.dll` + `svtran.dll`,
read-only NE analysis; every row cited in the crate):

- svtts.dll: 30 entry-table ordinals; 27 SV* names from its non-resident
  name table (SVNARRATE=2 … SVTTS=28), resident WEP/___EXPORTEDSTUB/
  NARRATORWNDPROC. Provenance: "SoftVoice TTS evaluation system for use
  by CREATIVE LABS", version stamp "Theatrix Interactive / October 21,
  1995" — an evaluation build delivered to the game's own developer.
- svtran.dll: SVTEXTTOPHON=2 + SVLOAD/UNLOADUSERDICTIONARY=3/4.
- HH16.EXE seg 1150 @0x740de: the 17 decorated names the game resolves
  (`SVOpenSpeech@20` … `SVSetF0Style@8`). PLAN's "+5 unnamed" were SIX
  (SVAbort@4, SVPause@4, SVResume@4, SVSetF0Range@8, SVSetAVBias@8,
  SVSetF0Style@8) — all named; SVTextToPhon@24 is SVTRAN's, not SVTTS'.
- The voice model: 20 personality records (72 B each, svtts.dll
  0x16380), names `Male` … `Choir Boy`, 35 parameter words each — carried
  verbatim (golden-diffed against the binary in tests).
- [VERIFY] markers stay honest: personality-word semantics, the vt 1–10 →
  personality mapping, SVTIMERCALLBACK/SVWARP/SVTTS call sites.

**Version delta (binding-relevant)**: HH16 resolves DECORATED names;
the root DLLs export UNDECORATED ones with smaller argument footprints
(setters `retf 4` vs the game's `@8`; OpenSpeech/Narrate `retf 16` vs
`@20`). Win16 `GetProcAddress` matches exactly (no `@nn` stripping), so
a faithful DLL clone must export the decorated names; a protocol engine
(below) ignores the question entirely.

**How an engine slots in** (`svtts-proto --exports` prints the table):

- *protocol engines* (macOS `say`, Lej77 windows-text-to-speech, piper…):
  speak `voice=<v>\nvt=<n>\ntext=<...>\n` on stdin, answer
  `duration_ticks=<n>\nwav_len=<m>\n` + m bytes of canonical PCM WAV on
  stdout (`hwh_tts::protocol`). `port/crates/hwh-tts/src/bin/svtts-proto.rs`
  is a working reference (honest silence — it proves the protocol, not
  the voice).
- *a real DLL clone*: implement the 30 ordinals of `surface.rs`'s
  `SVTTS_EXPORTS` (+ svtran's 5), decorated names per
  `GAME_RESOLVE_ORDER`.
- durations obey the tick law `floor(frames × 30 / rate)`
  (`hwh_tts::duration`); cache keys are `sha256(text|voice)`
  (`hwh_tts::protocol::cache_key`, matches the `<target>/tts-cache/`
  layout).

```sh
cargo test -p hwh-tts --release              # surface/voice/protocol/duration gates
cargo run -p hwh-tts --release --bin svtts-proto -- --self-check
cargo run -p hwh-tts --release --bin svtts-proto -- --exports   # the export table
```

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
cargo run -p rustvoicetts --release                         # RustVoiceTTS playground GUI
cargo run -p rustvoicetts --release -- --nogui "Hello, is this Lilly? This is Gary."  # headless smoke gate
```

Tests and binaries locate the decompiled repo root through `HWH_ROOT`
(defaults to the cargo workspace's grandparent layout).

## Dependency policy

`hwh-assets` (and later `hwh-hhi`, `hwh-logic`, `hwh-tts` trait) are
dependency-free; only `hwh-app` takes `winit`/`softbuffer`, and
`rustvoicetts` takes `eframe` (the reserved GUI-tier dep) + `cpal` (root
`PLAN.md` §Architecture). No PRNG, no wall-clock in gameplay paths
(`PLAN.md:25-31`); the 30 Hz pump is the `FUN_1098_015b` WM_TIMER analogue.
