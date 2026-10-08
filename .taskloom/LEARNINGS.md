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

## 2026-10-08 — shot-op placement decode: THREE readings measured worse (reverted ×3)

- FUN_1148_24cb (seg 1148) IS the PlaceAt processor: its verbatim error
  strings name position/orientation/pose/mood/onstage-offstage; the char
  object stores position at +0x28/+0x2a. So the 21-field shot op very
  likely carries per-slot placements.
- But THREE readings all measured worse than the no-placement baseline
  (54.2436): 6-field groups after head (57.50), same starting idx 7
  (57.50), count-prefixed 3×6 (slot,x,y,pose,mood,on) (57.97). All
  reverted. Unknowns: the coordinate SPACE (view 502x252? scene 500x250?
  640x480 screen? — each tried value lands actors off the video bboxes),
  and whether x/y are walk TARGETS rather than positions.
- Next approach (not guesswork): trace the seg-1148/11c0 call chain
  (FUN_10e8_11aa, FUN_1148_1829, FUN_1158_025c) for the coordinate
  transform, OR capture an interactive original session where a
  character walks in (place live). Do NOT try a 4th coordinate guess.

## 2026-10-08 — Ghidra stack-push constants = source __LINE__ (decoding key)

- The bare u16 constants pushed at stack slots in every wrapper
  (0x24dd, 0x1f6, 0x513, 0xf3d, 0x386…) are the C++ exception/
  assert frame's __LINE__ values, NOT data. Two consequences:
  1) Any "interesting constant" seen as a stack push is a line number —
     do not chase it as engine data (the 0x1f6=502 false lead).
  2) The (file-string, line-number) pairs identify WHICH source file a
     function came from — the adjacent string refs (despite prologue
     noise) name the .cpp, and the pushed line localizes the throw.
     Use them to group wrappers by source file when tracing.
- Seg 10a0 in HH16 (as Ghidra split it) = window/menu plumbing +
  one mis-split 24K-line "function" (boundary artifact) — the sprite
  draw/scale path is elsewhere (likely behind the sprite vtable;
  FUN_10a8_03b1 'ActivateSprite__non_text_sprite' region is the better
  entry point for slice 13).

## 2026-10-08 — annotation mislabels caught by raw reads (running list)

- src/sprite/actor_manager.cpp labels that did NOT survive raw
  verification: FUN_10c0_02d8 'get screen coordinates' (actually a
  destructor-style wrapper); FUN_10b8_0f0e 'deserialize' (actually
  RefArray indexed getter: bounds-check vs count@+4, return elem[i]
  from base@+8, stride 4); FUN_1018_0ded 'render' (actually actor SETUP, ledger row also stale); FUN_1020_0aa1 'defaultSettingTkn' (actually RefArray REMOVE-AT — the string names the caller's context): expression-init → pose-array loop → sprite fetch → voice).
  RULE: annotations are hints; the raw + error strings are the spec
  (consistent with the seg-1068 finding).

## 2026-10-08 — zsh: unquoted $ARGS in probe loops doesn't word-split
- `ARGS="--force-body 5:20"; cmd $ARGS` passes ONE argument in zsh →
  flags silently ignored, probe returns the unforced baseline. Use
  literal flags, ${=ARGS}, or a run() function with "$@".
