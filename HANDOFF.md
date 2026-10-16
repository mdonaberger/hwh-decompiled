# HANDOFF — Hollywood High byte-identical recomp (written 2026-10-16)

Entry point for a fresh session. The prior `omp` session is being reset after
transcript corruption (compaction flooded the terminal with thousands of `=`
glyphs — if history looks corrupted, NEVER trust it; re-derive from the
workspace: `git log`, `recomp/PROGRESS.md`, `.taskloom/tickets/face-asm/FINDINGS.md`).

## Read order (sources of truth)

1. `recomp/PLAN.md` — mission + architecture.
2. `recomp/PROGRESS.md` — **the** ledger. Header = current state (100.0%
   landed, gate matrix, verification rules). Dated addenda at the bottom =
   landed laws. Header is recounted after every gate turn (standing rule).
3. `.taskloom/tickets/face-asm/FINDINGS.md` — the face/editor-lane law base
   (mouth pieces, golden ground truth, popup law, vtable audit, svtts amendment).
4. `recomp/docs/golden-capture.md` — capture recipe + registration law.
   `recomp/docs/ticket-029-certification.md` — the certification report
   (FINAL 2026-10-12/13; §6 corpus table is now stale, see Roadmap).
5. `recomp/docs/unemitted-inventory.md` — the ~508 Ghidra-unemitted asm-only
   bodies and their port status.

**Stale, do not resume from:** `.taskloom/{STATUS,OBJECTIVE,PROGRESS,LOOP_ACTIVE}.md`
(the old taskloom loop era, ≤ 2026-10-09), `PAUSE-RESUME.md` (deleted),
`RUN.md` + `app/` (the superseded Electron/TypeScript recomp — the Rust
`recomp/` workspace is the project).

## Environment (mandatory)

- Toolchain prefix (homebrew rust 1.96 is dyld-broken against llvm 23):
  ```
  cd recomp && env -u RUSTC PATH="/Users/mitch/.cargo/bin:/usr/bin:/bin" /Users/mitch/.cargo/bin/cargo +stable test --workspace
  ```
- Suite floor: **workspace 1688/0** (34 suites; observed on the current tree
  incl. wave-14 additions; hwh-host lib alone 1427/0). ZERO ignored tests
  since wave 35 (all 42 `#[ignore]` calibrated against asm).
- Video gate = goldendiff vs frozen golden captures (VM is dead; the captures
  are the oracle; only relaunch if a new lever truly needs fresh evidence):
  - bioclass gate: `cd recomp && tools/goldendiff/baseline.sh bioclass`
    (gate mode since 2026-10-16: render + diff + cmp against
    `golden/baselines/bioclass.perframe.txt`, exit 1 on any diff;
    `--freeze` re-baselines per the re-freeze law only).
  - Frozen matrix (wave-27 re-strike 2026-10-16, after the demo/005
    reconciliation; pins + shas in `golden/baselines/`, corpus refs
    recomp/target/w26/):
    bioclass **8.5219** @1689 · demo **4.8437** @181 · 005
    **7.5154** @281 · philned **6.0825** @506 · jjfood **9.8677**
    @435. Hard gate: every pair < 20. (wave-27: 8a99e8ab's blit_frame
    translate split reverted — the index-0 translate is UNIFORM; that
    commit was the bisected source of demo's 9.63 drift; the revert also
    improved jjfood 10.0589→9.8677; bioclass CMP_EXIT=0, all five plays
    green or law-reconciled.)
  - Editor-lane play canary: fresh render `--start 396`, crop-golden
    `16,48,1308,978` → mean **18.24** @1689, 100% < 20. Re-struck at delta
    0.00 through every editor landing (last: GateStrike14 on this tree).
- Release gate binary must exist; after a target wipe:
  `cargo +stable build --release -p goldendiff -p hwh-app`.
- Concurrent renders need private `TMPDIR`s (span wavs collide).
- Z.ai subagents: 5-hour lifetime; on 429, work directly.

## Current state (2026-10-16)

