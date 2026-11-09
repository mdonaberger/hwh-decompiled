# Readout — VIS-5 (bioclass off-palette caption ink: adjudicated CARRIED — the ink is session state, not play data)

## Summary

Adjudicated the bioclass "olive caption ink ≈ (157,170,68)" against every
candidate the ticket listed, and it died on a measurement the byte audit
could never make: **the same play draws two different caption inks in two
golden sessions**. `bioclass-vm-capture` (2 fps, 1280×768) draws its
captions sage — pixel-identical to the demo session's ink on the same
capture chain — while `original-bioclass` (30 fps, 1308×978) draws olive.
A per-play law (any .hhi field, op arm, per-play palette patch, or
style→ink map) cannot produce that; a per-SESSION property (the 30 fps
capture's rendition environment) does. The port's `CAPTION_SLOT = 61` is
verified byte-exact against the VM-capture family every full-res head
table measures. No port change landed (a fix would fit capture pixels —
forbidden); VIS-5 closes **CARRIED** with the ruled-out set extended by
the two-session proof and four new byte scans.

## Evidence

### 1. The two-session measurement (the decisive fact)

Caption ink medians over the glyph band (golden coords rows 390..418 ×
cols 376..896 on the 1280×768 sessions = port rows 306..334; luma > 140,
green-yellow hue filter; `tools/vis5_ink_pixel_probe.py`, sips→BMP decode):

| session (play) | caption ink median | title ink median | chain |
|---|---|---|---|
| demo-vm-capture (demo.hhi) | **(212,217,144)** (n=397/frame, 2 frames) | (233,211,118) hue-filtered | VM 1280×768 |
| bioclass-vm-capture (bioclass.hhi) | **(213,217,145)** (n=795/frame, 8 frames, ink-ON timeline f00041..f00113) | — (no title during playback) | VM 1280×768 |
| original-bioclass (bioclass.hhi) | **(159,172,70)** (n=2628/frame; uniform across the whole play: p00531..p01881, mode (156,172,52)) | (204,183,57) from the play-open poster frames p00036..p00356 | 30 fps 1308×978 |

- The two VM sessions' caption inks agree **L1 1** across two DIFFERENT
  plays; the demo ink source is palette byte law [61] (203,217,163)
  (VIS-3 §1), so bioclass draws the demo ink on this chain. The port's
  bioclass render at HEAD emits exactly (203,217,163) in the band (8,613
  ink px, zero other bright colors — PNG-decoded `port/target/
  gd-p6-bioclass` frames).
- original-bioclass draws olive uniformly (11 probe frames spanning the
  play, median spread ±1). Its per-channel delta vs sage is (+R −44,
  +G −45, **B −94**) — no encode chain moves one channel −94 while two
  hold; this is a different source color, not smear.
- On that same 30 fps chain the TITLE ink also sits far from its
  palette-exact source (measured (204,183,57) vs [53] (217,231,65), L1
  69) — the whole session's rendition is shifted vs the VM family. The
  caption and title shifts differ (L1 184 vs 69), so the olive is not
  the title ink drawn in the caption band either ("title-band draw
  path" candidate: measured apart on the same chain — ruled out).

### 2. The byte hunt (candidates 1–3 of the ticket + the ticket brief's additions)

- **Second CLUT / pltt ids beyond 999**: full resource-map inventory of
  all 18 `iso_extract` files (`tools/vis5_ink_scan.py`): color resources
  are ONLY `clut 999` + `pltt 999` in ACTORS1-4, MAIN, SCENES2, UNMAIN
  (plus window `actb/wctb/cctb/dctb/ictb/mctb` UI tables in
  ENGINE/HOLLYWD — dialog/control chrome, no text ink). Every clut/pltt
  999 is entry-for-entry identical (VIS-3 §1 stands).
- **MAIN16/HH16 initialized data / per-play ink table**: scanned
  MAIN16.DLL, HH16.EXE, UNMAIN16.DLL, UNLOCK.EXE for BOTH ink values —
  sage (203,217,163) AND the olive band — under eight encodings (u8
  RGB/BGR, PALETTEENTRY+flags, RGBQUAD, Mac RGBColor ×257 big-endian,
  Mac RGBColor low-byte u16, 565/555 packed) at every alignment
  (`tools/vis5_ink_binary_scan.py`): **neither ink value exists in any
  binary** (only packed-halfword false positives inside x86 opcodes).
  The demo ink's absence is itself evidence: the engine draws captions
  by palette INDEX (61), never by RGB constant — an RGB-carrying
  per-play table would have to exist to explain olive and does not.
- **Per-play palette patch (op arm)**: killed by measurement, before
  bytes — a runtime patch keyed to the play would recolor BOTH sessions
  of bioclass; it does not (§1).
- **op-9 style byte**: the same play file carries the same single op-9
  (style 4) in both sessions; its caption ink differs. Style→ink maps
  are per-play-state and die with the two-session proof (also the op-9
  style arms the TITLE surface, whose ink is yellow in all measured
  sessions).
- **.hhi fields**: header fields differ only in total_length/chunk_
  length (data layout counts); Map slots are start/len/charId/slotType;
  SCNE records are fully consumed by the decoded layout (no free word;
  `hwh-assets/src/scene.rs` pins 52/52 records). VIS-3's negative scan
  stands.
- **TextEngine color path**: the seg-1138 band's color accessor
  (`FUN_1138_0c72`, census "set text color") reads a RECORD FIELD
  (`*(thing + 100)`) and returns it — a value lookup, not an RGB
  constant; relocation xref sweep (`tools/vis5_text_xref2.py`) shows the
  Font band has no direct callers (virtual dispatch through the engine
  API vtable), so no per-call-site ink constants exist to find. Consistent
  with index-law drawing; the olive's divergence is upstream of MAIN16
  (Mac-side device/palette state the Win16 decomp never models).

### 3. Disposition

- The port keeps `CAPTION_SLOT = 61`. Verified: port bioclass band =
  exactly (203,217,163); golden bioclass-vm band = (213,217,145) =
  the demo-vm measurement (L1 1) = the same sage under this chain's
  smear (demo caption smear vs source: (+9,0,−19) — the same vector
  bioclass-vm shows).
- The olive lives only in the `original-bioclass` 30 fps chain — the
  frozen 250×125 baseline (pin 8.5206) whose caption-band contribution
  already absorbs it. No VM-chain head table is affected (bioclass-vm
  at HEAD re-measured this round: 392 pairs mean **7.8938**, vs the
  pre-PARITY-4 head 7.8935 — the caption band was never a driver).
- Parked as **VM-CAPTURE**: if the original-bioclass machine's display
  configuration (device palette / app preferences build) is ever
  captured, the olive's byte source can be cited from THAT machine's
  state; it is not derivable from the repo.

## Files changed

- `port/docs/readouts/VIS-5.md` (this file) — new.
- `tools/vis5_ink_pixel_probe.py` — new (two-session ink measurement,
  smear correction).
- `tools/vis5_ink_scan.py` — new (RF resource inventory + ink-triple scan).
- `tools/vis5_ink_binary_scan.py` — new (engine-binary constant scan, 8 encodings).
- `tools/vis5_text_xref2.py` — new (MAIN16 text-band relocation xref).
- `golden/baselines/bioclass-vm.perframe.head4.{txt,json}` — NEW head
  table (this round's HEAD re-measure; prior head records untouched).
- No port source, test, or asset changed — the byte law already matched
  the port, and landing the olive would have been capture-fitting.

## Issues / risks

- The original-bioclass session's exact rendition environment (display
  depth, QuickDraw device palette, app build/prefs) is undocumented in
  the repo; the mechanism attribution for the olive is [INFERENCE]
  beyond the byte-proven negatives (no second clut, no RGB constant, no
  per-play carrier) and the pixel-proven per-session-ness.
- VIS-3's earlier framing ("per-play ink") is superseded by this
  readout: the ink is per-SESSION; the port is not "structurally wrong
  for every non-demo play" — it is exactly right for the VM-capture
  family.

## Handoff

- VIS-5 closed CARRIED (no code). The finding feeds PARITY-6's
  decomposition: the caption-ink share of the VM-chain floor is ~0
  (port ink = golden ink on these chains), so the floor splits into
  tone/detail/chrome shares only.
- If a future lane captures the original-bioclass machine's palette
  state, reopen with that artifact; nothing else can cite the olive.

## Suggested decision

accept — close VIS-5 CARRIED with the extended ruled-out set (two-session
pixel proof + eight-encoding binary scan + full RF color inventory);
park the olive as VM-CAPTURE; no port change.
