# ENGINE-EVENTS-RIG — the round-113 dump regeneration (the 20261104 rig resurrected)

## What was blocked

Four ignored `hwh-tts` tests read the REAL engine's fn+0x08 event tables
from `/tmp/b7/engine_events_p{pid:02}_{word}.bin` — evidence dumped by the
20261104-2119 rig (`/tmp/b7/dump_events.py`, volatile, swept with `/tmp`).
Round 112 adjudicated them "prerequisite-failed (dump files absent)". A
fifth (`engine::tests::mix_trace_dump`) was mis-adjudicated: it needs NO
engine evidence, only a `/tmp/census/` parent for its own output — a
swept-dir casualty, fixed this round (`create_dir_all` before the write).

## The environment (round 109's blocker, resolved)

Round 109 dismissed the wine lane on a ">120 s hello.exe hang". That was
not a hang: wine prefix creation takes ~110 s (CrossOver `wineboot -i`
rc=0 in 109.31 s; the Gcenx build likewise), and each process launch
pays ~50-60 s (wineserver boot under Rosetta — `oahd` present). The rig
keeps ONE host process alive across all utterances (the host's own
loopback protocol already works that way) and finishes 100 utterances in
~2 min once up. CrossOver's `winedbg` is a PE (launch via `wineloader`);
the Gcenx tarball's is a Mach-O unix binary (spawn directly) — the tool
handles both.

## The rig (in-tree: `port/tools/dump_engine_events.py`)

Reproduces the 2119 rig's mechanism exactly
(`tests/fixtures/engine-captures/peak-census/engine_capture.py`):