- HEAD `49496a2c` ("updates from oct 16", 2026-10-16 11:08 EDT) — Mitch's own
  sweep commit of the wave-14 landing: `PROGRESS.md`, `seg1018.rs` (+305),
  `seg1118.rs` (+386), `unemitted-inventory.md`; +695/−25. The last
  editor-lane landing commit is `29f1ee29` (wave 13). Tree is clean except
  HANDOFF.md itself.
- Ledger **100.0% closed**: 69/69 rows (matched 21 · ported 45 · no-op 3;
  porting/todo/deferred 0). Decomp-function census CLOSED: 1,957/1,957 ids
  referenced + ~508 unemitted asm-only bodies ported.
- The seg-1018 `0x269c-0x278f` mystery is CLOSED (wave 14, uncommitted):
  the locals are the Borland EH context block written by the RTL at entry;
  the body is `movie_install_269c` (far-callback registration via relocs
  0x0985/0x0988; EH context-chain unlink at 11b0:0000; [bp-8] = never-bound
  catch index — same residue as emitted FUN_1098_0716). 3 hand-computed tests.
- Seg-1118 fully covered (wave 14, uncommitted): the unread band `0f10..0x11c8`
  ported (point-in-rect probe, clamp, rect origin/delta shifters, …), ending
  on a `retf` at 0x11c7 = exact segment end. 11 hand-computed tests.

## What happened in the past 2 days (2026-10-14 → 10-16)

Commit hashes are the ground truth; wave numbers are per-lane session labels
and collide across lanes — cite hashes, not wave numbers.

### 2026-10-14 — the coverage campaign (entire remaining decomp surface)
- ~1,700 functions ported segment-by-segment across HH16/MAIN16/UNLOCK:
  seg-1008 mega-movers (`3a283727`), seg-1048 text-refine (`7d9f28b8`),
  1128+10c0 (`215c942b`), 1020/1018 residuals (`f0c745c7`), MAIN16
  1098+1128 (`6e393021`), 10d0 region machinery (`3588e11c`), 10b0
  script-record band (`249b3c9b`), seg-1000 RTL band (`3a02ddbc`),
  1138+1088 (`a7b4e069`), 10f8 ×3 binaries (`4f47d606`), HH16 tails
  (`7c676184`) + UNLOCK tails (`3a9e7455`), UNLOCK 10f0 alias table 89 ids
  (`733ea744`, `a6625d14`).
- Waves 31-33 closed the census (`1e35c91f`, `6dea807e`): 100% of
  decomp-defined functions referenced.
- Wave 34: ~508 Ghidra-unemitted asm-only bodies ported across 8 modules
  (`a5d39408` inventory; `b2878380` `53941699` `c76ff740` `9389a325`
  `0434deef` `33c487c1` `8696bd13`), then director-repair calibration
  (`09fa52a8`, `568eea0a`).

### 2026-10-15 — test honesty + the face/talk/viseme pass (the big visible-surface day)
- Wave 35 (`c58ce99b`): ALL 42 ignored tests executed and arbitrated against
  the binaries; 0 ignored. The sweep caught real body bugs (rect_longs
  extent pairing swapped; overlay walks deref the ds:0x88a2 sentinel → hang;
  validate_ids fatal-gate inverted; …) — full list in the PROGRESS.md
  wave-35 addendum.
- `8ea7d255` svtts-sidecar: the SVTTS.dll stand-in + blocking audio pacing;
  `06b3425e` wave-36 five-lane fixes from human video review; `7df1a234`
  wave-37 caption/audio serialization + Stella's face.
- Face-law evening (all ASM-grounded; law base in FINDINGS.md): face
  placement per golden measurement (`dcf4b389`), mirror-aware patch
  (`a6bd1fcb`), mouth viseme run = 20188-20194 via field 2018 (`cb553d27`),
  face-law probe + golden ground truth (`06e64f6c`), talk visemes in both
  modes via the SVTTS engine (`6e5df48a`), ACTN action runner + EXPR decode
  (`83b54f30`), word-boundary flap law over SVSync 1007 pairs (`7886602a`),
  visemes re-anchored to golden flip windows (`634c9e18`), surprised O-mouth
  + mood pose-family (`483440df`, `668321d7`), act op wires the ACTN runner —
  cry/laugh play (`99cab691`), talk mouth = fixed open shape 20188
  (`1b4a54d3`), slot-TL law keeps feet planted (`1ae59f7f`).
