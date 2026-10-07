# Ticket 003 — Golden diff tool (goldendiff)

- **Phase:** 0 — Foundation
- **Depends on:** 001 (workspace); useful from 002 onward
- **Creates:** `recomp/tools/goldendiff/`

## Background

The recomp's regression gate is "diff two capture sessions byte-for-byte". Console
projects have symbol-matching dashboards; ours is this tool. It must be fast (10k+ frames),
deterministic, and report the **first divergence tick** plus a per-category summary.

## Tasks

- [ ] Implement `goldendiff` (Rust bin, std-only): `goldendiff <sessionA> <sessionB> [--out report.md]`
      comparing:
  1. **Frames**: decode each PNG as indexed buffer, byte-compare; ignore nothing.
  2. **Audio**: PCM sample compare; report first differing sample offset (ms) and a
     10 ms-tolerance optional mode (`--audio-tolerance-ms`) for future TTS-related slack —
     default is exact.
  3. **Events**: line-by-line JSON compare (exact).
- [ ] Report: pass/fail per category, first divergence (frame #, tick, pixel location,
      palette indices expected vs got), and a divergence histogram over time.
- [ ] Emit divergent frame pairs as side-by-side PNGs (`report/frames/NNNNNN-a.png|b.png`)
      for eyeballing.
- [ ] Unit tests: identical sessions pass; a single flipped pixel in one frame is caught
      with correct first-divergence reporting; a truncated frame sequence is caught.

## Acceptance criteria

1. `cargo test -p goldendiff` passes.
2. Diffing ticket 002's two identical sessions exits 0 with an all-pass report.
3. A deliberately corrupted copy (flip one pixel in any frame) exits nonzero and names
   the frame + coordinates.

## Verification (for checker)

```bash
cd recomp && cargo test -p goldendiff
./target/debug/goldendiff ../golden/demo-hhi-win98 ../golden/demo-hhi-win98-run2
# then: cp -r golden/demo-hhi-win98 /tmp/mut && (flip a pixel) && re-run expecting failure
```

## Checker notes

Confirm the tool compares **indexed palette entries**, not RGB (two different palettes
rendering identical RGB must still fail — palette is part of the match). Confirm exact
audio compare is the default. No fuzzy-matching escape hatches beyond the explicit
`--audio-tolerance-ms` flag.
