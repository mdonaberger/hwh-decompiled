# LEARNINGS.md — durable lessons

(Write the moment a lesson is learned; anything that took >1 attempt. Seed from
tickets/STATUS.md "Environment findings" + memory.)

## 2026-10-08 — seg 1068/10c0 raw decomp is MIS-RECOVERED (ticket 015 re-scope)

- `FUN_1068_0290` ("advance frame" per the src/ annotation) is balanced-tree
  node splice code: parent +0x8, children +0x10/+0x14, color byte +0x18, key
  +0x19, subtree sums +0x1d/+0x21 (summed across children during the split).
  Seg 1068 is a 2-3/RB container, not per-record animation machinery.
- `s_AnimateIdle_____a_>things__1150_114b + 5` is the FIRST argument of the
  stack-check prologue (`FUN_1000_41cb`) in EVERY function of HH16 — a Ghidra
  artifact, not a per-function debug string. Any annotation built on
  "function N references string S" must re-verify the reference is a real
  call argument, not prologue debris.
- The `s_No_room_for_animation_record` references (hh16_raw.c 6850/6983/
  7009/7458/7905/14837) are stack-garbage pushes: 7905 sits in a qwave sound
  callback; 14837 builds a string-pointer table. No enforceable pool check
  is recoverable — pool size is a DOCUMENTED CHOICE (64, non-limiting), and
  the verbatim error string is what gets pinned by test.
- `FUN_1068_3cdd` ("deserialize") is contaminated with SV* speech strings;
  `FUN_10c0_08a0` ("movement" per its neighborhood) reads prefs.ini; the
  ticket-cited `FUN_10c0_0667` does not exist (real neighbors 0657/068d are
  flag toggles). The seg-10c0/1068 per-function maps in `src/engine/*.cpp`
  inherit these errors — treat those claims as UNVERIFIED for these segments.

## 2026-10-08 — the BioClass recording has NO visible actor motion

- Frame-diffing all 3691 original-bioclass frames: only 10 motion bursts,
  one at the opening (frames 30-33) and small ones at 1394-2060 which are
  caption changes + speaking mouths (y[675,702] band + mouth boxes). The
  op-3/op-15 ticks (463→frame ~859, 590→~986, 685→~1081, 1231, 1358, 1453)
  produce ZERO visible change.
- Reading: in this play, every animate/move-to pair resolves to the op-3
  endpoint (op-15 delta + op-3 absolute land the same tick), so the walk is
  never visible; the classroom kids are BAKED into bg600 (frame 1393 shows
  the full cast inside the background image; only mouths/captions change).
- Consequence: (a) snap placement IS the oracle-consistent behavior;
  (b) walk-cycle frame selection/rate has NO on-disk oracle — unpinned
  until a demo.hhi capture exists (the demo-original/ session dir is EMPTY);
  (c) the bioclass goldendiff residual is NOT walks: it is Susan's sprite
  family/idle-frame correctness, the dither/blur floor (~28.6), and the
  caption marquee anchor.

## Environment quirks

- QEMU mac99: no screamer; usb-audio works but freezes every audio backend in
  GUI captures — final config runs with NO audio device; guest audio via
  `wavcapture <audiodev> <file>`.
- GUI/VM automation timeboxes out: Energy Saver sleep, ADB delta scaling, QMP
  one-client contention. The user records video; we process artifacts.
- Im08 masks: QuickDraw region data without the 10-byte header; all-LE u16
  scanline spans `[y][x1 x2]…[0x7FFF]`; empty = c2_size 0. Actor c2 masks
  (e.g. 9102) LACK scanline sentinels — parsing them as regions clips to zero
  pixels; blit_masked mask-clip stays disabled (index-255 transparency is
  byte-exact vs the dumper) until the region format variant is RE'd.
- Video-pixel diff floors: h264 2x blur + source dither bottom out per-pixel
  metrics; blur-close test closes ~11 MAE of the 39.6. Exactness lives in
  decoder-vs-dumper byte tests; the video is the behavioral oracle.
- goldendiff without preconverted BMPs spawns sips per jpg (~0.2s each —
  1689 frames ≈ 6 min). Preconvert both sessions to 250x125 BMPs first.