| step | law (source) |
|---|---|
| launch | `winedbg svwebspeak-host.exe --address … --dir … --rate 11025 --bits 16` |
| engine params | `param(4, pid)`, `param(6, 1)` — the 2119 rig's personality + English |
| breakpoint | `set $CanDeferOnBPByAddr=1; break *0x1C0063A3` (SVctl32 utterance-init; fires exactly ONCE per utterance — verified by a hit-2 probe that never stops) |
| table | `EBX → ctx=dump(EBX,0x140); table=*(_<ctx+0xFA>)` |
| extent/trim | dump `0x3000` (superset of every 5-word extent; the 2119 formula `0x20*(4+Σring frames)+8` ≈ 0x7C8-0x1400), trim at first `FF FF FF` rounded DOWN to 0x20 |
| ordering | dump at the stopped bp → **continue** → collect PCM (PCM cannot stream while the engine is stopped; the 2119 rig's `utt_dumps → cont` order) |

Two simplifications vs 2119, both evidence-neutral for this corpus
(documented in the tool header): the ring walk exists only to size the
dump (fixed-size read instead), and ring/arena/PCM side dumps are dropped
(the suite reads none of them). PCM is still collected per utterance and
**validated against the frozen `svref/svwin/manifest.json` lengths** — a
mismatch fails the run.

## THE WINE-BUILD LAW (found chasing a 9/9 hash mismatch)

The first full run (CrossOver wine) rendered every LAW field byte-exact
but hashed differently on all 9 vendored overlaps: exactly 3 bytes per
record, at `+0x1c/+0x1e/+0x1f` — the `w1c`/`w1e` words. The port's own
fn08 law decodes why (`fn08.rs:372-387,2523-2532`): **fn08 never writes
w1c/w1e** — they are uninitialized stack bytes that carried the
allocator's extent (`0x20·(4+Σ)+8`, w1c=0) in the 20261104 rig's
process context. Their content depends on the WINE BUILD's stack usage:

| build | w1c | w1e (hello) | vs vendored |
|---|---|---|---|
| Gcenx wine-stable 11.0 (the pinned tarball) | 0x0000 | 0x0f08 | byte-exact 9/9 |
| CrossOver wine (current) | 0x003b | 0x09c0 | 3 bytes/record differ |

Ruled out: session order (first utterance of a session identical), the
param writes (param-free first utterance identical), bp-hit timing (one
hit per utterance). The pinned tarball
(`wine-stable-11.0_1-osx64.tar.xz`, sha256 `b50dc50e…` — URL in
`engine-captures/PROVENANCE.md`) was re-downloaded, sha256-matched,
extracted to `/tmp/b5` per the provenance recipe, and the rig re-run:
**byte-exact**. The tool defaults to the pinned build (prefix `~/.wb5`)
and warns when falling back to CrossOver (prefix `~/.wprobe`).

## The regeneration (2026-11-09, this session)

```
p00 cafe    (Male):       114 events, pcm 13726 ok   … 100/100 utterances
p19 banana  (Choir Boy): 164 events, pcm 38078 ok      "done: 100 ok, 0 mismatch"
```

All **100 dumps** (pid 0..19 × {cafe, cabana, hello, fox, banana}), every
one PCM-length-identical to the frozen manifest, under the pinned Gcenx
wine. **9/9 tables overlapping the vendored set are sha256-identical**
(`engine-captures/PROVENANCE.md`'s gate-consumed list). Frozen in-tree:
`engine-captures/events-b7/*.bin` (100 files, 472 K). The tests still
read `/tmp/b7` (their convention); after a `/tmp` sweep either re-run the
tool (~2 min) or copy the frozen fixtures back.

## The restored diagnostics (the four tests, green again)

- `engine_table_through_port_ctl_matches_reference` (p00, default env):
  the port renders the ENGINE's own tables at **0.74-0.77× of the
  reference RMS** (banana 1746 vs 2277, hello 1857 vs 2711, cafe 1165 vs
  1559, cabana 1808 vs 2366, fox 1420 vs 1953), `maxd` 0-360, `wraps 0`
  — the consumption-side (sample-stage DSP) residual, now measurable
  again. The L1/L2 emission-side split work continues from these
  numbers.
- `personality_emission_vs_engine_table` (p19 hello), `frame_trace`
  (p03 banana), `engine_table_sample_bisect` (p00 banana): all execute
  their full probe paths against real engine tables.
- `mix_trace_dump`: green via the parent-dir fix (no evidence needed).

`cargo test -p hwh-tts --release --lib -- --ignored`:
**12 passed / 0 failed** (was 7/5 at round 112).

## The fail-fast mask (found while re-running the ignored suite)

Round 112's `cargo test -- --ignored` ran with cargo's default fail-fast:
it stopped at the failing hwh-tts lib binary and never reached
`tests/silence_capture_gate.rs`. The complete `--no-fail-fast` census
surfaced two latent rows, both fixed this round:

1. **An `ignore`-fenced doctest** (`sv/engine.rs:26` — the future
   hwh-app bridge snippet). Rustdoc runs ```` ```ignore ```` doctests
   under `--ignored`; this one can never compile in-scope (references
   `hwh_app`, not a dependency of hwh-tts). Fence reclassified to
   ```` ```text ```` — illustrative prose, not a test.
2. **A malformed staged literal** in `seal_arena_matches_capture`
   (staged-red by its own `#[ignore = "..."]` reason): the `d8` row
   expected 33 hex chars for a 16-byte slice — the capture row's 17th
   leak byte (`0xf4`) had been pasted into `[..n]`. Could never pass
   even when the stage-D law lands. Literal corrected to 32 chars.

The seal gate itself stays staged-red by design (its ignore reason names
the missing stage-D-exit capture); the remaining cc/d0/d4 divergence is
unimplemented law, not a regression — the port's rows beyond slot 3 await
that capture. The dumps this rig regenerates are exactly the evidence
class that lane needs (bp captures at other sites now cost ~1 s each).

## Voices note

The rig speaks personality indices 0..19 in the host's numbering; the
manifest cross-check pins them to the frozen reference names (p00 Male …
p19 Choir Boy), the same order as `PRESETS_WIN16` and the svref WAVs.