- Gate improvements landed: listening-idle pose-family binding (`569b1037`,
  first), talk pose = family 8 via measured map (`ce145d4b`, second),
  (15,0)→family 4 double-confirmed (`8ec1f782`); overlapping sweep bindings
  reverted on evidence (`c7399708`); mood cel = HEAD overlay slot kills the
  doubled head (`43c02ccf`); talk-family bindings for bodies 15/16
  (`51ed6b70`). `ead200c3` docs the 005 cross-play gate (mean 2.01, median 0.82).
- Late fixes: mouth positions off noses (`103a3f38`), rest patches restored —
  faceless 01:19/01:44 frames fixed (`e0c7344c`), ACTN op-1 PlaySnd — cry =
  snd 20005 (`33901970`), window-end mouth close (`45e88287`), Susan viseme
  offset (`9a2b2c63`), StageActor literals + binding-law tests (`d8658e13`).
- Net effect: the frozen corpus matrix improved from the 2026-10-13 cert
  values to the current pins — philned 6.55 → **6.1700** @506, jjfood
  10.72 → **10.1945** @435, 005 7.62 → **7.4849** @281 (all pairs < 20
  throughout; re-freeze history in the per-play meta/notes).

### 2026-10-16 (00:00–09:23) — the editor lane: MAIN16.DLL = the creator engine
- `.hhi` WRITER landed (`7c3b10a6`) + raw-text capture the AST was dropping
  (`23e91c63`) + editor document model EditorDoc (`f11ddb8d`) + save-side
  geometry recompute-at-save (`2b7c6ad0`).
- **Byte-exact save proven** (`661c8573`): `write_hhi(parse(bytes)) == bytes`
  for bioclass 6255/6255 and demo 3285/3285 lines (independent probe + cmp);
  end-to-end open→record→save→reparse→rewrite fixpoint is byte-identical.
- Seg-1108 band complete (`ad399c3c`, `73867a02`): the 0bbd sDlogCreate window
  builder + loader, all six audio bodies, 1028 wrapper band; `FUN_1000_337d`
  (the scanf far wrapper) + the 1f52 engine seam (`ad399c3c`); 1018:00cb
  corrected = KERNEL!ord 203, not a function.
- `tools/ne_relocs.py` (`690b3e81`): the NE relocation law (t1≤7 import
  ordinals, t1≥8 internal cites, Borland seg-reloc variant) — the tool every
  asm decode now uses.
- Editor architecture recon + svtts lane closed (FINDINGS.md amendments):
  MAIN16.DLL = 39,443-line creator engine behind GetProcAddress("_SCRIPTMAIN"),
  save format = .hhi itself; **SVTextToPhon = ABSENT** (phantom target);
  phoneme table = stride 0x1a × 256 rows + coarticulation pass.
- vtable + popup system: popup record + vtable +4/+8 wrappers (`094f1fad`),
  wave-8 ports — scene-dim pair, thing entries, 1118 disk-IO band (`2f4e4b95`),
  wave-9 vtable completion — last 14 entries / 19 sites (`31fbd012`), wave-10
  1118 seams + well editors + popup law (`508a2d64`), wave-11 intersect
  rename + registry slot map + `popup_commit_1ae2` (`050cd73e`), wave-12 0de4
  corrections + 1018 relays + wiring map (`6e2f218b`), wave-13 big wrappers +
  virtual band + combobox law (`29f1ee29`). The full 353-entry engine
  vtable is audited; popup teardown/rebuild (`1a40`/`1b1a`) + 15 relay stubs
  landed with reloc-resolved targets.
- Floor through all of it: play gate 18.24 struck at delta 0.00 repeatedly;
  bioclass byte-identity held after every commit.

