# PROGRESS.md — per-function porting ledger

::> **PROGRESS: 100.0% landed** (70/70 ledger rows `matched|ported|no-op`;
:> 72/72 of all table rows — wave-61 gate recount: the two 10d0 rows
:> (18b2/1968) flip matched→ported (the wave-61 1:1 asm-exact quartet
:> landing retires the semantic models' popup roles — the models stay
:> for their playback consumers); the two 1018 wrapper-band rows sit
:> outside the `FUN_`/`—` denominator and are both `ported`.
:> Breakdown: matched 19 · ported 48 · no-op 3 · porting 0 · todo 0 ·
:> deferred 0.
:> Recount rule (standing): this header is recomputed after every gate turn
:> from the main ledger table only (`^| FUN_` / `^| — ` rows, column-5
:> status). Last recount 2026-10-19 (wave-61 gate turn): 70 rows, statuses
:> exactly {matched 19, ported 48, no-op 3} — the delta vs the wave-56
:> recount {21, 46, 3} is the two 10d0 flips. Prior recount 2026-10-19
:> (wave-56 gate turn): 70 rows {21,46,3} (the title-channel row). Prior
:> recount 2026-10-16 (wave-13 gate turn): 69 rows.
:> Scope beyond the ledger: the decomp-function census is CLOSED — all
:> 1,957 decomp-defined ids are referenced in Rust (coverage waves 28-34),
:> plus ~508 Ghidra-unemitted asm-only bodies ported per
:> `docs/unemitted-inventory.md`. The 72-row table (70 `FUN_`/`—` ledger
:> rows + the 2 wrapper-band rows) tracks functions with a
:> decoded *engine surface*; the id census is the wider static-porting
:> denominator. Report both, never one alone.
:::> Verification state: `cargo +stable test --workspace` green (35 suites
:::> 1807/0 — chain 1767→1779→1795→1799→1806→1807 (w61-audit diff-verified
:::> through 1806; wave 63 adds the scanf signed-marker test net +1,
:::> parent-measured); 0 ignored since wave 35. Wave 63's five-gate sweep:
:::> GATE-BYTE-IDENTICAL ×5 (target/w63-verify/) — the wave's landings
:::> (warning adjudication, the __scan_real sign fix, the 1060_023e frame
:::> fix) moved zero rendered bytes.
:> Frozen golden gates (mean MAE; bioclass is the <20 hard gate,
:> 0/1689 > 20; demo 181/181 < 20; philned keeps 2 capture-floor rows
:> @ticks 5/20):
:> bioclass 8.5206 @1689 · demo **3.4342** @181 · 005 **5.0950** @281 ·
:> philned **4.8723** @506 · jjfood **7.8665** @435 (wave-58: THE SHADOW
:> PASS LIVES + the seg-1000 scan engine — the text layer's transparent
:> index 255 IS palette black, so the shadow stamp died at composite
:> d=0-unique; the never-255 resolution law + measured per-play shadow
:> rows landed, 005 −0.0084 / philned −0.0012 / demo −0.0008, all three
:> realized exactly as the offline what-if predicted, 45 improve / 0
:> worsen; FUN_1000_1f52 (the 0x518 scan engine) ported asm-exact with
:> 14 tests. Wave-57: THE GAP
:> POCKET + CARVE V2 — the fam-0 gap sentinel lands the sfx pocket's 6
:> rows (−0.4185 each, 0 worsen) and the sips-exact atlas re-carve
:> collects +0.0715 more (philned −0.0458, 005 −0.0242, demo −0.0015 —
:> all three realized to the 4th decimal of the offline prediction); the
:> jjfood title-card unclosure was A/B'd and REVERTED (painting [6,126)
:> worsened 7 rows +0.12 — the h264 ink-density class); bioclass
:> byte-identical throughout, independently re-audited (w57-audit).
:> Wave-56: THE TITLE
:> LANE — the harvested 40-glyph atlas + the runtime card renderer +
:> the placement/hold laws + measured onset/clear rows; 005 −0.1453
:> (25 improve / 0 worsen), demo −0.0098, philned −0.0142, jjfood
:> byte-holds by the beat-at-op-fire law (the port's v100 immediate
:> pacing collapses its card window — the measured_fire_page lane
:> unlocks it); bioclass byte-identical throughout. Wave-55: THE JJ FAM-PIN
:> ROWS (98/0) + the philned opening mouth rows (68/0). Wave-54: OP-14 VISIBILITY
:> (the fade zone = Ned's stage exit, a wave-19 doctrine corrected;
:> philned −0.09) + THE T0 HOIST (demo's opening cluster fires at tick
:> 0, −0.2886, the 2 rows heal). Wave-53: THE SPAN ARMS +
:> EXIT RIDES — the fam_arms extension twin-first (philned −0.1931,
:> 63/0); the ExitRideStream (demo −0.0224, jjfood −0.0030; the probe
:> gate caught the spec's jjfood park-hold rows as anchor illusions).
:> Wave-52: THE WALK DEFERS +
:> PHONE FACE — the philned two-phase walk rows (c4 spread, c1 hold) +
:> the park-art pieces + Lucille's anchor +442; the 90-row face stream
:> (65 frames → 0). Wave-51: FOX SPEC B +
:> BAND-B — the twin facing rows + the finale-gated fam_arms plumbing +
:> the latch start-leg promote (philned −0.633, the SPEC B envelope
:> realized); the delivery fam3 band + visemes (jjfood −0.0247);
:> controls byte-identical at every step. Wave-50: DEMO FINISHED —
:> the draw-then-hide pump deferral (generic, four pins byte-exact) +
:> the phone-scene data carry (the gate caught couch3's t2912 flip);
:> demo −0.5730, 113 improve / 0 worsen. Wave-49: THE ACT PAGE-CLOCK
:> (acts fire at the preceding caption page completion, tail = min(LUT
:> last page end, synth end); jjfood −0.0418 with bioclass row-exact
:> 0/1689 — the hard gate never moved) + the fox cap/eyes overlay
:> (philned −0.0034). Wave-48: TIFFANIE'S COUNTER
:> STACK (jjfood −0.1801) + DEMO'S PRESENCE CARRY (demo −0.3741 — the
:> cel_states timelines + the eye stream + the ACTN write gate); the
:> three byte gates hold. Wave-47: THE RING EXTENT
:> LAW — the re-stamp fires only on boundary-crossing entrance
:> completions; demo recovered 4.7111, philned 5.9332, jjfood byte-proof;
:> PR-A reverted (demo +0.203 — the fg px derivation decode queued).
:> Wave-45: THE RING ORDER —
:> enter-at-top tail-append + slot-ASC restage re-stamp replaces the z
:> painter, jjfood −0.1494 (202 improve / 0 worsen), the overlap table
:> reproduced; the fox body-5 mouth carry, philned −0.0075; demo +0.0010
:> = the restage primitive's corpus-underdetermined 37 rows — kept, the
:> W45-RING-PRIMITIVE decode queued; bioclass/005 CMP_EXIT=0
:> parent-verified). Wave-44: THE OVERLAY
:> REMOVAL — the census falsifies the head-only mood overlay in both
:> plays; pose_family rides the whole-body family tier under the landed
:> record/facing laws; jjfood 9.4872 → 8.5787 = −0.9085, the project's
:> largest single-lane buy; bioclass/demo/005/philned byte-identical,
:> parent-verified). Wave-43: TALK-CEL TWIN/FAM —
:> twin = the facing record while speaking (never a speaking flag), fam
:> = the op-4 k+1 record re-read, play-keyed facing_data census carry;
:> jjfood −0.0572 (Chuck 6152→6102 park twin @0.999, JJ 675 −1.35) /
:> philned −0.0305; bioclass/demo/005 CMP_EXIT=0 parent-verified).
:> Wave-42: THE MOUTH LANDING —
:> the w41 selector law drawn via api+0x0c SET_CEL semantics with the G3
:> anchor law, class-cache holds, fam = op-4 k+1, and the play-keyed
:> census data-carry; jjfood −0.0567 / philned −0.0709, both past the
:> w41-ceiling expectation; bioclass/demo/005 CMP_EXIT=0 by construction
:> — the generic fallback built+A/B'd but UNWIRED per the hard byte
:> gate). Wave-41: OP-16 DEFERS TO SPEECH COMPLETION
:> golden-arbitrated by the w40 census (JJ mouth-locked 4971-5571 while
:> the port hid him at 4935); jjfood −0.0786, visibility fires at 5595 =
:> the speech completion; demo +0.0130 = the law's blast radius (both
:> hides at their paras' speech stops 4605/4830), demo-exit census check
:> queued wave-42; bioclass/005/philned CMP_EXIT=0 byte-identical.
:> Wave-39: RATELAND stage-1 — the per-voice speech-rate scale k20 1.254
:> / k23 0.897 on the window-clock act/state clock only. Wave-36: the
:> ACTN sfx ROUTE GUARD — `snd {id}` plays VERBATIM, NO ≥1500 band check
:> in code. Wave-34: WINDOW CLOCK. Baselines are engine-gated
:> (svtts-sidecar banner assert) and binary-sha-pinned in
:> golden/baselines/*.meta.json.

> Capture floor certified 2026-10-11: zero code-addressable video
> divergence (see the r1750 checkpoint below).

Mission, architecture, and the LIVE ROADMAP (post-wave-55, phasing the
owner rulings → data lanes → PR-B → editor lane → shell) live in
`PLAN.md`; the independent agent's mission report is
`recomp/report-2026-10-18.html` (wave-54-era snapshot — its two
spec-ready frontier rows landed as wave 55, and its title bound is
superseded by the w55 census); the golden-capture recipe in
`docs/golden-capture.md`; the dashboard is `progress.html` (parses this
file live; refresh its offline snapshot with `./update-progress-page.sh`).
The pre-rewrite per-lane addenda — full decomp cites, A/B receipts, judge
rulings — are preserved in this file's git history; what follows keeps
final-state laws, evidence anchors, and open items.

## Ledger conventions

- Columns: Ghidra address → binary/segment → decompiled function → Rust
  item → status. Statuses: `todo · porting · matched · deferred`, plus
  `no-op` = verified empty / CRT-internal / no engine surface. A row
  flips to `matched` when the port is verified against its decomp
  evidence per the owning ticket.
- Seed rows came from the annotated decompilations under `../src/`.
- **The main table must stay one contiguous block of `|` lines directly
  under the `| Address |` header.** `progress.html`'s parser treats the
  first row after any non-table line as a new (unrecognized) table and
  silently drops the rest of the block — the pre-rewrite file had
  sub-bullets inside the table and the live page undercounted as a result.
- `## Session addendum (...)` sections feed the dashboard's metric
  history charts; keep one checkpoint per landed metric move.

## How the port is verified

- **Goldendiff gate.** `tools/goldendiff` diffs a recomp render against
  the golden VM capture (`golden/` captures gitignored; the bioclass
  baseline files ARE tracked). bioclass (the shipped
  sample play) is the regression gate:
  `tools/goldendiff/baseline.sh <play>` (gate mode since 2026-10-16)
  re-renders with frozen flags (`--fps 30 --lut <durations.json> --bg 600
  --font golden/macos9/sessions/original-bioclass/font/font.bin`), diffs,
  and CMPs the fresh perframe against `golden/baselines/<play>.perframe.txt`
  — byte-identical or exit 1; `--freeze` re-baselines per the re-freeze law.
- **v2 metric.** Crop golden `16,48,1296,964` → resample to recomp
  geometry → common 250×125 mean MAE over 1689 pairs; hard gate = every
  pair < 20. Corpus plays use `goldendiff --vm-manifest` with crop
  `316,84,957,539` (the content-rect law; see
  `tools/demo_registration_law.py` §5 for the built-in drift gate).
- **Frozen baselines** (wave-26/27 strikes — SUPERSEDED 2026-10-17 by
  the wave-32 arm-timing re-freeze; current pins in the header): bioclass
  **8.5219** @1689 (the op-1 act law; +0.0007 on 5 rows vs the 8.5212
  gate-turn pin — 3 laugh arm-timing rows = the measured_fire_page
  standing TODO, 1 row improved by the Faces-free cry cadence) ·
  philned **6.0825** @506 · jjfood **9.8677** @435 (both improved under
  the op-1/ACT + roster-6 park law and the wave-27 translate revert;
  refs target/w26/).
  demo **4.8437** @181 · 005 **7.5154** @281 (wave-27 re-strike after
  the reconciliation: the 8a99e8ab blit_frame translate split was
  FIRST-BAD by git bisect on the demo chain — its sprite-only index-0
  translate brightened the demo arcade's golden-DARK index-0 ceiling,
  28 rows at +33 = the whole 4.79→9.63 drift; the revert restores the
  UNIFORM translate law, bioclass provably indifferent (CMP_EXIT=0),
  demo/005 recover to the wave-36/37 law-backed residue). Baseline
  provenance (commit/date/flags/resampler) in `golden/baselines/*.meta.json`;
  perframe refs on disk.

- **Suite.** `cargo +stable test --workspace` — rustup stable only
  (homebrew rust 1.96 is dyld-broken against llvm 23). 34 suites; wave-29
  close measured 866/0, wave 34 hwh-host lib 1,210/0, wave 35 executed
  all 42 `ignored` tests against the binaries → 0 ignored since; the
  wave-14 close measured 1688/0 (lib 1,427/0) on `49496a2c`; wave-28
grew the suite to 1698/0 (lib 1,458/0).
  Zero TODO/FIXME/unimplemented in crate sources. Concurrent renders
  need private `TMPDIR`s (span wavs collide).

## Ledger

| Address | Binary/seg | Function | Rust item | Status | Notes |
|---|---|---|---|---|---|
| FUN_1138_0363 | HH16.EXE 1138 | BC++ exception/typeinfo registry init (FEED-magic records; typeinfo table DAT_1150_4108/410a) — NOT RTL startup | — (CRT-internal; Rust has native EH) | no-op | Wave-9 decode: exactly 2 callers (entry@61 + duplicate FUN_1000_000c@140), both pre-INITTASK. No engine surface. |
| FUN_1000_011e | HH16.EXE 1000 | init-table walk (6-byte entries, min-priority ascending) | native recomp init (table decoded CRT-only) | no-op | Wave-9: init table DGROUP:0x4e68..0x4e98 (8×6B) + exit table ..0x4eb6; all 13 targets Borland CRT (stdio, WIN87EM, _setargv0, EH pair, stack probes) + 2 app static writes. Every engine init runs inside WinMain FUN_1110_05be → native init is byte-equivalent; the walk is not ported. |
| FUN_1030_0be4 | HH16.EXE 1030 | main window class `blt_db_window_class` | win16shell_hh16 (1:1 decomp port) | ported | 33t deleted the fabricated hwh-host::window scaffold; wave-26 ported the real body 1:1 (ShellRows, hwh-host/src/win16shell_hh16.rs). |
| FUN_1030_0ed2 | HH16.EXE 1030 | text-rope offset getter: obj+0x12 far-ptr null-check → FUN_1068_138a + *(int*)(obj+0x16) | hwh-host::rope (FUN_1030_0ed2) | ported | Wave-23 1:1 (hh16_raw.c:8585-8601): null node → 0, else 16-bit-wrapping walk + off; u16 AX return model. Editor-path infrastructure; unwired in playback (the binary never enters it there either). |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc | win16shell_hh16 (1:1 decomp port) | ported | 33t precedent (no window headless); wave-26 1:1 port (win16shell_hh16.rs). |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump | win16shell_hh16 (1:1 decomp port) | ported | 33t precedent; wave-26 1:1 port. |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick | hwh-host::clock | ported | Cadence ported (TICK_HZ=30 + Real carry adapter). Callback body = deferred rect-batch drain + palette-half reload (pending count *param_1+4, −1 sentinel; 8-byte rects 18554-18585; FUN_1120_1c90; `Too_many_rects_in_one_time_slice` cap, hh16_raw.c:18534-18616) — unwired Win16 surface per the 33n precedent. The "advances animation/movement" cover-doc gloss is embellishment; movement is the thing-VM (FUN_1020_1412). |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap) | hwh_assets::palette::realize | matched | Ported from the dumper palette.rs; fixture byte-exact (tests/fixtures/palette999_realized.bin). |
| FUN_10f0_1651 | HH16.EXE 10f0 | GPort copy-bits wrapper (7-arg forwarder → 15fc → 14fb) | hwh-host::framebuf (blit + present) | matched | Blit semantics land in the FUN_10f0_3e52 law with scaled variant FUN_1118_0c32 (hh16_raw.c:31959-31993); recomp blit_masked models both; the present is the final composited Frame — exercised by every goldendiff run. |
| FUN_10f0_3e52 | HH16.EXE 10f0 | blit dest builder: dest = viewobj_xy + cache[0x14]/[0x16] VERBATIM, dims = sprite dims (or subrect) — pure translation, no scaling | framebuf blit_masked + player placement | matched | hh16_raw.c:33546-71; mask = scan-span list, NOT a QD Region. Axis law: callee X←word@+0 is transposed by the QD-Point y-first caller → net ΔX=word@+2, ΔY=word@+0 (ACTORS4.RF BE bytes as physical evidence). |
| FUN_10f0_3ef8 | HH16.EXE 10f0 | animated-blit gate: queued deltas − anchor, clip-intersect, visible flag | hwh-host::player::render | matched | Clip law (hh16_raw.c:10f0:3fa3-3fe0 + FUN_1118_0de0): reject-empty else per-edge clamp, x/y-independent. Recomp = blit_masked clip param + player::SCENE_CLIP (69,21,571,273); landed 1306 (12.90→12.07). |
| FUN_10f0_1ca9 | HH16.EXE 10f0 | LoadSpritePtr parser (Im08 header → cache; mask = scan-span copy) | hwh-assets im08::decode | matched | Byte-verified via a 10,972-image sweep + fixture. Residuals are NOT the parse law: centered-anchor flag 0x53&2 and sprite-cache bookkeeping stay engine-side. Miss path zeroes the cache record + posts `sprite id %d, hd ResError` — the missing-scene fill shows the port well through the failed draw. |
| FUN_1078_036d | HH16.EXE 1078 | builds the ~350-entry engine api table MAIN16 lcalls via _SCRIPTMAIN (DAT_11c0_4f0c/4f10) | hwh_logic::dispatch::HostDispatch (live seam) | ported | Full table decoded from fixup-patched immediates: 353 entries spanning 0x0..0x5c0 (`target/seg1088/api_table.json`; e.g. +0x34 SetImage, +0x74 SetThingSync, +0x4bc RF-byte cursor). 33t deleted the fabricated hwh-host::dispatch wrapper that duplicated this seam. |
| FUN_1188_0e6e | MAIN16 1188 | compositor-record applier: kind shift → END-batch → six painter pairs keyed rec+0x14 → narrator erase | hwh-host::player (compositor state machine) | ported | Wave-4: trigger law via reloc xrefs (`tools/xref_0e6e.py`) — exactly 8 far-call sites by kind {1 play-open, 2 restart/speech-start, 3 idle}; applier order main16_raw.c:33733-33768. Port = `CompositorKind{Narrator,Speech,Idle}` + `apply_compositor_kind` (A/B byte-identical on both plays). Talk overlays = the 0698/0758 id swap (show SetImage id 1 ×3 + 049a; hide 0x3bb/3bc/3bd + 04f4); "eye overlay frame 0x38" is folklore. |
| FUN_1060_0563 | MAIN16 1060 | THE MIRROR SETTER: token+0x14 = facing; repaint picks +0x14==0→id@+0x10 else +0xe | hwh-host::player (select_actor_art mirror) | matched | Initial facing = the 1170:1c97 membership law (slot's cast-DB record ∈ opening token's +0x54 actor refs), PORTED wave 13 as `mirror_init` + op-8 `opening_place` + op-18 restage with the `opening_staged` first-shot latch. Flip-back law FUN_1170_1b03: mirror at own speech start (33040), un-mirror at own speech end (33045); teardown 0563(+0x9a,0) (35953); fade-out sweep FUN_10f8_064a clears +0x14 scene-wide. op-12 slot-state talk rides the same art path (`slot_talk` latch). |
| FUN_1170_2010 | MAIN16 1170 | char-DB key: base *(cast+0x18)=9 + slot + 1 → roster = slot+10; DB record +8 → family ×1000 | hwh-host::player (cast) | matched | Id grammar {roster}{pose 2d}{frame 2d}; frames 51-99 pre-mirrored; DB+0x40 pose RefArray entries = op-2/op-4 1-based pose-list indices (ACTN-backed, hwh-assets::actn). V100 SPLIT (golden-verified): v110 seeds the roster, v100 Char-line castId column IS the art body — `cast_body(play_version, …)`; philned Phil 4 → Alligator 4106, Sid 2 → 2106, Ned 1 → 1106. |
| FUN_1020_0eb7 | HH16.EXE 1020 | render pass: dirty/frame-stamp predicate, damage-rect accumulation, ring-order flush | hwh-host::player::render | ported | Scene-rect law landed (port bounds via FUN_1098_0e39, stage FUN_1020_1f10 = SCENE_CLIP). Recomp full-redraws every frame (no damage-rect flush); the 1020:22e7 ring-order recomposite is not modeled — same output, no per-frame invalidation. |
| FUN_1020_10c9 | HH16.EXE 1020 | layer-table init via api+0x48 — N≤10 generic MAIN16-queried layers | hwh-host::layers::SceneLayers | ported | Engine layers are generic (root sync FUN_1020_1321); recomp models the 3 named playback layers (bg/actor/text). Engine has NO z-sort: draw order = the 0x5648 ring walk (hh16_raw.c:6820-6906 + 7940-7979). |
| FUN_1028_155f | HH16.EXE 1028 | op-14 "fade A" arm | hwh-host::fades | ported | Wave-19 redecode (capstone): ONE api host call — builds the packet {'SUND','Show' immediates} and lcalls api+0x4fc = a show/sound-wave audio command; NO palette/framebuffer mutation anywhere in seg 1028 (the earlier "fade in" reading refuted). op-14 stays a kind-0xe token parked at scene+0x2c (main16_raw.c:28353-28382); the dir→function mapping is undecoded; play_hhi dispatch is log-only (philned 35.6875→35.1957 after removing the modeled darkening). |
| FUN_1028_15fe | HH16.EXE 1028 | op-14 "fade B" arm | hwh-host::fades | ported | Loads the element-container far ptr (scene+0xa/+0xc) and calls FUN_10f8_064a = the 0563 facing-clear sweep over the five element lists (18594-18604) — NOT a present/copy; the FadeOutDims "dims" pair is a far pointer (misread refuted). |
| FUN_1120_0833 | HH16.EXE 1120 | far-heap free(ptr): validate, dec stats, stamp 0x99999999, unlink | hwh-host::heap | ported | Seg 1120 is the far-heap memory manager (16-byte headers, tags 0x1111/0x2222/0x3333, next-fit cursor 0x8db4) — the old "timer queue" premise was refuted and the fabricated queue.rs deleted (33r). |
| FUN_1120_0fe6 | HH16.EXE 1120 | EMPTY NDEBUG trace stub | hwh-host::heap | no-op | |
| FUN_1120_0ddd | HH16.EXE 1120 | dispose-handle: free via handle slot + mark −1 | hwh-host::heap | ported | |
| FUN_1068_0290 | HH16.EXE 1068 | TextSegment tree-node split/rebalance (2-3-4 overflow, weight≥4) | hwh-host::rope (FUN_1068_0290) | ported | Wave-23 1:1 (hh16_raw.c:10924-11049), including the left-link sever asymmetry (:10989-10993) ported verbatim. |
| FUN_1020_1412 | HH16.EXE 1020 | AnimateIdle: per-tick thing-VM over canned 13-byte records (ops 1-11; 9/absent = fatal) | hwh-host::anim | ported | asm-verified vs the 1020:163c op table; records from proto+0x40; RateClock 187d (HW 3005/50000, MIDI 3/50); catch-up + front-compaction. Wave-23: walk execution flows THROUGH this VM (stride-8 op-list programs are transcribed to api calls by the MAIN16 runner, the VM reads only 13-byte records; one ABSPOS+wait(−1) group per engine tick). The old ticket-015 MAIN16-side model was a different system and was deleted. |
| FUN_1068_0ea7 | HH16.EXE 1068 | tree insert-after (RIGHT sibling — gloss corrected from the body) | hwh-host::rope (FUN_1068_0ea7) | ported | Wave-23 1:1 (11467-11517); parent count bump + 0290 on overflow; fresh node weighs 0; OOM returns NIL (noted divergence — the binary would fault). |
| FUN_1068_2499 | HH16.EXE 1068 | piece-tree line insert (CR-terminated) + per-line rect alloc | hwh-host::rope (FUN_1068_2499) | ported | Wave-23 from hh16_raw.c:12193-14043; decomp frame broken ("Stack frame is not setup normally") — arg surface recovered from callee stack reads (piece@+4, len@+8 in/out, text@+0xc, off@+0x10, spot@+0x14, extent@+0x18); every tree/rect/span/flag mutation ported 1:1. |
| FUN_1068_3cdd | HH16.EXE 1068 | rope node split-at-byte-offset | hwh-host::rope (FUN_1068_3cdd) | ported | Wave-23 1:1 (14044-14325): fresh piece, tail block copy, 17b8 resplit, per-line rect alloc with retry, off==0 span-owner inherit, span re-point + empty-span law. |
| FUN_1068_4e4e | HH16.EXE 1068 | char-index → (x,y,line-height) layout mapper | hwh-host::rope (FUN_1068_4e4e) | ported | Wave-23 from 14326-14501: absolute index, per-piece rect compose (−10000 slots skipped), measured-width accumulation, limit budget, return x − last width. Ghidra interleaves the position-record and node register pools (decomp-ambiguous renders resolved by consuming arithmetic). |
| FUN_10c0_0667 | MAIN16 10c0 | ResProxy::load registry dispatch | hwh-assets::resproxy | ported | Wave-24 capstone decode (handlers are ASM-only): 12-fourcc compare chain @10c0:0b5c (VOX snd MOOD ROLE SCNE POSE sndF ACTN EXPR ACTR AMBT HBBY) + 13-word handler table @0b8c with 0xffff sentinel; per-type proxy alloc sizes; no-match → "Bad proxy type". Editor resource shell (MAIN16-only; nothing in HH16/UNLOCK/UNMAIN16). |
| FUN_10c0_134c | HH16.EXE 10c0 | walk: set mode global, call active-thing vt+0x64 with (x,y) — move-op cluster entry | hwh_logic::walk (stepper) + hwh-host::anim + play_hhi::WalkDriver | ported | Wave-13: cadence 1178:0624 N=trunc(dist/speed) (x87 chop at 1000:0ce7), per-step x_i=x0+Δ·i/N 16-bit C-trunc, i=1..=N INCLUSIVE, ONE step/engine-tick; ctor 1178:025c (+0x11 cel selector, +0x2b speed literal 20 byte-verified `26 c7 47 2b 14 00` @1178:02e7 — wave-34 corrected from the earlier 10a8:025c cite; +0x2d N); completion api+0x2c. Charge law: collapse iff N ≤ the dispatch pass's speech charge, else spread. Direction law: op-15 target = staged + Δ (recorder stores the staged→pin delta); direction = sign(x1−x0), no side-byte law (the side byte selects only the recorder text, 11c0:1b48/1b63 via 10a8:0320 — wave-34); start = the thing's LIVE position (executor 10a8:0556, visible-thing path @10a8:057f-058b) else the offstage entry getter — per-play data, never cross-play (wave-34 005 slot-bleed fix spec at target/w34-geom/FIX-SPEC.md). |
| FUN_10d0_18b2 | MAIN16 10d0 | pose-list node alloc (0x10) + insert via FUN_1020_095b(thing+5) | hwh-host::seg10d0::menu_append_18b2 + hwh-assets::actn + hwh_logic::state_ops::pose_list_family | ported | Wave-61: the body 1:1 asm-exact (the decomp frame-garbled; disassembled from MAIN16 seg 10d0 — sink head (1338,189c), alloc 0x10, 1108:0fa8, counter −4, append this+5); the state_ops semantic model stays for its playback consumers. |
| FUN_10d0_1968 | MAIN16 10d0 | pose-list drain/reset (thing+5/+9, counter thing+0x21→0) | hwh-host::seg10d0::menu_create_drain_1968 + hwh-assets::actn + hwh_logic::state_ops::pose_list_family | ported | Wave-61 1:1 asm-exact (drain loop re-reads +9 per pass, 1020:0aa1(list,0), 11b0:030b tally + vtable dtor, +0x21 zeroed). |
| FUN_10d0_1ae2 | MAIN16 10d0 | pose-list commit: api +0x230/+0x23c/+0x244 per-entry {+8 pose id, +10 word} | hwh-host::seg1058::popup_commit_1ae2 + hwh_logic::state_ops::pose_list_family | ported | Per-entry {+0x1e,+0x24} = the DB RefArray law; the family column is measured (six pairs incl. (13,1)→2, Matt 13252 turn-away) — no RF source. LANDED 2026-10-16: the body 1:1 over the game-popup registry (the FINDINGS POPUP TEMPLATE LAW's seven steps; 8 hand-computed tests; reloc-resolved create packet + report/fetch targets per the FINDINGS LANDED note). |
| FUN_1130_020e | HH16.EXE 1130 | TTS init: loads SVTTS.dll/SVTRAN.dll, RegisterWindowMessage("SVSyncMessages"), engine.ini knobs, resolve 17 SV exports, SVOpenSpeech | hwh-tts::SvtState::init | ported | 33q: real loader state machine (hwh-tts rewritten from a fabricated mock, now deleted). Resolve ladder = 6 calls with in-place @-truncation (the spec's 7-call ladder was an error, corrected to binary-exact 6). |
| FUN_1130_0449 | HH16.EXE 1130 | TTS shutdown: SVAbort+SVCloseSpeech, free DLLs, zero export slots | hwh-tts::SvtState::shutdown | ported | |
| FUN_1130_0814 | HH16.EXE 1130 | voice param getter: u16 table @0x3c5c [0,8,11,15,13,33,38,18,27,23,21], no bounds check | hwh-tts::SvtState::voice_param | ported | |
| FUN_1130_0832 | HH16.EXE 1130 | SVSyncMessages WndProc: 0x3c4c dispatch 999/1001/1007/1008; create/close/abort paths | hwh-tts::SvtState::wndproc_sync | ported | |
| FUN_1018_1429 | HH16.EXE 1018 | GPort font config Monaco→Helvetica | hwh-host::text | matched | True-glyph-source gate satisfied: the caption atlas is TNR-14 glyphs with golden-carved advances (`tools/font_extract/gen_times14_gadv.py`, reproducible sha-equal; `font-times14-carvedadv.bin` == pinned font.bin, 15214 B, sha 1666b5db…); 8.0461→7.9396, 15/15 pages improved. The GDI config chain is superseded by design (headless captions render from the carved atlas). |
| FUN_1018_23d0 | MAIN16 1018 | pose-list setup — NOT a text draw (HH16 seg 1018 has no 23d0) | hwh-assets::actn + hwh_logic::state_ops | matched | Row relabeled 1403 (the run-1 'text draw' anchor was wrong); folds into the pose-list family. |
| FUN_1018_0f2b | MAIN16 1018 | per-actor enter/exit maintenance (SetImage swaps, latches) — NOT the main loop | hwh-host::maint (token_enter_exit_0f2b) | ported | Wave-24 capstone port (0f2b-0x1273). Art ids resolved: 0x386/0x387/0x3aa = Im08 902/903/938 (MAIN.RF) — 628×48 chrome strips dressing the narrator-face object; the caller is seg-1188's compositor dispatcher (unemitted code, capstone-cited @MAIN16 file 0x7be93). IdleCapture (62 VM frames): the strips are never visible in theater idle/play/post-play — the visible well is static 961/962 furniture; the 902 family lives in the editor UI. |
| FUN_1018_0ded | MAIN16 1018 | pose/verb pop-up MENU builder (player shell) | hwh-host::maint (pose_verb_menu_0ded) | ported | Wave-24 port (6743-6848). The wave-10 "zero callers" claim is retracted: the unemitted 1018:0x1274-0x130c block calls it @0x129e, reachable from the seg-1188 compositor. Dormant in the chrome-less headless recomp. |
| 1018 wrapper band | MAIN16 1018 | 15 unemitted per-event relays ≤0x100 B: 1274 (menu-commit: 0ded + 0cad==event gate + 1c36 + 0d71), 166e (0cad+1427), 177a (UNconditional 0f2b relay), 187e/190b (0f2b relays gated on 1020:0b5b index-of / dword==), 196a (show/hide latch dispatcher gating 1cb1/2259/2150/1eb6 on +0xfa/+0xfe/+0xff/+0xfb), 1a01 (resolve), 1a29 (ret 0), 2104 (+0x10/+0x12 += pair), 212d/2236 (2150/2259 thunks), 2466/248d/24b4/24db (2502 + DGROUP far var 4f38 + kind 0..3) | hwh-host::seg1018 (menu_commit_1274 … global_show_24db) | ported | Raw-asm-only bodies (census-only in the decomp); every stub NE-reloc-resolved (0x1300→1000:0d71, 0x18b9→1020:0b5b, 0cad/1c36/4106); 9 hand-computed tests; TokenActor gains +0x10/12 pos_delta + +0xfb menu_up_latch; 0f2b/0ded relays are api hops (MaintApi::fn_1427 law — maint structs never materialized). |
| 1018 wrapper remain | MAIN16 1018 | unemitted >0x100 B — LANDED 2026-10-16 (BigWrappers; every stub reloc+decomp-resolved, 3 hand-computed tests in seg1018.rs): 0x1a40-0x1b19 (218 B popup teardown: `popup_teardown_1a40` — 1968/1ae2 on +0x48 and +0x73, 3× 1008:0d71 wells (w3/w4=0 + POPUP_RECT) on +0x3c/+0x3e, +0x40/+0x42, +0x44/+0x46, 1178:1d4a = decomp :33543 `actor+8=0` → thing=(0,0)), 0x1b1a-0x1c8b (370 B popup rebuild: `popup_rebuild_1b1a` — 0cad(event)×3, 1178:1d29 = decomp :33531 `actor+8=event`, +0xfa art clear (api+0x34 on the +0x27 record + done=0), 1968(actor+0x48), 18b2 loop 0..*(dword*)(event+0xc) over header event+8 (labels elem+0x19), resolved!=0 → 1c36(actor+0x48, res[0x15]), 1ae2, 23d0(actor), 0f2b relay (index = the deferred word-0 push; Borland heals the 2-byte residue at add sp,0xa)), 0x2583-0x2659 (215 B focused-token caret: `focused_token_caret_2583` — 0cad(4f50) AL gate (the earlier 2a1c gloss was wrong: no 2a1c reloc in the body), resolved (0,0) exit, resolved[0x17]==0 exit, 11df(res) index, kind1 → 1150:057f(4f50, res, mode) / kind2 → 1148:2dee(4f50, mode) — the earlier row had the two arms inverted vs the relocs; mode = idx==1?2:1) | — | ported | 0x269c-0x278f (244 B) CLOSED 2026-10-16 (wave 13, `movie_install_269c` + 3 hand-computed tests in seg1018.rs): the reach = far-callback REGISTRATION in the still-unported 1018:0x0984-0x09a0 block — `push 0x269c`(reloc 0x0988 OFF16)+`push seg`(0x0985 BASE), t1=4 → entry 8 = cite 1018 — with help-topic ids 0x39f/0x3a0/0x3a1 (the s_…_doesn_t_work family) + a dword into `les bx,[0x4f0c]; lcall es:[bx+0x360]`, `add sp,0xe` cdecl → the handler reads NO stack args. The "returns [bp-0x28]" gloss was the 11b0:0000 EH chain-unlink (descriptor 1018:0x2676, +4=0xffd8 → block [bp-0x28]; block+0 ↔ DGROUP:0x14 chain head; block+0xc = the 0xe/6/0x1e/0x16 try-states; `sub/add dword ss:[0x10]` = the live-object tally). [bp-8] = the never-bound catch index — written by no reachable path, byte-identical residue in the EMITTED twin FUN_1098_0716 (asm 0x079f/0x07be) — dropped at the modeled call shape per the 0716-family law. Body: stack-check 0x26 → EH install → malloc(0x26) → ctor 1070:10f6(obj,0xca)+tally−3 → [0x4f58]=obj → 1030:035c(obj) → reload → trace 11b0:030b(0,cur)+tally+=ax → vtbl slot0(cur,.,3) → [0x4f58]=0 → unlink. (The earlier in-row gloss also mispinned WIN87EM!860 — op@2729 is internal 1030:035c, fix=0.) The rest of the 0x269c-0x2907 band = EMITTED+ported (2790/27c0/2857/28b9); 0x265a-0x269b + 0x2908+ = data tables (code 0x0ded-0x2907; head 0x0-0xdec and tail 0x2908-0x2e0e are NE tables/strings). 0x17bc-0x187d is the EMITTED FUN_1018_17bc, not a wrapper — raw asm corroborates the landed popup1_caption_17bc. |
| FUN_1008_0ef8 | MAIN16 1008 | api forwarder → handler 1020:0a75 sets thing+0x34 = −2 (args ignored) | hwh-host::anim (spread flag) + hwh_logic::walk + WalkDriver | ported | thing+0x34=−2 IS the walk spread flag. Wave-23: the walk job defers the SetCel op-list through the ported thing-VM (wait −1 per step = one step/tick even at timescale 0); burst_walk pins the pacing law. Not a sound op (33u). |
| FUN_1008_100d | MAIN16 1008 | api forwarder → 1020:0bf6 sets thing+0x32 = word (SetThingSync, run-enable gate) | hwh-host::anim (thing+0x32) | ported | Zero arithmetic; caller FUN_1148_3d8d treats nonzero AL as done. |
| FUN_1008_103c | MAIN16 1008 | api forwarder → 1020:1dec pure getter *(u16*)*(far*)(thing+0x14) | hwh-host::anim (thing+0x14) | ported | Cel descriptor first word; the dword arg is never read; caller discards the return. |
| FUN_1148_02f8 | MAIN16 1148 | SceneToken ctor (~880 lines) | hwh_logic::tokens | matched | |
| FUN_1148_196e | MAIN16 1148 | editor-record event creation (funnel FUN_1148_1829) | hwh_logic::dispatch (record funnel) | matched | Editor-record side proven: 1829's only callers are the four editor recorders; recorded op TEXT re-enters playback through the ported hwh-hhi parse (round trip). |
| FUN_1148_1b16 | MAIN16 1148 | EventToken ctor | hwh_logic::shot | matched | op-18 layout byte-exact vs BOTH corpus plays (shot.rs tests); shot_scene = feature + 24, VM-proven ×5; SubString end-exclusive law cited in tokens.rs. |
| FUN_1148_24cb | MAIN16 1148 | EDITOR command recorder, op 2 (NOT a playback processor) | hwh_logic::dispatch | matched | Record {scene far, 2, bool, movement long, pose long, 1} → 1829; playback kind 2 = MAIN16 table 1110:176c (jobs.rs). The 24f1 apply dispatch is a je-chain, not a lost jump table. |
| FUN_1148_27d6 | MAIN16 1148 | editor recorder, movement intent | hwh_logic::dispatch | matched | Records via FUN_10a8_081e DIRECTLY (not the 1829 funnel); playback kind 3 = 1110:1806. Anchor law: the stored Δ is staged→pin (FUN_1120_152a/1472 calculators), so target = staged + Δ. |
| FUN_1148_2b64 | MAIN16 1148 | editor recorder, op 4 (animation intent) | hwh_logic::dispatch | matched | Runs the animation inline via FUN_1008_1165 (per-instruction vtable at job+0x48) and drives 27d6; playback kind 4 = 1110:17b9. |
| FUN_1148_2dee | MAIN16 1148 | editor recorder, op 19 (`%2hd%2hd%2hd%s` header) | hwh_logic::dispatch | matched | Playback kind 0x13 = 1110:1869; op-19 round-trips via the hwh-hhi parse (Command + free text). |
| FUN_1148_33a6 | MAIN16 1148 | Show::insertTokenGeneral(scene, token, index) — asm-recovered (decomp stack-garbled) | hwh_logic::dispatch (insert_token_general) | ported | capstone on the NE ordinal-42 segment (file 0x63600, body 0x33a6-0x3501, void retf): nil raise ("Attempt to insert a nil token…", 11c0:2b06), vt+0x34 walk ×3 (obj-only arg), 1796 predecessor lookup, api+0x90 record fetch, index −1 handling, dirty flag. The old "get-instruction" label and the "Bad_instruction_type…" attribution were Ghidra stack artifacts. Ported over InsertTokenVt/InsertEngine traits with the full asm contract in doc cites. |
| FUN_1158_02ea | MAIN16 1158 | tick body: job flush → token select → envelope → classify → armed-slot loop → finish jobs → executor drain | hwh-host::player (queue + PendingStateOp routing) | ported | Full 10-step decode. Slot record {kind@0, token@4, finish-pending@8, fresh@9}; primitives 1160:0324 arm / 0389 stale-cancel / 03d1 fire-once; a thing gated OFF keeps +9, so its armed op fires on revival (documented latent divergence, unmeasurable on golden plays). Executor drain = fixed-point poll, head vt[1] dispatch (1198:1662 is the popped job's DTOR, not the dispatcher; done-mask +0x8c is 24f1-only). Shots/Title ride the narrator/envelope channel — stage ops release at the para's speech completion (wave-5 pump law). |
| FUN_1158_1c24 | MAIN16 1158 | speech-span backward delimiter chopper (76-byte cap) | hwh_logic::speech (chop), wired via hwh_host::speech | ported | Tiers CR → sentence .?!'' → clause ,;: → space; refine = punct 1048_0db0 + whitespace 1048_0e98. Caller law: PrepareToSpeakText FUN_1158_39be (WordReplace @31327 → chop loop 3c10 @31346 → per-span 0eec posts); 1c24 is the per-tier backward scan only. |
| FUN_1158_1e01 | MAIN16 1158 | start speaking: posts a 27-byte START cue onto thing+0x6e (front-insert when non-empty) | hwh_logic::speech::CueQueue + hwh_host::speech::start_speech | ported | Channel = voice_channel of the WORD-truncated voiceType (11a0:0492 `cmp bx,9`); no text param (the `<< %hd %s %s >>` attribution was a Ghidra stack artifact). One cue per chopped span. |
| FUN_1158_1eba | MAIN16 1158 | stop speech: posts a 33-byte STOP request (+0x1d payload = active span id) | hwh_logic::speech + hwh_host::speech::stop_speech | ported | Plus the seg-1130 abort latch (one SVAbort per open session). "Trouble_with_StopSpeech" is folklore — no such literal in MAIN16. The seg-1198 executor interior is absent from the decomp; a consumed STOP is modeled at the seam as closing active spans ([INFERENCE] flagged, never fabricated). |
| FUN_1158_24f1 | MAIN16 1158 | play loader AND scene+0x6e job-list apply passes (3 passes; per-kind done-mask +0x8c) | hwh-host::speech::apply_passes | ported | 3 sequential passes (kind 0 / 1 / 2): +0xbb class gate, done-poll FUN_1198_03bf + +0x7f gate, RemoveAt + kind-word OR, batch_end = 2f79 +0x8c zeroing. The +0xbb/+0x7f gates guard only the apply body, not RemoveAt. |
| FUN_1158_2daa | MAIN16 1158 | playback pump: flag chain +0x93/+0x92/+0x94/+0x91; else drain scene+0x38 container | hwh-host::player step loop | ported | Scheduler fully decoded; +0x3c is a container COUNT (drained by FUN_1020_0aa1 RemoveAt), not a step counter. The per-tick WALK STEPPER is not in MAIN16 — movement is the engine-side walk job (ported via hwh_logic::walk + the thing-VM). |
| FUN_11a0_047d | MAIN16 11a0 | voiceType→channel mapping (table @11a0:04d4) | hwh_logic::speech::voice_channel | matched | 1,2,3→3; 4,5→0; 6,7→2; 8,9→3; 10→2; out-of-range = caller-DX passthrough. |
| FUN_1080_1150 | MAIN16 1080 | RegistrationDlgProc | win16shell_1080 (1:1 decomp port) | ported | The keygen ALGORITHM is matched separately (row `— MAIN16 51`); wave-26 ported the DlgProc plumbing 1:1. |
| FUN_1080_2633 | MAIN16 1080 | VoiceSelectDlgProc | win16shell_1080 (1:1 decomp port) | ported | Feeds the matched voiceType→channel law (FUN_11a0_047d). |
| FUN_1080_08af | MAIN16 1080 | CharacterSelectDlgProc | win16shell_1080 (1:1 decomp port) | ported | Feeds the matched cast law (FUN_1170_2010). Corpus goldens were played with user-selected casts; the headless recomp uses script defaults — the jjfood/philned metric is cast-locked (documented methodology note). |
| FUN_1080_111f | MAIN16 1080 | AboutBox | win16shell_1080 (1:1 decomp port) | ported | Static HOLLYWD.RF text/template. |
| FUN_10b0_0321 | UNLOCK.EXE 10b0 | LoadLibraryUsingPath | hwh-host::unlock_loader | ported | Wave-24 (unlock_raw.c:24882-24899; asm 10b0:0321-0372). |
| FUN_10b0_0373 | UNLOCK.EXE 10b0 | GetProcAddress("_SCRIPTMAIN") — the dispatch-table seam | hwh-host::unlock_loader | ported | Wave-24 (unlock_raw.c:24903-24920; asm 10b0:0373-03bc). The decomp's literal 0x1000 GetProcAddress arg is a Ghidra DS artifact — the real arg is the word param at [bp+6]. |
| — | MAIN16 11c0 | scanf templates (Header/Char/Map) — the .hhi format contract | hwh_hhi::parse | matched | v100 law landed (ParseGuard): Chunk index = scanf whitespace-skip + signed digits, remainder on the header line is NOT the index; v100 body offset = first `<<` after the index (parse.rs:184-217). Char field 2 = the castId column (v100 art body / v110 roster slot), consumed by cast_body. |
| — | MAIN16 51 | registration algorithm | hwh_logic::registration | matched | FROZEN — canonical `keygen/keygen.py` oracle (base26 → table[n%20] mult/div → base26; Win vector 6 K 7 B → M C B). Mac-port oracle pair C K G 3 → G F G D verified in-VM (UnlockVM); recorded here only, registration.rs unchanged. Unlock predicate verdict = HOST-SIDE (the UNMAIN16 handshake carries no registration state). |
| — | UNMAIN16 | Unlock Hollywood script-engine DLL: 2 exports (WEP teardown; _SCRIPTMAIN handshake 0x6a/0x5c4/0x7c + 4 msg dispatchers + 0xc8-cb relay → host info+0x400) — NOT the RF manager | hwh-host::startup | ported | Wave-14 (ultrawork UnmainPort): handshake + dispatchers decoded from raw bytes + NE relocs (Ghidra recovered only 4 seg-2 fns); 10 tests pin every query/answer pair incl. the magic gate. RF/resource loading is static HH16/UNLOCK seg 10a0. Residuals modeled at call shape only: 1008:0x74c tail past 0x7b8, 0x6cf formatter interiors (0x617/0xb61), 0xe96 pump body. |
| — | MAIN16 (title channel) | TitleToken card channel: op-9 (style = hold seconds, BLTd 208's {2,4,6,8,10} menu) + op-8 opening title — runtime TextEngine ink (TitleToken/TokenMainTitleInstruction/HoboLiteDialog RTTI; NO font resource or title art in any RF); placement top raw 172/`\r`+46, pitch 45, ink-centered −3, face (216,222,87)+shadow; clear = the owning para's next visual event | hwh-host::title (TitleAtlas/TitleCard) + player stamp/clear + play_hhi dispatch + hwh-logic tokens `post` | ported | Wave 56 per the w55 census (target/w55-title/FINDINGS.md); wave-57 = the CARVE V2 atlas (gen_title_atlas_v2.py — the sips-exact offline optimizer; sha f862d7a9…, predictions realized to the 4th decimal) + the w57-audit independent re-verification. Measured rows: onset {005:6, philned:30}, clear caps {demo:300, 005:381} — the VM latency + LUT ink-onset-lag classes; jjfood's card stays CLOSED (the w57 unclosure A/B WORSENED 7 rows +0.12/row — the h264 ink-density class; reverted, no row). Gates (cumulative w56+w57): 005 −0.169 / demo −0.011 / philned −0.060 / jjfood −0.006 / bioclass byte-identical. |

## Open work (the honest frontier)

- **Ledger: closed.** New rows appear only if a new decoded engine
  surface is discovered.
- **Actor/cel realization owns the v100 corpus residual** (philned
  6.17, jjfood 10.19; decomposition outputs in
  `golden/macos9/sessions/user-corpus-captures/<play>/analysis/`).
  philned Phil base-cel question CLOSED 2026-10-16 (B.1 fleet, 4
  agents + parent verification; full law base in FINDINGS.md's B.1
  amendment): the cel-table off-by-one suspicion is REJECTED (census
  `recomp/target/celcensus/` — no neighbor of 4104/4105 has
  half-compatible dims; 4101≡4102 / 4151≡4152 byte-identical aliases);
  the engine id law is EXACT (idle pose literal 1 main16_raw.c:6805;
  face ids `*1000+pose*100+{6,7,0x38,0x39}` 10941-10974; no ±1
  anywhere; no head/torso split; idle things hold last-SetSprite state
  — SetIdle hh16_raw.c:7676); the structural diff found NOTHING (best
  single-cel 34.15 vs the ≤8 lock bar, best assembly 37.35, stacks
  dead — `recomp/target/designdiff/`); the play file is 12 KB of pure
  script. Phil's golden base art exists in NO readable container —
  FLOOR (the ArtieBase class). Eyes 4119 + snout 4130 idle overlays
  (pose==1 guard) stand. jjfood Chuck/ACT lane LANDED 2026-10-16
  (wave-26; the addendum below): op-1 = the ACT verb wired to the ACTN
  runner (golden-proven), roster-6 base side + park family/frame rows,
  the walk-end-restage latch promotion, and the mirror law documented
  (+250 walk bias iff job+0x11; +50 twins authored; POSE side = the
  speech axis). REMAIN: the act arm-at-text-position gap
  (measured_fire_page TODO) and the 1c97→203d→0b5b membership chain
  (decided: inert for jjfood — the twin is the op-12 axis); the
  demo/005 stale-pin clause CLOSED 2026-10-17 (005 re-frozen 5.2729
  under the wave-36 sfx route guard; demo pin already current).
- **Walk bounded-opens** (documented in `walk.rs`, not hidden): entry
  anchors are frozen per-actor corpus DATA (no VM cast-table loader
  recovered); the ctor speed literal is 20 (sole +0x2b writer, wave-25
  100-segment sweep) while corpus replays fit 8 — 2fps captures cannot
  arbitrate N; the collapse selector's HH16-side queue path is
  exported-API driven with zero MAIN16 callers.
- **Caption page-clear timing** inside LUT windows is unmodelable from
  the merged page runs (boundaries discarded at build time) —
  document-only disposition; the wave-12 "clear at next para start"
  caption law is dead.
- **Audio gate (ticket 003).** demo golden audio = a 6.33s play window
  holding only TTS speech (the recomp render carries only sfx); bioclass
  golden is silent at source; the phantom-cue question (demo `<<5 1538>>`
  at t0 vs digitally-zero golden) is unresolved. Blocked on TTS + a
  play-anchored full-play capture — capture work, not recomp code.
- **UI shell:** hwh-app is still a scaffold; tickets 024-027 (settings
  window, dialog manager, select dialogs, registration UI) unchecked.
  The v100 unlock gate was exercised in-VM via the matched keygen.
- **Chrome/well band** is the capture registration floor (Chrome961:
  draw is byte-exact — Python replica MAE 0.000; the 2-4px offset is
  chain geometry, falsified as a renderer constant; no code change).

## Session addendum (slices 33e-g) — placement + anchor laws (v1 metric era)

- v1 whole-window mean MAE 37.4592 → **34.9666** @1689: verbatim-anchor
  law B (dest = record_xy + sprite_anchor + ACTOR_K), K sweep winner
  (59,29). Suite 101/0. Superseded by the v2 amendment below.

## Session addendum (33j) — v2 metric amendment (frozen procedure)

- v2 = crop-golden 16,48,1296,964 → resample → 250×125. v2 **12.90
  @1689**, all pairs < 20 (SCENE_AT (69,21), ACTOR_K (59,14), caption
  y0=311). Suite 114/0. Walk cadence fully recovered (N=trunc(dist/speed),
  one step/tick). Video residual attributed to the capture chain.

## Session addendum (r0036) — speech pipeline ported + wired

- v2 **12.90 @1689** preserved (byte-identical session); suite 205/0.
  START/STOP cue records, apply passes, chopper wired into play_hhi.

## Session addendum (r1306) — scene-rect clip law

- v2 **12.90 → 12.07** @1689; suite 221/0. SCENE_CLIP (69,21,571,273)
  landed after the user-observed feet-below-stage symptom.

## Session addendum (r1403) — pagination + flip windows

- v2 **12.0744 → 12.0279** @1689; suite 222/0. One caption page per
  chopped span; golden flips bindable via `flip_window` but
  metric-blind (ships dormant).

## Session addendum (r1519) — stage chrome law

- v2 **12.0279 → 11.3658** @1689; suite 227/0. Port bottom rows are
  engine-painted chrome (blend row 270, palette rows 271/272).

## Session addendum (r1630) — theater backdrop

- v2 **11.3658 → 8.0461** @1689; suite 231/0. The below-band well is
  the game's own backdrop: MAIN.RF Im08 961 + 962, painted via the
  engine SetImage slot path.

## Session addendum (r1750) — capture floor certified

- v2 8.0461 = certified floor; **0 pairs > 20** everywhere. Residual
  decomposition: **46.8% recorder tone** (global monotone luma LUT,
  gamma_eff≈1.171) + **13.7% measured forward capture** (2× scale
  round-trip, h264 crf20, jpeg q94) + **≈39% structure-free** era-encoder
  remainder — 0% code-addressable (CEO-ratified; modeling the recorder
  would violate the byte-identical-to-the-binary goal).

## Session addendum (r1825) — Times-14 carved caption atlas

- v2 **8.0461 → 7.9396** @1689; suite 231/0; baseline re-frozen at
  7.9396. Golden captions are a Times-class serif at the 14px strike;
  glyphs carved from the golden capture.

## Session addendum (waves 4-5) — compositor + pump law; demo stood up

- bioclass **7.9396 @1689** byte-identical (compositor port, flip-back
  law). Demo golden verification stood up: demo **37.5645 → 34.94**
  @180 after the shot/pump law (op-18 field0 = featured-actor selector;
  stage ops fire at the speech completion).

## Session addendum (wave 13) — walk stepper + facing laws

- Demo **5.1766 @181** (179/181 < 20); bioclass byte-identical at
  **7.9396 @1689**. Walk port, op-12 slot-state talk swap, 1c97
  per-instance initial facing, pose_list_family (13,1).

## Session addendum (waves 14-18) — user-corpus goldens

- 005: 20.0613 → **7.6929** @281, 281/281 < 20 (missing-scene fill law,
  op-fire law, para-15 onset re-measurement). v100 unlock gate
  discovered, then unlocked in-VM via the matched keygen.

## Session addendum (V100Scene..V100Cast) — v100 engine laws

- philned 35.1957 → **7.2104** @506 (op-8 A field IS the SCNE id, no
  +24; one-act law; Char castId IS the art body); jjfood 54.7118 →
  **11.0119** @374. bioclass/demo/005 byte-identical throughout.

## Session addendum (x-fill law) — bg 1:1; all baselines re-frozen

- Scene bg draws 1:1 at canvas x=70 (the "+2px actor placement" lever
  was bg misregistration). bioclass 7.9396 → **7.7410** @1689; demo
  4.8894; 005 7.4864; philned 6.59; jjfood 10.72. All five re-frozen
  (commit f4837a41). CelBlink body-4 overlay: philned 6.59 → 6.55.

## Session addendum (wave 23 WalkVM) — final frozen matrix

- Five-play frozen gates, all byte-identical to the baselines: bioclass
  **7.7410 @1689** · demo **4.7891 @181** · 005 **7.4849 @281** ·
  philned **6.1700 @506** · jjfood **10.1945 @435**. Walk executes
  through the ported thing-VM; the WALK_SPEED pin retired to thing data.

## Porting log (decodes & dispositions beyond the metric)

- **Fabrication purges (33f/33r/33t/33q):** hwh-host window/pump/sound/
  dispatch, queue.rs, compose.rs, hwh-logic::runtime, the hwh-tts mock —
  all deleted; every replacement is decode-backed or absent. Rule since:
  no scaffold without a decoded contract.
- **System identities settled:** seg 1120 = far-heap manager (not a
  timer queue); seg 1068 = text rope (editor-side); UNMAIN16 = the
  script-engine DLL, NOT the RF manager (RF loading is HH16/UNLOCK seg
  10a0); registration predicate is host-side; engine has no z-sort (ring
  walk draw order); no per-frame eye animation anywhere in MAIN16.
- **Waves 4-10 (asm recoveries):** insertTokenGeneral recovered from raw
  NE bytes; compositor trigger law via reloc xrefs (`tools/xref_0e6e.py`);
  boot init tables decoded CRT-only (no startup module); porting sweep
  verified 9 rows against the decomp; editor recorders matched to the
  24f1 je-chain applier (no jump table); dialog rows re-scoped to the UI
  shell (later ported 1:1 in wave 26).
- **Waves 6-7 (resource census):** the 10f0 "jumptable" is a 7-fourcc
  compare chain over cached-resource lists; the SCNE trailer is
  editor-side, unread by the runtime; AMBT / 'VOX ' / MOOD / sndF are
  editor-side store types — no ledger rows (playback never reads them).
- **Waves 11-12 (corpus + parse):** user-corpus smoke exposed the v100
  Chunk-line layout (fixed by ParseGuard) and ops 8/12/14; fades were
  wired, then redecoded as no-ops (op-14 = show/sound-wave host call;
  rendering removed → log-only; FADE_RAMP_TICKS retired).
- **Waves 13-22 (laws):** walk cadence/charge/geometry; op-12 talk swap;
  1c97 facing; missing-scene placeholder fill; op-fire timing; v100
  unlock gate + in-VM unlock; op-8 opening scene law; one-act law; v100
  cast law; bg x-fill law; body-4 idle overlays; chrome961 floor.
- **Waves 25/27 (data-layer decodes):** walk-job speed ctor literal 20
  (sole +0x2b writer); "exported to HH16" refuted (the 1050 trio is dead
  code); seg-1088 tail = the HBBY proxy class + ROLE helpers; the ACTN
  chain byte-proven end-to-end (op-3 = frame-wait, NOT turn; facing is
  pose-record data); api+0x4bc = the RF-byte cursor primitive; DB
  registry lists re-based (ACTN 1-based, POSE 0-based, EXPR 1-based).
- **Waves 28-34 (coverage campaign):** the entire remaining decomp
  surface ported beyond the ledger — wave 28 ≈274 segment bodies, wave
  29 ≈784, wave 30 ≈560 + the direct M1198/M1108/M1048/seg-1008 stretch,
  waves 31-32 final segment tails, wave 33 the 27 residuals + UNMAIN16
  (41 alias rows + 14 fresh ports; the census grew to 1,957 ids with
  unmain16_raw.c), wave 34 ~508 Ghidra-unemitted asm-only bodies per
  `docs/unemitted-inventory.md`. All unwired infrastructure; the bioclass
  byte-identity gate held after every commit. Census: **1,957/1,957
  decomp-defined ids referenced — closed.**

## Session addendum 2026-10-14 (wave 35) — all 42 ignored tests calibrated against asm; 0 ignored

- SWEEP: every `#[ignore]` from the wave-34 dead lanes executed and
  arbitrated against the binaries (tools/dis_ne.py on HH16.exe seg 10f0 /
  MAIN16.DLL segs 10c0+1128). Suite: hwh-host lib 1,242/0 with ZERO
  ignored; workspace 22/22; bioclass byte-identity byte-identical
  (7.7410 @1689).
- BODY BUGS THE SWEEP CAUGHT (asm over decomp/port):
  - rect_longs_4052: extent pairing — bottom = y0 + rec->0x10 (dword),
    right = x0 + rec->0xc (dword); the port had them swapped (0x40bf-0x40e9).
  - stage_img_501b: empty return arm + inverted warn condition (0x5047-0x5071).
  - stage_pos_45e4: the type-2 stage-geom api (4e60) never called (0x4627-0x463c;
    no null gate in asm).
  - stage_mode_4738: 30b4(rec->0x40, a, b) never called (0x476c-0x477e).
  - stage_show_rect_4e11: 4eb8 arg order (x=[bp+0xe], y=[bp+0x10]) and the
    separate 3e52-rect out (0x4ea8-0x4eb9).
  - make_sized_2edd: rec->0x53 |= 1 / &= 0xef missing (0x2fc8-0x2fd8).
  - multi_bounds_32e6: dx carries the rec seg on the n<2 tail (0x3301/0x33ea);
    the rec->8 notify branch is a no-op model.
  - menu_new_3014: panel_create_0042 call missing; ctor alloc (0x44) precedes
    the body alloc (0x93); label gate is src != NULL (0x30ee), not pos.
  - validate_ids_3a91: fatal fires on the FIRST is_loaded miss (0x3ab0-0x3ad4);
    the port had it inverted.
  - idle_wait_3837: empty walk keeps the latch set → returns 0 (0x3a7b-0x3a86).
  - OVERLAY HANGS (4+1 tests): the walks dereference the head VARIABLE
    ds:0x88a2 (which holds the sentinel far 0x88a8) — init_5f30 stores it
    (0x5f41-0x5f45); the port walked the raw 0x88a2 cell → p = NULL → loop.
    Also overlay_hot_624f passes node->0xc AS the rec far (0x6284), no deref.
  - 1128_0e5c: a pure close-api forwarder — does NOT zero the record
    (0x5f41-class thunk; only direct 0dcf callers zero).
  - 1128_116a/11ca: the menu-bar metrics adjust gates on has_menu; the setwpos
    command word is 0x15/0x16 with the |8 variant on clear flag.
  - 10c0_0779/085c: the 0x406/0x407 counts ride the sendmsg result far's high
    word (harness convention; ax at the api boundary).
  - 10c0_0000: the rect param is a POINTER — the (r0, r1, e, c) block stores
    through it (0x014f-0x016c); the label-place path runs label0cdf (00c4)
    before the shape copy (0102).
- CALIBRATED expectations recorded with their asm cites inline in the tests.
- Coverage: 100.0% of decomp-defined functions (1,957/1,957); asm-only
  unemitted bands landed (wave 34); ledger 66/66 = 100.0%.

## Session addendum 2026-10-16 (editor lane, waves 39-40) - MAIN16.DLL rebuild begun; the byte-exact save + the document model + the 1108 band

- THE EDITOR ARCHITECTURE (3 recon agents): MAIN16.DLL = the creator engine
  (39,443 lines, 797 fns), dispatched via GetProcAddress("_SCRIPTMAIN")
  @hh16_raw.c:25102; the save format = .hhi ITSELF (the writer strings
  byte-match parse.rs's reader); the editor reuses everything below the
  frame loop through a ~170-entry engine vtable (the thing-blit chain, the
  single Im08 decoder, the MoviSnd audio); the 0x5648 play loop =
  play-exclusive. Full law base in face-asm/FINDINGS.md (the EDITOR-LANE
  RECON + the svtts AMENDMENT).
- SVTTS LANE CLOSED: SVTextToPhon = ABSENT (the prior target = a phantom -
  hh16's DGROUP slot, never read). The ret-N ABI law (7 exports verified);
  the phoneme table = stride 0x1a x 256 rows direct-indexed by phone code
  (seg1:+0x8ee0), six sign-extended u16 fields/phone + the coarticulation
  pass (next row).
- THE BYTE-EXACT SAVE (661c8573 + ByteProof): write_hhi(parse(bytes)) ==
  bytes for BOTH shipped plays - bioclass 6255/6255, demo 3285/3285
  (independent probe + cmp). The emit laws corpus-anchored per section;
  the raw-text capture fields (raw_tail/raw_prefixes/raw_tails/trailing/
  orphan) landed in the AST (23e91c63) - bioclass's 2482B act-1 script
  now survives the round trip.
- THE DOCUMENT MODEL (f11ddb8d + 2b7c6ad0): EditorDoc with add_char (the
  133e gate law) + record_op (the 25025 bounds law); every recorder-
  emitted opcode has an AST variant (the census: 22ee=7, 24cb=2, 2dee=19
  + the 196e shapes); the save-side geometry = RECOMPUTE-AT-SAVE (the
  decomp law: the recorder funnel never touches geometry; the loader =
  the linear scan), fixpoint + landmark-anchored, stale-not-guessed.
- THE SEG-1108 BAND COMPLETE (ad399c3c + 73867a02 + 690b3e81): the
  FUN_1108_0000 family, 1f39, the 1028 wrapper band, ALL SIX audio bodies
  (1fa4/22fd/26cf/29ea/2b20/2d19) + the census-folded tails, 0bbd (the
  0x137c sDlogCreate window builder + the jump-table loader), FUN_1000_337d
  (the scanf wrapper). 50+ hand-computed tests. 1018:00cb CORRECTED =
  KERNEL!ord 203 (not a function). tools/ne_relocs.py = the NE reloc law
  (t1<=7 imports, t1>=8 internal cites; the Borland seg-reloc variant).
- THE END-TO-END PROOF: open bioclass -> record_op -> recompute -> save ->
  reparse -> recompute -> rewrite = byte-identical fixpoint; the unmutated
  byte-exact invariant holds.
- FLOOR: suite 1553 passed / 0 failed (34 suites); the play gate 18.24
  +/-0.00 struck THREE times through the editor landings (GateStrike
  x2 + the parent). The play surface untouched.
- REMAIN (the editor lane): the popup system (the law unmapped), the
  recorder census depth (beyond 22ee/24cb/2dee), the token-chrome port
  verification, the seg-1000 FUN_1000_1f52 scan engine (0x518B, the
  shape-documented seam), FUN_1108_0bbd's untested pump exit path.

## Session addendum 2026-10-16 (housekeeping) — header + cert-doc refresh; no code changed

- Docs-only turn (Roadmap A.2-A.4 after `49496a2c`): the header
  verification sentence + the Suite bullet corrected to the measured
  present — 34 suites, 1688/0, hwh-host lib 1,427/0, 0 ignored since
  wave 35 (the prior 1,210/0 + 42-ignored stamp was the wave-34 record).
  `docs/ticket-029-certification.md` gained a dated 2026-10-16 amendment
  (gate 1688/0 @34 suites; §6 corpus headline → the frozen wave-20/21
  pins 005 7.4849 / philned 6.1700 / jjfood 10.1945); its 265/0 + 299/0
  stamps remain dated records. Dashboard offline snapshot refreshed
  (`./update-progress-page.sh`). No code changed; the 1688/0 suite +
  18.24 play-gate evidence stands from `49496a2c`.

## Session addendum 2026-10-16 (gate turn) — bioclass pin re-struck 8.5212; baseline.sh gained a real gate mode

- SPOT-CHECK DISCOVERY: `baseline.sh bioclass` printed mean 8.5212 vs the
  frozen 7.7410 — and the script OVERWROTE the pin files (it re-baselined
  unconditionally; the documented "cmp against the baseline" did not exist
  in the tool). NOT a render regression: the editor-lane canary reproduced
  GateStrike14 EXACTLY (18.24 @1689, 1689/1689 < 20, fresh render), and a
  second independent render+diff is byte-identical — renders are
  deterministic. Root cause: the 7.7410 pin was struck 2026-10-13 at
  `f4837a41` (byte-identity cmp-verified again at wave 35, 2026-10-14);
  the 2026-10-15 face/svtts/re-time laws changed bioclass's own render
  (Stella is in bioclass) and only the three corpus plays were re-frozen —
  the bioclass pin went stale, unreproducible by any current tree. The
  baseline files are git-tracked (only bioclass is), so the old pin stays
  recoverable in history.
- TOOL FIX (baseline.sh): default mode = GATE (render + diff + cmp vs
  `golden/baselines/<play>.perframe.txt`, exit 1 on any diff);
  `--freeze` = the old re-baseline behavior, reserved for the re-freeze
  law (all plays improve or hold). Smoke-proven this turn: second run
  GATE-BYTE-IDENTICAL at 8.5212 @1689, 1689/1689 < 20.
- bioclass baseline re-struck per the reconciliation: **8.5212 @1689**
  (render on 6f6098be; meta.json restamped). Header, frozen-baselines
  bullet, and HANDOFF.md updated; historical addenda (7.7410 stamps) stay
  as dated records.

## Session addendum 2026-10-16 (B.1 fleet) — the Phil base-cel question CLOSED as floor; the jjfood mirror law decoded

- FLEET (CelCensus, AsmDrawPath, DesignDiff, JjfoodTail; reports in
  `recomp/target/{celcensus,designdiff,chucktail}/` + the FINDINGS.md
  B.1 amendment): the cel-table off-by-one suspicion REJECTED on census
  data (parent re-verified 4105 ≡ 4101-rows-68-200 at 99.97% alpha /
  99.54% RGB); the engine idle id law verified EXACT against
  main16_raw.c:6805 + 10941-10974 (parent re-read verbatim: no ±1, no
  split, no second path); the structural diff: best single-cel 34.15 vs
  the ≤8 lock bar, best assembly 37.35, stacks dead, corpus closure
  1069 images all negative, philned.hhi = 12 KB pure script → Phil's
  golden base art exists in NO readable container: FLOOR. The
  silent-skip law anchor corrected → hh16_raw.c:33237-33242 +
  33179-33192.
- JJFOOD lane: the mirror law decoded (+250 walk-runner bias iff
  job+0x11 @1178:0434-0443; +50 twins authored; POSE side = the speech
  axis). The landing queue: the roster-6 restage side chain
  (FUN_1170_1c97 → 203d → obj+0x54 → FUN_1020_0b5b) + the POSE 600-603
  and ACTN 601-605 dumps (taildecode §5 spec). No render code changed
  this turn; the bioclass gate re-proven byte-identical twice
  (GATE-BYTE-IDENTICAL at 8.5212).

## Session addendum 2026-10-16 (wave 26, the Chuck/ACT lane) — op-1 wired to the ACTN runner; roster-6 park twin 6354 renders; three regression classes caught and fixed by parent A/B

- LANDED (ChuckLand implementer + 3 parent fix rounds 26b/26d/26e):
  `base_side_is_right(6)=Some(false)` (41/41 base-LEFT rows, 107/107
  parked-twin rows, POSE 600-603 side words all 2 — the seven-roster
  polarity law side 1⇔RIGHT/2⇔LEFT); `family_binding(6,2)=Some(3)` +
  `op_frame_binding(6,3)=Some(4)` (the `<<4 6 2>><<3 6 25
  13>><<12 6 1>>` block — golden 6354 @ (99,44), park masked MAE
  68.4→6.48); op-1 routed into `fn action` (actn_id = body·100+payload;
  golden proof: Chuck 603 sip cels 6517→6527 ascending @3156-3246);
  the FIFO act lane (para-21 sip plays through before the para-end
  laugh — replace semantics would erase it); the walk-end-restage latch
  promotion (twin onset ≤3771 < first stop 3810; JJ park 4716 < 4740);
  the per-thing act timescale (jjfood τ=5 — the strict 7-lock fit, c=5
  the ONLY constant with a nonempty intersection, S=3151 exact; default
  τ=1; ACTN 2002/1605 carry zero Waits — dump extended to rosters
  16/20); Face verbs = PlaySnd verbatim (the landed 01:18 law,
  33901970) at ZERO ticks (the measured cadence).
- THE THREE REGRESSION CLASSES the parent A/B caught (stash renders +
  row-level perframe + event diffs): (1) the held-act-cel persistence
  (laugh under body-16's talk window +1.25; Stella's last cry cel to
  end) → fixed: every cel-commit site replaces action_cel (last writer
  wins on the single sprite-id slot); (2) the eager op-4 commit (demo
  +33 bands via Matt/Susan paras; Stella face-0 @1537) → fixed: face()
  = HEAD no-op; the commit lives in `commit_slot_pose`, called ONLY
  from the immediate hook for SILENT paras (no caption pages —
  structurally unfireable; jjfood's para-23 park), payload 0 = the
  neutral para-clear marker (1-based pose list, art-invisible); (3) my
  own Face-snd removal broke the landed cry law (snd 20005 @1540 gone)
  → restored same round.
- GATES (w27/gate.sh, all five plays, pre-change vs post-change stash
  A/B): bioclass 8.5212→**8.5219** (+0.0007, 5 rows: 3 laugh
  arm-timing = the measured_fire_page TODO, 1 improved cry row, 1
  +0.01); demo **BYTE-IDENTICAL** through the landing (9.6337 both
  arms — the frozen 4.7891 pin is STALE-PRESERVED, pre-existing drift
  from the 10-15/16 waves; median 4.45 + a +33 tail = the open demo
  reconciliation lane); 005 7.5811→**7.5769** (improve; pin also
  stale-pre-existing); philned →**6.0825** (was 6.1700); jjfood
  →**10.0589** (was 10.1945). bioclass re-frozen at 8.5219 (meta
  restamped); corpus refs target/w26/*-w26.perframe.txt. Suite
  **1695/0** (7 net-new pin tests: the cadence table, the hold
  replacement, the park composition, the FIFO, the walk completion).

## Session addendum 2026-10-16 (wave 27, the demo/005 reconciliation) — the index-0 translate is UNIFORM; 8a99e8ab's blit_frame split reverted; demo 9.63→4.84, 005 7.58→7.52

- THE HUNT: demo's stale pin (frozen 4.7891, measured 9.6337 with a
  +33.00 tail of exactly 28 rows in the contiguous band ticks
  1470-2010) was bisected by the parent (git bisect + a build/render/
  cmp predicate per candidate, ~90s each; two predicates: byte-identity
  then mean>9). Byte-first-bad = 06b3425e (wave-36, mean 4.72 — small
  law-backed); MAGNITUDE-first-bad = **8a99e8ab** ("the index-0
  translate is sprite-side only; background blits raw", 9 lines in
  framebuf.rs).
- THE LAW: the index-0→255 translate is UNIFORM across blit paths.
  8a99e8ab's sprite-only split brightened the demo arcade (SCNE 36, bg
  Im08 360): its golden shows the TRANSLATED index-0 ceiling (~99 gray)
  vs raw palette[0] (~159) — 28 rows at +33 = the entire 4.79→9.63
  drift. The S4 classroom probe that validated the split carries no
  discriminative index-0 bg pixels — proven by the revert keeping
  bioclass CMP_EXIT=0 (byte-identical at 8.5219). DemoPairing scout
  independently: the manifest pairing has ±4-tick slack, the pre/post
  event streams byte-identical — no timing shift, pure drawn content.
- LANDED: blit_frame passes translate0=true again (one flag + the
  comment); the bg-blit pin test's row markers shifted off the sentinel
  (index 0 is never a data marker). Gates: bioclass CMP_EXIT=0 · demo
  **4.8437** · 005 **7.5154** · philned 6.0825 · jjfood **9.8677** @435
  (CORRECTED 2026-10-16 PM: the original addendum cited "jjfood
  CMP_EXIT=0" from the STALE Oct-14 gate-run.log — bg_62's stream
  truncated before jjfood and it was never measured that turn; the
  fresh chain run measures 9.8677 (all 435 rows differ: 409 improved /
  26 worsened — the global backdrop law), an IMPROVEMENT from 10.0589 — the
  translate revert also corrects jjfood's index-0 backdrop pixels; ref
  target/w26/jjfood-w27.perframe.txt). demo/005 pins re-struck (the
  +0.055/+0.031 residuals vs the old pins = the wave-36/37 law-backed
  residue, byte-level attributed by the first bisect pass). Suite
  **1695/0**.
- FLEET NOTE: 3 of 4 subagents died on inference-admission errors this
  turn (model pool saturated); the bisect + pixel attribution were run
  parent-direct per the standing rule. 005's two op-1 records verified
  inert-by-data (ACTN 1405 not in RF; char 12 unstaged).

## Session addendum 2026-10-16 (wave 30, the walk-cel attempt + the arm-timing law decoded) — landing held back on the applicability census; arm-timing = text-position pacing (derivable)

- WALK-CEL v1 (implementer died at 1h11m on connection errors; parent
  finished the review + gates): the triple law implemented end-to-end
  (walk_triple/walk_cel_program, the driver wiring, set_walk_cel, +5
  tests, suite 1703/0, bioclass byte-identity held). jjfood REGRESSED
  9.8677→10.0589 (409 rows, every band): the cels drew for ALL walks
  (Lucille 815 ticks) but the golden shows standing art for many
  windows — the LAW is JJ-locked, the APPLICABILITY class is not.
  REVERTED clean (suite 1698/0, bioclass GATE-BYTE-IDENTICAL); the
  work preserved at recomp/target/walkcel/walk-cel-landing-v1.patch.
  The prerequisite = the per-window golden walk-cel census (every walk
  window × triple cels vs family art, NCC-locked).
- ARM-TIMING LAW DECODED (ArmAtText): fire = window_start +
  round_hu(window_len · record_offset / text_len) — reproduces S=3151
  exactly AND all five 33e-RE bioclass boundaries incl. the
  opposite-sides trap; derivable, not a table; the offsets exist where
  the parser discards them. The measured_fire_page TODO's law is
  closed — the landing (parser record-position extraction + the
  scheduler rule) is a clean next lane (fixes bioclass's 3 laugh
  rows + the jjfood act windows).
- D-LANE SCOPED (DLaneScope): tickets 024-027 = stale premises; the
  substance landed via other lanes; ONE real unported body (SDLOGWINPROC
  @ 1108:020c, hh16_raw.c:35333-35973) + the inventory's false
  "ported" claim to correct. C.4 died twice on model admission
  (chronic saturation).

## Session addendum 2026-10-16 (wave 30 correction, review-driven) — JJ never drew: the charge law diverges on his verified walk; gate.sh stale refs fixed

- THE TELL (advisory-verified): char 8 (JJ) emitted ZERO walk_cel
  events — his `move 8 262 39` @4590 COLLAPSED (the collapse path never
  arms a cel program) while the golden holds his q2 walk locks across
  4596-4686: the golden SPREAD the move the port collapses. A
  CHARGE-LAW divergence (not a lookup bug). Tiffanie's triple drew in
  that window instead (her move @4590 spread).
- THE SPLIT: JJ's window worsened +0.184 from TIFFANIE's overlapping
  cels (the mechanism stays unproven on the verified actor); Lucille =
  wash; the 2000-2500 band IMPROVED (−0.151) and 005 improved exactly
  one row (tick 3411, −1.301) — positive walk-cel data points.
- V2 prerequisites named: the charge-law census (golden spread-vs-
  collapse per move; JJ 4590 = the type case) + the walk-cel census
  (which windows golden-show walk art). Patch v1 preserved at
  recomp/target/walkcel/.
- GATE.SH REFS FIXED: the philned/jjfood gate cmps compared the STALE
  wave-21 refs — structurally CMP_FAILing since wave-26 (explains
  bg_62's philned/jjfood CMP_FAILs; the values were always at-pin);
  now pointing at the w26/w27 refs; the pre-fix script kept as
  gate.sh.bak-w21refs.

## Session addendum 2026-10-16 (wave 31, the charge law REWRITTEN + SDLOGWINPROC ported) — the timescale law; the golden never collapses; the half-rate walk

- THE ENGINE LAW (ChargeLawASM): instant-drain iff the thing's
  TIMESCALE +0x36 == 0 (ticks = |payload| × +0x36; the pump's
  drain-until-idle loop 10b0:07b5 pumps the whole program when every
  trailing wait adds zero); +0x36 ≥ 1 → one step per timer tick. The
  port's speech-lag classifier REFUTED (no engine counterpart). The
  +0x36 writer = the open decode.
- THE CENSUS (ChargeCensus2, recomp/target/chargecensus/REPORT.md):
  the golden NEVER collapses (the port misclassifies 4/10 jjfood
  moves as teleports); the golden walk rate = 4.07 px/tick = one
  8.15px step per 2 ticks (duration ≈ 2N) — HALF the port's rate,
  converging with the timescale law at +0x36=2; JJ@4590 = cel cycle
  in place from dispatch + translation DEFERRED ~100 ticks (two
  separately scheduled phases); start ticks script-internal (the
  measured release table = §4); bioclass/demo collapses byte-frozen →
  any fix is script-scoped. V2 spec composed (arm-at-dispatch +
  deferred release + half-rate + the triple).
- SDLOGWINPROC @ 1108:020c PORTED (SDLOGPort2): 1:1 from raw asm
  (extent corrected to 0x20c..0xa22), reloc-resolved calls, the
  WM_TIMER/jumptable laws, 12 pins, the inventory corrected. Suite
  **1710/0** (+12). The D-lane is now FULLY accounted: no unported
  decodable bodies remain.

## Session addendum 2026-10-16 (wave 31 final, CelCensus3) — THE TRIPLE IS DEAD AS A GENERAL LAW: the golden walks on standing art

- THE DECISIVE NEGATIVE (celcensus3/REPORT.md, 252 sweeps/139
  windows): zero +510/+526 locks OUTSIDE JJ's 4590 deferral window —
  inside it the 8510/8104/8526 cycle is REAL and window-exclusive
  (census.json: jj-cycle-1/b8 carries 8526 top-4/5 in all 13 entries;
  jj-post-disarm/b8 has 8510 rank-2 (top[1]) in 7/8 behind 8519, mae
  18.15 at tick 4596 — the cycle rests on the move-batch decode +
  window-exclusivity, not rank-1 pixel matches);
  104-only locks are non-diagnostic (8104 = the stand head).
  Per-actor walk art = POSE/STAND variants (Tiffanie 3500, Chuck 6304/6537, Lucille
  10130/10304) — never the pose-5 triple; the v1 regression explained
  at id level. Pacing SLOW (30-45+ tick holds; one-record-per-tick
  refuted). The walk-in-place class exists ONLY in JJ's 4590
  deferral window. 005@3411 = the creeping baby (no lock in 10,576
  cels; unresolved).
- THE FINAL V2 GATE RULE: per-actor MEASURED walk art (celcensus3
  census.json) on armed walks, the deferred class at the START rec;
  never the synthesized triple; bioclass/demo untouched. The 1994
  reading: the actors walk on standing/pose art with a slow pose
  cycle — no dedicated walk bank exists.

- CORRECTION (2026-10-17, wave-32, parent-verified): the wave-31
  commit message + the addendum's original sentence ("ZERO +510/+526
  locks anywhere") overshot the census's own data. Accurate doctrine:
  the {+510,+104,+526} FORMULA is dead as a UNIVERSAL law; walk art
  is per-actor walk-family banks — JJ {8510,8104,8526} true ONLY in
  his 4590 deferral window (the v2 gate rule stands: per-actor
  MEASURED tables, never the synthesized triple); elsewhere
  Tiffanie 3500-bank, Chuck 6304/6537, Lucille 10130/10304;
  104-only locks never gate; slot pacing stays slow.

## Session addendum 2026-10-17 (wave 32) — THE ARM-TIMING LAW LANDED (all five improve-or-hold); C.4 closed CLEAN; τ defaults to 6; walk v2 spec filed

- ARM-TIMING LANDED (agent ArmTiming; readout `target/w32-arm/READOUT.md`):
  `fire = window_start + round_half_up(window_len·record_offset/
  assembled_text_len)` — record_offset = byte distance from the para's
  opening Speak record to the record's own `<<`, counting text AND
  intervening record bytes (pure AST metadata `CuedCommand` 3-tuple;
  both byte-exact save round-trips hold 6255/6255 + 3285/3285). State
  ops (op-2/op-4) snap the law tick to the first compositor page
  boundary strictly after it (chop splits excluded — Susan's "Index 3,
  NOT 2" trap); op-1 acts fire at the raw law tick in the page walk;
  `measured_fire_page` RETIRED. Test literals: S=3151 EXACT (jjfood sip
  16/137), laugh 3495, all five 33e-RE boundaries 997/1061/1172/1372/
  1515 + Stella 1671.
- GATES (parent re-ran gate.sh + suite): **bioclass 8.5207 @1689** (the
  3 laugh rows each −0.66) · **demo 4.6981 @181** (28/28 moved rows
  improved, ticks 4230-4710) · **005 7.4344 @281** · **jjfood 9.8378
  @435** · **philned 6.0825 byte-frozen (CMP_EXIT=0)**. Suite **1711/0**
  (parent aggregate ×3; hwh-host crate 1,470/0 = lib 1,449 + 21
  integration — the wave-31 "lib 1,470" was the crate total). Baselines
  re-frozen per the re-freeze law (ALL plays improve-or-hold; demo keeps
  its 2 known capture outliers @ticks 0/300, values unchanged); bioclass
  post-freeze gate GATE-BYTE-IDENTICAL; jjfood w26 ref re-struck;
  philned ref re-struck metric-identical (4 rows, ±0.9 = the wave-31
  charge-law rewrite, script-scoped).
- SCOPES (render-forced, each citing its regression): derived STATE-OP
  arming = header version ≥ 110 (the click-anchored v100 corpus keeps
  frozen per-class behavior — universal regressed jjfood 9.9817); the
  op-1 ACT law = `ACT_LAW_PLAYS = {bioclass, jjfood}` (unscoped
  regressed philned 7.2720, act cels smear under click pacing). op-19
  re-timing deliberately NOT landed (frozen; next slice after an
  act-window census). Un-scoping = a future v100 text-assembly decode.
- C.4 CLOSED CLEAN (agent ChromeC4b, third attempt — two died on model
  admission): `token_enter_exit_0f2b` instruction-level 1:1 vs raw asm
  (21 relocs resolved; the 1188:0x1493 caller frame verified; all three
  1018 relays byte-faithful; maint 14/14 + seg1018 31/31 green). Four
  doc-cite nits fixed in-tree (stale 0x33e intermediate, dangling 0x0fad,
  `push si` not `push es` @0x1508, fn_130d arg order). Art ids
  0x386/0x387/0x3aa = Im08 902/903/938 confirmed arithmetic-identical.
- τ LAW (agent TauWriter): thing timescale +0x36 is written ONLY in
  HH16 — zero displacement-encoded stores in all 57 MAIN16 code
  segments (byte scan + capstone agree; the two decomp +0x36 hits =
  folded-base decoys). Writers: AnimateIdle op-0xb handler 1080:0ed5
  (hh16_raw.c:7512, payload = the op record's word); thing ctor seeds
  +0x36 from ds:[0x6348], which the engine sets to **6** at init
  (hh16_raw.c:23316) and scene reset (:25015). **τ default = 6, not 0 —
  τ=0 is opt-in via a script op-0b record** (wave-26's jjfood ACT τ=5
  is exactly such a payload; the port's ThingVm op11 handler is the
  same law). The walk-v2 discriminator (WALK_OPEN_36) therefore lives
  in per-thing act-stream data, not alloc defaults. [INFERENCE flag:
  the ctor store is FINDINGS-cited, not re-derived from ctor asm.]
- TRACE-COLUMNS VERIFIED (agent TraceCols): `collapse 4590 8 8 27` =
  tick/char/N=8/charge (emitter play_hhi.rs:1718-1722) — NOT
  coordinates; JJ stood at (192,41), Δ=(70,−2), N=trunc(70.03/8)=8≤27;
  speed 8 (DEFAULT_THING_SPEED; no ~1 fallback). The chargecensus
  conclusions STAND (golden never collapses; JJ@4590 = deferred
  spread); the advisory's FROM-coords reading refuted at the emitter.
- WALK V2 SPEC FILED: `target/walkcel/v2-spec.md` (agent WalkV2Spec) —
  per-actor measured banks (JJ 8519-zone+8104 window-exclusive;
  Tiffanie 3500; Chuck 6537/6304; Lucille 10130/10304/10330), two-phase
  scheduling (pacer at dispatch at the START rec + measured-release
  translation), half-rate via τ=2 op-0b semantics, gates + v1-negative
  probes, the 1994 pose-cycle reading, WALK_OPEN_36 named open.
  Cross-note (parent, ACT dump): JJ's window ids overlap ACTN content
  (ACTN 803 "act cool" opens 8519; 802 cycles the 8510-8517 zone) —
  consistent with roster-art reuse; the census's no-single-ACTN-program
  negative stands.
- Ledger recount: 71 rows, statuses {matched 21 · ported 47 · no-op 3}
  — unchanged (69-denominator {21,45,3} + the 2 wrapper rows).

## Session addendum 2026-10-17 (wave 33) — WALK V2 LANDED (jjfood 9.7092); the freeze-provenance incident + the engine gate; op-19 CLOSED dispatch-immediate; op-0b authors {10, 0}; the v100 window-clock decode

- WALK V2 LANDED (agent WalkV2; readout `target/w33-walk2/READOUT.md`):
  per-actor measured banks + the release table as pure DATA
  (`WalkProfile`/`WalkMove`, hwh-logic/src/walk.rs — keyed (body,
  dispatch tick), no char_id==8 paths, v1's synthesized rotation CUT);
  two-phase deferred scheduling (position pinned at the START rec
  through the measured release via `hold_until`, then half-rate
  translation; negative-skew windows carried as pre-advance data);
  45-tick bank pacer (≤3 SetCel draws/window); only jjfood loses the
  collapse branch — bioclass/demo/005/philned keep the byte-frozen
  charge law. En-route fixes: the walk VM's sticky dirty flag
  (renderer-side clear at the pump's abspos land), dispatch-tick-0
  `arm_sync` (Billie@0 restage 149→171 = release+2N), same-tick
  op-15→op-3 retarget chaining from the last LANDED step. τ=2 documented
  as the measured stand-in per the op-0b census (below). Probes: zero
  collapses, bank-ids-only walk_cel rows, JJ@4590 pinned through 4690,
  arrival 4705, 3 draws; the 4596-4686 rows improve −3.7…−4.7 each.
- THE FREEZE-PROVENANCE INCIDENT (parent forensic, ~2h): WalkV2 flagged
  the wave-32 bioclass/005 baselines as non-reproducing. Chain of
  evidence: (1) renders cluster by BINARY GENERATION, not tree — the
  freeze-era binary (ArmTiming's 00:30 build) = 976-talkdraw class,
  every later build = 955; the committed source reproduces 955 (three
  independent builds incl. a full cargo-clean rebuild) → the wave-32
  freeze was struck from an UNCOMMITTED intermediate binary; (2) the
  svtts-sidecar hardlink vanished from target/release (~02:21-03:28,
  --bin-scoped builds never restore it) → silent espeak/Null fallback =
  MOUTH-BLIND renders (0 talkdraws) that still write plausible numbers;
  (3) WalkV2's own 02:21 binary had stale-incremental pixel drift
  (identical events, differing frames) — resolved by the full clean
  rebuild. Renders remain deterministic per binary. LANDINGS: gate.sh +
  baseline.sh now ASSERT "SVTTS speech engine up" per render
  (ENGINE-GATE-FAIL); meta.json carries engine + play_hhi sha256-16;
  all five refs consolidated into golden/baselines/ (jjfood/philned
  moved off the w26 refs). Wave-33 re-freeze (parent-ran gate, engine
  gate green): **bioclass 8.5206 @1689 · demo 4.6981 @181 · 005 7.4340
  @281 · philned 6.0825 @506 · jjfood 9.7092 @435** — all five
  improve-or-hold vs the wave-32 pins; suite **1721/0**; five-way
  CMP_EXIT=0 post-freeze.
- OP-19 CLOSED DISPATCH-IMMEDIATE (agent ActWindowC2,
  `target/w33-act/OP19-CENSUS.md`): six op-19 records corpus-wide
  (philned/jjfood zero); every golden-visible op-19 footprint fires AT
  the para dispatch tick (bioclass 1537 cry park-shift @1537; 005
  2102/3556 whole-sprite changes); the window-end coincidences in
  demo's windows are op-2/op-4 state fires already landed; demo 4260 is
  offstage audio-only (unfalsifiable on the video capture). Do NOT join
  the op-1 act law. The arm-timing lane is now fully dispositioned.
- OP-0B AUTHOR CENSUS (agent Op0bDump2, `target/w33-tau/`): the .hhi
  plays contain ZERO 13-byte records ("proto+0x40 canned records"
  refuted — the ctor opens an EMPTY streamable, stream_open_03dd(0));
  exactly ONE op-0b author exists (api+0x20 = 1020:1dc1, push 0xb @
  1dd9, payload = (i16)arg); MAIN16 reaches it from exactly TWO sites:
  **1178:0832 appends 10 (the walk-art arm) · 1178:0933 appends 0 (the
  instant arm)**. τ=2 is REFUTED as a record payload; ctor default 6
  asm-verified (1020:0744-0751, ds:[0x6348]=6). Open: which caller site
  fires when (the DGROUP/vtable decode, `target/w33-tau/NEXT-TICKET.md`);
  ACTN τ=5 (actn_run.rs:50) vs ctor 6 = 1-tick open; port ThingVm::new
  τ=0 (anim.rs:179) vs engine 6 = flagged divergence.
- V100 WINDOW-CLOCK DECODE (agent V100Text2, `target/w33-v100/`): the
  arm-timing scope discriminator = the para window's ANCHOR CLASS (LUT
  provenance), NOT format version — header ≥110 was coincidence. v100
  assembly is version-uniform (jjfood still hits 3151 exactly); the
  click-anchored window = caption-ink onset→clear = speech + human
  idle (philned "go bonkers": dispatch 125-140 early, law 45-60 late,
  golden truth in (4205,4220] ⇒ speech span ≈ 193-216 vs click window
  285); merged caption pages (59→37 segments) strip the state snap's
  interior boundaries (005 survives the ≥110 gate BY ACCIDENT — its
  fire traces are byte-identical). Un-scope path = W34-WINDOWCLOCK:
  per-caption-page corpus LUTs + speech-span act clock + window-quality
  predicate replacing ≥110.
- 005 WALKER DECODED — WRONG ART, NOT FLOOR (agent BabyCensus005b,
  `target/w33-baby/`): the port walks char 3 as the stock body-19
  baby-in-highchair (cel 19102, MAE 0.00/NCC 1.000 lock, one static cel
  slid, zero cycling; the body-19 triple 19510/19526 exists but never
  draws); the golden shows a man that locked NO shipped cel (SUPERSEDED 2026-10-17 wave-34 by the CAST-LAW decode: the art IS stock — see the wave-34 addendum; the man = Matt family 13, resolved by SLOT arithmetic the port's name-keyed cast_body misses; originally misread as absent from all 4,531 shipped
  cels (best mae 19.10 @ NCC 0.000 = degenerate) — user-corpus art
  outside the ISO banks. Stacked: mirrored geometry (enters x734 vs
  golden off-left; script `<<3 3 -72 69>><<3 3 257 68>>` = enter
  off-left, walk right), ~115 ticks late, 2× fast; char 1 corroborates
  (instant collapse @3555). Celcensus3's §5b null EXPLAINED. New lane:
  the custom-cast pipeline (Char recipe → art resolution on the VM
  disk) gates every user-corpus play; the walk-job direction/start bug
  is a separate decode.
- FLEET NOTE: 4/5 scout-pool dispatches died on inference admission
  (qwen saturation) — all relaunched on the task pool and delivered.
  Ledger recount: 71 rows, statuses {matched 21 · ported 47 · no-op 3}
  — unchanged.

- CORRECTION (2026-10-17, wave-34, CustomCast2 decode): the "custom
  user-corpus art outside the ISO" attribution above is SUPERSEDED. The
  v110 cast law is pure SLOT arithmetic — sprite family =
  ACTR[9+slot+1] (FUN_1170_2010 key `*(cast+0x18)+slot+1`,
  main16_raw.c:33278; family `*(ACTR_rec+8)*1000` :33213); the NAME is
  never consulted and body_type is editor-picker junk. 005 renamed four
  slots (slot 3 = "Double O 5" is MATT family 13; char 1 = Gus family
  11 — head cel 13104 locks the golden head zNCC 0.865/0.844; 20/20
  prediction check across all plays). The port's name-keyed cast_body()
  (player.rs:388) falls back to body_type 19 (Baby) on renamed names —
  THAT is the entire wrong-art defect. No user-cast storage exists in
  the product (ISO = 19 data files; Mac install = 8 items; the corpus
  plays are Theatrix's own 1997/98 submission-archive downloads,
  CRC-verified). The Walker band's wrong-art + the JjfoodResid cast
  backbone both route to W35-CASTLAW (the slot-law port). Honest
  residual: golden Matt/Gus bodies never byte-lock a Win cel (the Mac
  build's body renders differ; heads lock) — the CloudMounter Mac
  session volume was offline at decode time; reconnect to finish.

## Session addendum 2026-10-17 (wave 34, W34-WINDOWCLOCK agent A) — the speech-span window clock LANDED: per-page corpus LUTs + the window-quality predicate un-scope the arm-timing law from its render-forced gates; philned 6.0418, jjfood 9.6952, bioclass byte-identical, demo holds; the go-bonkers falsifier measured at 4228 (bracket (4205,4220], miss = the sidecar voice rate, not the law)

- THE PREDICATE (`window_quality_clock`, play_hhi.rs): LUT segments >
  speak paras ⟺ per-page segmentation available. Census: every merged
  LUT has segments == paras (philned 37/37, jjfood 25/25, 005 25/25,
  bioclass 15/15, demo 19/19 — the corpus LUTs merge pages 1:1 per para
  and the script-paced LUTs transcribe 1:1), so ONLY the per-page
  regenerations pass (philned-pages 59 > 37, jjfood-pages 47 > 25).
  Plays that fail keep the wave-32 scopes as the frozen fallback
  (derived state: header fields[0] >= 110; acts: ACT_LAW_PLAYS) —
  bioclass/demo/005 render UNTOUCHED (bioclass CMP_EXIT=0 byte-identical
  at 8.5206; demo 4.6981 = pin exactly).
- PER-PAGE LUTs (NEW files, the frozen merged durations.json untouched —
  the baselines bind it): golden/macos9/sessions/user-corpus-captures/
  {philned/philned-pages.json (59 segments), jjfood/jjfood-pages.json
  (47)}. Regenerated by tools/corpus_pages_lut.py with the SAME 005-method
  caption-ink scan the merged LUTs document (ink (213,216,148) dist<45,
  rows 394..412/413..439 x cols 330..950, on >60px, supplemental >30px
  short pages, XOR-flip >0.45 page runs, end = first clear/flip frame —
  `clear_frame` validated against ALL 37+25 merged windows). philned:
  55 strong runs + the 4 documented short pages = 59; jjfood 47. Pages
  grouped per para by the merged windows themselves (merge = [first
  onset, last end]); page texts = contiguous byte ranges split at the
  sentence/clause/word tier nearest each measured flip's byte proportion
  (the VM page count EXCEEDS the 76-byte chop-span count — 59 vs 53
  philned, 47 vs 40 jjfood — the original pages per clause: band-crop
  crops confirm "Phil, a science nerd," etc.; see
  target/w34-clock/para0_pages.png). Interior drain boundaries return ->
  snap_state_fire faithful without the version gate.
- SPEECH-SPAN ACT CLOCK (wave-33 decode landed): for predicate plays the
  law window = the para's SYNTHESIZED SPEECH duration (the sidecar PCM,
  ceil(len/2/735) ticks) anchored at the para's speech start — sidecar
  mode synthesizes per-page BEFORE dispatch (pure, ordering-safe);
  default mode reuses the existing pre-dispatch pcm. The state-op gate
  arms over the speech span snapped to MEASURED page boundaries; a para
  whose schedule is single-page ([onset, clear] only) has no interior
  drain point and keeps the frozen immediate behavior per-para
  (`speech_clock_para_snapable`).
- GATES (PRIVATE recomp/target/w34-clock/, own TMPDIR + gd-cache; suite
  1724/0 = 1721 + 3 new law tests): bioclass **CMP_EXIT=0 byte-identical
  8.5206** · demo **4.6981 @181 = pin** · philned **6.0418 @506 (pin
  6.0825, −0.0407; 84 rows moved, 68 imp / 16 reg)** · jjfood **9.6952
  @435 (pin 9.7092, −0.0140; 164 rows moved, 91 imp / 73 reg)**. Derived
  state + act law UNSCOPED on both corpus plays via the predicate.
- THE FALSIFIER MEASURED (w33-v100's golden bracket (4205,4220]):
  philned's "go bonkers" para — per-page window [4080,4365] splits into
  VM pages [4080,4215]+[4290,4365] (the band TRULY BLANKS 4215-4290);
  the sidecar's own PCM = 222 ticks -> act window [4080,4302]; AST
  record offset 70 (Para::action_offsets; the w33 readout's 68 used a
  stream-start 2 bytes earlier) -> fire = 4080 + round_hu(222·70/105) =
  **4228, events.jsonl EXACT**. Golden burst starts in (4205,4220] —
  the landing is 8 ticks late = LESS THAN ONE 0.5s capture frame; the
  bracket needs L_s ∈ (187.5,210] at offset 70, the sidecar voice
  speaks it in 222. The act ROWS confirm the landing: 4220 −0.47,
  4235 −0.09, 4250 −0.36, 4265 −0.36, 4280 −0.36 vs the pin. The miss
  is the SIDEcar voice rate on this line (the same clock hits jjfood's
  sip EXACTLY: 3141 = 3105 + round_hu(297·16/137); sip rows −0.17..
  −0.57). Known cost, named: jjfood's PARA-END laugh fires at the
  render's speech end (3416) where the original's window/speech ends
  3495 — the sidecar speaks that para 93 ticks faster than the original
  (rows 3501-3546 +1.66); a per-play speech-rate census (the w33
  hand-off's ACTN-timescale census sibling) is the follow-up lever.
- philned's remaining +0.19x6 band (5345-5435) rides the newly derived
  state ops (fires 975/1050/1185/1290/1380/1755... at measured page
  onsets; slot fires 21 -> 47) — net philned still improves.
- WALK CHARGE untouched (charge_ticks stays the para's bound caption
  span — the walk v2 collapse law is gated on it; same conflation the
  w33 readout flagged, deliberately not touched this wave).

## Session addendum 2026-10-17 (wave 34, fleet B-E + parent gate) — the op-0b caller law + the dis_ne table fix; the 005 geometry laws; THE CAST-LAW decode (slot arithmetic, no custom art); the jjfood residual decomposition; five-way CMP_EXIT=0 re-freeze

- PARENT GATE (engine-gated, pages LUTs wired into gate.sh): bioclass
  **8.5206 CMP_EXIT=0** · demo **4.6981 CMP_EXIT=0** · 005 **7.4340
  CMP_EXIT=0** (predicate-inert by design) · philned **6.0418 @506** ·
  jjfood **9.6952 @435** — all five improve-or-hold; philned/jjfood
  re-frozen (max-pairs: philned keeps its 2 documented capture outliers
  @ticks 5/20, jjfood 12.14 < 20); suite **1724/0** parent-ran. The
  arm-timing law is now UNSCOPED on both corpus plays via the structural
  predicate — the ≥110/ACT_LAW_PLAYS gates remain only as fallback for
  merged-LUT plays.
- THE dis_ne TABLE BUG (agent Op0bCaller, `target/w34-tau/`):
  tools/dis_ne.py pins MAIN16's segment table at ne+0x20/base 5 — the
  TRUE table is at **ne+0x40, base 1** (the word at ne+0x22 is the
  non-resident-name LENGTH, misread as a row); entry 57 = cite 0x11c0
  flags 0x0d61 = DGROUP (file 0x8c000, len 0x5196). All prior code
  anchors still verified (the 4-row shift was masked). Corrected decoder
  at `target/w34-tau/ne34.py` (NOT yet merged into tools/dis_ne.py —
  needs a dedicated verification pass; use ne34.py for new MAIN16
  decodes).
  MERGED 2026-10-17 (w35): tools/dis_ne.py now reads MAIN16's table from
  ne+0x22/base 1 (HH16/UNLOCK pins untouched; CLI unchanged; dated header
  note in the tool). Sweep `target/w35-disne/` (sweep.log + sweep_disne.py):
  37 corpus cites — 34 resolve IDENTICALLY under both laws, 3 newly
  resolvable (0x11b0 EH seg ×2, 0x11c0 DGROUP), 0 changed; junk rows 1-4
  byte-match the w33 wording. Byte-level corrections to the lines above:
  ne+0x20 = the module-import COUNT (14; dword ne+0x2C = 0x2e1 →
  "\x0aMAIN16.DLL" non-resident table), not "non-resident-name LENGTH";
  DGROUP carries 135 reloc records at the code-seg law (+4; 134 full +
  the 135th EOF-truncated by 2 bytes; every t1 ∈ 1..57; fl=3 PTR32
  far-pointer initializers, e.g. DGROUP:0x2cc0 → 0x1170:0x132e), not
  0 records. DGROUP identity string-proven:
  0x2b06 "Attempt to insert a nil token in Show::insertTokenGeneral",
  0x2cc8 "Bad instruction type in ActionSequence::runStage", 0x4f0c BSS
  zeros (the popup.rs:3 runtime api slot).
- THE OP-0B CALLER LAW (Op0bCaller): job vtable @1178:09c2 {1050:2a14,
  NULL, 1178:0308 dtor, 1178:0361 dispatch}, vptr proven by the
  callback lcall @1058:1de9-1dec. Dispatch `cmp si,-1` @1178:0376:
  phase −1 → **ARM_ZERO** (payload 0, api+0xfc(1,id) only); both program
  setups (05bf/0624) call **ARM_TEN 080e** (payload 10 + walk-art
  attach); the op-10 event carries callback 1058:1dab re-entering
  dispatch(phase+1…−1). Pacing: the wait builder NEGATES
  (`imul ax,ax,-1` @1020:1cde), every cel/pos record appends a trailing
  wait(-1) (@1020:1b5c/1c1e/1cb4), and only negative waits scale by τ
  (hh16_raw.c:7386-7391) → τ=10 paces 10 ticks/wait — reconciling the
  v2 pacer's 30-45+ holds (k×10) but NOT the 2-tick translation steps
  (reachable τ ∈ {0,6,10} ⇒ {1 total, 6/step, 10/step}; the 5× tension
  has two candidate collapses + the exact re-measure named in
  `target/w34-tau/NEXT-TICKET-FROM-CALLER.md`). VERDICT: the τ=2
  measured stand-in STAYS; the v2-spec discriminator rewrites from "τ
  value" to ARM CLASS (10=deferred/paced, 0=instant collapse, 6=unpaced
  default).
- THE 005 GEOMETRY LAWS (agent Walk005Geom, `target/w34-geom/`): (1)
  START = cross-play slot bleed — walk.rs:452-459 keys entry anchors by
  SLOT only (char 3 → 734 = another play's Tiffanie anchor); the engine
  takes FROM = the thing's LIVE position (executor 10a8:0556
  disassembled, visible-thing path @057f-058b) else the offstage
  getter; 005's char 3 pins at (-72,69) per the script itself. (2)
  DIRECTION = sign(x1−x0), no side-byte law (the side byte selects only
  the recorder text, 11c0:1b48/1b63). (3) CLOCK = op-15/op-3 fire at
  dispatch ungated + τ=0 pacing vs golden's measured 114-tick release
  at half rate; 005's LUT covers only 5 segments (the +204 absolute
  drift = unbound-heuristic timeline). Chaining is CORRECT (each op
  arms from the thing's current position); char 1 = the frozen
  charge-law collapse class (N≤45), DISTINCT from the deferred set.
  FIX-SPEC.md filed (play-keyed entries + τ=2 profile + release data),
  gated by walk-trace probes not MAE. Walk-ctor cite corrected in the
  ledger (1178:025c, speed literal 20 byte-verified @1178:02e7).
- THE CAST-LAW DECODE (agent CustomCast2, `target/w34-cast/`) —
  SUPERSEDES the w33 "custom art" reading: v110 sprite family =
  **ACTR[9+slot+1]** pure slot arithmetic (FUN_1170_2010 key
  `*(cast+0x18)+slot+1` main16_raw.c:33278; family `*(ACTR_rec+8)*1000`
  :33213); the NAME is never consulted; body_type is editor-picker
  junk. 005 renamed four slots (slot 3 "Double O 5" = MATT family 13,
  head lock zNCC 0.865/0.844, 20/20 prediction check; char 1 = Gus
  family 11). The port's name-keyed cast_body() (player.rs:388) falls
  back to body_type 19 (Baby) on renamed names — the entire wrong-art
  defect. NO user-cast storage exists in the product (ISO 19 files; Mac
  install 8 items; the corpus plays are Theatrix's own 1997/98
  submission-archive downloads, CRC-verified). W35-CASTLAW = the
  slot-law port + 005 re-diff. Honest residual: golden Matt/Gus BODIES
  never byte-lock a Win cel (Mac body renders differ; heads lock) —
  the CloudMounter Mac-session volume was offline; reconnect to finish.
- THE JJFOOD RESIDUAL DECOMPOSITION (agent JjfoodResid,
  `target/w34-resid/`; row MAEs replicate the frozen perframe at max
  delta 0.0000 on 435/435): port region holds 7.92 of the 9.7092 mean
  (82%); every row ≈ 1.40 chrome + 0.229·S + 0.197·D. TOP
  CODE-ADDRESSABLE LEVER = the ACTN cel-CONTENT law (~150-160 rows,
  35-37%, expected −0.5..−0.9: fire timing proven right, both engines
  park static in DIFFERENT art — para-long cel mismatch, placement
  exact); co-lever = the cast-law backbone (≈ −0.6..−1.0, routes to
  W35-CASTLAW); band E = talk-state base-cel class (largest dynamic
  elevation); WINDOWCLOCK's interior blanks validated 20/20 but carry
  only ≈ −0.05; walk residuals ≈ −0.02; band I = capture alignment
  (not addressable). Next-ticket leverage order: ACTN content >
  CASTLAW > talk-state cel > speech-rate.
- FLEET NOTE: 1 scout death (503 after 10 retries) — relaunched on the
  task pool and delivered. Ledger recount: 71 rows, statuses {matched
  21 · ported 47 · no-op 3} — unchanged.

## Wave-35 addendum — W35-SPEECHRATE (sidecar voice-rate census)
The rate law is PER-VOICE, measured over 109 bound paras (five LUT plays: philned 37,
jjfood 25, 005 25, demo 19, bioclass 4-of-19 bound): golden window / sidecar PCM
medians per voiceType span 0.415 (vt12) .. 1.316 (vt10) with the SAME ratio
reproducing across independent plays and capture types (vt5 0.816 in 005 AND demo;
vt7 0.421 across 005/demo/philned; vt1 1.054 bioclass+philned) — not one constant,
not load-dependent, and NOT the DGROUP 0x3c5c table (corr +0.24; that table
byte-decodes from HH16.EXE file offset 0x7405c as [0,8,11,15,13,33,38,18,27,23,21],
11 entries, dispatched via SVSync-1008 → FUN_1130_0814 → FUN_1080_0487; the app's
rate writer FUN_1198_1147 special-cases only vt1→7/2→0/3→0 — the per-personality
rates lived in the absent SVTTS.dll, so a measured table is data-carried like
WalkProfile). Both w34 residuals reconcile: go-bonkers = vt23 (bracket
k∈[0.848,0.949), rec. 0.897 → fire 4213 in (4205,4220]); jjfood laugh = vt20
(k = 390/311 = 1.254 → fire 3495) — corrections read "recomp/target/w35-rate/".
STALE-NUMBER FIXES vs the w34 handoff: laugh-para sidecar = 311 (not 297), fast-by
79 (not 93); the sip fires at 3141 = 3105 + round_hu(311·16/137) exactly (the 297
arithmetic gave 3140). Known cost of k20: the same para's sip moves 3141→3151 (+10)
— mid-para acts may pace on word sync, not linear fraction (act-clock lane question).
Fix spec (DO-NOT-LAND, expected deltas + verifier checklist):
w35-rate/FIX-SPEC.md; next ticket w35-rate/NEXT-TICKET.md (W35-RATELAND → VERIFIER).
New tool kept: crates/hwh-app/src/bin/rate_census.rs (the census measurement bin,
validated 50/62 byte-exact vs the w34 render logs, ≤+3 ticks elsewhere). No engine
code touched; pins untouched.

## Session addendum 2026-10-17 (wave 35, fleet) — THE SLOT-CAST LAW LANDED (005 7.4340 → 7.1074; a latent scene-sound i16 bug exposed); dis_ne MERGED (37-cite sweep, 0 changed); the ACTN content law REVERSED (no end-latch — the frame-4 base); the per-voice rate table

- W35-CASTLAW LANDED (agent CastLaw, `target/w35-cast/`): cast_body()'s
  v110 branch is now pure slot arithmetic — key = 9+slot+1, family =
  the ACTR record's +8 field WHICH IS THE RECORD'S OWN ID
  (FUN_1068_0e9a stores the fetch key at +8; every imul-0x64 proves
  it), asserted against the live ACTR registry; names + body_type
  non-authoritative (the name-keyed actr_by_name path DELETED). Gates:
  bioclass **8.5206 CMP_EXIT=0** · jjfood **9.6952 byte-identical**
  (canonical names ⇒ provably untouched) · suite **1725/0** (three
  test classes incl. 005's renamed slots 1/3/6/12 → 11/13/16/22) ·
  **005 7.4340 → 7.1074** (walker band 4.3272→3.0355, 26/26 rows
  improve-or-hold; Matt draws at the old walk path's +75px offset =
  the geometry lane's residual). NO 005 re-freeze yet.
- LATENT BUG EXPOSED (root-caused, NOT landed): 005's +515.49 block
  (18 rows @3936-4191) = ACTN 2201's sfx 22001 → play_snd_at's
  `id>=1500 → id−1500` predicate → scene "20501" → `205010 as i16` =
  8402 → Im08 8402 drawn over the 68-token black clear where golden
  stays black. CastLaw's A/B (slot 12 held at the old body) rendered
  **5.2729 @281 all<20** — the slot law's own effect is ≈ −2.16; the
  one-line SCNE-existence guard is queued (expected 005 ≈ 5.27).
- W35-DISNE MERGED (agent DisneMerge, `target/w35-disne/`):
  tools/dis_ne.py now reads the true MAIN16 segment table (ne+0x22 =
  0x40, base 1; the old ne+0x20 word = the module-import COUNT 14,
  not a length). Regression sweep: 53 overlapping rows byte-identical
  (the 4-row shift was masked — 0 code cites changed); 37 PROGRESS/
  FINDINGS cites = 34 SAME + 3 previously-OUT-OF-RANGE now reachable
  (11b0:0000/030b entry 55 @0x86a00; 11c0:2b06 = DGROUP); DGROUP
  decodes (135 reloc records, 134 full + 1 EOF-truncated; fl=3
  PTR32 far-pointer initializers) and is string-proven ("Attempt to
  insert a nil token…", "Bad instruction type…").
- W35-ACTN (agent ActnContent, `target/w35-actn/`) — the end-latch
  premise REVERSED: NO end/latch field exists (183/183 ACTN records
  consume exactly their bytes; census bin kept as
  hwh-assets/examples/actn_end_field.rs). The act end = api+0x2c →
  thing+0x34=−2 (a pure state store; runner jump table @1178:0x564);
  the act cels draw on a TRANSIENT layer and the actor's family base
  re-asserts — golden parks the x104-class UNMIRRORED FRAME-4 base
  (Chuck tree 6102/6104 @0.676; JJ dog 8104) + face detail overlays
  (tree shades 6000, dog 8000 — never drawn by the port). The port's
  defect = select_actor_art's v100 frame-2/mirrored default (6152
  @0.697 self-lock, twins 0.278). FIX-SPEC F1 (base_frame 2→4,
  mirror = op-12 latch only; expected −0.4..−0.7) + F2 (philned
  re-measure guard) + F3 (the face-detail lane) — NOT landed
  (CastLaw owned the wave's tree).
- W35-SPEECHRATE (agent SpeechRate, `target/w35-rate/`): the rate law
  is PER-VOICE CONSTANTS (109 bound paras; each voice reproduces its
  golden/PCM ratio across independent plays — vt5 0.816 in 005+demo,
  vt7 0.421 across three; spread 0.415..1.316). Both anchors
  reconcile: go-bonkers Ned vt23 k=0.897 → fire 4213 DEAD-CENTER in
  (4205,4220]; the jjfood laugh Chuck vt20 — the sidecar speaks 311
  ticks (the handoff's 297 was stale) → k=1.254 → fire 3495 EXACTLY;
  the sip corroborates 3141 = 3105+round_hu(311·16/137). Engine
  truth: the 0x3c5c table does NOT encode rates (asm-proven;
  per-personality rates lived in the absent SVTTS.dll) — the table is
  data-carried. FIX-SPEC filed with one bounded cost flagged (the
  same para's sip moves 3141→3151: mid-para acts may pace on word
  sync, not linear fraction — both rows' numbers recorded).
- WALK-005 GEOMETRY (agent Walk005L): rebased on the CastLaw tree and
  in flight at wave close — its gates land next wave with the
  scene-sound guard.

## Session addendum 2026-10-17 (wave 35, wrap-up) — the "part-1 is red" claim RESOLVED as a worktree-data false alarm; the 005 geometry landing HELD BACK on the MAE gate

- THE FALSE ALARM (parent forensic, closed): an isolated-worktree test run
  at 38445817 reported play_hhi 32/5 RED, suggesting the scoped part-1
  commit did not stand alone. Root cause: GIT WORKTREES DO NOT CARRY
  GITIGNORED DATA — five play_hhi tests legitimately read the golden
  captures (golden/macos9/**) and the RF resources (iso_extract/**);
  symlinking BOTH into the worktree turns the same commit 37/0 GREEN
  (verified end-to-end). 38445817 STANDS; no healing commit needed.
  METHODOLOGY LAW (standing): any worktree-based suite verification of
  this repo MUST link golden/macos9 + iso_extract first; live-tree
  `cargo clean -p hwh-app` + re-run independently confirmed 37/0.
- THE 005 GEOMETRY LANDING HELD BACK (agent Walk005L, artifacts
  `target/w35-geom/`): on the CastLaw tree the geometry fixes
  REGRESS 005 — combined 7.1074 → 7.1233 (+0.016; geometry-only
  variant 7.4556) — failing the improve-or-hold gate exactly as the
  art-vs-geometry risk predicted (Matt's golden body never byte-locks a
  Win cel, so right-place-wrong-art scores worse). The walk.rs/anim.rs
  edits were reverted clean; the FIX-SPEC stays filed for a future
  landing AFTER the Mac-session body-art question resolves (the
  CloudMounter volume) or the scene-sound guard changes the band. The
  residual play_hhi.rs diff (the cast-law call-site comment) lands with
  this wrap-up.
- NEXT QUEUE (unchanged): the asm-anchored SCNE/sfx dispatch decode
  (the ≥1500 id class — engine law, not a guard), ACTN F1 (the
  frame-4 base, expected jjfood −0.4..−0.7), the per-voice rate table,
  and the Walk005L agent's final readout when it delivers.

## Session addendum 2026-10-17 (wave 36) — the SCNE/sfx decode + the 005 re-freeze; the holding pattern broken

- THE DECODE (5-agent org-task fleet; full anchors
  `target/w36-sfx/FINDINGS.md`): the engine's sound path has NO ≥1500
  band check anywhere in code — an exhaustive 0x5dc scan of HH16.exe +
  MAIN16.DLL found zero code hits (2 raw `dc 05` bytes, both in
  reloc/table data). ACTN Face op (tag 1) → api slot +0x30 (HH16
  entry-16 fixup pair #12 → 1020:1cf8) → thing-VM op4 record {a=id} →
  VM drain 1020:16b3 → 10e0:2bdf → waveAddMacSND 2c76 → FUN_10e0_039d →
  LoadResource('snd ', id) VERBATIM (fourcc bytes at the call site).
  For 005's ACTN 2201 the id 22001 = laugh_22001.wav (ACTORS4.RF);
  zero stage side effect. The port's ≥1500→SCNE backdrop law had no
  binary counterpart on the ACTN lane — the pre-wave-36 005 chain
  (22001 → "scene 20501" → ×10 → i16 8402 → Im08 8402 over a black
  clear = the +515.49 block) was a port artifact.
- THE ROUTE GUARD (player.rs): `play_snd_at` = the engine-verbatim mix
  law; the SCNE-band stage block moved VERBATIM to the new
  `play_snd_cue` (the op-5 script-cue lane, whose engine handler body
  is still undecoded — frozen op-5 behavior preserved by construction:
  play_hhi's PACING and fallback branches both route the cue lane;
  shot.rs carries the w36 caveat on `scene_sound_scene`). Census
  (w36-portaudit): every ACTN Face arg in all five plays is ≥1500
  (roster×1000 band) — only 005 (22001→8402) changed pixels under
  pinned renders; philned's latent 23002→18412 site is closed by the
  same guard; jjfood was already predicate-proof unpinned.
- THE GATE (all-improve-or-hold law; gate.log `target/w36-ab/`):
  bioclass 8.5206 CMP_EXIT=0 · demo 4.6981 CMP_EXIT=0 · philned
  6.0418 CMP_EXIT=0 · jjfood 9.6952 CMP_EXIT=0 · 005 7.4340 →
  **5.2729** @281, 281/281 < 20 (CMP_FAIL = the fix's fingerprint),
  post-freeze re-render **CMP_EXIT=0**. Baseline re-frozen per the
  w36-gateprep RUNBOOK (meta: pairs 281, mean 5.2729, engine
  svtts-sidecar, play_hhi sha 6e66b7116e293b92). Event-level A/B:
  `sound_play 22001` fires on both trees; `bg Im08 8402 (scene sound
  22001)` exists ONLY on the clean tree — gone under the guard.
- ALSO THIS WAVE: the suite certified 1724/0 pre-guard AND post-guard
  (hwh-host 1,471 = lib 1,450 + 21 integration — the header stamp is
  fixed); EnvSanity proved the harness clean (005 7.1074 exact,
  bioclass CMP_EXIT=0, banners up); GatePrep documented that
  baseline.sh pins only bioclass — the 005 freeze is the wave-20
  manual-replication precedent, now runbooked. CloudMounter volume
  STILL OFFLINE — the Matt/Gus body byte-lock check stays blocked.
- NEXT QUEUE: the 005 geometry FIX-SPEC retry is UNBLOCKED (the band
  changed, exactly the wave-35 landing condition); ACTN F1 (the
  frame-4 base, expected jjfood −0.4..−0.7); the per-voice rate table;
  the op-5 cue handler decode (the one remaining undecoded sfx lane).

## Session addendum 2026-10-17 (wave 37) — ACTN F1 REFUTED by whole-render A/B; the op-5 lane decoded (no handler exists)

- F1 (the w35 FIX-SPEC's jjfood frame-4/unmirror base law) DOES NOT
  LAND. Three law-shaped variants, each gated by the frozen jjfood
  render (artifacts `target/w37-ab/`): HEAD 9.6952 · A (frame 4 +
  unmirrored None-arm) **9.80** · B (frame 4 only) **9.83** · C
  (unmirror only) **9.75** — every shape REGRESSES; the landed law
  (frame 2 + the v110 speaking-mirror fallback) is the best fit. All
  edits reverted; hwh-host lib 1450/0 re-verified post-revert; the
  tree is byte-identical to `3b50ba36` (progress.html only).
- WHY THE SPEC WAS WRONG (w37-asm/FINDINGS.md): the w35 §3 NCC tables
  ran on a broken golden chain (`gold_640` resamples the whole
  1280×768 desktop to 640×455 — locks land off-actor). Re-derived on
  the 1:1 chain: park t3306 fits **6101/6102 (frame-2 unmirrored)
  0.9179** ABOVE 6104's 0.9085; idle t936 = 8104 0.9135 (the one
  frame-4 win, already pin-served); band E speech/listening rows are
  Some-arm mirrored twins (t1836 = 8354(M) 0.8976) F1 cannot touch.
  The engine pins NO v100 base-frame default anywhere (authored-data
  verdict, anchors in FINDINGS §2); the base-art lever's whole ceiling
  is ≈ −0.08 (w37-resid MAP.md) — the −0.4..−0.7 prediction was an
  artifact of the broken chain. F2 stands as measured (w37-philned:
  philned = 2/52 + speaking-mirror, per-play). FIX-SPEC carries the
  dated REFUTED note; F3 (overlays 6000/8000) is the only live
  sub-lane, re-derivation-gated.
- THE OP-5 LANE DECODED (w37-op5/FINDINGS.md): the engine has NO op-5
  sound-cue handler AT ALL — all four MAIN16 dispatch surfaces
  enumerated (the 24f1 applier's vtable-only drain; the setting-job
  executor kinds {2,3,4,7,e,f,10,12,13} with no 5, miss = bare
  epilogue; dispatcher A's table without 5; the START-class kind-5 =
  the UpdateStage-clear instruction, id never read); the VM op5
  emitter slot +0x28 has zero far-call sites; FUN_10f0_04c1's callers
  are all seg-10f0-internal scene machinery. `play_snd_cue`'s SCNE
  stage block is therefore NOT engine law and is REMOVABLE — but
  pin-neutral in the five pinned renders (demo's 1538/1544 are the only
  ids that reach the block, and demo's gate flags carry `--bg 600`, so
  bg_override suppresses the switch there; the unpinned case rests on
  the shot-op-coincidence argument), so its removal is a separate
  decode-arbitrated landing, queued. Corollary for ticket 003: the
  engine produces NO cue audio for demo's `<<5 1538>>` at t0 — any
  ambience is SCNE[8:10] at scene entry (the phantom-cue prediction).
- NEXT QUEUE (revised): the per-voice rate table (W35-RATELAND,
  philned −1.66 potential); the play_snd_cue stage-block removal
  (decode-backed, pin-neutral); the 005 geometry retry (unblocked by
  w36, art-gated by CloudMounter); F3 overlays re-derivation; ticket
  003 phantom-cue check.

## Session addendum 2026-10-17 (wave 38) — the op-5 SCNE stage block REMOVED (no engine handler); RATELAND ticketed; F3 dead, mouth-overlay lane live

- THE LANDING (5-agent fleet; w38-census + w38-pinproof): the wave-36
  `play_snd_cue` SCNE stage block is DELETED — the engine has no op-5
  handler at all (w37-op5), so every sound is the verbatim
  `play_snd_at` law. `play_snd_cue` itself deleted (its body had
  collapsed to a delegation — a second name for one law); both
  play_hhi callers repointed; `scene_sound_scene` + its test deleted
  (`scne_bg_family` SURVIVES — shot/opening consumers); `bg_override`
  died with the block's sole read (field+init+write removed; `--bg`
  remains a plain `set_bg_id` pin). Pin-neutrality PROVEN per play:
  census — only demo carries ≥1500 op-5 ids (1538@tick 315,
  1544@tick 2880); demo's gate flags carry `--bg 600` → the early
  return fired before any switch (events.jsonl:328/:2961 — the two
  "(bg override active)" lines, gone in the post-removal render while
  "bg Im08 600 (override)" persists); the other four plays' op-5 ids
  all < 1500 (bioclass max 1128, 005 1014, philned 1128, jjfood
  1004) — block unreachable. GATE: all five CMP_EXIT=0, GATE-DONE,
  banners up; suite 1723/0 (−1 = the dead test, zero failures).
  BONUS HAZARD CLOSED [w38-pinproof §4]: unpinned, a kept block would
  have mis-rendered demo ticks 2880-3240 (cue 1544 precedes shot 20's
  bg 440 by 360 ticks) — removal closes the hazard rather than
  creating one. Audio/pacing untouched by construction (the block ran
  after `n`; MIX_CURSOR/CUE_WINDOWS/PACING key off `n` only).
- W38-RATELAND TICKETED (w38-rate/TICKET.md, executable next wave):
  stage-1 per-voice rate constants `[20]=1.254, [23]=0.897`, else 1.0,
  data-carried like WalkProfile; applied ONLY inside the two
  `window_clock_play` speech_window constructions (the window-clock
  plays; vt in scope at both); bracket recomputed at integer ticks —
  k23 ∈ [0.851,0.946], round(222·0.897)=199 → pose fires 4213 ∈
  (4205,4220] ✓; jjfood laugh 3416→3495 golden-exact, sip 3141→3151
  accepted (≤1 frame from w34's frame-diff preference). Byte gates
  double-protected: bioclass/demo/005 fail the window predicate AND
  carry no vt20/vt23 paras (census CSVs) — k provably unreachable.
- THE COUPLING VERDICT (w38-pacing/VERDICT.md, armrate.py replicates
  the fire law and reproduces every literature anchor): rates couple
  to act/state fire pages THROUGH window_len ONLY — fire =
  window_start + round_hu(len·off/text); the fraction inputs are pure
  script bytes; window start stays LUT-owned. Sensitivity: 16/47
  records move, 10 cross caption-page boundaries (the phi27 pose
  4228→4213 into the golden bracket; the pi21 sip across 3150 by 1
  tick — golden truth split 3141/3151, ≤1 frame). The walk/τ law is
  rate-IMMUNE (charge_ticks = LUT span; the w34 re-measure needs no
  rate term). Transcription correction: philned pi27 = off/L=68/102
  (not 70/105).
- F3 DEAD, SUCCESSOR LIVE (w38-f3/REDERIVE.md, the 1:1 chain — base
  rows reproduce w37-asm's published NCCs exactly, proving the
  instrument): Im08 6000/6001/8000/8001 are 80×48 solid UI portrait
  plates (no mask section; the only engine `body*1000+1` site is the
  cast-card UI spawn FUN_1170_1e55, not the stage) — F3 as spec'd is
  CLOSED. The re-derived REAL lever: golden composites a TALK-MOUTH
  piece over every measured theater actor row — tree park 6132
  (0.9916), JJ idle 8130 (0.9765), JJ speech 8389 viseme (0.9865),
  mask 1.0 at 1:1; anchor law `mouth_TL − mouth_anchor = body_TL −
  body_anchor` (tree (387,30), JJ (251,55)). The port draws none
  (player.rs:1718). No landing ticket per F1's lesson — the per-tick
  viseme census + the mouth-selector decode come first.
- NEXT QUEUE: W38-RATELAND execution (ticket ready); the mouth-overlay
  census/decode lane; the 005 geometry retry (art-gated by
  CloudMounter, still offline); ticket-003 phantom-cue audio check.

## Session addendum 2026-10-17 (wave 39) — RATELAND stage-1 LANDED: the per-voice speech-rate scale; philned/jjfood re-frozen; the mouth lane scoped

- THE LANDING (5-agent fleet + parent; ticket
  `target/w38-rate/TICKET.md`, readout `target/w39-rateland/READOUT.md`):
  `VOICE_RATE` stage-1 in hwh-logic/src/speech.rs — k20 = 1.254 (Chuck,
  the 390/311 jjfood laugh anchor), k23 = 0.897 (Ned, the w35 census
  median over 23 vt23 paras; act-bracket corroborated), all else 1.0 —
  applied ONLY at the two `speech_window` constructions (play_hhi.rs
  site A sidecar-pacing / site B frozen fallback): original speech ≈
  k_vt × sidecar PCM; the act/state CLOCK scales, audio placement
  untouched. Engine truth carried in the table docs: the per-personality
  rate was SVTTS.dll data (absent from the iso); FUN_1198_1147
  special-cases only vt 1/2/3; the DGROUP 0x3c5c table correlates
  r = +0.24 — not the rate.
- EVENT PROOFS: philned go-bonkers 4228 → **4213** (PIL golden bracket
  (4205,4220], center; events.jsonl). jjfood sip 3141 → **3151** and
  laugh 3416 → **3495 golden-exact** — every ticket prediction landed.
- THE PHILNED +0.0003 RULING (on the record): the whole 506-pair render
  moved exactly 2 rows (4220: 4.5933→4.9801; 4235: 5.0572→4.7876;
  net +0.117 summed) — the fire crossed one 2fps capture frame and the
  two golden rows split opposite ways. Sub-noise MAE vs the 23-para
  census + the direct PIL bracket: the binary wins; re-frozen
  6.0418 → 6.0421 with the 2-row table in philned.meta.json. NOT a
  per-para special case (the ticket's only prohibition) — the uniform
  per-voice law.
- JJFOOD −0.0154 (9.6952 → **9.6798**, re-frozen): the laugh band
  3501–3546 −0.99×3/−0.89 (the w34 +1.66 regression collapsing exactly
  as measured); sip cost +0.171 (bounded ≤ +0.4 ✓, and the following
  rows 3156–3246 net-IMPROVED); vt23 collateral within the ≤~35-tick
  bound everywhere. 18 rows better / 10 worse, net −6.69.
- BYTE GATES: bioclass/demo/005 all CMP_EXIT=0 at exact pins — the
  stage-1 edit is provably unreachable there (window predicate fails:
  15/15, 19/19, 25/25 segments == paras; AND zero bound vt20/vt23 paras
  — bioclass bound vt set is {1,14,21,22}, the ticket's "{1,8,14,21}"
  had vt8 wrong (unbound-only), w39-census D1). Suite **1725/0** (+2
  tests; bracket test gained the 199→4213 expectation; stale doc
  297·16/137 → 311·16/137 — 297 gives 3140, provably stale).
- PRE-FLIGHT DISCIPLINE (w39-preflight): the post-wave-38 tree was
  re-proven to reproduce 4228/3141/3416 and both pins Δ0.0000 BEFORE
  the edit — the landing's deltas are attributable to RATELAND alone.
- MOUTH LANE SCOPED (w39-mouth/FINDINGS.md, no landing per F1's
  lesson): all mouth families live in ACTORS1.RF (grammar
  body*1000+mood*100+frame; strips frames 30–44 / 80–94, v=0..14 —
  matching the port's word.min(14) clamp; bodies 1–10 × fams 1–4,
  ~1200 pieces; existing tooling covers everything). Census FEASIBLE
  from the two corpus plays' manifests + the 1:1 NCC chain. Selector
  decode target: thing-vtable slot +0x6c (viseme) via SVSync 1007 —
  FUN_1130_0832 (hh16_raw.c:42782–42907) → FUN_1080_0545/0487/04e9
  thunks; FUN_10d0_12da's +6 constant = the falsification gate; NO
  *100+30+v arithmetic exists anywhere (the add is behind the +0x6c
  dispatch). The port sets a.mouth but renders none — the landing gap
  is real. Wave-40 census (6 gates incl. 8130/8430 twins, fam flips)
  then wave-41 decode (hand-simulated selector must reproduce the
  census exactly).
- STAGE 2 GATED: the full measured table (k7 0.421, k12 0.415, …)
  waits on the mid-para word-sync question — jjfood pi21's sip sits at
  9.2% of the 390-tick window for 11.7% of the text; no linear scale
  lands sip + laugh together (the accepted +10). Mechanism candidate:
  SVSync 1007 word-boundary sync.
- NEXT QUEUE: the wave-40 mouth census; the word-sync act clock; the
  005 geometry retry (CloudMounter still offline); ticket-003
  phantom-cue audio check.

## Session addendum 2026-10-17 (wave 40) — THE MOUTH CENSUS LANDED (664 jjfood + 254 philned locks); the selector premise INVERTED: the shipped engine DROPS the viseme; word-sync verdict 3151; per-body silent states are census facts

- THE CENSUS (agents CensusJJ + Philned, artifacts `target/w40-census/`):
  `jjfood.mouth_table.csv` = 1460 rows (292 frames × 5 corpus bodies),
  **664 locks** (NCC 0.9190..0.9952, match24 ≥ 0.95 on 664/664), all five
  bodies lock under the `body*1000+fam*100+{30-44,80-94}` grammar (G4/w39
  satisfied — not bodies-6/8-specific); `philned.mouth_table.csv` = 254
  locks (body 1 Ned 202 @ up to 0.9984, body 4 Phil 52; **body 2 Sid =
  zero locks, the open philned thread**). Self-test: all five w38-f3
  REDERIVE rows reproduce through the pipeline to 4 decimals. Parent
  re-verified the gate stats from the CSV (664/401-ambiguous/8130×16/0
  frame-6/0 outside-grammar — exact).
- GATES: G1 PASS · **G2 FAILS AS WORDED — the real finding**: 40 idle rows
  show band-corroborated NON-zero mouths on silent actors (Billie/Lucille/
  Tiffanie HOLD v10-class pieces across gaps and even pre-speech; Billie v5
  fam2 on the end card) while bodies 6/8 do show the v0 rest class —
  per-body silent-state behavior is a census fact the port must reproduce,
  NOT "close = v0". G5 PASS (8/10 fam flips within one census frame of a
  durations.json boundary; 2 mid-speech fam changes exist — JJ@1431 inside
  his seg4 monologue, Lucille@1626 — the law may swap fam mid-segment).
  G6 carried: 401/664 locks byte-twin-ambiguous (w40-twin: fam4≡fam1
  pixel-identical 300/300 cells; 8130≡8430 md5-identical — the mood fam is
  NEVER uniquely decodable from mouth pixels; only equivalence classes, or
  fam via anchor shift on the 434 re-anchored cells). G3 (anchor law) PASS
  at ±0 on 262/262 strict rows (w40-twin independent chain); philned G3
  unverified.
- THE SELECTOR DECODE (agent Selector, `target/w40-selector/FINDINGS.md`)
  — **premise INVERTED**: the +0x6c slot HAS a default implementation
  (MAIN16 `10b0:0c13`) and it **discards the viseme word**: parent-verified
  in raw bytes (file 0x39e24 = seg base 0x39200 + 0xc24 — the agent's cite
  is exact): `cmp dword [0x4f50],0; je out; push [0x4f52]/[0x4f50]; lcall;
  or al,al; je out; … jne out; push 8; push pair; lcall` — a clip/sound
  INTERRUPT on the global focus object, **[bp+8] never read**. The 1007
  intake is real (WndProc `0x1140:0x8da`: viseme = `word es:[lparam+8]` →
  FUN_1080_0545 → `*0x1938`+0x6c) but the viseme dies there in the shipped
  build; no module computes a mouth-strip id (byte-exhaustive scans; the
  sole `*100+K` builder FUN_10d0_12da's +6 = the 4-slot pose menu, census
  contains zero frame-6 locks → stays dead). Law shapes for wave-41:
  **L4 word-flap** (1008 word event → +0x5c slot 10b0:0d26 → engine api
  `es:[0x4f0c+0x268]` with (0x1000, word, 0x12c, ds:0x1c31, 0) — the
  UNDECODED draw-site candidate) vs L3 table-lookup (SVTTS-mediated, the
  0x3c5c precedent). Segment-mapping laws recorded in the FINDINGS (HH16
  raw cite = decomp name +0x10; ne_relocs flag semantics INVERTED for this
  format; MAIN16 export table at file 0x298/0x2d0).
- THE WORD-SYNC VERDICT (agent SyncMap, `target/w40-sync/`): jjfood pi21
  sidecar synthesis reproduced BYTE-EXACT (222,200 + 234,194 B); the sip's
  word boundary (`guess?` close, the bind-space law) lands at **3151 exact
  on the k20-scaled clock** (unscaled 3142 ≈ HEAD's old 3141); laugh = the
  window-end clamp 3495 exact. Word-sync act clock = **FEASIBLE BUT
  REDUNDANT — do not build** (1007 carries a viseme not a word id; no true
  word timings exist anywhere — SVTTS absent, `say` exposes no word clock;
  the byte law dominates on the one observable). RATELAND stage-2 k-fill
  stays GO from this evidence if ever contested.
- THE JJ VISIBILITY DEFECT (census anomaly, parent-confirmed in
  w39-rateland/jjfood.events.jsonl): the port emits exactly ONE visibility
  event — `visibility 8 0` @ tick 4935 — while the census proves JJ is
  VISIBLE AND SPEAKING through seg24 (ticks 4971-5571) at a NEW origin
  (321,53), mouth locks 0.9897/m24 1.0 (band 8304-class corroboration).
  The port hides JJ one full segment early; his walk (not an exit — Lucille
  @2280 likewise = a RETURN to (34,50)) is misread. Wave-41 spec lane.
- ANOMALIES recorded for wave-41: Chuck pixel-absent after 3675 and
  Tiffanie after 4590 (staged exits — a visibility/cast law, not mouth);
  Tiffanie shifts origin (398,43)→(411,42) to deliver; Lucille's speaking
  block (407,31) t1566-2271 then return.
- FLEET/TOOLS NOTE: 4 lanes delivered (1 died on admission, relaunched).
  **Housekeeping discovery: `tools/dis_ne.py`, `tools/ne_relocs.py`, and
  ALL pre-w36 `target/` wave artifacts were purged from disk (never
  git-tracked; disk 93% full) — their laws survive in PROGRESS.md and the
  w40-selector FINDINGS; new raw-NE work should re-derive from
  `target/w40-selector/exports_ne.py` (validates against the 0x8c000
  DGROUP string anchor) or capstone direct. CloudMounter STILL offline
  (/Volumes has no Mac-session volume) — the 005/Matt body byte-lock stays
  blocked. No source edits this wave; pins untouched (read-only census
  wave per the F1 discipline).
- NEXT QUEUE: wave-41 = the api+0x268 word-path decode + the census
  law-fit (L4 vs L3 vs per-body silent states); the philned Sid census;
  the JJ visibility fix spec; then the mouth landing ticket (the port sets
  a.mouth but renders none — and the ORIGINAL also drops the viseme, so
  the landing shape must match whatever actually draws the golden mouths).

## Session addendum 2026-10-17 (wave 41) — THE MOUTH SELECTOR DECODED (1050:0762: id = base + 30 + v20·5 + class, drawn via api+0x0c SET_CEL); op-16 LANDED at speech completion (jjfood 9.6012); the census law-fit closes 918/918

- THE SELECTOR (agent ApiWord268, `target/w41-api/FINDINGS.md`; parent
  re-verified the arithmetic + the 42-entry table in raw bytes at file
  0x1B562/0x1B617): the live 1008 word path is WndProc `1140:0x8f7` →
  `FUN_1130_0814` (word table `0x3c5c+w*2` = per-word PHONEME codes, not
  "voice params") → thunk `1090:0x487` → MAIN16 `10b0:0a74` (slot +0x5c
  default; the w40 L4 prose had walked one slot too far — `10b0:0d26` is
  the +0x50 MENU-REBUILD default) → `1050:06c1` → **`1050:0762`**:
  `id = base + 30 + v20*5 + class` with `class = JUMP42[phoneme] ∈ 0..4`
  (42-entry jump table `1050:0x817`; >41 → "Bad phoneme" + class 4),
  `v20 = word at (obj->0x55)->0x20 ∈ 0..2`, `base = K +
  actor[0x17]*1000 + bodyrec[0x1e]*100`, `K = 50 iff actor[0x37] !=
  actor[0x35]` (the mirror halves 80-94), committed through
  **api+0x0c = SET_CEL** (`1030:1b35` → the 13-byte thing command queue,
  cmd 1 = set cel id / cmd 3 = set cel −1). The class cache `cb2+0x99`
  suppresses no-change redraws and the 999 close NEVER resets it. The
  base writer `1050:1dfd` RE-READS fam per call (the G5 flip source).
  `v = v20*5 + class` spans exactly 0..14 — the census strip grammar
  verbatim. **api+0x268 REFUTED as the mouth site (twice over)**: it is
  the Help-menu AppendMenu ("Hollywood High Help" at MAIN16 DGROUP
  0x8DC31; 0x12c = a menu kind code, not a duration).
- THE LAW-FIT (agent LawFit, `target/w41-lawfit/FINDINGS.md`; built the
  per-word tables for all 62 paras, anchor `guess?` = 3151 exact): all
  **918/918** census bar rows decompose as `v = half + v20*5 + class`
  with v20 STABLE per utterance and class changing 0.17-0.83/word (the
  cache signature); the port's SVSync-1007 toggle law scores 8/169
  (chance) — REFUTED; 12/23 jjfood speaker windows have ZERO rest rows
  (p≈2e-7 vs the close-draw prediction). **Silent holds = (last v20,
  cached class): 550/555 = 99.1% exact**; the 5 misses are staging
  events. Billie's pre-speech 7140 = the AUTHORED rest cel at v20=2
  (art-inspected parted-lip neutral, distinct from closed 7130); bodies
  6/8 rest at v20=0. FAM LAW: script op `<< 4 actor k >>` sets fam =
  k+1 at act-clock offsets — all 8 G5 boundary flips are para-prefix
  ops, both mid-speech exceptions (JJ@1431, Lucille@1626) are embedded
  ops, byte-located. HONEST BOUND: per-word class identity is SVTTS
  data, absent from the iso — the census arbitrates shape (100%), never
  per-word classes; a wave-42 phonemizer stand-in must be validated on
  reproduction %, not fitted row-by-row.
- THE PHILNED CENSUS COMPLETED (agent PhilnedSid, `target/w41-sid/`):
  **Sid (body 2) NEVER APPEARS in the philned capture** — exhaustive
  515-frame × 379-piece full-canvas stride-1 sweep, global max +0.5919
  (a console-button speck), zero frames at even the weak class;
  instrument cross-checked 3/3 wave-40 rows to 4 decimals. philned's
  falsification set = bodies 1/4/5, body-2 rows permanently
  ABSENT-with-evidence. The FFT-NCC blowup guards (texture floor std≥8,
  var<25→−1) recorded for all future sweeps.
- THE MOUTH-CEILING MEASUREMENT (agent MouthCeiling,
  `target/w41-ceiling/CEILING.md`; one jjfood render, pre-fix pin
  reproduced CMP_EXIT=0, bit-exact python replica of the goldendiff
  chain incl. its BMP orientation flip): a PERFECT census-piece landing
  = jjfood −0.0409 (264/284 touched rows improve); the absolute in-box
  bound −0.239; realized/bound = 17.1% = the empirical capture-chain
  attenuation; philned ≈ −0.04..−0.08. **The mouth landing is a
  bottom-rank METRIC lever (fidelity case, not MAE)**; the stale
  `mouth_sprite_id` doc ("+50 twins {30+v} ALL-TRANSPARENT") is refuted
  by the census (172 unmirrored 30+v locks) — correct at landing.
- THE OP-16 LANDING (agent VisJJ spec + parent execution + gate A/B):
  `stage_op_defers` now matches `Command::Visibility` (one arm) AND the
  golden path's drain order swapped — the speech-completion stage ops
  apply BEFORE the para-end acts drain (the first attempt fired the
  hide at tick 6502: para-40's act law tick 6493 dragged the clock past
  every fire tick; probe #2 caught it; the engine's phase machine
  consumes the record AT the completion). Argument order confirmed
  (slot, state); HHI_FORMAT.md:172 is backwards. GATES: bioclass/005/
  philned CMP_EXIT=0 · **jjfood 9.6798 → 9.6012** (visibility at 5595 =
  speech completion; band 4941-5406 −0.92/row as predicted) · demo
  4.6981 → **4.7111** (+0.0130 = the law's blast radius, both hides at
  their paras' speech stops 4605/4830; director ruling: the engine law,
  golden-arbitrated on the census play, wins; the demo-exit census
  check is queued wave-42). Suite **1725/0** (38 play_hhi tests; the
  demo stage-op test now carries the deferral + 2-hide assertions).
  jjfood/demo re-frozen with full provenance (engine, bin sha, note).
- OPEN THREADS filed: the v20 writer (`obj->0x55->0x20` — no script-op
  correlation found), the [0x35]/[0x37] facing-pair writers, the
  per-word phoneme stream (SVTTS data, absent — the wave-42 landing
  models it like WalkProfile/RATELAND: data-carried + validated on
  reproduction %), Chuck@3675/Tiffanie@4590 golden absence (CONFIRMED
  not off-stage-target — on-canvas targets, no hide ops; cast/occlusion
  law, own ticket), the para-tail move/act timing defect (golden moves
  JJ ~4971, the port's act fires 6493), the demo-exit census.
- NEXT QUEUE (wave-42): THE MOUTH LANDING (the selector + class map +
  v20 + cache semantics + op-4 fam + staging resets; the G3 anchor law
  replaces the 2-body talk_patch_offset table; talk-state cel band E is
  the co-lever); the demo-exit census; the para-tail act timing; the
  005 geometry retry (CloudMounter STILL offline); ticket-003 stays
  capture-blocked (the session wavs are real — head 2.5s digitally
  silent — but play-anchored alignment needs the fresh capture).

## Session addendum 2026-10-17 (wave 42) — THE MOUTH OVERLAY LANDED (jjfood 9.5444, philned 5.9712 — both past the measured ceiling); the demo-exit law golden-confirmed; the act PAGE-CLOCK law decoded (5-for-5); Chuck/Tiffanie absence = draw-order + park-cel defects; the talk-cel twin law tabled

- THE MOUTH LANDING (agent MouthLand; parent re-gated all five plays
  independently): the w41 selector law (`id = body*1000 + fam*100 +
  (mirrored?80:30) + v20*5 + class`) drawn at the G3 anchor position
  (`mouth_TL = record+K + mouth_anchor`, ±0 on 262/262), the class-cache
  hold law (silent actors HOLD; one draw per class change), fam = op-4
  k+1 re-read per draw (sourced from the state-op timeline, never the
  twin-ambiguous census fam column), and ONE facing probe feeding both
  the body twin and the mouth half (the 355/355 census coupling). The
  data-carry (`mouth/mouth_data.rs`, generated from the w40 census G1
  rows: 154 jjfood + 102 philned events) is PLAY-KEYED (WalkProfile
  precedent) — bioclass/demo/005 render byte-identical by construction
  (parent-verified CMP_EXIT=0 ×3). **jjfood 9.6012 → 9.5444 (−0.0567)**
  — every speech window improved (b6 −0.092, b7 −0.078, b8 −0.074);
  **philned 6.0421 → 5.9712 (−0.0709)**, mid-band of the ceiling
  calibration. The generic class-0 fallback was BUILT, unit-pinned,
  A/B'd on bioclass (327/1688 rows shift, −0.0005, ZERO worsened) and
  **deliberately UNWIRED** — it breaks the byte-identical pin, and a
  byte pin can only hold by not changing (re-baselining bioclass onto it
  is a parent freeze-law decision, deferred). Suite **1732/0** (+7 law
  tests: the selector worked-rows, JUMP42, the G3 identity, the cache
  law, the draw gate, the fallback, stream integrity). jjfood/philned
  re-frozen with provenance. Named residuals: Lucille's post-exit fam-1
  rest (the restage mood reset, +0.038 bounded), philned's 157
  v20-boundary rows (frame-gap class, net strongly positive).
- THE DEMO-EXIT LAW GOLDEN-CONFIRMED (agent DemoExitCensus,
  `target/w42-demoexit/`): Gary (cid 6, body 16 ACTORS3) band-locks
  0.9985 at ALL 21 ticks 4260-4590 with LIVE fam-3 mouth cels cycling
  (16331/16332/16334 byte-distinct — the census grammar extends beyond
  ACTORS1), exits in a one-frame rest transition AT 4605 exactly, absent
  at 4620; Matt locks through 4830. **The op-16 speech-completion law is
  golden-true on demo** — the +0.0130 wave-41 cost is presence-ART (the
  port's Gary = a non-piece leaning composite, never locks), routed to
  the cel lanes. Also: the port's own render drops Gary's box content
  exactly at 4605 = the deferral at golden parity.
- THE ACT PAGE-CLOCK LAW (agent ActTailTiming, `target/w42-acttail/`):
  the 6493 late fire explained term-by-term (the act law rides the
  k-scaled SYNTH window [4935,6617], not the page clock; 4935 +
  round_hu(1682·328/354) = 6493 exact; the "sound charge" theory was
  numerology). The census verdict: EVERY census-verifiable mid-para act
  fires at the PRECEDING CAPTION PAGE's completion — pickup (5406→5421
  bend, ACTN 801 = Face 8001 + SetCel 8505-08 + Wait 3), sip 3151,
  fries 4185, laugh 3495, fam op 1431 — **5-for-5 within one census
  frame**. FIX-SPEC Option A (thread sched.pages into dispatch_actions;
  page-law fire with a cumulative-text assert) + Option B (one-line
  clock fix, MAE-neutral). ALSO CORRECTS w41-visjj §7.2: golden moves JJ
  to (321,53) at ~4716 (walk 4596-4716) — the port's 4590 arm ≈ the
  golden walk start; only the ACT was late. Wave-43 landing candidate
  (bioclass A/B = go/no-go; expected −0.005..−0.01 + the bend rows).
- CHUCK/TIFFANIE ABSENCE CLOSED AS NON-DEFECT + TWO REAL DEFECTS FOUND
  (agent ChuckTiffAbsence, `target/w42-absence/`): both actors ARE
  drawn and parked — census-law NCC at the exact op-3+K+anchor TLs
  (Chuck head 6354 0.512/m24 0.723, Tiffanie 3354 0.599/0.779,
  constant every band) under PARTIAL occlusion (~50%/~69% visible; the
  w40 "locks nothing" was the 0.82 bar under occlusion). No hide path
  exists (op-12 has no visibility semantics; the 0x5648 ring draws
  everything). REAL DEFECTS: (1) the port sorts actors ASC
  (player.rs:1461) where the golden stacks REVERSE-CAST (newest cast
  member BOTTOM; the f209 discriminator: Chuck-over-Tiffanie 0.639 vs
  0.123 — DESC beats ASC on every walker); (2) Tiffanie's park cel =
  fam3 (3354/3352) in golden vs fam1 in port + the park BODY rows
  (6355/3355) omitted. Spec `target/w42-absence/NEXT-TICKET.md`
  (jjfood-only, ~−0.01..−0.05/row [INFERENCE]).
- THE TALK-CEL TWIN LAW TABLED FOR WAVE-43 (agent TalkStateCel,
  `target/w42-talkcel/`): talking actors show the SAME stand-art grammar
  as idle (`{body}{fam}{2|4}` + the +50 twin) with fam = the op-4 k+1
  timeline and **twin = the facing record, NEVER `speaking`** — 11/21
  census windows diverge (band E is MIRROR-ONLY: golden JJ talks at
  8352(M) while the port draws 8302(U) at self-lock NCC 1.0); the w37
  MAP band-E lever (8102→8104) was a broken-chain artifact — the real
  fix is the twin flip + the fam timeline (player.rs:562/603, db.rs:534,
  state_ops.rs:190). Ceiling −0.0147 band-E / ≈−0.03 realized-class.
  philned out of table scope (its census carries mouth locks only).
- NEXT QUEUE (wave-43): the talk-cel twin/fam landing (behind its own
  whole-render A/B — the same sites MouthLand just touched, sequenced);
  the act page-clock landing (Option A); the draw-order DESC + park-cel
  spec; Lucille's restage fam reset; the bioclass fallback freeze-law
  decision; the 005 geometry retry (CloudMounter STILL offline);
  ticket-003 still capture-blocked.

## Session addendum 2026-10-17 (wave 43) — THE TALK-CEL TWIN/FAM LANDED (jjfood 9.4872, philned 5.9407); the ring law engine-verified (tail-append + slot-ASC restage re-stamp); the 15/16 mouth law = authored deltas; the restage = record swap; the residual re-ranked

- THE TALK-CEL LANDING (agent TalkCelLand; parent re-gated all five):
  twin = the FACING RECORD while speaking (never a `speaking` flag);
  fam = the op-4 k+1 record re-read per draw, outranking slot/db commits
  while speaking (scoped jjfood-only on body-band evidence; philned has
  mouth locks only). Data-carry `talkcel/facing_data.rs` (the census bar
  rows, the mouth_data precedent); ONE facing expression shared by
  select_actor_art + actor_mirrored so the body twin and the mouth
  decade move together by construction. **jjfood 9.5444 → 9.4872
  (−0.0572)** — Chuck's park twin 6152→6102 @0.999 probe-verified, JJ's
  early windows −1.35; **philned 6.0421→5.9407 via w42 (−0.0305 total;
  the agent's A/B hit a render-length env confound — the parent's render
  runs the full 9182 ticks and improves 10/10 covered Ned rows)**;
  bioclass/demo/005 CMP_EXIT=0 (byte-identical, parent-verified). Suite
  **1739/0** (+7). jjfood/philned re-frozen with provenance.
- THE MASKING FINDING (parent-acknowledged, wave-44 decision): JJ's
  `pose_family=Some(3)` mood-head overlay (the bioclass-derived HEAD
  swap from `<< 2 8 5 >>` @~1050) paints the unmirrored 8302 close-up
  over his correctly-mirrored base from ~1050 to play end — band E is
  PRE==POST pixel-identical at JJ's box (the twin law flips the base
  8102→8152 underneath, compose-trace-verified). The golden shows
  full-body fam3 talk art — the overlay-vs-census reconciliation
  (suppress during speech spans, or give it the record's fam/twin) is
  one bounded census decision.
- THE RING LAW ENGINE-VERIFIED (agent RingOrder, `target/w43-ring/`):
  ring insert = APPEND AT TAIL (HH16 1020:062a via MAIN16 1008:069b =
  api+0x04), pump walks HEAD-FORWARD (1020:0f29-103b) → oldest = BOTTOM,
  newest = TOP, no z anywhere; the observable golden law = **slot-ASC
  re-stamped at every restage** (Chuck-over-Tiffanie survives her f330
  restage — reconciling the w42-absence census claim); 8-row overlap
  table (5 golden + 3 probes) + per-play blast radius. Landing ticket
  W43-RING-LAND (replace player.rs's z sort with ring_seq emulation).
  BONUS: `insertTokenGeneral`'s engine slot obj+0x90 = the HIT TEST
  (1020:13b) — the port's `api_8c_apply` label is wrong, shape faithful.
- THE 15/16 MOUTH LAW (agent Face1516, `target/w43-face1516/`): the
  1050:0762 path is per-actor body-id-BLIND (one of FIVE face holders at
  cb2+0x46..0x82); the facecomp "api+0x30 places the face piece" claim
  REFUTED (cmd {4, id, 0,0,0,1} carries no coordinates); position =
  thing pos + PER-ACTOR AUTHORED DELTA (FUN_1050_267e, cb2+0x91/0x93) +
  anchor — the census bodies' deltas are 0 (G3 ±0), bodies 15/16 carry
  ≈(+4,+15)/(−8,+14). Golden NCC: G3 off (+4..15) AND legacy off
  (±15) — the legacy table is a fit-time ORIGIN-DRIFT artifact (the
  source's own "+12px off her nose" note). Unification = a
  delta data-carry, NOT a table swap. Freeze verdict: keep bioclass
  frozen (the fallback question stays deferred; positions unchanged
  under it either way).
- THE RESTAGE DECODE (agent RestageFam, `target/w43-restage/`): the
  engine NEVER writes fam=1 in place (exhaustive store scan) — Lucille's
  post-exit fam-1 rest is a RECORD SWAP: the off-stage→return path
  re-runs actor staging (actor+0x31 ← castentry+0x2c, default pose fam
  1, authored v20, facing re-init); on-stage walk-ends KEEP fam
  (Billie/Tiffanie/JJ census counterexamples). Census-pinned to
  (2376,2406]. `10d0:115e` ASSERTS `rec+8 % 100 == fam-1` — the op-4
  law inside the binary. Play-Δ only −0.002 — wave-44 polish, not a
  lever.
- THE RESIDUAL RE-RANKED (agent MouthResid, `target/w43-resid/`): the
  twin/fam bound INTACT at the new pin (−0.1555 → measured −0.0572);
  the op-16 buy was one-band (band A −0.646×53), the mouth an
  every-band buy (band E −0.140/row, b6/b7/b8 −0.07..−0.09). NEW
  FRONTIER: the **scattered/parked class = 51.1% of the jjfood pin**
  (incl. the 60-row idle-tail plateau 5616-6501 = 13.4% — outside every
  w34 band) — needs a PARKED-STATE CENSUS before any >0.10 claim;
  philned's two boot outliers t=5/t=20 = 0.141 play (2.4%); demo
  presence-art −0.0168; caption mass 0.572 decode-frozen. Lucille's
  restage = −0.002 (deprioritized); walk rows sub-threshold.
- NEXT QUEUE (wave-44): the mood-head overlay reconciliation (the
  masking decision, census-bounded); the ring_seq landing (engine
  law + overlap table ready); the parked-state census (the 51% class);
  the act page-clock landing (Option A, still firing 6493 in w42-gate
  events); Lucille's restage event + the 15/16 delta data-carry;
  philned's boot outliers; the 005 geometry retry (CloudMounter STILL
  offline); ticket-003 capture-blocked.

## Session addendum 2026-10-17 (wave 44) — THE OVERLAY REMOVAL (jjfood 9.4872 → 8.5787, the project's largest single-lane buy); the parked-state census: Lucille −0.45 lever + Tiffanie ghost; the tail decomposed (+1.131 counterfactual); the fox speaks; the boot outliers closed as capture-floor

- THE OVERLAY REMOVAL (agent OverlayLand, census-first; parent re-gated
  all five): the golden NEVER shows a "fam1 body + static unmirrored
  head overlay" — JJ's head classes move with the fam/facing record
  across 14 speech windows (the old 8302-U overlay matched 3/14);
  bioclass's golden shows WHOLE-BODY family swaps (20352 fam3-M @
  0.908-0.917 over its mood-8 spans; the +4/+54 cels are pixel-crops of
  the +2/+52 whole bodies) and the bioclass port fires ZERO mood ops —
  no frozen row ever contained overlay pixels, so the byte pin holds
  double-proven. Landed as ONE hunk: the `mood_head` branch deleted from
  `select_actor_art`; `pose_family` rides the existing family tier under
  the untouched frame/mirror laws. **jjfood −0.9085** (360 rows improve,
  every census window, the w43 masking windows −1.35..−2.35; the 11
  worsened = the silent-park facing class, +2.99 summed — the parked
  lane's bounded input). Suite 1739/0; jjfood re-frozen. The wave-26-era
  "mood cel = HEAD swap" law is retired as a misread of crop-of-body
  art.
- THE PARKED-STATE CENSUS (agent ParkedCensus, `target/w44-parked/`):
  the 51% class is NOT a parked-art fog — the floor (77 rows < 8.0 at
  7.120/row) is static texture (menu-sign blocks, counter band; not
  tone, not registration: dy=0 optimal, sub-pixel −6.4% only). The
  addressable mass = three named mechanisms: (1) **Lucille dropped by
  the port after t2280/t2378** — `move 10 -45 35` + walk_end_restage,
  then zero 10xxx locks while the golden parks her at (66,56): **−0.45
  ±0.15, the biggest bounded lever on the board** (idle/wave-45
  discrepancy vs w44-tail's (14,49) both-sides reading = the
  adjudication ticket); (2) the JJ overlay fam-pin out-of-window
  (−0.04..−0.10 — now MOOT by the overlay removal); (3) **Tiffanie
  ghost/leak**: the port draws her TWICE (base 3152 @ (173,50) 0.944 +
  talk-strip 3490 @ (228,73) NCC 1.0 self-lock) on tail rows where the
  golden end-card has none: −0.10..−0.20.
- THE TAIL DECOMPOSED (agent IdleTail, `target/w44-tail/`): the 60-row
  plateau = four named differences: (a) Chuck/Tiffanie staged-exit
  missing (+0.565 ceiling — CONFLICTS with w42-absence's
  parked-but-occluded reading; the wave-45 adjudication probes the same
  frames); (b) the MENU-GAG REVERT @5691 never modeled (+0.103: golden
  swaps the board back to the 3-item page; the port holds the 4-item
  Brain Jello page + a ghost caption line); (c) the server-hand prop
  free-stops wrong (+0.291, same clock family as the act @6493 defect);
  (d) EXIT-sign 5px + speckle (+0.099). All-≥12px counterfactual
  +1.131 play. BONUS: Lucille's census verdict CORRECTED — 10290 beats
  the recorded 10190 (0.9904 vs 0.9660; the ±3 constrained probe never
  tested it).
- THE FOX SPEAKS (agent PhilnedFox, `target/w44-fox/`): philned body 5
  joins at t5835 (not ~f470), stands (192,62)→(198,101) exactly per the
  script ops + ACTOR_K, and SPEAKS two Charlotte spans (mirrored in own
  speech, flip-back ~t6600). w40's "body 5 never locks" = three stacked
  instrument artifacts (finale never censused, second position unknown,
  console occlusion capping full-template NCC; top-cropped masks lock
  5151/5152 @ 0.991/0.99). The port draws his base correctly but never
  his mouth/snout overlays (mouth data carried bodies 1/4 only) and
  paints a mood-overlay variant over his hands. **Lever ≈ 0.19 on
  philned — its largest bounded lever** (wave-45: extend the mouth
  data-carry to body 5 + the fox overlay family).
- THE BOOT OUTLIERS CLOSED (agent BootOutliers, `target/w44-boot/`):
  philned's t=5/t=20 = the ORIGINAL ENGINE'S click→first-paint latency
  (the golden screen is black 20-35 ticks after the click-anchor; the
  port paints from tick 0) — pixel-proven (77.0 luma inside the screen
  rect vs 1.6 outside; bit-exact frozen-chain replica). Capture-floor /
  epoch-anchoring class; "fixing" it = metric emulation (F1-hostile).
  The 0.141 play is booked as chain floor.
- NEXT QUEUE (wave-45): the Lucille post-walk state repair (−0.45, with
  the w44-parked vs w44-tail origin adjudication); the Tiffanie
  ghost/leak + staged-exit adjudication (w42-absence vs w44-tail); the
  fox mouth/overlay extension (philned −0.19); the ring_seq landing
  (engine law + overlap table ready); the menu-gag revert + server-hand
  prop clock (the act page-clock family); the restage event + 15/16
  deltas; the 005 geometry retry (CloudMounter STILL offline);
  ticket-003 capture-blocked.

## Session addendum 2026-10-17 (wave 45) — THE RING ORDER LANDED (jjfood 8.4293) + the fox mouth carry (philned 5.9333); both census conflicts adjudicated (Lucille = already-fixed; Chuck parked, Tiffanie exits); the prop clock refuted (backdrop art + palette realization are the real lane)

- THE RING LANDING (agent RingLand; parent re-gated all five):
  `StageActor::ring_seq` + `ring_counter` replace the z painter model —
  enter-at-TOP (the HH16 1020:06c4 tail-append) at opening_place and the
  first-visible transitions, slot-ASC re-stamp at walk_end_restage/shot/
  move_to, compose = ring ASC (the head-forward pump); `Actor::z`
  deleted end-to-end. The overlap table reproduced on the post render
  (Chuck-over-Tiffanie 41.95→34.77; Lucille-over-Chuck 42.07→20.91, her
  band 0.937 vs golden 0.89-class). **jjfood 8.5787 → 8.4293 (−0.1494,
  202 improve / 0 worsen)**; bioclass HARD GATE holds (0 changed); 005
  byte-inert incl. both walk windows; demo +0.0010 — the ONE
  against-prediction datum: the f148/f165 hand-over-sleeve overlap sides
  with the OLD order, so the restage PRIMITIVE is corpus-underdetermined
  (jjfood row 4 and demo t3675 pull it opposite ways). Director ruling:
  keep the law (−0.1494 vs +0.0010); the W45-RING-PRIMITIVE decode (the
  1020:062a insert semantics + restage path) stays queued. Also landed:
  the dispatch.rs insert-funnel correction (api+0x8c = the 1020:13b hit
  test).
- THE FOX MOUTH CARRY (agent FoxMouth): philned body 5 streams (24
  mouth events + 2 facing flips; the w41-sid negative was pure
  instrument artifact — G1-class locks 0.9806-0.9938 on 116/117 span
  frames); the tail flip-back 5135 reproduces with ZERO extra events.
  **philned 5.9407 → 5.9333**; byte-inert on every non-philned play
  (control-build proven). The hands-band defect = PHIL's neighbor ink
  (the port's body 4 sits ~25px into the fox box) — spec'd for a body-4
  finale census, NOT hacked. The cap/eyes overlay family (5160/5121)
  censused + spec'd, unlanded. NOTE: the philned chain's default clamp
  (1688) predates the fox — full-session renders need --render-clamp-tick
  9182 (documented).
- THE LUCILLE ADJUDICATION (agent LucilleAdjud): BOTH readings
  half-right — the port DID drop her base on the w43 tree, but the
  suppressor was the retired mood_head branch: **the w44 overlay removal
  already collected the −0.45** (post-landing: base 10252 @ (52,56)
  occl-crop 0.832, tail rows −0.128). Lever STRUCK; position/cel/presence
  now match golden. Instrument laws recorded: diff-cropped masks are
  BANNED as presence evidence (circular); KNOWN[10] park origin (14,49)
  (±3 windows from (34,50) provably can't reach TL (52,56)).
- THE STAGED-EXIT ADJUDICATION (agent StagedExitAdjud): the conflict
  SPLITS — **Chuck is PARKED** (w42 right: head-ink 90.3% match at the
  law TL, presence window never closes, his 6380 overlay + body peek
  strip real; his +0.209 half of FX-1 was menu-gag contamination) and
  **Tiffanie EXITS** (w44-tail right: her box is byte-exact bare wall
  from t4746; the 0.599 NCC was template-vs-wall correlation; the ghost
  strip = 3390≡3490 byte twins fooling the self-lock). Her exit lands
  between t4686-4746, decode-able via the post-walk slot records 22+23
  @4935 (vs Chuck's single 17). Spec A filed (W45-TIFFEXIT: clear
  char-3 visibility at the walk-end exit; +0.356 the real half).
- THE PROP CLOCK REFUTED (agent PropClock): the counter/paws/board are
  BAKED backdrop art (byte-identical to SCENES1 Im08 170; zero prop ops
  in the script or events). The 5691 "freeze" dates were artifacts
  (Lucille's pose + Billie's mouth close). The REAL render defects:
  **PR-A** the port's backdrop sits 1px left of golden (sharp-sweep
  minimum dx=+1 on 5 rects), **PR-B** the dither-index palette
  realization (the navy/cyan checkerboard paints verbatim in the port
  vs soft warm cream in golden — bioclass's signature is REVERSED, so
  the realization LUT is capture-derived per play; bioclass byte gate
  stays hard). Lane bound ≈ +0.4 play, realized +0.1..+0.2. w44-tail's
  menu reading corrected (the two-column board's item text is identical
  both sides; only the header-band dither differs).
- NEXT QUEUE (wave-46): W45-TIFFEXIT (the char-3 walk-end exit,
  +0.356); the ring-primitive decode (demo's 37 rows); PR-A/PR-B (the
  backdrop offset + the per-play dither realization); the fox cap/eyes
  overlay + Phil's finale position census; the act page-clock landing
  (Option A, event-stream); the restage record-swap event + 15/16
  deltas; the 005 geometry retry (CloudMounter STILL offline);
  ticket-003 capture-blocked.

## Session addendum 2026-10-17 (wave 46) — the TIFFANIE EXIT FALSIFIED by the whole-render gate (golden keeps her visible in the ACTN-308 twirl pose; +0.356 unrealizable by suppression); ops 22/23 do not exist; the ring EXTENT law decoded; PR-A/PR-B both ENGINE laws; the fox/Phil block census; the board re-ranked

- NO CODE CHANGED THIS WAVE (the one code lane was implemented, gated,
  FALSIFIED, and reverted clean; tree at 50b43114, suite 1743/0
  parent-verified).
- THE OP-22/23 DECODE (agent TiffExitLand): script opcodes 22/23 DO NOT
  EXIST corpus-wide (all seven plays ⊆ {1..19}); the w45-exit "records
  22+23 @4935" were Tiffanie's DOUBLED `<<12 3 1>>` (adjacent @3194/
  3206, the corpus-unique double) = the op-12 facing class all along.
  There is no exit opcode class; op-16 is the corpus's only scripted
  exit.
- THE TIFFANIE EXIT FALSIFIED (the F1 law working): the mark→walk-end
  hide landed exactly per spec (one visible gate, both ghosts killed,
  mouthlaw body-3 stopped at 4676, JJ @5595 untouched) — and the gate
  rejected it: **jjfood +0.0530** (121 rows worse; every suppression
  subset loses) + a second falsifier (philned +0.3705: deferred ops
  bypass immediate(), the adjacency latch false-marked Phil). The
  re-adjudication: the golden KEEPS her visible through the tail — the
  twirl-glasses pose (the queued `<<1 3 8>>` = ACTN 308) at her walk
  target, counter-occluded ≈(185,110)-(265,215); the w45-exit "bare
  wall" box (165,51)-(280,130) covered the menu band ABOVE her figure
  and its 3390 "lock" was a menu-texture false positive (the 3390≡3490
  twin again). Golden's tail == its tick-0 stage byte-exact. The real
  lever = her tail ART (the ACTN-308 end cel + own anchor) — W46-TIFFART
  ticketed (the +0.356 is not realizable by suppression; the ghost was
  accidentally masking part of an FX-2-entangled +0.19/row delta).
- THE RING EXTENT LAW (agent RingPrimitive): the primitives fully
  decoded — ctor 1020:062a = unconditional tail-append; THREE write
  shapes (obj+0x68 unlink+TAIL @0a99, obj+0x6c unlink+HEAD @0b01 — the
  w43 SPEC's "both tail" was wrong for +0x6c, 0b71 = bookkeeping); the
  whole-cast restage FUN_1170_1d5a = per-slot unlock+remove+re-create →
  tail (slot-ASC re-stamp), driven by the cast-window loop (1018:2223 →
  1170:18f9 → 1355). **The re-stamp fires only on boundary-crossing
  ENTRANCE completions** (offscreen walks; jjfood's entrances all
  qualify); demo's Matt school walk (onscreen→onscreen) never re-stamps
  — the 37 rows prove it. Amendment spec: gate walk_end_restage's
  ring_restage on walk-source-offstage; drop it from move_to/shot.
  Expected: jjfood byte-identical, demo ≤4.7111 (37 rows recover),
  others inert. WAVE-47 LANDING.
- PR-A/PR-B = BOTH ENGINE LAWS (agent BackdropPalette): PR-A the 1px =
  the FG OVERLAY's x anchor missing +1 (the overlay IS drawn — w45-prop
  falsified again; index-exact in three plays: jjfood 171 min (70,122)
  14.96 vs 32.86; demo 381; bioclass 601; the Δ0-above/Δ+1-below
  discriminator rules out registration). One line (the fg None-arm's
  `scene_at.0 + 1`). PR-B engine-side proven three ways (the corpus's
  only palette IS clut999 — the binding is right; the recorder model is
  impossible: monotone tone can't map R0→240 while R32→33, the 50%
  checkerboard hull caps at slate, and the full-chain replica measures
  (56,58,76) where golden shows (248,246,239)); the bioclass REVERSED
  signature = the same law on different slots (16/0 px overlap). Landing
  spec: PR-A first, then the per-play empirical realization LUT
  (bioclass-checked before global; r1750 respected — no recorder
  modeling).
- THE FOX/PHIL BLOCK CENSUS (agent FoxPhilCensus): NO position delta —
  the premise corrected; the ink = POSE BLOCK divergence (Ned golden
  block 12 vs port 11; Phil 43/44 vs port 41) + mirror flaps. The port's
  own mouth-record fams ALREADY equal the golden base-block timeline —
  the base draw doesn't consume them (`record_fam` gated on
  `talking && fam_record`, philned's flag false). Fox overlay = ZERO new
  data (id `{body}1{(mirrored?60:10)+class}` inside the mouth branch;
  116/117 rows; lever 0.022 ink-corrected). SPEC A (fox overlay) +
  SPEC B (fam-tier plumbing + finale facing rows, 0.05-0.10) = the
  W47-FOXLAND ticket.
- THE BOARD RE-RANKED (agent ResidRerank): jjfood's scattered class
  COLLAPSED −76% (213 rows/4.793 → 87/1.865); the pin's body is now the
  floor class (177 rows, 35.9%) + chrome (16.6%); top-20 = band B
  Tiffanie delivery (14/20). Movement accounting: overlay −0.9085
  (9-90× its estimates), ring −0.1494 (11-55×), talkcel 37% of bound.
  philned 65.9% cast-locked. **jjfood is within +0.21..0.41 of its
  certified chain floor** once the in-flight trio (TIFFART, PR-A/B,
  fox-box) lands. Queue gaps flagged: band B delivery census (hottest,
  no owner), demo presence-art (never ticketed), philned ±1-frame runs.
- NEXT QUEUE (wave-47): the ring-extent amendment (demo recovers,
  jjfood byte-proof); PR-A (one line, bioclass freeze decision); PR-B
  (per-play LUT, bioclass-checked); W47-FOXLAND (fox overlay + fam-tier
  plumbing); W46-TIFFART (her ACTN-308 tail art); the act page-clock
  landing (Option A, event-stream); the 005 geometry retry (CloudMounter
  STILL offline); ticket-003 capture-blocked.

## Session addendum 2026-10-17 (wave 47) — THE RING EXTENT LAW LANDED (demo recovers 4.7111, jjfood byte-proof); PR-A attempted + REVERTED by the improve-or-hold law (demo +0.203 — the fg px derivation differs per scene); Tiffanie's tail = the staged counter stack; demo reframed (doorway composite, −0.70 bound); band B decomposed

- THE RING EXTENT LAW (parent-direct per w46-ringprim §4; suite 1743/0):
  `walk_end_restage(char_id, entered)` — the slot-ASC re-stamp fires ONLY
  on boundary-crossing ENTRANCE completions (source offstage; the
  FUN_1170_1d5a join trigger); the move_to and shot restamps REMOVED
  (the shot re-stages the CAST, never the ring). GATE, exactly as
  predicted: **jjfood CMP_EXIT=0** (its restage gains were all
  entrance-driven — the byte-proof holds), **demo 4.7121 → 4.7111** (the
  37 rows recover to the pre-ring order), bioclass/005 CMP_EXIT=0,
  philned −0.0001 (micro-improve). demo + philned re-frozen.
- PR-A ATTEMPTED AND REVERTED (parent-direct; the improve-or-hold law
  ruled): the fg overlay +1 anchor (`fg_scene_pos` arm) improves
  bioclass −0.156, 005 −0.095, jjfood −0.016 — and **REGRESSES demo
  +0.203** whole-render. Verdict: the +1 is not universal; the
  fg_scene_pos px DERIVATION differs per scene (some authored px already
  carry the offset). Reverted with the verdict comment in place; the
  derivation decode queued (target/w46-pal/ + w47-pragate2 evidence).
  (The first attempt patched the None-arm — measured inert on all five
  plays, proving no pinned play draws via that arm.)
- TIFFANIE'S TAIL = THE STAGED COUNTER STACK (agent TiffArt,
  `target/w47-tiffart/`): ACTN 308 "twirl glasses" decodes as 7 ops
  (SetCel 3567-3571 + Face 3010, no Waits; mirror twins 3817-3821) —
  the twirl flashes ≈t4686-4746 and the tail settles on base **3352**
  (block-3 arms-crossed idle, mirrored; torso NCC 0.9896/m24 1.000) +
  eye **3365** (m24 1.000) + mouth 3390 — **byte-exact her tick-0
  tableau figure**. The port parks 3152 (the WRONG BLOCK-1 twin); the
  walk-cel hold + restage clobber the act cels; the staged body-3 state
  was never block 3. The ghost pair is REPLACED by correct art (not
  killed). FX-2 = 100% her art footprint; bound **+0.0949..+0.2149**.
  Refutations: w46's "3390 menu false positive" (the region matched
  tick-0 because tick 0 CONTAINS the same stack); an instrument bug
  (`philned_common.piece` broken for 3352's torso — body-3 census must
  use the extracted-PNG path).
- DEMO REFRAMED (agent DemoPresence, `target/w47-demopres/`): the
  hallway is a DOORWAY COMPOSITE — SCENES2 441 (classroom, transparent
  doorway hole (245,32)-(414,228), NCC 0.9547) with 440 (lockers)
  showing through, the kids between, 441's fg desk OVER them (the port
  draws sprites unclipped — Gary's arm lies on the desk). Golden Gary =
  static 3-layer composites per window (idle 16102+16113+16140; the
  line-13 gesture body 16302; exit twin 16152); Matt's talk window draws
  **13252 — the (13,1)→2 commit IS the golden law** (the port loses it
  to the same-tick speak_stop teardown). Port defects: Gary talk draws
  16652 (the bioclass family_binding fallback — w42's "non-piece
  composite" was this REAL piece in the 16{5,6}xx band), the eye
  overlays are drawn by NO port path, the ACTN cry cycles while golden
  is static, the exit twins are skipped. w42's "−31,−19" was an
  instrument artifact. **Bound −0.70 play over 69 hallway rows — 28×
  the planning figure** (W48-DEMOPRES-LAND: the data-carry shape per
  play + a face-thing eye stream + the doorway compositing law).
- BAND B DECOMPOSED (agent BandBCensus, `target/w47-bandb/`): the
  hottest rows (4341-4551, 14 of the top-20) = four stacked mechanisms
  on the static floor: (1) JJ drawn 15px left (right cel 8154, wrong x),
  (2) a PORT-ONLY post-speech act storm at her speech_stop @4488 (ACTN
  806 + 307 — the golden plays neither), (3) her delivery pose never
  switches to the fam3 BAND 3304 (decode: all unmirrored body-3 strips
  are byte-identical across fams — the fam3 carrier is the band art,
  and her origin never moved; the w40 "(411,42) shift" was bookkeeping),
  (4) Lucille's contested residual. Deflated 0.06-0.08; a perfect
  landing leaves band B at the chain floor. Ticket correction: the rows
  run to 4551.
- NEXT QUEUE (wave-48): W47-TIFFART-LAND (+0.09..+0.21 jjfood);
  W48-DEMOPRES-LAND (−0.70 demo); the fg_scene_pos derivation decode
  (PR-A re-land); PR-B (the per-play realization LUT); the act
  page-clock landing (the band-B act storm + the 6493 clock); the fox
  overlay + fam-tier plumbing (philned); the delivery-pose fam band;
  the doorway compositing law; the 005 geometry retry (CloudMounter
  STILL offline); ticket-003 capture-blocked.

## Session addendum 2026-10-18 (wave 48) — TIFFANIE'S COUNTER STACK + DEMO'S PRESENCE CARRY LANDED (jjfood 8.2492, demo 4.3370); PR-A's engine truth decoded (the metric chain mis-samples demo — the owner's morning ruling); the act storm = the page clock on a second cluster; the doorway sandwich already port-faithful

- TIFFANIE'S STAGED COUNTER STACK (agent TiffArtLand; parent re-gated):
  a new play-keyed `staged_stack.rs` (the talkcel/mouthlaw pattern) pins
  her parked draw to base **3352** (block-3 arms-crossed, mirrored) +
  eye overlay **3365** at origin+(82,29), armed only at the walk-end
  restage whose record position is the census park (85,19); an in-flight
  ACTN cel keeps absolute precedence. The ghost is REPLACED by correct
  art. **jjfood 8.4293 → 8.2492 (−0.1801)**, 122 rows improve / 0
  worsen (tail t4746+ 118/118, −0.6505/row); acceptance probes: 3352
  band 1.0000, 3152 collapsed 0.8502→0.1551; attribution T/G only,
  M/P/R exactly 0.0000; the other four plays byte-identical. The act
  clock (A1) deliberately NOT landed (would contaminate attribution);
  W48-ACTCLOCK queued. Suite 1746→1748.
- DEMO'S PRESENCE CARRY (agent DemoPresLand; parent re-gated):
  `TalkCelProfile.cel_states` (per-body whole-art timelines: Gary
  16102→16302-hold→16102→16152; Matt 13102→13152→**13252**→13152→13352 —
  the (13,1)→2 talk commit restored, immune to the speak_stop teardown)
  + the NEW face-thing draw class (`mouth/face_data.rs`: the eye
  overlays + Gary's mouth patches at per-piece thing TLs — the true
  anchors refute the "+26,0 offset" reading) + the ACTN SetCel write
  gate while the owner speaks. **demo 4.7111 → 4.3370 (−0.3741)** of the
  −0.6963 bound; 57 improve / 12 worsened (the walk window +0.86×5
  spec-deferred to the walk lane); the other four plays byte-identical
  (bioclass-inert by construction). Residuals: the exit twins are
  data-carried but eaten by the same-tick visibility renders; the phone
  scene uncensused.
- PR-A'S ENGINE TRUTH (agents FgDeriv + DoorwayLaw, independent): the
  fg overlay position law = **`fg_canvas = (59 + fg.anchor_x, 14 +
  fg.anchor_y)`** (the Im08 header anchor at the ACTOR_K gworld origin);
  golden-verified on ALL EIGHT overlays (jjfood 171, 005 371, bioclass
  601, demo 381/351/361/441, philned 111) — every golden draws x=70/149
  while the pin build draws 69/148 UNIFORMLY. The demo "+0.203" that
  forced the w47b revert is a FROZEN-METRIC ARTIFACT: the chain's
  golden-side 641→640 squeeze shifts bath content 149→148 on the bands
  carrying ~73% of demo's ticks, while full-res RGB improves EVERY demo
  band (t450 −0.43, t1200 −1.27, t3242 −1.88). The compositing sandwich
  is ALREADY port-faithful (441's index-255 hole over the kids; the
  "unclipped arm" was Gary's wrong cel through the hole) — the
  compositing lever is ZERO. **OWNER RULING NEEDED (documented, not
  unilaterally changed): fix the metric chain's golden-side squeeze
  (a methodology change → all five pins re-freeze) vs play-gate the
  engine-correct x-base** (target/w48-fg/ + w48-doorway/ carry both
  options + the one-line spec).
- THE ACT STORM = THE PAGE CLOCK, SECOND CLUSTER (agent ActStorm): the
  4488 storm is the w42-acttail defect on paras 28/29 (JJ's ACTN 806 =
  the para-TAIL record, offset == text_len → fire at the synthesized
  window end; her 307 = a para-HEAD at 4423); the golden PLAYS 806 at
  **4185** (the page completion — w37-resid band D is literally levered
  on it) and 307 at 4365 (pixel-masked). The engine structurally never
  holds an act past the window (the completion sweep's drop applies to
  the 1160 STATE slots only) — NEVER add an act drop. The w42 Option A
  landing is doubly-validated (W48-ACTCLOCK ticket ready).
- Harness note: two lanes hit 100% disk mid-run reclaiming ~27 GB of
  stale render-scratch TMPDIRs/worktrees — a `trap`-based cleanup in the
  render harness is recommended (recorded in both readouts).
- NEXT QUEUE (wave-49): W48-ACTCLOCK (the page-clock landing, bioclass
  gate); the PR-A owner ruling; PR-B (the per-play realization LUT);
  the fox overlay + fam-tier plumbing (philned); the demo walk window +
  exit-twin render timing; the phone-scene census; the delivery-pose
  fam band (band B); the 005 geometry retry (CloudMounter STILL
  offline); ticket-003 capture-blocked.

## Session addendum 2026-10-18 (wave 49) — THE ACT PAGE-CLOCK LANDED (jjfood 8.2074, bioclass row-exact 0/1689 — the hard gate never moved); the fox overlay (philned 5.9298); the phone-scene census (demo's next −0.25..0.31); PR-B spec'd (jjfood −1.55 estimate, gated on the metric ruling)

- THE ACT PAGE-CLOCK (agent ActClockLand; parent re-gated): Option A
  landed — `para_record_text_offsets` (the compile_act mirror, asserted
  == Para::action_offsets 39/39 + 24/24) + `act_page_fire` (records
  delimit text fragments → each sits at a page boundary: before page-0
  → window start; between → the preceding page end; past the last →
  the speech completion; intra-page → proportional with a ±1-byte
  guard). ONE DISCLOSED REFINEMENT: the tail rule = **min(last LUT page
  end, synth speech end)** — only the min reproduces both census tails
  (laugh 3495 byte-exact AND 806 4185). Probes census-exact: 806@4185,
  307@4365, 801@5400 (+8001@5401); a THIRD storm-family para found and
  fixed (para-35 act 4879→4815, golden agrees); sip 3150 (1-tick
  disclosed, census 3151). **jjfood 8.2492 → 8.2074 (−0.0418)**;
  **bioclass +0.0000 row-exact** (the page-clock fires where the byte
  law already fired — the re-freeze question dissolved); demo/005/
  philned 0-changed. Suite 1752/0.
- THE FOX OVERLAY (agent FoxOverlayLand; parent re-gated): the foxeye
  branch in the mouth-law arm — id = `{body}1{(mirrored?60:10)}` =
  **5160 M / 5110 U** at the mouth draw_tl, gated body==5 inside the
  philned profile; zero new data (the twin rides the facing record);
  105/116 eye rows id+TL exact ±0 vs the census.
  **philned 5.9332 → 5.9298 (−0.0034**, 116/117 span rows; 11% of the
  raw bound — the lane-history realization pattern); sha-manifest
  byte-proofs on all four other plays. Flagged: the t6515-6665 M-eye
  rows expose the silent-twin applied-latch divergence (SPEC B's
  pre-census ticket, w49-specb-precen).
- THE PHONE-SCENE CENSUS (agent PhoneScene, `target/w49-phone/`): the
  pre-hallway storybook act (ticks 315-3135, 7 windows: couch 380 /
  bedroom 350 / arcade 360) — every golden figure is a fam-4 ON-THE-
  PHONE pose drawn as a 2-PIECE SPLIT COMPOSITE (head n04 + body n05
  trims abutting 55+167=222) + eye overlays + flap mouths; the port
  places every figure pixel-exact but draws generic fam-1 idle art
  (16652 on speak — the same fallback class as the hallway). Ceiling
  −0.758 play; collectable core ≈ **0.25-0.31** (paste-tests recover
  33-41%). Spec sketch: data-carry rows on the W48 machinery (Option A
  full-cel 16402/12402/13402-class ≈97.5% of the split; Option B the
  byte-exact second-piece field).
- THE DEMO WALK/EXIT SPECS (agent DemoWalk, `target/w49-demowalk/`):
  (1) the walk window +0.857×5 = the landed cel_states OVER-BREADTH
  (Matt's window draws unmirrored 13102 where golden+PRE draw 13152;
  fix = one data line); the "13155 walk art" was a PHANTOM (a legs-only
  crop locking 0.997 on any stand). (2) the exit twins eaten by the
  pump order — the golden renders the twin ON the hide tick (the
  WM_TIMER deferred-flush side); fix = defer the op-16 write into a
  step()-top drain (draw-then-hide, GENERIC — five-play A/B mandatory).
  Net ≈ −0.027 demo.
- PR-B SPEC'D (agent PRBPrep, `target/w49-prb/`): the full 256-index
  realization census × 5 plays; seed tables per play (jjfood
  {60,33,95,116,138,143}; 005 {55,60,64,77,91}; demo 24 indices;
  philned {2,4,60,91,108,116,130,252,253}; bioclass {3,11,32,53,187,193}
  + 145/176 at (68,122,185)/(45,62,131)); the cross-play structure
  (60→cream universal; 252→raw-navy restore near-universal; the
  twin-color kicker: raw slots 3+60 share RGB yet realize differently —
  per-slot content, not a color transform); the r1750 compliance
  argument + risk register; the bioclass protocol measured through the
  real frozen chain (arm-A −0.19). **Landing estimates: jjfood −1.55 ·
  philned −0.13 · demo −0.08 · bioclass −0.19 · 005 inert by
  construction** — the biggest remaining lever, GATED on the w48-fg
  metric ruling. Two upstream instrument bugs fixed (exact
  reserved_targets realize; the golden canvas origin).
- NEXT QUEUE (wave-50): the OWNER RULINGS (the fg metric-chain fix vs
  play-gate — PR-A + PR-B both wait on it); the phone-scene data-carry
  (demo −0.25..0.31); the demo walk/exit fixes (one data line +
  draw-then-hide); the fox SPEC B pre-census; the delivery-pose fam band
  (band B); the 005 geometry retry (CloudMounter STILL offline);
  ticket-003 capture-blocked.

## Session addendum 2026-10-18 (wave 50 — the night's last) — DEMO FINISHED (4.3370 → 3.7640: draw-then-hide + the phone carry); the fox SPEC B measured go/no-go; the band-B pose spec'd; the morning brief filed

- DEMO FINISHED (agent DemoFinish, sequenced; parent re-gated): STEP 1
  — `visibility()` defers into a `pending_visibility` vec drained at
  `step()`'s top (draw-then-hide: the golden renders the exit twin ON
  the hide tick — the WM_TIMER flush side; GENERIC, no play gate) +
  Matt's `(3660,1,52)` walk row (the "13155 walk art" phantom's
  correction): demo −0.0247, **all four other pins byte-exact** (the
  frame-004606 probe shows Gary's 16152 twin rendered at the park).
  STEP 2 — the phone-scene data carry (Option A: seven full-cel rows
  16402/12402/13402-class + face rows; **the gate caught a census
  miss** — couch3's figure flips to the hallway lean at t2912, measured
  and landed): **demo 4.3370 → 3.7640 (−0.5730 total, 113 improve /
  0 worsen)**; bioclass/philned/005/jjfood 0-changed. Suite 1752/0;
  demo re-frozen. W51-PHONE-FINE queued (the frame-granular re-census
  the couch3 lesson demands).
- THE FOX SPEC B PRE-CENSUS (agent FoxSpecB): measured go/no-go —
  TWIN lane GO full-window (0 mismatches / 449 rows); FAM lane
  NO-GO full-window (b4 carries 108 idle-cycling rows on blocks 43/42
  the record fam cannot express — the plumbing must be finale-window-
  gated [5835,end] or ~21% of philned's rows worsen); the t6515-6665
  M-tail root-caused to the LATCH LAW (the stop-leg promote at 6674 vs
  the golden's speech-START refresh @6510 — fix = promote from
  speak_start too; the law sim: 38 divergent rows → 2; also corrects
  the w43 attribution — Lucille's flip rides Billie's speech START).
- THE BAND-B POSE SPEC (agent BandBPose): Tiffanie's 3304 is the ONLY
  mis-drawn delivery band play-wide (Billie's fam2 rides the op path;
  the grammar {body}{fam}04; the anchor deltas are pure metadata
  3104→3304 (+13,+1); the flip is DATA not op — no op fires 4310-4364,
  her record fam flips only at the 4488 stop). Two jjfood data rows +
  3 viseme events; bound 0.033 collectable.
- THE MORNING BRIEF (agent OwnerBrief): `target/w50-brief/
  MORNING-BRIEF.md` (117 lines) — the two owner rulings up top (the fg
  metric-chain fix vs play-gate, with PR-B's −1.55 jjfood estimate
  waiting; CloudMounter), the waves-40-49 one-liners + pin table, the
  ranked live queue, the health notes (the disk incidents, the tools
  purge, the philned clamp).
- THE NIGHT'S LEDGER (waves 40-50, 2026-10-17→18): pins jjfood
  9.6798→**8.2074** · demo 4.6981→**3.7640** · philned 6.0421→
  **5.9298** · bioclass 8.5206 + 005 5.2729 byte-held throughout ·
  suite 1725→1752. Eleven waves: the mouth selector decode + landing,
  op-16, talk-cel twin/fam, the overlay removal, the ring + its extent
  law, Tiffanie's stack, the act page-clock, the presence/phone
  carries, draw-then-hide — every landing census-backed, gated, and
  parent-verified; two landings falsified by their own gates and
  reverted clean (the exit suppression, PR-A's first form).
- NEXT QUEUE (wave-51+, owner-loop): the OWNER RULINGS first (the
  metric chain + CloudMounter); PR-B (−1.55 jjfood); W51-PHONE-FINE;
  the fox SPEC B landing (window-gated); the band-B pose rows; the
  walk-cel census class; ticket-003 (capture-blocked).

## Session addendum 2026-10-18 (wave 51) — FOX SPEC B + BAND-B LANDED (philned 5.2969 = −0.633, the envelope realized); the phone-fine re-census; the walk census (Lucille's entry anchor FALSIFIED); the independent night audit: 0 behavioral mismatches

- THE SEQUENCED LANDINGS (agent LaneOwner, 4 steps each with its own
  five-play A/B; parent re-gated all five): STEP 1 the fox twin facing
  rows full-window ((6165,false)/(6345,false); the pre-census's 0/449
  mismatch law) — philned −0.0303. STEP 2 the fam plumbing as per-body
  **fam_arms** (jjfood (0,MAX) = the landed shape verbatim; b1 (0,5835)
  GO; b4/b5 finale-only) + the 4119/4130 idle-overlay gate —
  **philned −0.5722** (132 improve; 6 worsened = decoded in-window
  residuals). STEP 3 the latch start-leg promote, MOVED BY ITS OWN A/B
  to `set_speak_state` (the render funnel — the SPEC's speak_start site
  proved render-dead, zero events): the 11 fox-tail rows t6515-6665
  collected + jjfood's 15 rows at 2736-2946; Lucille rides Billie's
  START (the w43 attribution correction holds). STEP 4 the band-B
  delivery rows (`delivery_data.rs`, the fam3 band + strip override + 3
  viseme events) — jjfood −0.0247, the probe exact at the census TLs.
  **philned 5.9298 → 5.2969 · jjfood 8.2074 → 8.1827**; the four
  controls byte-identical at EVERY step; bioclass row-exact throughout.
  Suite 1757/0. Both re-frozen. Two A/B-forced scope corrections
  evidence-preserved (the SPEC's talking-arm gate falsified on Phil's
  5595 speech; the promotion site).
- THE PHONE-FINE RE-CENSUS (agent PhoneFine, `target/w51-phonefine/`):
  the body tier is CLOSED (108/108 staged frames lock; zero missed
  flips — couch3 was the only one); the FACE tier generalizes — the
  golden draws eye+mouth overlays in ALL THREE couch windows (the w49
  "baked couch face" was a search-window clip artifact; the face sits
  at thing+181) and every mouth runs a flap cadence: 65/109 frames
  diverge at the overlay tier, collectable **0.0134** (W52-PHONE-FACE
  spec'd, frame-probe-gated: single-frame beats are slide-maskable).
- THE WALK CENSUS (agent WalkCensus, `target/w51-walk/`): the
  event-walk lane's datum — (1) **philned defers and spreads what the
  port teleports** (c4@4635 walks 95 ticks past the port's collapse
  with an unstaged head; c1@4665 the golden HOLDS at (213,65) while the
  port jumps +145px): ceiling −0.087; (2) **Lucille's entry anchor is
  +442 (offstage-RIGHT, the 790−348 mirror law), NOT −47** — the old
  oracle's Event A was mislabeled; `corpus_entry_x(10)` stands
  falsified; (3) four golden-only EXIT rides (Gary +21px @4605; Matt's
  13352 lands t4800 one beat early then rides; JJ's 8104/8154 cycle
  5556-5616); (4) a park-art pattern the family law doesn't draw
  (frame-04 variants; −0.050); (5) bioclass's golden walks the port
  never dispatches (the Gus walk-in prices −0.018). Holds verified:
  demo school 7/7, J8@4590 deferred pin golden-exact.
- THE INDEPENDENT NIGHT AUDIT (agent NightAudit, `target/w51-audit/`):
  re-verified all eight landed law families (waves 41-50) against their
  engine cites — **0 behavioral mismatches**; the asm spot-checks
  reproduce. 5 should-fix doc findings — the F1-F3 stale ring-extent
  docs (the superseded "re-stamp at every restage" wording in
  player.rs/layers.rs that would re-create the demo 37-row falsifier if
  trusted) + the README z-sort row + one wrong census count — ALL FIXED
  this wave (comment-only); cosmetics recorded.
- NEXT QUEUE (wave-52): W52-PHONE-FACE (0.0134 demo, frame-probe-
  gated); the philned walk defers (−0.087) + the park-art pattern
  (−0.050) + Lucille's corrected entry anchor; the LaneOwner NEXT-TICKET
  span census (philned 3575-5835); the exit rides; the OWNER RULINGS
  (the fg metric chain — PR-A/PR-B's −1.55 waits; CloudMounter);
  ticket-003 capture-blocked.

## Session addendum 2026-10-18 (wave 52) — THE WALK DEFERS + PHONE FACE LANDED (philned 5.2330, jjfood 8.1700, demo 3.7573); the span census GO (envelope −0.22, the plan-A falsifier decoded as twin-harm); the exit rides spec'd; the accounting closes every unit

- THE WALK LANDINGS (agent WalkLand; parent re-gated): (1)
  `WalkProfile::philned()` — 8 two-phase rows over the trace's 9
  collapses; the two DEFERS (c4@4635 spread release 4670→arrival 4730
  with the 4182 head bank; c1@4665 the HOLD release 4740 gating the
  +145px op-3 teleport) collect −1.37/row over 9 rows, 0 worsened;
  six collapse keepers pinned edge-exact (the census-match parks stay
  byte-identical, police-proven). (2) **Lucille's entry anchor → 442**
  (the offstage-RIGHT mirror law 790−348; the old −47 was the oracle's
  mislabeled Event A) — jjfood's entry rows recover −1.9/row. (3) The
  park-art rows as PIECES on `StagedStack.base` (the A/B REFUTATED the
  first carrier — whole-art rows erased bodies +0.24; the census ids
  are 5272px-in-body pieces; the offset law = the piece's own RF
  anchor). **philned 5.2969 → 5.2330 · jjfood 8.1827 → 8.1700**;
  bioclass/005 byte-exact.
- THE PHONE FACE (agent PhoneFace; parent re-gated): the demo face
  stream 22 → **90 rows** (0 edited; the couch windows' thing+181 faces
  + every flap cadence; the three supersede-holds closed by extension);
  73/73 spec rows resolve through the engine's own lookup; the frame
  gate re-run: **65 divergent frames → 0** (10 direct locks ncc 1.0000,
  ΔTL 0). **demo 3.7640 → 3.7573**; the four byte gates hold.
- THE SPAN CENSUS (agent SpanCensus, `target/w52-span/`): GO for the
  fam_arms extension into 3575-5835 — b4 SILENT+TALKING (golden Phil
  draws 4302 U from t5030, ~52 rows) and b1 SILENT from 5535;
  **plan-A's +0.41×10 falsifier DECODED: the harm was the TWIN, not the
  block** (golden keeps Phil U through his own speeches while the
  record says M; in-box 42 vs 82-85 mean|Δ|); two conditions (twin
  U-first; the golden LEADS the record by 8 rows). Envelope ≈ −0.22.
  Two lanes closed: the latch-retime pixel-invisible; the 4119/4130
  overlays 0 locks.
- THE EXIT RIDES SPEC'D (agent ExitRides, `target/w52-exitrides/`):
  Gary's twin +21px ON the hide tick (one frame); Matt's 13352 parked
  from 4665 (the landed row keys 4830, one beat late) then stepped
  +41/+104; JJ's genuine 8104/8154 walk cycle 5556-5616 (the flip lands
  exactly on WALK_SLOT_HOLD). The port renders the twins motionless —
  the rides need a measured ExitRideStream (NOT WalkMove rows; no walk
  dispatch exists at hide beats). Bounds −0.010 demo / −0.004 jjfood;
  both w49 "+worsener" rows flip to recoveries.
- THE ACCOUNTING (agent ResidRerank52, `target/w52-resid/`): every unit
  closes — jjfood −0.2466, philned −0.6364, demo −0.9481 all attributed
  lane-exact; the SPEC B overshoot = the WHOLE-REGION mis-draw (in-box
  −0.4956 + out-of-box −0.0766 the envelope priced at zero); the w51
  park-art lever RETIRED (collected by SPEC B); the fox span is now
  cooler than its play (done); realization pattern 5-deep (region fixes
  beat box envelopes multiples-over). Frontier: PR-B −1.55 (owner) >
  the span fam arms (−0.22, GO) > the scattered re-census (−0.06..−0.16,
  3rd flag, no owner) > the capture-outlier four rows (0.482, no owner)
  > the exit rides (−0.014).
- Suite **1762/0**. All three moved plays re-frozen with provenance.
- NEXT QUEUE (wave-53): the span fam_arms extension (−0.22, twin-first
  sequencing per the census's two conditions); the ExitRideStream
  landing (−0.014); the scattered re-census at the new pins; the OWNER
  RULINGS (the fg metric chain — PR-B's −1.55 waits; CloudMounter);
  ticket-003 capture-blocked.

## Session addendum 2026-10-18 (wave 53) — THE SPAN ARMS + EXIT RIDES LANDED (philned 5.0399, demo 3.7349, jjfood 8.1670); the fade zone = op-14 VISIBILITY (a wave-19 doctrine corrected); demo's t0/t300 are ADDRESSABLE (−0.30); the scattered class re-censused; bioclass's walk lever retired (wrong golden epoch)

- THE SEQUENCED LANDINGS (agent SpanExitLand; parent re-gated): STEP 1
  the span fam_arms extension, data-only, twin-first (b4 (4890,false)
  + arms (5145,5145); b1 (5160,false)+(5315,true) + silent from 5535;
  the 8-row golden lead as delivery rows [(5030,3,2),(5145,3,2)]) —
  **philned 5.2330 → 5.0399 (−0.1931, 63 improve / 0 worsen)**, the
  −0.22 envelope realized; the 5645/5660 "mixed pair" and the occluded
  5810 collected. STEP 2 the ExitRideStream (`talkcel/exitride.rs`, the
  Player ride pump + hide_at reroute, Matt's retime 4830→4665) —
  **demo 3.7573 → 3.7349** (both w49 worseners flipped to recoveries);
  **jjfood 8.1700 → 8.1670**: the mandated frame-probe gate FAILED the
  spec's stream — the R4 re-census proved the w51 walk-bank ids were
  anchor illusions (JJ holds the park 8304-class through 5589; only the
  8354 mirror beats 5601/5616 are real) — the shipped rows touch
  exactly those. bioclass row-exact at every step; suite 1765/0; all
  three re-frozen.
- THE FADE ZONE = OP-14 VISIBILITY (agent FadeZone, `target/w53-fade/`):
  the philned t3575-3950 "dim" is **Ned LEAVING the stage** — a step
  toggle in his sprite box only, timing-exact with the play's two op-14
  dispatches (`fade-out 1 0` @3480 / `fade-in 1 1` @3960; sel 1 = Ned;
  every other region ratio 1.00 exactly). **This instance IS the
  counter-evidence to wave-19's op-14 refutation** — the old instrument
  (window mean luma) was blind to a −1.4 sprite toggle, and its own
  diff census saw the toggle pairs but misfiled them. Corrected law:
  op-14 (sel≠0) = an actor visibility toggle at dispatch (kind-0xe
  parking + the 1028 family cited); philned-only corpus-wide (−0.02
  spec'd, wave-54). Also corrected: fade.rs's four "fires" are LUT-model
  ticks the pump never drains — the corpus carries exactly TWO op-14
  dispatches, both philned, both measured.
- DEMO'S t0/t300 ARE ADDRESSABLE (agent OutlierLook, `target/w53-
  outliers/`): the golden shows the living room + the "Friends
  Forever?" title from tick 0 (no boot epoch — philned's latency class
  is absent); the port binds the whole opening cluster at the LUT
  speech tick 315 (the state exists on the port timeline at frame 886,
  315 ticks late). Named change: hoist act-0's opening stage ops to
  tick 0 — **−0.30 play**, demo → ≈3.45. BONUS: the port's `title()`
  is a log-only STUB — no title ink renders anywhere (the standing
  +2.68 school-title row is the same hole; a cross-play owner-gated
  lane). The capture-outlier class re-splits: philned's pair stays
  floor; demo's leaves the class.
- THE SCATTERED RE-CENSUS (agent ScatteredReRun, `target/w53-
  scattered/`): jjfood scattered 83 rows / addr 0.32 — 83/83 carry a
  NAMED actor-art mechanism (the JJ fam-pin split: parked/listener
  0.146 + in-speech delivery 0.094 — one fam-DATA lane; Lucille
  walk-home 0.068; b7 latch core 0.040). philned addr 0.434 (0.203 =
  the span landing's rows; ownerless: the opening block t65-275 0.127
  + the fade zone 0.076 = the op-14 spec). **demo's scattered class is
  EMPTY** (all 181 rows owned). Registration 0 rows — third census
  running. L10@1515 retired (collected by wave-52).
- THE BIOCLASS WALK LEVER RETIRED (agent BioclassWalks, `target/w53-
  biowalks/`): the w51 §5 lever was built on the WRONG GOLDEN EPOCH —
  the metric golden is the with-audio 30fps recording (live span ends
  t1785; every later frame one still); the vm-capture census measured
  the other epoch. The pin contains ZERO walks; the port never
  dispatches them by construction (durations.json transcribed 15 pages
  + the default 1688 clamp); staging is golden-exact (all three kids
  lock at their op-18 things). The play-truth walks (vm epoch) are
  filed as data for a future lane. The only opened mass = a caption
  band (−0.04 ceiling) — routed to the OWNER (the first-bioclass-
  re-freeze protocol).
- NEXT QUEUE (wave-54): the op-14 visibility landing (philned −0.02,
  the wave-19 doctrine correction); the demo t0 hoist (−0.30, the
  biggest non-owner lever left) + the title renderer (owner-gated,
  cross-play); the jjfood fam-pin DATA lane (0.24 across parked +
  delivery); the philned opening block census (0.127); PR-B (−1.55,
  OWNER); the bioclass caption band (OWNER); ticket-003 blocked.

## Session addendum 2026-10-18 (wave 54) — OP-14 VISIBILITY + THE T0 HOIST LANDED (philned 4.9472, demo 3.4463 — 181/181 <20, the capture-outlier class closes); the JJ fam-pin lane spec'd (−0.22); the philned opening = the TITLE EPOCH; the bioclass τ-band GO packet held for the owner

- THE OP-14 LANDING (agent Op14Vis; parent re-gated): the visibility
  arm per the w53-fade decode — `dispatch_fade_op` applies
  `actor(slot=sel).visible = dir != 0` at dispatch; census-verified
  philned-only (6 records / 2 dispatches in philned, 0 elsewhere); the
  doc corrections landed with it (fade.rs header, golden-capture.md's
  wave-17 note). **philned 5.0399 → 4.9472** (32 improve / 0 worsen;
  the effect window exactly frames 003481-003960 = the fade zone).
- THE T0 HOIST (agent DemoT0Hoist; parent re-gated): demo's v110
  structure embeds act-0's opening cluster inside the first speak para
  → it rode the LUT bind at 315 while the golden is open from tick 0.
  The hoist fires the first para's dispatch_actions BEFORE the
  gap-fill advance (gate path only; the sidecar path untouched; a
  re-dispatch guard). The blast-radius table enumerated FIRST per play
  (bioclass inert+unreachable; 005/philned/jjfood already fire at 0 —
  no misbind). **demo 3.7349 → 3.4463 (−0.2886)** — exactly the 2
  target rows (t0: 31.0→5.24, t300: 30.8→4.30); **demo is 181/181
  <20** — the two "known capture outliers" HEALED (they were a
  scheduling bind, not capture noise; the class closes).
- THE JJ FAM-PIN LANE SPEC'D (agent JjFamData, `target/w54-jjfam/`):
  the port's fam-3 pin derived exactly (the `mood 8 5` @1020 latch,
  never cleared + the op-4 talking gate); the golden censused (18 runs;
  fam1 blocks 2736-3756 + 4071-4926, in-speech fam2→fam4 beats); the
  w53-scattered classes reproduced tick-exact (53/53). The spec: 11
  static DeliveryFamStream rows through the two landed read sites;
  bound −0.17..−0.22; four-gate safe by construction. WAVE-55.
- THE PHILNED OPENING = THE TITLE EPOCH (agent PhilOpening,
  `target/w54-philopen/`): the t65-275 block is two lines of TITLE INK
  over both actors ("Phil and Ned's / Excellent Space Adventure",
  ~92% overlapping actor art) — the port draws no title (the log-only
  stub, now named by a THIRD play). The w53-scattered reading FALSIFIED
  (ink contamination; Ned's true mouth 1140 = the port's own armed
  id). Lever: the title lane (reclassified census-first, no longer
  owner-gated — it obeys the same F1 discipline as every art lane) +
  two mouth-data rows (−0.109 deflated).
- THE BIOCLASS τ-BAND PACKET (agent CaptionBandPrep,
  `target/w54-captionband/`): the band's mass = Gary's laugh ACTN 1605
  at τ=1 in the port vs **τ=5 in the golden** (the wave-26 jjfood
  precedent; the metric staircase maps cel-for-cel; the w53 caption
  attribution refuted — both sides caption-blank). The GO packet: two
  hunks + the fully-specified FIRST-BIOCLASS-REFREEZE protocol +
  expected ≈8.477. **HELD FOR THE OWNER** — bioclass's byte-pin is the
  project's regression anchor; moving it is policy, not law.
- Suite 1765/0. philned + demo re-frozen (provenance note: the
  jjfood/demo metas now carry this wave's commit).
- NEXT QUEUE (wave-55): the JJ fam-pin rows (−0.22); the TITLE lane
  census-first (demo's school title +2.68/row, philned's opening
  0.109 — both need the ink source: carve from the goldens like the
  caption atlas?); the philned opening mouth rows; PR-B (−1.55,
  OWNER); the bioclass τ-band (OWNER); ticket-003 blocked.

## Session addendum 2026-10-18 (wave 55 — the run's close) — THE JJ FAM-PIN ROWS + THE PHILNED OPENING MOUTH LANDED (jjfood 7.8723, philned 4.9335); the title lane fully censused (005's −0.197 headline; the hold law confirmed)

- THE JJ FAM-PIN ROWS (agent JjFamLand; parent re-gated): the body-8
  DeliveryFamStream (spec rows 1-9 verbatim through the two landed read
  sites) — **jjfood 8.1670 → 7.8723 (−0.2947, 98 improve / 0 worsen)**,
  past the −0.17..−0.22 envelope. ONE flagged spec deviation (evidence-
  preserved): the spec's pocket row + 4821 terminal were unshieldable
  at the walk boundary (one payload cannot restate both consumers — the
  base wants the restage's fam3, the strip rides the record's fam1);
  coverage ends at the 4590 walk boundary and the pocket's 5 ticks
  (≈−0.005) park behind a gap-expressing `delivery_fam_at` engine
  ticket. All four byte gates byte-identical on full frame trees.
- THE PHILNED OPENING MOUTH ROWS (agent PhilMouthRows; parent re-gated;
  the user committed the lane's files mid-flight as 46cc7788): Ned's
  epoch arm `(35,true,2)` (his true mouth 1140 arms at the title-epoch
  start) + the Phil double-snout guard (the mouth-law patch yields
  while the body-4 idle_overlay is active — the misaligned re-snout
  over the overlay's own 4130). **philned 4.9472 → 4.9335 (−0.0137, 68
  improve / 0 worsen)**; the double-snout window runs to Phil's first
  speech (~1050), beyond the census horizon.
- THE TITLE LANE CENSUSED (agent TitleCensus, `target/w55-title/`): 8
  cards across 5 plays, ONE placement law (canvas x=320 centered, top
  y=172, pitch 45, the leading `\r` = a blank line, face (216,222,87) +
  shadow, z over actors); the art = runtime text through the engine's
  glyph-cache TextEngine (ticket-013 cites; MAIN.RF BLTd 208 = the
  studio's "Create a title" dialog with the `2/4/6/8/10 Seconds` hold
  menu — **the op-9 style = hold seconds, the port's
  trailing_fire_ticks law CONFIRMED against the golden bracket**).
  Renderer options: a harvested 40-glyph title atlas (the caption-atlas
  precedent) or per-card ink masks. Blast radius: **005 −0.197 (the
  headline nobody had priced — 25 flat rows)** · philned −0.109..−0.117
  · demo −0.022 · jjfood −0.021 · **bioclass 0.000 byte-flat by
  construction**. Hazard: 005's act-2 reprise card never displays in
  the golden. WAVE-56's primary lane.
- THE RUN'S FINAL LEDGER (waves 40-55, 2026-10-17→18, sixteen waves):
  **jjfood 9.6798 → 7.8723 (−1.81) · demo 4.6981 → 3.4463 (−1.25) ·
  philned 6.0421 → 4.9335 (−1.11) · bioclass 8.5206 + 005 5.2729
  byte-held throughout · suite 1725 → 1767.** Every landing census-
  backed, five-play gated, parent-verified; three landings falsified by
  their own gates and reverted clean (the Tiffanie exit, PR-A's first
  form, the exit-ride park rows); three doctrines corrected (op-14 =
  visibility; the bioclass walk epoch; Lucille's entry anchor).
- NEXT QUEUE (wave-56+, for the owner's loop): THE TITLE LANE (−0.34
  corpus; 005's reprise the falsifier); PR-B (−1.55 jjfood — the metric
  ruling); the bioclass τ-band (the first-bioclass-refreeze packet,
  target/w54-captionband/DECISION.md); the delivery_fam_at gap ticket;
  the 005 geometry retry (CloudMounter); ticket-003 capture-blocked.

## Session addendum 2026-10-19 (wave 56) — THE TITLE LANE LANDED (005 5.1276, demo 3.4365, philned 4.9193, jjfood byte-hold, bioclass byte-identical); the census's two hazards retired by law, not suppression; three A/B-driven render corrections; the GapSpec ticket filed

- THE WAVE (5 agents + parent gates): AtlasHarvest
  (`tools/title_extract/gen_title_atlas.py` — median-stack, DP-align,
  majority-vote, IRLS+coordinate-descent advances carved against the
  golden; `assets/title-atlas.bin` 19,592 B / 40 glyphs / sha
  d5b855c4…; report ATLAS.md), TitleModule (`hwh-host/src/title.rs`,
  12 tests — the caption FontAtlas format VERBATIM, two-pass
  shadow+face stamps), TitleWire (player.rs card state + the
  compositor stamp between the actor ring and the captions; play_hhi
  clear law at all four dispatch shapes; tokens.rs `post` carried
  VERBATIM — the `\r` placement law rides it), SpanProbe
  (`target/w56-title/expected.md` + `probe_windows.py` — pre-registered
  windows, GO on all five plays), GapSpec
  (`.ultrawork/TICKET-w56-delivery-fam-gap.md` — the sentinel-row
  `delivery_fam_at` mechanism recommended, size S).
- THE HAZARDS RETIRED BY LAW: the 005 act-2 reprise paints the
  OPENING window [6,381) — the header's own op-9 never dispatches (the
  act law plays the first Map slot only) — zero act-2 rows by
  construction; THE END fires at 4200 = past the last scored row
  (4191), unscored. Neither needed a suppression knob.
- THE RENDER CORRECTIONS the parent A/B forced (each falsified the
  agent-landed default): (1) TITLE_COVERAGE_THRESHOLD 128 → 64 — the
  harvest's majority-vote coverage runs ~0.7 in stroke interiors, 128
  pinholes them (ink density 2448 → 3309 px vs the golden's 3378);
  (2) INK-EXTENT centering + TITLE_CENTER_BIAS −3 — the census's ink
  centers sit left of the canvas midline (mean ≈ 317.3); the
  advance-sum center ran every card ~2.5 px right; clean-basis sweeps
  (no-card bases rebuilt from post-clear frames — the first sweep's
  bases were contaminated by already-carded frames, garbage caught and
  redone); (3) the beat tighten moved from walk-END to op-FIRE
  (`beat_title_clear` at move_to/animate + the walk arms) — the census
  beat is the stage op's fire, not its completion.
- THE MEASURED DATA ROWS (the exitride/span-arm precedent):
  `title_measured_onset` (005 "The Adventures of 005" → 6; philned
  "Excellent Space" → 30 — the VM's click→paint latency; healed 005
  row 0 +1.57 and philned rows 5/20 +2.28×2) and the clear cap
  (`title_measured_clear_row`: demo "Friends" → 300, 005 → 381 — the
  LUT binds caption INK onset which trails the speech-start clear by
  ~0.3–0.5 s; healed demo t300 +0.69 and 005 t381 +2.15).
- THE JJFOOD DISPOSITION: the golden card span [6,126) ends at the
  para-1 move-op fire 126, but the port's v100 immediate model fires
  that whole cluster at tick 0 — under the beat-at-op-fire law the card
  window collapses to empty and jjfood BYTE-HOLDS its baseline (0 rows
  moved, A/B-proven). The engine-truth card renders (the machinery is
  wired and exercised); expressing the golden span needs the
  measured_fire_page pacing lane (the wave-26 TODO) — when that lands,
  the beat law composes to 126 with no title-side change.
- INCIDENTS (both caught by the gates, both resolved): (1) a stale
  incremental build shipped the first fix batch's gates — the perframes
  were bit-identical to the pre-fix run; a forced rebuild + a 200-tick
  probe render (onset/threshold/centering verified per-frame) restored
  truth; (2) two gate batches raced on the same render dir (philned's
  rows 5/20 read +2.28 from the loser's frames) — re-ran in fresh dirs
  (w56b/w56c); rule recorded: one render dir per running job, ever.
- FINAL GATES (fresh dirs, engine-gated, private TMPDIRs): 005
  5.2729 → **5.1276** (−0.1453; 25 improve / 0 worsen) · demo 3.4463
  → **3.4365** (−0.0098; 2 improve / 0 worsen) · philned 4.9335 →
  **4.9193** (−0.0142; 18 improve / 0 worsen) · jjfood 7.8723 =
  7.8723 (0 moved) · bioclass GATE-BYTE-IDENTICAL 8.5206. ZERO
  worsened rows corpus-wide. Suite 1779/0. The three improved pins
  re-frozen (metas carry commit 3d326120 + bin sha fa4c5ac592e0b07d;
  demo's floor_decomposition provenance preserved).
- REALIZED vs CENSUS: −0.169 play landed vs the census's −0.34..−0.36
  envelope — the gap decomposes as the per-row card-share reality (the
  census priced 005's rows to the post-clear floor 5.21; the stamped
  card reaches ~6.06 = the atlas's residual glyph/AA fidelity vs the
  JPEG goldens, the same class as the caption atlas's own floor) and
  jjfood's 0 (pacing-coupled). A title-atlas carve-v2 against the
  250×125 metric (not raw FP+FN) is the queued refinement if the lane
  is ever worth another pass.
- NEXT QUEUE (wave-57+): PR-B (−1.55 jjfood — the metric ruling,
  OWNER); the bioclass τ-band (the first-bioclass-refreeze packet,
  OWNER); the delivery_fam_at gap ticket (S, spec'd); the
  measured_fire_page pacing lane (unlocks jjfood's card + the
  walk-open residuals); the title carve-v2; the 005 geometry retry
  (CloudMounter); ticket-003 capture-blocked.

## Session addendum 2026-10-19 (wave 57) — THE GAP POCKET + CARVE V2 LANDED (005 5.1034, demo 3.4350, philned 4.8735, jjfood 7.8665, bioclass byte-identical); the jjfood card unclosure A/B'd and REVERTED; wave 56 independently re-audited; the pacing census filed

- THE WAVE (5 agents + parent gates): GapLand (the TICKET-w56
  delivery-fam-gap verbatim: the fam-0 GAP sentinel row `(4590,0,0)`
  blanks the unresolvable walk bridge [4590,4746) inside
  `delivery_fam_at` — one guard, `None` = each consumer's landed
  fallback — and the pocket rows `(4746,1,4)` + terminal `(4821,1,4)`
  collect the sfx pocket), PacingCensus
  (`target/w57-pacing/FINDINGS.md` — 8 epochs, the law ranking, the
  E1 recommendation), CarveV2 (`tools/title_extract/gen_title_atlas_v2.py`
  — the sips-exact offline evaluator/optimizer: crop→resample→250×125
  chain reproduced with the frozen rows at Δ=0.0000, then the atlas
  re-carved against the REAL metric), AuditGate (the wave-56 landing
  independently re-verified from binary snapshots: all four gates
  byte-reproduce, all five audit items PASS, zero discrepancies —
  `target/w57-audit/FINDINGS.md`), PlanRefresh (the root PLAN.md LIVE
  ROADMAP brought to post-wave-56 truth).
- THE GAP POCKET LANDED: jjfood **7.8723 → 7.8665** — the 6 pocket
  class ticks (4746–4821, golden 8104) improve **−0.4185 each, 0
  worsen**, exactly the ticket's parked-mass prediction; rows 1–9's
  reads byte-identical (the governing rows untouched); band A stays
  frozen (terminal at 4821).
- CARVE V2 LANDED: the atlas re-carve (masks re-optimized per-glyph
  against the sips-exact metric; the `A` phantom d-edge + `P` phantom
  stems the thr-64 render exposed — cleaned; threshold knob measured
  FLAT 64→128, kept 64) — **005 5.1276 → 5.1034 · demo 3.4365 →
  3.4350 · philned 4.9193 → 4.8735** (philned's 18 rows at −1.2874
  each), every realized delta matching the offline prediction to the
  4th decimal, 0 worsened rows, bioclass v2-invariant (guarded: its
  card paints frame 1 only, pre-diff_start).
- THE JJFOOD CARD UNCLOSURE — RECOMMENDED, LANDED, FALSIFIED, REVERTED:
  the pacing census's E1 (jjfood onset 6 + clear 126 + a beat floor
  guard) was implemented and A/B'd: the pocket collected BUT painting
  the card [6,126) WORSENED its 7 window rows **+0.1208 each** (the
  h264-capture ink-density class — jjfood's golden card renders far
  thinner than the q85-family harvest; the same asymmetry that clipped
  demo's school card in w56). Reverted clean per the zero-worsen law;
  the rejection + its class are documented at the read sites. The
  card stays closed until a per-capture ink-fidelity fix (a shadow-pass
  wiring note also filed by CarveV2: the port's shadow pass currently
  dies in the text-layer composite — worth ~0.02–0.13/row, OWNER
  material).
- MEASURED FACT CarveV2 added: the port's card ink is FACE-ONLY on
  screen (zero shadow ink reaches the composite); rendered face entry
  (217,231,65).
- FINAL GATES: jjfood pocket-only A/B 6 improve / 0 worsen −0.00578;
  carve-v2 A/Bs 45 improve / 0 worsen; bioclass GATE-BYTE-IDENTICAL
  (re-run after every binary change this wave: 3×). Suite 1779/0
  (hwh-host lib 1,497/0 — the header's earlier "1,525" was an
  erratum, corrected). Four pins re-frozen (metas carry bin sha
  d2caa8d0330b2429; demo's floor_decomposition preserved).
- NEXT QUEUE (wave-58+): the pacing lane's remaining law work per
  `target/w57-pacing` (E5 005 para-1 laugh falsifier; the k_vt
  quantization note); the title shadow-pass wiring (OWNER); PR-B
  (OWNER); the bioclass τ-band (OWNER); the 005 geometry retry
  (CloudMounter); ticket-003 capture-blocked; UI shell 024-027.

## Session addendum 2026-10-19 (wave 58) — THE SHADOW PASS LIVES + THE SEG-1000 SCAN ENGINE (005 5.0950, demo 3.4342, philned 4.8723; bioclass byte-identical, jjfood holds); the E5 laugh ruling packet filed; the fresh residual census names the jjfood stripe class; the UI-shell ticket decoded

- THE SHADOW FIX (agent ShadowFix): the w57-carve mystery ("zero shadow
  ink reaches screen") PROVEN — the realized palette's index 255 (the
  text layer's transparent fill) IS black (0,0,0), so the weighted
  shadow search resolved there at d=0 unique and every shadow pixel
  died at composite. Fix = `nearest_palette_weighted_excluding` (the
  shadow search skips the transparent index; black lands on 241
  (8,0,3)) + the measured per-play shadow rows (005 (9,0,3), school
  (19,16,8); philned/demo-open measured black = the default). Gates:
  **005 5.1034 → 5.0950 · philned 4.8735 → 4.8723 · demo 3.4350 →
  3.4342** — every delta matching the offline what-if to the 4th
  decimal (45 improve / 0 worsen); bioclass GATE-BYTE-IDENTICAL
  (its card paints frame 1 only, pre-diff_start); jjfood holds (no
  card window). Three pins re-frozen (bin sha a5b355be682dc33b).
- THE SEG-1000 SCAN ENGINE (agent Seg1000Scan): FUN_1000_1f52 — the
  editor lane's last named REMAIN — ported asm-exact
  (`hwh-host/src/seg1000_scan.rs`, 14 hand-computed tests; the
  decomp had mangled the body into the printf core; fresh disasm
  proved the 0x518-byte prologue+format-walk shape). Three
  landed-body divergences in the shared numeric tail found and
  bridged in-module with asm cites. Suite 1795/0.
- THE E5 LAUGH RULING PACKET (agent LaughE5, `target/w58-laugh/`):
  005's golden DID run the para-1 pose+laugh — as the para-end act
  armed in (591,653], hidden under the walker churn + the scene cut
  (golden C0 static t396–591, C1 from t666); **τ=5 is refuted by
  region evidence, the port's τ=1 is the only census-consistent
  cadence** (this capture arbitrates the cel-flip question bioclass's
  golden could not). The one-key landing (`ACT_LAW_PLAYS += "005"`)
  is spec'd with an honest ledger: 13 rows heal (−1.0..−1.5), row 666
  DISCLOSED-worsens (+0.8..+1.5, the slow-synth laugh under the cut)
  — net ≈ −0.05 but NOT 0-worsen → **held for the owner's ruling**
  (the zero-worsen law is not mine to waive; the RATELAND precedent
  accepted +0.0003 sub-noise, this is +1.5 on one row).
- THE FRESH RESIDUAL CENSUS (agent ResidCensus, `target/w58-resid/`):
  the metric chain reproduced in Python+sips to Δ≤5e-5 before
  attributing; residual is REALIZATION-dominated (backdrop 29.4% +
  chrome 12.4% + actor-cel 14.8%; registration 0.00%; pacing ~0.3%).
  NEW CLASS: **jjfood's title-bar stripe band = 13.8% of its play
  mean** (constant 13.59 |d|, text-column-concentrated, static over
  all 435 rows, 2.3× any other play's stripe — the h264 capture's own
  chrome; the stripe-atlas lane is the ranked-1 next buy, realistic
  −0.3..−0.65/row). HAZARD (inference, NOT exercised): the bioclass
  pin's byte-reproducibility currently rides warm gd-cache entries;
  a cold-cache recompute reproduces only to Δ≈5e-4 and would fail the
  byte CMP — the cache is append-only and must stay warm until the
  owner re-freezes (a cold-pin re-freeze is a 5-minute protocol when
  wanted).
- THE UI-SHELL TICKET (agent UiShellSpec,
  `.ultrawork/TICKET-w58-ui-shell.md`): myth-busting recon — the four
  "DlgProc" ports are logic-only (zero USER/GDI calls), NO ported
  message loop exists, seg 1108 is the string class (ticket 025's
  premise stale); five slices sequenced (S1 windowing host first —
  zero RE unknowns, mechanically falsifiable), with the SCENE_AT
  geometry law named as the sharpest constraint and 5 owner questions
  (toolkit, api-handler binding, shell↔player shape, persistence,
  sequencing) held for the morning.
- NEXT QUEUE (wave-59+): the OWNER DOCKET (PR-B; the bioclass τ-band;
  the E5 laugh ruling; the shadow/ink-fidelity scope; the UI-shell
  questions) — then the jjfood stripe atlas (the ranked-1 buy), the
  UI shell S1, the pacing lane's remaining epochs, ticket-003
  (capture-blocked).

## Session addendum 2026-10-19 (wave 59 — the intelligence wave) — the stripe mystery SOLVED (the cafeteria menu board, not chrome); waves 57-58 independently re-audited ALL-PASS; the pacing claims verdict-ed; the owner's morning docket compiled; the 005 geometry retry preflighted runnable

- NO CODE CHANGED this wave (all five lanes read-only/target-only; the
  crate tree is byte-identical to the wave-58 gates; suite re-run
  1795/0 as the record). Five verdicts instead:
- THE STRIPE MYSTERY SOLVED (agent StripeCensus, `target/w59-stripe/`):
  the w58-resid "title-bar stripe" class is NOT window chrome — the
  canvas-top band is each play's own backdrop top rows (005 brick,
  demo wall, philned window frame at |d| 5.6-6.1), and jjfood's 13.59
  outlier is the **cafeteria's painted MENU BOARD** ("Herbert Hoover
  High Cafeteria / MENU") baked into backdrop Im08 170 (SCENES1.RF;
  decoded in-census with the port's own im08/packbits/palette laws;
  `--bg 600` is a classroom decoy — the play's scene-set keys 17→170).
  `set_window_text_user_37` is a canvas-external no-op
  (hh16_tails.rs:680-683) — no title-string surface exists.
  Classification: BACKDROP REALIZATION, top-band slice — the port
  paints the asset byte-faithfully but CRISP (zone std 87, 30 luma
  darker) where the capture chain softened the same dither to cream
  (std 40) = **the w57 ink-density class localized to a backdrop
  zone**. The "stripe atlas" lane is SUPERSEDED (document-only); the
  honest gated estimate −0.3..−0.7 stays OWNED by the ink-fidelity
  lane (un-gated it re-runs the w57 rejection, +0.1208/row). FINDINGS
  §5 hands the owner a keyed A/B spec (jjfood board zone via the
  shadow-composite path + the per-capture ink row, acceptance vs the
  measured blend curve, three falsifiers).
- WAVES 57-58 RE-AUDITED (agent Audit58, `target/w59-audit/`): 5/5
  gate checks GATE-BYTE-IDENTICAL (bioclass canonical + the four
  corpus pins re-rendered from the frozen metas' flags — the w58
  shadow rows inert on jjfood as claimed) + 4/4 audit items PASS; the
  improved rows equal the offline what-ifs to the 4th decimal.
  PROVENANCE ERRATUM (recorded, not rewritten): the w57 addendum's
  "four pins carry bin sha d2caa8d0…" was wrong for jjfood — its meta
  correctly carries the pocket-stage sha bd138690 (frozen before the
  carve-v2 build); the current binary reproduces its pin
  byte-identically (audit-proven).
- THE PACING CLAIMS VERDICT-ED (agent KvVerify, `target/w59-kvt/`):
  (a) philned k_vt 4228 STALE — RATELAND stage-1 landed it (k23 0.897;
  the current pin fires 4215 ∈ (4205,4220]; the w57-E4 sentence is
  superseded, cite PROGRESS:1417-1425); (b) 005 walker E6 mass 0.00
  CONFIRMED (sub-resolution, flat to 0.02 through the 144-px sweep);
  (c) the sip 3150/3151 quantization CONFIRMED real but sub-resolution
  (falls between sampled rows; document-only); (d) E5 HARDENED — the
  w58-laugh "defer to RATELAND" option is DEAD for para-1 (stage-2
  k7=0.421 gives tail 684 > the 660 truncation edge; no k_vt row can
  pull it below 660) → the E5 ruling reduces to accept/decline.
- THE MORNING DOCKET (agent DocketMemo, `target/w59-docket/DOCKET.md`):
  all seven owner items compiled decision-ready (commits sweep groups;
  PR-B with the chain-fix-vs-play-gate framing; the τ-band GO packet +
  the cold-cache re-freeze fold-in; E5 accept/decline; the
  ink-fidelity scope incl. the menu-board lane; the UI Q1-Q5; the
  cache hazard) — each with numbers, options, and a recommendation;
  suggested order: commits → metric ruling → τ-band → E5 → ink → Q1/Q5.
- THE 005 GEOMETRY RETRY PREFLIGHTED (agent GeomPreflight,
  `target/w59-geom/`): the retry = the w34 FIX-SPEC walk anchors
  (NOT a re-capture; the "CloudMounter" queue label was stale — the
  w36 note had already unblocked it and the re-measurement never
  ran). Both sides are on disk (the frozen render's walk_trace shows
  the cross-play anchor defect live; the corrected shape survives in
  the 005-lut kit) → a TRACE-GATED no-mount recipe exists (§4:
  implement play-keyed anchors + the 005 profile → trace-equality →
  one-render A/B with improve-or-hold branches). CloudMounter gates
  only the Matt/Gus body-art byte-lock; separately the QEMU VM image
  is absent — the blocker for ANY new capture incl. ticket-003.
- NEXT QUEUE (wave-60+): the 005 geometry retry LANDING (the
  trace-gated recipe — the one landable lane that needs no ruling);
  then the OWNER DOCKET (target/w59-docket/DOCKET.md) rules the rest
  (PR-B, τ-band, E5, ink-fidelity incl. the menu board, UI Q1-Q5).

## Session addendum 2026-10-19 (wave 60) — THE 005 GEOMETRY RETRY MEASURED AND HELD (the recipe's worsen branch, executed clean); the PlayKey structure + the kit-proven trace law landed; the popup system censused; the night's code slop-reviewed; HANDOFF refreshed

- THE GEOMETRY RETRY (agents GeomLand + BlastTable, parent-gated): the
  w59-geom recipe implemented — the structural PlayKey (derived from
  the parsed header tuple, all seven corpus headers cited), play-keyed
  anchor tables, and the 005 WalkProfile entry. TWO recipe corrections
  en route, both gate-proven: (1) the recipe's τ=2/release tokens are
  ARITHMETICALLY IMPOSSIBLE (a tabled (3,3360) window needs R ≤ 3334 to
  collapse the animate AND R ≥ 3359 to keep the first step at x=−64 —
  empty set; one `release` field feeds both laws) — the 005 profile is
  FROZEN, the kit trace is the ground truth; (2) the trace gate then
  PASSED full-file (47 rows identical to the corrected kit trace: `arm
  3360 3 -72 69 257 68 41 walk_to`, 41 steps, arrival 3401, char-1's
  3555 charge unchanged). THE PIN A/B: **5.0950 → 5.0972 (+0.0022)** —
  the arrival row 3411 heals to BlastTable's EXACT floor (−1.5512,
  3.8795 → 2.3283) but the three mid-walk rows worsen +2.19 combined:
  the w35 right-place-wrong-art signature, now MEASURED TWICE. Per the
  recipe's branch table the runtime override is HELD (the slot table
  verbatim for every play); the PlayKey structure, the trace law, and
  4 new tests stay landed; the ruling packet at
  `target/w60-blast/RULING.md` carries the owner's three options
  (leave held [recommended] / accept +0.0022 for engine truth / unblock
  the mount). Post-revert gates: **005 BYTE-IDENTICAL to the frozen
  5.0950 pin; bioclass GATE-BYTE-IDENTICAL; suite 1799/0**.
- THE POPUP CENSUS (agent PopupCensus, `target/w60-popup/`): the
  editor's last unmapped system decoded at census level — the
  _SCRIPTMAIN handshake stores TWO api objects (0x4f0c + 0x4f10) and
  popups flow through three surfaces (the 1058 editor-record family,
  the game-popup registry grid +0x230..+0x25c, the 1008 well-painter
  forwarders); every popup function mapped with decomp cites; the
  lifecycle law stated (PoseNode 0x2b / PopupRecord 0xf / RefArray +
  the 20×8B HH16 slot table; the seven-step commit re-derived); gap
  ≈600-800 lines, ALL unwired infrastructure (zero render delta) →
  HOLD for the editor-shell lane. Notable: `face-asm/FINDINGS.md` —
  the cite every landed popup module points at — DOES NOT EXIST on
  this machine (working tree, git history, mdfind checked); the census
  re-homes the POPUP TEMPLATE LAW and flags the dangling citation.
- THE SLOP REVIEW (agent SlopReview, `target/w60-review/`): 1 BLOCKER
  (title.rs carries ~8 stale player.rs line-cites from the night's
  edits — cite symbols, refresh the ranges), 6 SHOULD (the
  single-use `title_raw` field + wrapper; two dead-code pairs in
  seg1000_scan + the carve tool; the duplicated measured-row keys;
  the per-frame layout realloc; the stale/weak embedded-atlas test),
  10 NIT — every finding with file:line + a concrete fix, zero edits
  applied. QUEUED as the w61 cleanup micro-slice (BLOCKER first).
- HANDOFF REFRESHED (agent HandoffRefresh): post-w59 truth incl. the
  gd-cache append-only law, the never-touch list's six new entries,
  the docket-first queue, and the w60 recipe pointer.
- NEXT QUEUE (wave-61+): the slop-review cleanup micro-slice (B1 +
  the SHOULDs — all behavior-neutral, gated by the byte pins); then
  the OWNER DOCKET rules everything else (target/w59-docket/DOCKET.md
  + target/w60-blast/RULING.md now in its set).

## Session addendum 2026-10-19 (wave 61 — the pre-flight wave) — THE SLOP CLEANUP LANDED (behavior-neutral, all five gates byte-identical); the dangling face-asm cites repaired (15 across 6 files); the 10d0 QUARTET ported 1:1 (two ledger rows flip matched→ported); the night audited end-to-end; the mission report regenerated

- THE SLOP CLEANUP (agent SlopFix): the w60-review findings applied
  behavior-neutrally — B1 (all 9 stale player.rs cites in title.rs
  refreshed, symbol-first so they cannot re-rot), S2/S3 (the dead-code
  pairs deleted), S5 (the per-frame layout Vec hoisted into
  `TitleCard.layout`, computed once at set_palette — zero per-frame
  allocation), S6 (the embedded-atlas test hardened: exact count 40 +
  key glyphs, panics on any missing corpus glyph), + N3/N4/N9/N5/N6/N7
  and the two cheap Python nits. S1/S4 skipped per ticket (the
  player.rs API surface — remaining for the owner); N1/N2/N8 recorded.
- THE CITE REPAIR (agent CiteRepair): `face-asm/FINDINGS.md` — the
  cite behind every landed popup module — DOES NOT EXIST on this
  machine (confirmed again: tree, git history, mdfind); 15 dangling
  cites across 6 files repaired (db.rs, actn_run.rs, hh16_1020_1018.rs,
  popup.rs, seg1118.rs, player.rs ×10) — popup-law cites now point at
  `target/w60-popup/FINDINGS.md` (the re-homed law); the rest became
  self-contained law statements with the census/landed corroboration
  named. Grep `face-asm` in crates/ → zero; zero code lines touched.
- THE 10D0 QUARTET (agent QuartetPort): four bodies ported 1:1
  asm-exact (the decomp frame-garbled — all four disassembled
  instruction-for-instruction from MAIN16 seg 10d0 with Borland-reloc
  annotations): `menu_append_18b2` (sink head, alloc 0x10, 1108:0fa8,
  counter −4, append this+5), `menu_create_drain_1968` (drain re-reads
  +9 per pass, 1020:0aa1, tally + vtable dtor, +0x21 zeroed),
  `menu_mode_1a68` (the SHOW/HIDE latch, silent on same-state),
  `menu_select_1c36` (movsx bounds, exact-ax renders, +0x250 commit).
  6 new tests; UNWIRED (zero render delta); the 18b2/1968 LEDGER ROWS
  FLIP matched→ported (the semantic models stay for playback; header
  recount {19,48,3}).
- THE NIGHT AUDIT (agent AuditNight, `target/w61-audit/`): claims
  audit 4/4 PASS (the pins, the ledger parse, the suite arithmetic
  1767→1779→1795→1799→1806 closed by diff-verified test counts, the
  docket-vs-git group list) + all five gates re-run post-landing:
  **GATE-BYTE-IDENTICAL ×5** — the cleanup wave moved not one rendered
  byte corpus-wide. LOUD NOTE for the owner: the sweep commit is
  outstanding (HEAD still 3d326120) — the entire w56-61 night is
  working-tree state; the docket's group list is directly usable.
- THE REPORT (agent ReportRefresh): `recomp/report-2026-10-19.html`
  (43 KB self-contained) — the night's ledger, the solved mysteries,
  the held/reverted decisions with their packets, the verification
  state, and the seven-step morning path; every number traced.
- FINAL STATE: suite **1806/0** (parent-measured); pins unchanged
  (bioclass 8.5206 byte · demo 3.4342 · 005 5.0950 · philned 4.8723 ·
  jjfood 7.8665); ledger 70/70 {19,48,3}. THE NIGHT (waves 56-61) IS
  COMPLETE AND FULLY AUDITED; everything further awaits the owner
  docket (target/w59-docket/DOCKET.md + target/w60-blast/RULING.md +
  report-2026-10-19.html).

## Session addendum 2026-10-19 (wave 62 — the hardening wave, CLOSED
parent-side after a 429-blocked pool) — S1S4 hardening + N8 renames +
cold-refreeze runbook landed; the warning sweep parent-verified with ONE
test-cfg breakage found and fixed; PopupGapPort nothing-landed (429);
suite 1806/0 re-measured count-neutral; bioclass BYTE-IDENTICAL
re-confirmed

- WAVE LAW (held): zero-render-delta (unwired static ports) or
  behavior-identical (refactors) only — every metric-bearing item
  stayed docket-gated. Nothing render-touching landed.
- S1S4Land LANDED (behavior-identical hardening): player.rs title
  members (the measured onset/clear row seams re-checked),
  title.rs, talkcel.rs + talkcel/delivery_data.rs gap-sentinel.
- N8Sweep LANDED: ~20 bare-hex renames in seg1000_scan.rs (the
  w60-review N8 naming pass) — renames only, count-neutral (suite
  proof below).
- FreezeRunbook LANDED: `docs/cold-refreeze-runbook.md` (313 lines) —
  the cold-cache re-freeze procedure for the gd-cache hazard
  (w58-resid §5.1).
- WarnSweep LANDED-BUT-PARKED → PARENT-VERIFIED: its transcript
  (`history://WarnSweep`) shows the mechanical fixes applied across
  hh16_1000/10f0/1128_10c0, seg10f8/1198/1190_11b0 (subagents),
  seg1018/1048/10e0/1108, hh16_tails, seg1000, seg_final, jobs.rs,
  startup.rs, seg1198 — parked mid-verification when the pool 429'd.
  Parent verification found ONE breakage: seg1108.rs `fn key` deleted
  as dead-in-the-non-test-build but live in the `#[cfg(test)]`
  Fixture — RESTORED gated `#[cfg(test)]` (both build flavors clean).
  Deferred set (player.rs, play_hhi.rs warnings) stays deferred.
  Its REPORTED-not-fixed suspicions go to the owner review queue:
  the `neg` float-scan sign flag computed-never-read
  (hh16_1000.rs:1191/1193 — possible dropped-sign porting gap); the
  a/b ambiguity in FUN_1060_023e's two zero-stores.
- PopupGapPort: NOTHING LANDED (honest disposition) — the agent 429'd
  27m47s in with zero work output; tree-verified: no +0x258/+0x25c,
  no 1008-band additions anywhere (popup.rs's only diff is the w60
  findings re-home). The popup-gap port stays future docket-gated
  work.
- THE IDLE SPAN (recorded honestly): 9+ segments / 300+ loop turns
  with the pool 429-blocked (the reset window elapsed with no output
  following) — zero fabricated progress; the tree held at
  w62-partial until this parent-side close.
- VERIFICATION (all parent-side, this close): build green (the 5
  play_hhi warnings are WarnSweep's deferred file); suite **1806/0**
  (35 suites — exactly the w61 count: N8 renames count-neutral, the
  key-restore adds no tests; chain
  1767→1779→1795→1799→1806→1806); then the FULL FIVE-GATE SWEEP
  (`target/w62-verify/run-gates.sh`, the w61-audit script re-namespaced):
  **GATE-BYTE-IDENTICAL ×5** — bioclass 1689/1689 <20 mean 8.52, demo
  181 @3.4342, 005 281 @5.0950, philned 506 @4.8723, jjfood 435
  @7.8665, every corpus mean matching its frozen pin to the 4th
  decimal (all renders ENGINE_OK; the play_hhi sha delta across the
  sweep = the whitespace-edit rebuild in baseline.sh's cargo run —
  gate-identity held on both shas). Ledger unchanged: 70/70 {19,48,3};
  pins unchanged.
- POST-W62 STANDING: STOP all metric work — everything awaits the
  owner docket (target/w59-docket/DOCKET.md, target/w60-blast/
  RULING.md) and the morning commit sweep (HEAD still 3d326120; the
  w56-62 night is working-tree state).

## Session addendum 2026-10-19 (wave 63 — the hygiene wave, run while the
owner reviewed the screenshot tour) — warnings adjudicated to ONE intentional
marker; the __scan_real dropped-sign GAP fixed asm-exact; the 1060_023e frame
settled; the popup tail + recorder census decoded; GATE-BYTE-IDENTICAL ×5

- WAVE LAW (held): zero-render-delta or behavior-identical only — every
  metric-bearing item stays docket-gated. Nothing render-touching landed
  (five-gate proof below). Agent-pool incident: the org-smol backend
  (qwen3.8-27b) was admission-saturated — 4 of 5 first-dispatch lanes died
  with "inference request expired"; they were respawned on the default task
  agent and all landed (ZeroStores survived 56 min on the saturated pool).
- WARNADJUDICATE (agent WarnAdjudicate2): 19 build warnings → 1. Ten sites
  fixed behavior-identically (the `Write` import drop, the `Some(&(t,_,_))`
  pattern, `_kind`, the dead `consumed` final store in
  `para_record_text_offsets`, the w44-dead `exo/mxo` block in player.rs
  deleted with EYE/MOUTH kept for the live mouth-rest arm, five mechanical
  mut removals). ONE ESCALATION, parent-verified in the asm: `menu_new_3159`
  (hh16_10f0.rs:3549) — the NULL arm forwards `Far::NULL` where the binary
  pushes the DGROUP:0x2eb7 far as the `a` slot (asm 0x3185-0x3189), the
  non-NULL arm's `xlat_15dc(b)` call questions the pushed-arg shape, and the
  Rust `_w` param is a phantom; the warning is LEFT as the marker (owner
  review queue — a real porting-gap candidate in unwired editor UI).
  Adjacent observation queued: `ensure_loaded_1a97` has an empty
  `if has_img {}` block (possible dropped asm).
- SCANREALSIGN (agent ScanRealSign2, ground truth re-derived): the w62
  `neg` suspicion was a REAL GAP — the sign latch [bp-5] (`inc` @0x049d,
  '-' only) feeds THREE consumers the port dropped: `fchs` @0x069b on the
  finished x87 value, and the ±INF/±NaN constant select @0x06e2/0x0726.
  Two corrections to the parent's own steer, both asm-proven and
  byte-verified: (1) the marker gate polarity — [bp-7] is set by EITHER
  sign ('+' jumps `je 0x74`→0x04a0 straight to the inc; '-' sets [bp-5]
  first), and `cmp byte [bp-7],0 / je 0x04d3` @0x04bd means bare "INF"
  (no sign) is a matching FAILURE while any sign ARMS the literal;
  (2) the four constants are DGROUP dwords (fld has no cs override), file
  0x7430a-0x7431f: +inf 0x7f800000 / -inf 0xff800000 / +qNaN 0x7fc00000 /
  -qNaN 0xffc00000 — and the INF literal is exactly "INF" ('I'@0x04c3,
  'N'@0x06c6, 'F'@0x06de), not "INFINITY". `int_value` deliberately NOT
  negated (di is never sign-flipped; fchs touches only x87). Test
  expectation "-3.5e2"→−350.0 corrected with the asm cite; new
  signed-marker test seeds the four dwords. Unwired CRT band — zero
  render delta by construction.
- ZEROSTORES (agent ZeroStores): FUN_1060_023e's frame ambiguity settled
  by disassembly + the caller 1060:0186 cross-check — SEVEN word args
  ([bp+0xa..0x16]) after the far `this`; ctor_1058_1c58 callee order =
  (buf, w_0a, w_0c, w_10, w_0e) (pushes 0e,10,0c,0a reversed); field
  stores +0xe←w_14, +0x10←w_12, +0x12←w_16; the two byte-stores
  (this+0x14, this+8) are LITERAL zeros (asm 02cb/02d3) — the old port's
  6-param (e,f,c,d) ctor call was provably wrong. Bonus: the :892 `w`
  unused-var was ANOTHER dropped passthrough — wired into
  `op_1080_0619(this, w)` per asm 0089-0092 and pinned by test.
- POPUP258DECODE (agent Popup258Decode2, read-only;
  target/w60-popup/FINDINGS.md §8, parent byte-verified): +0x258 =
  10a0:060d = the DGROUP:0x1556 latch store+reapply; +0x25c = 10a0:062c =
  the latch read. 0x1556 is the "menu bar installed" byte, static init
  0x01, sitting directly before the LOADMENU name "MenuBar" (0x1557;
  binary bytes `01 "MenuBar\0"` confirmed at file 0x070400+0x1556).
  ZERO MAIN16 consumers of +0x258/+0x25c (three censuses empty) — the
  pair is engine-internal; port-ready contract sketched in the addendum.
- RECORDERCENSUS (agent RecorderCensus2, read-only;
  target/w63-recorder/FINDINGS.md): the recorder-coverage claim CONFIRMED
  with ZERO GAPS — every recorder-emittable op kind has an AST variant, a
  parse/write round trip, and a playback row. Correction: the editor-lane
  addendum's "22ee=7, 24cb=2, 2dee=19" counts are op-kind BYTES, not
  distinct-kind counts. The w62 "census depth" REMAIN resolves: 2b64 =
  kind 4, 27d6 = the funnel bypass (direct 10a8_081e, playback kind 3);
  grep-closure = 4 callsites of 1829 + 1 of 081e, no sixth emitter.
  RECOMPUTE-AT-SAVE holds (no recorder writes stage geometry; 27d6's Δ
  rides the record +0x48). Residuals: the round-trip test covers ops
  2/19 only (~20 ln to extend); FUN_1148_1e81/FUN_1170_0b88 decoded but
  unported (~150-250 ln, unwired editor-UI band).
- THE SCREENSHOT TOUR (parent, user-awake priority):
  `recomp/screenshot-tour-2026-10-19.html` (2.6 MB self-contained) — 27
  golden↔recomp side-by-sides across all five gate plays at landmark +
  best/worst ticks, 9 auto-hotspot zooms (eyes/mouths/ink), the honest
  editor status, and 3 original-app VM reference captures (the editor
  main window with Script/Edit Scene/Theater, character select, boot
  desktop). Fresh renders from the w62-gated binary + frozen flags;
  opens the owner's human-feedback loop (play+tick → lane).
- VERIFICATION (parent): build warnings 19→1 (the intentional escalation
  marker); suite **1807/0** (measured twice parent-side); five-gate sweep
  `target/w63-verify/run-gates.sh`: **GATE-BYTE-IDENTICAL ×5** — bioclass
  1689/1689 <20 mean 8.52 · demo 181 @3.4342 · 005 281 @5.0950 · philned
  506 @4.8723 · jjfood 435 @7.8665, every pin to the 4th decimal. Ledger
  recount unchanged: 72 rows {19, 48+2 wrapper, 3}. HEAD still 3d326120 —
  the w56-63 night remains working-tree state for the owner's commit
  sweep.
- NEXT QUEUE: the menu_new_3159 escalation (the DGROUP:0x2eb7 NULL-arm
  far — small asm-exact fix, unwired); the owner feedback off the tour;
  then the standing docket (target/w59-docket/DOCKET.md +
  target/w60-blast/RULING.md).

## Session addendum 2026-10-19 (wave 64 — the src/ readability pass,
owner-directed) — every census id in src/ renamed to a stable human name
(the FUN_ alias kept as the permanent crosswalk); the 1994 Borland C++
contract written; actor_manager.cpp converted as the pilot

- WHAT LANDED (src/ only — ZERO recomp/ crate changes, so no suite or
  gate runs apply; verification below is the src/ crosswalk itself):
  - `src/BCPP-STYLE.md` — the rendering contract: the 1994 Borland lens
    (BC++ 4.x, large model, far pointers, RTL LINKED NOT AUTHORED —
    RTL-internal bodies become `// Borland RTL — <name>; linked, not
    authored` census entries, never fake app code), the naming law
    (binary strings > Rust port names > ledger laws > census roles >
    fresh body-read names marked `[NAMED 2026-10-19]`), and the
    evidence-line format `// Name @ seg:off (FUN_xxxx_yyyy)` that keeps
    Ghidra/asm/Rust cross-referencing mechanical forever.
  - ALL 13 non-empty src/ files renamed (5 agent lanes + parent
    re-audits): 935 evidence lines, 882 distinct ids, **zero
  within-binary name conflicts** (parent-checked; the 17 same-spelling
    overlaps are cross-binary twins — 142 seg-1000 UNLOCK/HH16 spellings
    are the shared BC++ RTL band, byte-identical linked code).
  - MID-WAVE CONTRACT AMENDMENT (parent broadcast): the FUN_ namespace
    is PER BINARY — the map json built from the whole Rust tree can hand
    a lane a wrong-binary candidate (UNLOCK seg-1000 ≠ HH16 seg-1000 ≠
    MAIN16's). Lane A caught 4 such names on re-audit (ShowError,
    InstallFpe, SpeechStart, MemsetWrapDst); lanes B-E validated every
    candidate against their file's binary.
  - LAW CORRECTIONS the pass surfaced (census labels overridden, notes
    kept): seg-1048 is the text/ctype family (IsPunct/IsSpace...), not
    "WM_* handlers"; seg-1028 (MAIN16) = SceneResource FadeIn/Out — the
    LEDGER's binary column on rows FUN_1028_155f/15fe says HH16.EXE but
    the cites are main16_raw.c (erratum, rows should read MAIN16);
    window_manager's seg-1030 span-list family + seg-1080 (HH16)
    api-slot/popup-registry forwarders; borland_runtime's DGROUP cell
    corrections (SignalHandlers, NewHandlerFar, DblMaxConst...);
    FUN_1008_0ef8 keeps the map name SoundPlay but the w23 walk-spread
    law disagreement is recorded at the entry.
  - THE PILOT (src/sprite/actor_manager.cpp, 341 → 1,314 lines): real
    1994 Borland C++ — `#ifndef __BORLANDC__` period-shim block, far
    typedefs with pinned offsets (ActorToken 0x59 with the +0x41/+0x43
    DB far pair, PoseNode 0x2b, MenuEntryNode 0x4a, PopupRecord 0xf,
    SpriteCache law indices), `#define` caps with evidence comments,
    `register` in the blit path, 55 law-cited bodies 1:1 from
    main16_raw.c/hh16_raw.c (the 1058 accessor family, the popup
    ctor/dtor pair with the w60 §2.2 raw-asm corrections, all 17 of the
    10d0 menu family incl. MenuOpen's verbatim AH<<8 garbage-register
    path, BlitDest/BlitMasked with the measured axis law), and 22
    honest `[UNVERIFIED — census only]` stubs. `g++ -fsyntax-only`
    clean. Mass conversion of the remaining files is wave 65+, gated
    on the owner's read of the pilot.
- ARTIFACTS: recomp/target/w64-rename-map.json (id→rust-name map,
  1068/1389 pre-named), recomp/target/w64-crossbinary-ids.json (the 142
  UNLOCK/HH16 seg-1000 twin spellings). src/util/resource_manager.cpp
  is EMPTY (0 bytes, pre-existing) — flagged, untouched.
- NEXT: owner reads the pilot + names sample; wave 65 = mass Borland
  conversion file-by-file (scene_manager and script_editor are the
  richest), the FUN_1028 ledger erratum fix, and the empty
  resource_manager.cpp decision (fill or delete).