### 2026-10-16 (post-`29f1ee29`; committed as `49496a2c`) — wave 14, "the last scoped remains"
- `TailBand`: the 0x269c-0x278f tail = `movie_install_269c` (see Current
  state). `UnreadBands`: seg-1118 band census closed. `GateStrike14`: play
  gate re-struck — 18.24 @1689, delta 0.00, 1689/1689 < 20.
- Suite observed green on this exact tree: 1688/0 workspace.

## Roadmap — everything still to do

### A. Immediate housekeeping (do first)
1. Wave 14 is COMMITTED: `49496a2c` (2026-10-16 11:08, Mitch's sweep). The
   suite (1688/0) and the play gate (18.24 @1689, delta 0.00) were verified
   on exactly this tree before the commit. Nothing pending — first live
   action is A.2/A.4 below.
2. Refresh the offline dashboard: `cd recomp && ./update-progress-page.sh`.
3. Header hygiene during the next recount: the verification-state sentence
   still says "hwh-host lib 1,210/0 + 42 ignored at wave 34" — actual:
   1,427/0 lib, 0 ignored (wave 35).
4. Cert doc refresh (`recomp/docs/ticket-029-certification.md`): suite line
   is 299/0 (2026-10-13) vs actual 1688/0; §6 corpus table stale
   (philned 6.55 / jjfood 10.72 / 005 7.62 vs frozen 6.1700 / 10.1945 / 7.4849).

### B. Play-side video residual (the top metric lever)
1. **philned Phil base-cel question: CLOSED 2026-10-16 (FLOOR)** — the
   B.1 fleet (4 agents + parent verification; FINDINGS.md "B.1
   AMENDMENT") killed every fork: cel-table off-by-one REJECTED on
   census data (`recomp/target/celcensus/`), engine id law EXACT
   (no ±1, no head/torso split, no second path — main16_raw.c:6805 +
   10941-10974), structural diff found NOTHING (best 34.15 vs ≤8 bar,
   assemblies 37.35, stacks dead — `recomp/target/designdiff/`), and
   philned.hhi is 12 KB of pure script. Phil's golden base art exists in
   NO readable container — the ArtieBase FLOOR class, never-touch.
   Eyes 4119 + snout 4130 idle overlays stand. **jjfood Chuck/ACT lane:
   LANDED 2026-10-16 (wave-26)** — op-1 = the ACT verb wired to the ACTN
   runner; roster-6 base side LEFT + park family/frame rows (6354
   renders); walk-end-restage latch promotion; the per-thing act
   timescale (jjfood τ=5, strict 7-lock fit); Face = PlaySnd verbatim
   (01:18 law) at zero ticks. jjfood **9.8677** · philned **6.0825**.
   **The demo/005 reconciliation: CLOSED 2026-10-16 (wave-27)** —
   git-bisected to 8a99e8ab (the blit_frame translate split); reverted
   to the UNIFORM index-0 translate law; demo 9.63→**4.8437**, 005
   7.58→**7.5154**, bioclass + jjfood byte-identical. Next levers: the
   act arm-at-text-position gap (measured_fire_page TODO), the walk
   bounded-opens, and the editor-lane remains (C.1-C.5).
2. **Walk bounded-opens + THE WALK LAW RESOLVED (2026-10-16, wave-29)**:
   the walk op-list is SYNTHESIZED at arm time — the per-body triple
   {body·1000+510, +104, +526} cycled with wait pacing (JJ
   8510/8104/8526 = the golden locks; cel 8104 appears in ZERO ACTN
   forks — decisive). The +250 bias = the complementary pose-2-bank
   authoring base. LANDING SPEC READY (FINDINGS wave-29): synthesize
   the triple at walk arm, draw action-cel-style, restore via the
   walk-end restage. Still bounded-open: the speed literal (20 vs
   corpus-fit 8) and the fill site's exact offset (unemitted).
3. Caption page-clear timing inside LUT windows — unmodelable from merged
   page runs (boundaries discarded at build). Document-only; the wave-12
   "clear at next para start" caption law is DEAD (do not resurrect).
4. **Audio gate (ticket 003)**: demo golden audio holds only TTS speech vs
   recomp sfx; bioclass golden silent at source; the phantom-cue question
   (demo `<<5 1538>>` at t0 vs digitally-zero golden) unresolved. Blocked on
   TTS + a play-anchored full-play capture — capture work, not recomp code.

### C. Editor-lane remains (MAIN16.DLL creator engine)
1. ~~`FUN_1000_1f52` scan engine~~ CLOSED 2026-10-16 (wave-28): it is
   the Borland RTL `__scanf` core, ported 1:1 (`fn_1000_1f81` +
   tests); the callers (337d/1108_0000/1120_14e8) are unemitted
   wrappers at shape level (FINDINGS wave-28 amendment).
2. ~~`FUN_1108_0bbd` untested pump exit path~~ CLOSED 2026-10-16
   (wave-28): the three exit legs pinned by hand-computed tests
   (+3, hwh-host 1458/0).
3. ~~Recorder census depth~~ CLOSED 2026-10-16 (wave-29): every emit
   site ported (the three-append surface + the direct-33a6 Shot bypass
   + the 196e shapes); op 14 = a non-recorder residual (philned ×6,
   Command::Unknown, round-trip safe).
4. Token-chrome port verification (the 902/903/938 strips) — STILL
   OPEN (the wave-29 agent died on model admission; re-dispatch).
5. ~~`FUN_1118_0f10` seam collapse~~ CLOSED 2026-10-16 (wave-29): the
   three env-trait seams rewired to direct seg1118 calls; the 10f0
   site's mirrored point packing pinned by a swap test.

### D. UI shell (hwh-app is still a scaffold)
Old tickets 024-027 unchecked: settings window, dialog manager, select
dialogs (Character/Voice — DlgProcs already ported 1:1 in `hh16_1080.rs`),
registration UI (keygen matched + in-VM unlock proven; see the `— MAIN16 51`
ledger row + `keygen/keygen.py`).

### E. Never-touch list (floor / falsified — do not "fix")
- Chrome961 well band (Exit panel 11.8, film-reel 12.6) = the well-band
  registration FLOOR: draw is byte-exact (Python replica MAE 0.000); the
  2-4px offset is chain geometry (demo −2 vs bioclass −3..−4 on the same
  binary falsifies a renderer constant). NO code change.
- The recorder-tone LUT (46.8-49.2% of residual) is the 1996 recorder's
  treatment of the signal — never render-side (CEO ruling).
- Registration law: piecewise (+1,0)/(0,−2), NO chain/renderer/goldendiff
  change (judge-approved; crop A/B proved the frozen chain optimal).
- op-14 "fades" = the SUND show/sound-wave audio host call, log-only; no
  palette/framebuffer mutation exists in seg 1028. No fade rendering.
- Mouth pieces = authored per-body ACTN/anim data (cel id + x,y per
  SetSprite command), NOT an arithmetic function of the base record —
  per-body measured offsets were the wrong model (FINDINGS.md §6).

## Working agreements (from Mitch, standing)

- Put on the **1994 Borland C++ developer hat**: the ASM holds ALL answers.
  When asm admits both a byte-accurate but inhuman reading and a natural
  Borland-era reading, prefer what a 1994 Borland C++ developer would have
  written (the 0x269c EH-context verdict is the model example).
- No stubs, no fakes, no scaffolds without a decoded contract (the
  fabrication purges of 33f/33q/33r/33t are the precedent).
- Capture-chain artifacts are named, never modeled into the render.
- Byte-identity gates are absolute; a law-backed improvement re-freezes the
  baselines only if ALL plays improve or hold.
- Fan out subagents (~4 per turn); the parent session reviews work against
  the asm/decomp/tickets. Evidence or it didn't happen: every landed claim
  carries a command, a number, and a file:line anchor.
- Loop protocol per turn: verify env → spot-check a gate → read PROGRESS.md
  tail → pick the top open item → dispatch → gate → recount the ledger
  header → dated addendum → commit.
