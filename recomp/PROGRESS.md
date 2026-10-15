# PROGRESS.md — per-function porting ledger

> **PROGRESS: 100.0% landed** (69/69 ledger rows `matched|ported|no-op`;
> 100.0% of all rows). Breakdown: matched 22 · ported 44 · no-op 3 ·
> porting 0 · todo 0 · deferred 0.
> **Independent recount 2026-10-14 (wave 30, lane ProgressSync)** — the
> count above is recomputed from the table itself (main ledger only, col-5
> status, rows `^| FUN_`/`^| — `): 69 rows, statuses exactly
> {ported 44, matched 22, no-op 3}. Unchanged by waves 28/29 (both landed
> **beyond-ledger** decomp bodies — segment ports, no ledger-row flips).
> Coverage (same methodology as the wave-28/29 addenda, case-correct
> line-start definitions across main16/hh16/unlock `*_raw.c`): **1,102 of
> 1,681 distinct defined FUN_ ids referenced in Rust = 65.6%** (delta vs
> wave-29's 1,101 is one id, within regex-noise; 1,499 distinct ids appear
> anywhere in recomp Rust). 579 uncovered ids remain.
> (Supersedes the wave-26 recount text below — same numbers, now
> cross-checked against a fresh full-table parse rather than the closing
> lane's tally. Original wave-26 note: ALL 69 functions landed.
> The wave-24 five flips brought the count to 61/69 = 88.4%; the wave-26
> shell-row ports landed the final 8 deferred rows (1030_0be4, 1030_1378,
> 1098_1fa3, 1098_015b, 1080_1150, 1080_2633, 1080_08af, 1080_111f) as
> faithful 1:1 decomp ports in hwh-host/src/win16shell_hh16.rs and
> win16shell_1080.rs. The ledger gloss "Win16 shell" was wrong for the
> three HH16 rows (they are text piece-tree operations); the 1080 rows
> are field-command parsers and carousel pickers, not dialog procedures.
> All corrections documented in the row notes.)
> **RULE (standing): this header is recomputed after every gate turn** —
> i.e. each time a gate run re-renders/re-freezes a baseline (any
> `baseline.sh` cycle or judge-verified gate), the CEO or the closing lane
> recounts the ledger and updates this block. Count = the main ledger table
> only (session-addendum tables excluded). Recompute:
> `python3 - <<'EOF'`-style count over `^| FUN_`/`^| — ` rows, col-5 status.

decomp.me-compatible ledger: Ghidra address → binary/segment → decomp name → Rust
item → status. Statuses: `todo · porting · matched · deferred`.

Seed rows come from the annotated decompilations under `../src/` (each file's header
comment names binary + segment + offsets). A row flips to `matched` when the Rust port
is verified against its decomp evidence per the ticket that owns it.

> (Recount 2026-10-13 post-reboot resume — supersedes the stale wave-12-gate
> block; the wave-13+ per-row flips are documented in their dated addenda.)

| Address | Binary/seg | Function | Rust item | Status | Notes |
|---|---|---|---|---|---|
| FUN_1138_0363 | HH16.EXE 1138 | BC++ exception/typeinfo registry init: FEED-magic 0x18-byte records; typeinfo far-ptr table DAT_1150_4108/410a + count DAT_1150_4124; handler seg:off stored rec+0x20/0x22; sets DAT_1150_3fe0/3fe2 — NOT RTL startup | — (CRT-internal; Rust has native EH; no engine surface) | no-op | exactly 2 callers: entry@61 + duplicate FUN_1000_000c@140 (hh16_raw.c), both pre-INITTASK, arg 0. 2026-10-12 wave 9: identity decoded; the old 'priority ctor tables' note belonged to the init-table walk — that table is now fully decoded and CRT-only (see 011e row + wave-9 addendum) |
| FUN_1000_011e | HH16.EXE 1000 | init-table walk: ES:SI→ES:DI over 6-byte entries {kind u8, prio u8, ptr}; min-priority ascending, strict `<`, table-order ties; skip kind=0xFF; kind==0 → near call (caller CS), else far lcall through ptr | native recomp init (table decoded CRT-only — no startup module; 33v deletion stands) | no-op | 2026-10-12 wave 9: init table = DGROUP:0x4e68..0x4e98 (8×6B), walked pre-WinMain (entry asm 0xba-0xc4, file 0xa00). All targets resolved via NE relocs (seg43 @file 0x792d2, 144 fixups, layout flags/src-off/tgt-seg/tgt-off): E5 1000:3ebe p00 (seg1 RTL; worker 40f2, global far-ptr 0x8e2c/2e) · E4 1000:3df0 p01 (WIN87EM: LoadLibrary "WIN87EM"@0x4ba8 if [0x47]==1[file=1], seg4:0x5f + seg7:0x1 emulator thunks) · E3 1000:1d02 p02 (stdio FILE table: 20-byte recs @0x41c2, fd=0xff, word array @0x45ac, streams 5.._nfile−1, _nfile=0x32@0x45aa) · E8 1000:4aee p09 (`_setargv0`: alloc 0x51 via 4598→4614, 'Out of memory in _setargv0'@0x4c64 → [0x4c60/62]) · E7 1000:4120 p14 (alloc 0x40 → [0x8e30/32]) · E1 seg8:0x1484 p20 (ds:=ss, stkchk 1000:41cb, DGROUP:0x572e=0 — app static) · E2 seg14:0x65c7 p20 (ds:=ss, stkchk, DGROUP:0x6144..0x6158=−10000×6 i32 — app static) · E6 1000:3f3c p20 (seg40 EH 3cdd(−1,−1), 'Out of memory'@0x4bb8 guard) = 6 CRT + 2 app statics, ZERO engine init (engine inits are WinMain FUN_1110_05be-side). Exit sibling FUN_1000_0162 descends DGROUP:0x4e98..0x4eb6 (5 entries; asm di=0x4eb6 — decomp line 106 '0x4e68' is a Ghidra misread), run via far-call FUN_1000_00f2 inside __exit 498b (5416) or the entry tail block; exit order I3/I4/I5/I1/I2. Native init order suffices → no startup.rs |
| FUN_1030_0be4 | HH16.EXE 1030 | main window class `blt_db_window_class` | deferred (Win16 shell; no window in headless recomp) | ported | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1030_0ed2 | HH16.EXE 1030 | text-rope offset getter: obj+0x12 far-ptr null-check → FUN_1068_138a(*(obj+0x12),*(obj+0x14)) + *(int*)(obj+0x16) | hwh-host::rope (FUN_1030_0ed2) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported 1:1 (hh16_raw.c:8585-8601) as `rope::FUN_1030_0ed2(rope, node, off)` — null node → 0 (:8592-8594), else 16-bit-wrapping `FUN_1068_138a(node) + off`; u16 AX return model (the binary's offset math is 16-bit); module doc records the unwired-infrastructure status (playback never enters the editor path in the binary either); tests `spot_offset_1030_0ed2` (null short-circuit, q@5, n+10@12) |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc | deferred (Win16 shell) | ported | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump | deferred (Win16 shell) | ported | 2026-10-10 33t: hwh-host::pump deleted (fabricated scaffold) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick | hwh-host::clock | ported | 2026-10-12: interval+catch-up exist (TICK_HZ=30 + Real carry adapter) but the callback body is unwired (33n precedent: deferred, not modeled headlessly). Body decode: deferred rect-batch drain + palette-half reload — pending count at *param_1+4 (−1 sentinel), 8-byte rect records drained 18554-18585, palette halves via FUN_1120_1c90 18586-18610, `Too_many_rects_in_one_time_slice` cap 18611 (hh16_raw.c). The src/engine/window_manager.cpp:133-134 gloss "advances animation frames, processes sprite movement" is annotation embellishment — movement is the thing-VM (FUN_1020_1412, 33o), not here. 2026-10-12 wave-10 verification: body re-read (hh16_raw.c:18534-18616) — decode confirmed verbatim (−1 sentinel @18554/18558, drain loop 18559-18585, FUN_1120_1c90 @18589 w/ 0x100 cap 18594-95 + reload 18597-18610, cap string + FUN_1120_1a7a 18611-18613); status unchanged — tick cadence ported (clock.rs), callback body Win16-shell-owned (no headless surface). 2026-10-13 resume audit RE-SCOPED porting→deferred (33n precedent): cadence law is landed clock.rs; the callback body (deferred-rect drain + palette-half reload) has no headless surface — ledger now carries ZERO porting/todo rows 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap) | hwh_assets::palette::realize | matched | ported from dumper palette.rs |
| FUN_10f0_1651 | HH16.EXE 10f0 | GPort copy-bits wrapper: 7-arg forwarder → FUN_10f0_15fc → FUN_10f0_14fb (dims check → FUN_10f0_3e52 1:1 / FUN_1118_0c32 scaled) | hwh-host::framebuf (blit + present) | matched | 2026-10-12 wave-10 FLIPPED: decode verified (hh16_raw.c:31959-31993) — the blit semantics land in FUN_10f0_3e52 (matched row 31 law) w/ scaled variant FUN_1118_0c32; recomp blit_masked models both (nearest-neighbor, scene-rect clip law landed 1306) and the present is the final composited Frame — exercised every run (bioclass goldendiff byte-identical @1689 = 7.9396; demo 34.94 @180); playback callers = FUN_1020_128c (7063, loops 0x10-byte records @DGROUP+0x5658) + 7972 (seg-1020); the WM_PAINT screen-DC copy (cover-doc "Copy_gFinal_To_Window", 1030_1e95) is Win16-shell-side (33t), superseded headlessly by the Frame output |
| FUN_10f0_3e52 | HH16.EXE 10f0 | blit dest builder: dest = viewobj_xy + cache[0x14]/[0x16], dims = sprite dims (or subrect 0x18/0x1a) — PURE TRANSLATION, no scaling | hwh-host framebuf blit_masked + player placement | matched | 2026-10-10 33l: placement law landed (33g/33j) → matched; item = framebuf blit_masked + player placement. 2026-10-09: verified hh16_raw.c:33546-71; mask = scan-span list, NOT QD Region |
| FUN_10f0_3ef8 | HH16.EXE 10f0 | animated-blit gate: calls 3e52 then adds queued deltas cache[0x30]/[0x34] − anchor cache[0x1c]/[0x20], clip-intersect, returns visible — frame-stamp gated | hwh-host::player::render (subsumed by 33s full-redraw) | matched | 2026-10-11 1306: clip law LANDED — reject-empty (@10f0:3fa3-3fe0) else per-edge clamp, x/y-independent (FUN_1118_0de0 @1118:0de0, file 0x655E0); recomp = framebuf blit_masked clip param + player::SCENE_CLIP (69,21,571,273); v2 12.90→12.07 @1689, below-band actor px eliminated. 2026-10-10 33v: wraps 3e52; sole caller = already-ported render pass 0eb7 (hh16_raw.c:6853); full-redraw equivalence = no damage-rect flush modeled |
| FUN_10f0_1ca9 | HH16.EXE 10f0 | LoadSpritePtr parser: Im08 header → cache (cache[0x14]/[0x16] = header words verbatim post BE→LE fixup 10c8:164c; mask = scan-span copy; no mirror logic) | hwh-assets im08::decode | matched | 2026-10-10 33v: flipped — im08::decode byte-verified (10,972-image sweep + fixture + mask parse). Residual gaps are NOT the parse law: centered-anchor flag 0x53&2 (PLAN.md:149) + sprite-cache bookkeeping (engine-side). 2026-10-09: recovered from raw asm (agent); Ghidra had only the MOVI branch; 202a = load gate |
| FUN_1078_036d | HH16.EXE 1078 | builds the ~350-entry engine function-pointer API table MAIN16 lcalls via _SCRIPTMAIN (DAT_11c0_4f0c/4f10): +0x34 SetImage, +0x38 SetImageAndMoveBy, +0x3c SetCel, +0x40 DeltaMove, +0x44 AbsMove, +0x74 SetThingSync … | hwh_logic::dispatch::HostDispatch (live seam) | ported | 2026-10-10 33t: hwh-host::dispatch deleted (fabricated ApiFunc wrapper — duplicated the live hwh_logic::dispatch::HostDispatch seam); full table /tmp/hh/engine_api_table.json |
| FUN_1188_0e6e | MAIN16 1188 | compositor-record applier: FUN_1178_1d80 kind shift (prev +0x16 ← +0x14, 33564-33577) → FUN_1190_03fc END-batch (33740) → six painter pairs keyed on rec+0x14 (33741-33764) → prev==1 → FUN_1148_3502 narrator erase (33765-33767) → FUN_1138_1f09 (33768) | hwh-host::player (compositor state machine) | ported | 2026-10-09: asm-verified (main16_raw.c:33730 + six layer painters). 2026-10-12 0698/0758 CORRECTION: "eye overlay frame 0x38 hidden" not literal — show 0698 = SetImage(vt+0x34) id 1 ×3 via +0x56/+0x58/+0x65/+0x67, +0x3e=1, FUN_10a0_049a (12483-12508); hide 0758 = ids 0x3bb/3bc/3bd, +0x3e=0, FUN_10a0_04f4 (12515-12540). 2026-10-12 WAVE-4 PORTED: reloc-xref trigger law (tools/xref_0e6e.py; NE target1 1-based, calibrated on 15471-15474): 8 call sites — 1098:0946 push1 fresh play-open (15472), 1098:0c9f/0e6d push2 restart/resume variants, 10e0:0f33 push2 guarded on speech record DAT_11c0_2c8c≠0 (teardown 1170:0a91 first), 10e0:136c push3 idle, 10e0:15f7/1638 push1 with 1170:1aa7(2c8c,1/0) pre-call, 11a8:0bf6 push2 speech-start after the 0563 mirror set @0b95; the 12 painters have no other callers and 1d80's callers are exactly 6 hide painters + the applier. Painter gates: 08b1 kind≠2→0698 / 08e1 kind==2→0758; 2790 kind==3→1c8c lobby hint / 27c0 kind 1|2; 0951/0a51 10e0 prop arms; 0c60 kind==3→085d speech teardown. Recomp: CompositorKind{1 Narrator, 2 CharacterSpeech, 3 Idle} + CompositorState{kind,prev} on Player; apply_compositor_kind replicates the 0e6e order (shift always; prev==1 erase leg and 1f09 logged only — the recomp caption is replaced wholesale per speak op); routed set_speak_state → apply(CharacterSpeech) AFTER the speaking/0563 leg (11a8:0b95→0bfe order); speak_stop applies nothing (no end-of-speech 0e6e site exists in the reloc table; teardown = 2150 poll + 085d, per-token). select_actor_art + render math untouched. Unmodeled slot families (no renderer objects): 1078 face-overlay art ids, 1120/10e0/1170/11a8 sprite families, 1018_1c8c/1eb6 lobby-hint + text-layer internals, FUN_10a0_049a/04f4 interiors, slot art-path fields +0x49/+0x56/+0x65, the unpainted 7th slot pair +0x24/+0x26. A/B: bioclass byte-identical 7.9396 @1689; demo 37.5645 @180 — see addendum. SUITE: cargo test --workspace 248/0 (+4 compositor tests). 2026-10-12 WAVE-5 049a/04f4 SETTLED: painters are STATIC show/hide, no cel flip — 049a (16156-16219) = gate !ov+0x1d → vt+0x19c(ov+8/+0xa)=1020:28cb + vt+0x1a0=1020:28ad (handlers Ghidra-unemitted) + FUN_1108_05b9→FUN_1008_0ab9 (6259-6286): SetImage(vt+0x34, spr+4/+6, LITERAL 1) + +0x210=1080:17bb on aux ids spr+0x10/+0x12; 04f4 (16223-16242) = gate ov+0x1d → 05fe→FUN_1008_0a43 (6227-6255): SetImage(spr+4/+6, spr+8 stored id) + +0x20c=1080:1762, then 035f (16136-16152): vt+0x19c(ov+8/+0xa, 0x393). VERDICT: "eye overlay frame 0x38" is Ghidra folklore — 0x38 = API-table byte offset (+0x38 SetImageAndMoveBy; builder FUN_1078_036d hh16_raw.c:14741+, byte=2×index, anchors 0x7bc@+0x34/0xbf6@+0x74) or the FUN_1060_0381 selector ADDRESS; nearest real ids are 0f2b's 0x386/0x387/0x3aa token art (7011, 7131-7136); no id-0x38 in any talk/overlay path. Face parts are BINARY event-driven swaps (talk id 1 ↔ idle 0x3bb/3bc/3bd or stored id), zero flips inside a speech span → nothing visible-in-window to port; interiors documented, no code.
  - wave-13 (Op12Facing) note: op-12 slot-state TOGGLE = the talk-overlay
    mechanism on the slot actor — `slot_state(slot,2)` latches
    `slot_talk` (drives `select_actor_art` through the existing talk
    path: family via talk, mirrored twin), `slot_state(slot,1)` clears.
    VM (WalkOracle): crocodile eyes f256→f262 (~741), weasel MIRROR
    f363→f364 (~1049 — the mirrored talk twin), head-raise f438→f439
    (~1299); corpus states {1,2} only. The 0698/0758 id swap IS the
    talk/idle art pair (show = SetImage id 1 ×3 + 049a; hide =
    0x3bb/3bc/3bd + 04f4; token+0x3e latch) — nothing new to decode.
| FUN_1060_0563 | MAIN16 1060 | THE MIRROR SETTER: token+0x14 = facing; repaint picks +0x14==0→id@+0x10 else +0xe (selector family FUN_1060_0381/040f/046c/04f1) | hwh-host::player (select_actor_art mirror) | matched | 2026-10-09: recomp models it as per-roster initial facing (15/16 mirrored) + flip at own-speech start (op-7 focus analog). 2026-10-12 FLIP-BACK LAW LANDED: FUN_1170_1b03 — getter FUN_1060_05f0(token+0x14)==0 → 0563(token,1) at the own speech start (33040); getter≠0 && param_4≠0 → 0563(token,0) at the own speech end (33045); speech teardown FUN_11a8_085d 0563(+0x9a,0) (35953); fade-out sweep FUN_10f8_064a clears +0x14 scene-wide (18601). Recomp: mirrored window = own speak span (select_actor_art keyed on `speaking`); has_spoken stays the never-reset family latch (different token channel — 0563 touches facing only). A/B bioclass goldendiff 7.9396 → 7.9396 @1689 pairs (byte-identical metric: speakers' post-speech frames fall at/outside the last tick 1688; 15/16 keep instrument-derived unconditional mirror). 2026-10-12 wave-10 verification: select_actor_art re-read — landed law verified verbatim (player.rs: mirrored = matches!(body, 15 or 16) or speaking, doc cites 33040/33045/35953/18601 + the pre-mirrored-twin frame law 51-99). 2026-10-12 WAVE-11 INITIAL-FACING SOURCE RECOVERED (capstone raw-NE pass /tmp/hh/w11/disasm_1c97.py + /tmp/hh/w11/resolve_fixups.py; NE seg 47 @ file 0x72800, wave-7 anchors 1158→0x69600 / 1160→0x6f000 / 1198→0x80400 all OK): 1170:1c97 (the old note's "1060:1c97" was a garble) is NOT a value table — 56 clean insns returning a BOOLEAN: FUN_1170_203d(cast,slot) near-scans the array at *(cast+8/0xa)+8 for the element whose +0x17 == char-DB key FUN_1170_2010 (row 37), null if absent; FUN_1148_1db5(*(cast+8/0xa),0L) → opening token (row-69 layout: record array @+0x44, actor refs @+0x54); FUN_1020_0b5b(elem, token+0x54) != −1 → 1 else 0. Fixups: 0x1ca4→0x1000:0x4106 = Borland __stkchk(0x10) probe (the decomp's first-call garble; the real 203d is the near call @0x1cb8), 0x1cd2→0x1150:0x1db5, 0x1cff→0x1020:0x0b5b; ZERO fixups target 1170:0x1c97 ⇒ sole caller = FUN_1170_1e55 near call — evaluated ONCE per slot at cast setup (gated on cast member present), result fed straight to 0563 as facing (decomp 33261-33263). Recomp constant 15/16 = the corpus projection of this membership law (Gary/Susan in the opening token's +0x54 refs, Stella not) — already proven byte-identical on every captured state (7.9396 @1689 + demo 188-frame chrome-static scan); general-form divergence (an opening cast without 15/16 onstage) has no captured surface — documented, row-37 measured-column standing, not ported. Status porting → matched. |
  - wave-13 (Op12Facing) note: per-instance initial facing = the 1c97
    membership law, now PORTED (the row's "not ported" standing closes) —
    spawn = mirrored initial (`mirror_init`; the corpus-constant
    projection), op-8 `opening_place` sets in-list slots facing-right
    (0563 param 0 → +0x10 idle twin; main16_raw.c:33261 play-open
    `0563(token, 1c97)` off the opening token's +0x54 list), op-18
    `shot()` restage applies the same membership (`in-list → right,
    out-list → mirrored initial`) EXCEPT the play's FIRST staging
    (`opening_staged` latch — bioclass's tick-0 `[10,6,5]` shot must
    not flip Susan/Gary). Measured: demo Gary draws 16102 from the
    first restage listing him (feat-14@1712; f00114 G.02 NCC ≈ 0.62 vs
    G.52 ≈ 0.06), Matt re-takes 13152 at the school shot `[6]`;
    bioclass FULL-RENDER byte-identical vs frozen baseline (1689 pairs,
    mean 7.9396, perframe diff empty); demo vm-manifest 5.18 (beats
    5.2629; delta attributable to THIS lane — WalkStepper proved the walk
    lane frame-neutral in demo: walk_trace.tsv has 2 collapsed rows (tick
    3675, N=30/N=35 under charge 90 = the byte-same legacy path) and
    walks.tick() is empty on every other tick; their independent binary
    without my trait impls reproduced 7.9396 byte-identical + demo
    5.1766 — same numbers).
    Also this wave: `pose_list_family` gains the measured `(13,1)→2`
    pair (Matt 13252 turn-away, school 3660-4830).
| FUN_1170_2010 | MAIN16 1170 | char-DB key = *(cast+0x18)=9 + slot + 1 → roster = slot+10; DB record +8 = roster (FUN_1170_1e55 id_base = rec[+8]*1000) | hwh-host::player (cast) | matched | 2026-10-09: id grammar {roster}{pose 2d}{frame 2d}, frames 51-99 = pre-mirrored; DB+0x40 pose RefArray entries {+0x1e pose id, +0x24 word} = op-2/op-4 1-based pose-list indices — list ORDER serialized as ACTN ids roster*100+seq (ported: hwh-assets::actn, slice 33p); family column stays loader-derived → 5-pair measured table in hwh-logic::state_ops pose_list_family. 2026-10-13 V100 SPLIT LANDED: the +0x18 base is the v110 seeding — v100 plays carry the art body DIRECTLY in the Char line's castId column (philned Phil 4 → Alligator 4106 golden-verified, Sid 2 → 2106, Ned 1 → Hippie Rat 1106; jjfood slots 7/8/10/6/3 likewise); hwh_host::player::cast_body(version, char, lib) branches: v110 = ACTR-by-name → body_type fallback (byte-identical to the old body_type law on bioclass/demo/005), v100 = char.cast_id; philned 9.0991 → 7.2104 @506, jjfood 12.9762 → 11.0119 @374 |
| FUN_1020_0eb7 | HH16.EXE 1020 | render pass: dirty/frame-stamp predicate per thing, damage-rect accumulation (FUN_1020_0ca3), flush via 1020:22e7 ring-order recomposite; *0xff0 frame counter increments at END | hwh-host::player::render | ported | 2026-10-11 1306: scene-rect law decoded + landed — port object [0x62d2] bounds via FUN_1098_0e39 (hh16_raw.c:19676-19700), stage FUN_1020_1f10 (7622, double intersect + union), = player::SCENE_CLIP; ring-order flush still not modeled (full-redraw). 2026-10-10 33s: full-refresh vs damage-rect difference — recomp full-redraws every frame (no damage-rect flush), same output, no per-frame invalidation |
| FUN_1020_10c9 | HH16.EXE 1020 | layer-table init via bridge api+0x48 — N≤10 GENERIC MAIN16-queried layers, not fixed 3 named; recomp models the 3 named layers (bg/actor/text) as the playback subset | hwh-host::layers::SceneLayers | ported | 2026-10-10 33s: corrected — engine has N≤10 generic layers; root sync FUN_1020_1321 |
| FUN_1028_155f | HH16.EXE 1028 | fade A | hwh-host::fades | ported | 2026-10-12: flipped — decode verified vs main16_raw.c:9173-9257 (stack arg; speech-wave headers 0x776f6853 "Show"/0x444e5553 "SUND" at 9215-9216; vtable DAT_11c0_4f0c+0x4fc call 9219/9225; error path FUN_11a8_0d9c/FUN_11b0_18c9 9247-9254). fade.rs TransitionPlayer models the call sequence. 2026-10-12 wave-12 WIRED: play_hhi op-14 dispatch → TransitionPlayer::fade_out/fade_in + fade_level_at frame pass (FADE_RAMP_TICKS=15, host-paced transition outside modeled code → policy constant); op-14 reaches play_hhi as Command::Unknown{opcode:14} (parse keeps it raw — typed variant is the ParseGuard lane's); armed-slot decode main16_raw.c:28353-28382 (record parked at scene+0x2c, FUN_1158_02ea region; headless fallback collapses armed slot to dispatch tick per the op-2/4 no-pages contract, slice 33e); philned.hhi surface `<< 14 1 0 >>`×3 fade-out / `<< 14 1 1 >>`×3 fade-in; first exercised render: philned 483 frames, 6 fade events, luma ramp 7.1→0.0→7.1 (ticks 687→756), bioclass pre/post byte-identical 563 frames (fires-empty → pass skipped). 2026-10-13 (Op14Truth) REDECODED — not a stage fade: raw-NE capstone 16-bit disasm at file 0x1035f ↔ 1028:155f = ONE api host call — packet {far-ptr word pair (caller args 3/4), dword 'SUND' 0x444e5553, dword 'Show' 0x776f6853, word 0} → les bx,[0x4f0c]; lcall es:[bx+0x4fc] on api object DAT_11c0_4f0c; fourccs are IMMEDIATE dwords in code at file 0x10390, NOT string pointers (Ghidra's method-name-string reading is a dedup garble); api family: show-open FUN_1028_090a uses api+0x504, show-close FUN_1028_09cb api+0x508 → 155f = show/sound-wave ('SUND' inside 'Show') audio-object command; NO palette/framebuffer mutation anywhere in seg 1028. Op-14 dispatch made LOG-ONLY (fade_level_at frame pass + FadeOutDims carrier deleted): events.jsonl keeps identical fade lines at identical ticks (render events/meta/audio/walk byte-identical; 630 changed frames all inside spans 3480..3975/7227..7296/8467..8536); philned re-metric 35.6875 → 35.1957 @506 — window rows: pair1 33 rows 41.8810 → 34.9407, hold-alone 31 rows 42.3091 → 34.9482, pair2 5 rows 40.9611 → 36.9980, pair3 0 rows; every non-window row byte-identical; bioclass + demo perframe byte-identical |
| FUN_1028_15fe | HH16.EXE 1028 | fade B | hwh-host::fades | ported | 2026-10-12: flipped — decode verified vs main16_raw.c:9264-9274: loads the element-container far ptr at scene+0xa/+0xc and calls FUN_10f8_064a (9272); caller at 15474 passes the scene far ptr DAT_11c0_4f48/4f4a. DRIFT FIXED: 064a is NOT a full-frame present/copy or "Mac FadeToBlack toolbox call" — it sweeps the five element lists (FUN_10f8_1aab from container+0x17, indices 0..4) clearing each element target's +0x14 facing byte (*(*(elt+0x16)+0x14)=0, 18594-18604) — the 0563 law scene-wide (fade.rs docs corrected to match). 2026-10-12 wave-12 WIRED with 155f: same op-14 dispatch/frame pass; fade_out dims = (STAGE_W, STAGE_H) = the scene's stored extent pair. 2026-10-13 (Op14Truth): the wave-12 "scene's stored extent pair" dims reading REFUTED — the +0xa/+0xc far ptr IS the element container handed to 064a (the FadeOutDims 2×u16 carrier was a misread of that pointer pair); FadeOutDims/fade_level_at deleted, fade_out() no-arg, op-14 dispatch log-only — see row 71 |
| FUN_1120_0833 | HH16.EXE 1120 | far-heap free(ptr): validate, dec stats, stamp 0x99999999, unlink, suballoc/GLOBALFREE | hwh-host::heap | ported | |
| FUN_1120_0fe6 | HH16.EXE 1120 | EMPTY NDEBUG trace stub (no body) | hwh-host::heap | no-op | |
| FUN_1120_0ddd | HH16.EXE 1120 | dispose-handle: free via handle slot + mark -1 (callers store timer handles, 0ddd frees them) | hwh-host::heap | ported | |
| FUN_1068_0290 | HH16.EXE 1068 | TextSegment tree-node split/rebalance (2-3-4 overflow, weight>=4) | hwh-host::rope (FUN_1068_0290) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported 1:1 (hh16_raw.c:10924-11049) — content branch (:10946-10998) creates two synthetic children under the split node (children 0..1 / 2.., counts 2 / n−2, weights folded, node's own +0x1d/+0x21 untouched) INCLUDING the left-link sever (:10989-10993, prev.next=0 + n.prev=0 — ported verbatim, the asymmetry vs the synthetic branch is the binary's); synthetic branch (:11000-11048) sheds children 2.. into a fresh right sibling via 17b8/1818 propagation + FUN_1068_0f9a (net-zero above the split node) with its own child-list sever (:11018-11024, child1.next=0 + tail-head.prev=0 — landed in review); tests `split_content_0290_two_new_synthetic_children_and_left_sever` (weights 1..4/10..40 → a={3,30} b={7,70}, sever asserted), `split_synthetic_0290_sheds_tail_to_a_new_sibling` (count 5 → 2+3, root net-zero) |
| FUN_1020_1412 | HH16.EXE 1020 | AnimateIdle: per-tick interpreter of canned 13-byte records (1=idempotent anim load, 2=relative move, 3=wait −arg×timescale w/ sync flush+defer, 4=sound+measured charge, 5=rewind 0xFFFF-wrap loop, 6=absolute anchor, 7=spawn attached anim, 8=callback, 10=event dispatch + reentrancy latch, 11=timescale; 9/absent=fatal) | hwh-host::anim | ported | 2026-10-09: asm-verified; records from proto+0x40 (hh16_raw.c:8220). 2026-10-10 33o: real interpreter ported (anim.rs full rewrite +850/-213; old ticket-015 MAIN16-side model deleted — wrong system); ops 1-11 verified vs asm 1020:163c table @1944; RateClock 187d (HW 3005/50000, MIDI 3/50); front-compaction; unwired; suite 166/0 |
| FUN_1068_0ea7 | HH16.EXE 1068 | tree insert-after (right sibling) | hwh-host::rope (FUN_1068_0ea7) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported 1:1 (hh16_raw.c:11467-11517) — GLOSS CORRECTED: the body inserts the fresh node as the RIGHT sibling (new.+0x0c = node :11487, threads node.+0x10 :11489-11496), not "insert-before (left child)"; the body is the base of truth; parent count bump + FUN_1068_0290 on overflow (:11501-11512); fresh node weighs 0 so no fold is observable; OOM returns NIL (the binary's unconditional writes would fault — noted divergence); tests `insert_after_0ea7_splits_the_overflowed_parent` (parent 3→4 → content split a={2} b={2}) |
| FUN_1068_2499 | HH16.EXE 1068 | piece-tree line insert (CR-terminated) + per-line rect alloc | hwh-host::rope (FUN_1068_2499) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported from hh16_raw.c:12193-14043 — decomp frame is broken ("Stack frame is not setup normally"); arg surface recovered from the callee's stack reads (piece@+4, len@+8 in/out, text@+0xc in/out, off@+0x10, spot@+0x14, extent@+0x18 {+4,+0xc}); every tree/rect/span/flag mutation and branch ported 1:1: 14ba locate (:12222-12241), exact-end probe (:12244-12277), CR path (:12278-12620 — 0ea7 fresh piece on the +4/+6 arg window, cur.+0x42=1 :12350, 0x18-byte 6×-10000 rect block :12342-12408, 3cdd split :12426-12433, empty-tail repair 0c92/0bad/10a6 :12434-12456, 0a46 move, 1980 compose + 18e0/1930 y-sets, state re-entry :12592-12602 with the zeroed-slot reading), mid split (:12624-12631), LAB_1068_2839 prev step (:12634-12653), reflow loop (:12655-14042 — next-leaf walk, 138a+0ed2 absolute offsets, 1980 budget, min(len,0x100) chunked 1090_0860 measurement into +0x21 via 1818 :12944-12953, +0x3e clamp :12879-12882, span.+0x2e gate, 232f wrap + 3cdd + 1878 dirty :12878-12910, text extension 10a8_03b1/03dd + 1120_103c + NUL + 17b8 :13161-13240, +0x58 latch, 1030_094a flush :12700-12712); decomp-ambiguous edges marked inline (cursor sign choreography, recursion arg threading); the s_Wave*/s_qw* strings in the body are Ghidra immediate-rendering artifacts, not audio code; tests `insert_line_2499_midpiece_no_cr_extends_at_the_split_point` (split "abcd"@2 → "abXY"/"cd", weights 4/2/6, spot-list flush) + `insert_line_2499_cr_path_fresh_piece_dirty_flag_and_rect_block` (CR → fresh piece + sentinel rects + dirty + "abZ\r" extension) |
| FUN_1068_3cdd | HH16.EXE 1068 | rope node split-at-byte-offset | hwh-host::rope (FUN_1068_3cdd) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported 1:1 (hh16_raw.c:14044-14325) — 0ea7 fresh piece (:14072-14078), 10a8_03dd tail block len−off+1 (:14080-14090), 1120_103c tail copy at block-head+off (:14092-14106), NUL at tail[len−off] (:14110-14113), 17b8 resplit new=len−off / piece=off (:14116-14128), per-line rect alloc on piece.+0x31≠0 with the retry local (:14130-14176), off==0 span-owner inherit (:14192-14205), span-coverage walk span.+0x40 − abs-split (abs = 0ed2 over the synthesized {parent, 138a(piece)} record :14230-14256, decomp-ambiguous record render — reading the consuming arithmetic supports), +0x3d clear (:14258-14264), span re-point + empty-tail inheritance (:14274-14290), span re-owning past the split via 1030_081d (:14298-14318); test `split_piece_3cdd_moves_tail_bytes_and_resplits_weight1` ("0123456789"@4 → "0123"+"456789\0", weights 4/6, root net 10, sentinel rects + far_copy logged) |
| FUN_1068_4e4e | HH16.EXE 1068 | char-index -> (x,y,line-height) layout mapper | hwh-host::rope (FUN_1068_4e4e) | ported | 2026-10-14 wave-23 RopePort FLIPPED: ported from hh16_raw.c:14326-14501 — 1030_0ed2 absolute index (:14368-14371), 1980 rect compose per piece with -10000 slots skipped (:14385-14394 line-start margin slot 0, :14445-14450 end-of-line margin slot 5), 1090_18c2 measured width (+0x21) accumulated into x (:14420-14444), limit budget check (:14380-14382), 0bf7 piece stepping (:14464-14466), return x − last measured width (:14496; the decomp's raw record-handle render of iVar6 resolved to the width — the reading the ledger semantics consumes, decomp-ambiguous); Ghidra interleaves the position-record and node register pools (in_EDX/uStack_a artifacts) — the port keeps the two spaces explicit; tests `layout_mapper_4e4e_accumulates_widths_and_returns_within_line_x` (pieces 30/40/70 px → caret 30 within C; tight limit → 0; last-piece → 0) |
| FUN_10c0_0667 | MAIN16 10c0 | ResProxy::load registry dispatch (13-entry handler table, 'Bad proxy type in ResProxy::load') | hwh-assets::resproxy | ported | 2026-10-10 33v: NOT movement interpolation + NOT HH16 (main16-only, main16_raw.c:16925; absent from hh16_raw.c); move_to/animate in recomp correspond to engine ops api+0x40/0x44, not this; 2026-10-12 wave-6: ResProxy fourcc table @10c0:0b6c overlaps the separate 12-fourcc type directory built at 10b8:02c0-0460 (ACTR AMBT SCNE VOX ROLE HBBY ACTN POSE MOOD EXPR Im08 snd; idx-3 hole) — distinct layer from the 7-entry per-type cache dispatch 10f0:025c; deferred scope unchanged. 2026-10-14 wave-24 PORTED (ResProxyPort): handlers ASM-only, capstone-decoded via tools/dis_ne.py seg 10c0 @ file 0x3cc00; 12-type registry + 13-word handler table + per-type alloc sizes = wave-7 census (main16_raw.c:16925-16984 + asm 10c0:0689-0b5b) |
| FUN_10c0_134c | HH16.EXE 10c0 | walk: set mode global, call active-thing vtable+100 (0x64) with (x,y), restore mode 1 — move-op cluster entry | hwh_logic::walk (stepper) + hwh-host::anim (VM consumer) + hwh-app play_hhi::WalkDriver (playback seam; NOT hwh-host::movement — deleted) | ported | 2026-10-10 33v: feeds the thing-VM walk (thing+0x34). 2026-10-13 wave-13 PORTED: cadence 1178:0624 N=trunc(√(dx²+dy²)/[job+0x2b], speed=8), per-step x_i=x0+(x1−x0)·i/N 16-bit imul/idiv C-trunc, i=1..=N INCLUSIVE, ONE step/engine-tick (1000:0ce7 x87 chop), ctor 10a8:025c (+0x11 cel selector, +0x17 cursor, +0x1b..+0x21 endpoints, +0x2d N); completion api+0x2c @07e7; op-list runner 1178:03c8 records {dword,tag@+4,param@+6} stride 8, dispatch {0420,0484,04ad,04b3,04d8}: tag0=SetCel api+0x0c(param+250 walk-pose block), tag3=wait api+0x24(−param), tag2=HALT, tag4=stop-walk (walk.rs: WalkJob/OpList + 8 tests incl. the pinned demo 15-step table). jjfood golden oracle VERIFIED (target/walk-verify + walk_trace.tsv): walks A N=49 / OUT N=49 / D N=37 / E N=31 spread ONE step/tick, frames march continuously across the walk windows (A rightward ~122→541, OUT/D/E leftward), zero snaps; THE CHARGE LAW: N ≤ the dispatch pass's speech charge → the engine's catch-up burst collapses the walk to the instant move (bioclass N=11, demo N=15, Billie N=10, JJ N=8 ≤ charges 27-82 → frozen goldendiff gates byte-identical 7.9396/5.2629; jjfood textless floor 27 < 49/37/31 → spread = the golden walk events). 2026-10-13 wave-14 WALK-ANCHOR LAW (WalkGeom lane; see EOF addendum): op-15 TARGET = staged + (dx,dy) via the 1148_27d6 anchor-calculator chain (1120:152a kind-0 find→+0x42 @155c/1573; 1120:1472 kind≠0 +0x3e @14a4; result → job+0x48, decomp:25911), and the spread-walk START = the per-actor offstage ENTRY anchor — run executor 10a8:0556 takes the current pos for a visible thing (@057f-058b) else the group entry getter, op-15 parses side=(op==1)→0 → getter 1058:0500 = group +0x12 unconditional (@0528; the +0x14 left/right selector 1058:046c serves op-1 enter only); corpus entries {10:−47 measured, 6:723, 3:734, 5:528 philned}; same-pass op-15→op-3 pin now retargets from the JOB's interpolated position (WalkDriver::current_pos) so the pair renders ONE entry→pin walk (jjfood #1 −47→348 RIGHT, #2 723→328 LEFT, #3 734→339 LEFT, all N=49 = the oracle); recorder text 11c0:1b48/1b63 via 10a8:0320 is replay TEXT only |
| FUN_10d0_18b2 | MAIN16 10d0 | pose-list node alloc (0x10) + insert via FUN_1020_095b(thing+5) | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list data law landed 33p (NOT hwh-host::actors — deleted); tickets/015 cite was a missing file, superseded |
| FUN_10d0_1968 | MAIN16 10d0 | pose-list drain/reset: drain pending list at thing+5/+9, counter thing+0x21→0 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'expression list'); data law landed 33p |
| FUN_10d0_1ae2 | MAIN16 10d0 | pose-list commit: engine api +0x230/+0x23c/+0x244 per-entry {+8 pose id, +10 word} + +0x250, handle→thing+0x15/0x17 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'sprite lookup'); per-entry {+0x1e,+0x24} = the DB RefArray law landed 33p |
| FUN_1130_020e | HH16.EXE 1130 | TTS init: loads SVTTS.dll/SVTRAN.dll, RegisterWindowMessage("SVSyncMessages"), GetPrivateProfileInt(softvoice/maxdelay/100/.\engine.ini)->0x3c56, SetErrorMode(0x8000), timer 10a8:04ae(0x2000), resolve 17 SV exports (FUN_1130_00aa 6-call ladder w/ in-place @-truncation), SVOpenSpeech | hwh-tts::SvtState::init | ported | hh16_raw.c ~42447; 2026-10-10 33q: real loader state machine ported (hwh-tts rewritten from fabricated mock); byte-exact decode /tmp/hh/scout_*.txt |
| FUN_1130_0449 | HH16.EXE 1130 | TTS shutdown: SVAbort+SVCloseSpeech, free both DLLs, zero 17 export slots 0x8dc0..0x8e00 + flags | hwh-tts::SvtState::shutdown | ported | |
| FUN_1130_0814 | HH16.EXE 1130 | voice param getter: u16 table @0x3c5c [0,8,11,15,13,33,38,18,27,23,21], no bounds check (11 entries 0x3c5c..0x3c71) | hwh-tts::SvtState::voice_param | ported | |
| FUN_1130_0832 | HH16.EXE 1130 | SVSyncMessages WndProc: msg==0x3c4c dispatch wParam 999(abort+clear drops)/1001/1007/1008(voice set); WM_CREATE=1 init, close=2/0x10 abort+shutdown, 0x1c&wParam==0 abort | hwh-tts::SvtState::wndproc_sync | ported | |
| FUN_1018_1429 | HH16.EXE 1018 | GPort font config Monaco→Helvetica (files 0xd629/0xd6d8) | hwh-host::text | matched | 2026-10-12 wave-10 FLIPPED — the 1403 gate (true glyph source) is satisfied: run 20261011-1825 carved the caption atlas from golden full-res captions (TNR-14 == Apple Times-14 metrics; natural advances match golden runs; tools/font_extract/gen_times14_gadv.py reproducible sha-equal; font-times14-carvedadv.bin == pinned font.bin, 15214 B, sha 1666b5db…), metric 8.0461→7.9396 w/ 15/15 pages improved; text.rs atlas format + slice-33f advance table verified (test loads_committed_atlas). SCOPE: the engine GDI font-CONFIG chain (Monaco→Helvetica; face chain incl. 'Times' @HH16 10e0:14ff, file 0x50aff) is superseded by design — headless captions render from the captured glyph atlas, so the config calls have no ported counterpart |
| FUN_1018_23d0 | MAIN16 1018 | pose-list setup (main16_raw.c:7851, file 0xc3d0) — NOT a text draw; HH16 seg 0x1018 is 0x1f3e bytes (no 23d0) | hwh-assets::actn + hwh_logic::state_ops (pose-list family) | matched | 2026-10-11 1403: row RELABELED — run-1 'text draw' anchor was wrong (decode 001); recomp caption draw lives in hwh-host::text with LUT binding in play_hhi (33j). Pose-list setup folds into the 33p pose-list machinery |
| FUN_1018_0f2b | MAIN16 1018 | per-actor maintenance/reset (disposal, SetImage ×4, latches, selector) — NOT the main game loop | hwh-host::maint (token_enter_exit_0f2b) | ported | 2026-10-10 33v: real main loop already exists (hwh-logic::pump + play_hhi walk); hwh-logic::runtime never existed. 2026-10-12 WAVE-5 DECODE (6881-7233): token enter/exit maintenance, event-driven — enter (+0xf9 latch 7077, gate +0xfa): SetImage(vt+0x34) LITERAL id 1 ×4 over the +0x9e 4-byte-slot far-ptr array (7032-7054; same id-1 face-part family as 0698), token art id 0x386 → +0x36 (7011), vt+0x368 (6987/7121), vt+0x364 poll + +0xb6/+0xb8 clear (7062-7073), +0xae latches ×4 (7032-7033); exit: id 0x387/0x3aa by DAT_11c0_4f4c+0x14 → +0x36 (7130-7136), wrappers via FUN_1008_0d71 for +0x3c/+0x3e and +0x40/+0x42 (7095/7111), 2857/1427/17bc/16b2/130d tail. Confirms NO eye-cel flipper here: ids are token-art constants swapped at enter/exit, never per-frame. 2026-10-12 W8 LEDGER-SWEEP: caller PINNED — seg 1188 dispatcher (unnamed fn at 1188:0x141c; obj-table far @bp+6, event far @bp+a, index @bp+e) far-calls this at MAIN16 file 0x7be93 (seg off 0x1493), pushing the entry's +0x20/+0x22 far ptr + event far + index = the 5-word arg frame (capstone+reloc scan /tmp/hh/w8/xref_0f2b.py); DAT_11c0_4f4c = the object handed to FUN_1188_0e6e (decomp 15472) → +0x14 is the row-35 compositor kind (1=narrator) gating 0x3aa vs 0x387. Token-art ids RESOLVED (MAIN.RF Im08 9xx PackBits census /tmp/hh/w8/dump_token_art3.py): 0x386=902, 0x387=903, 0x3aa=938 = 628x48 (938: 631x48) DENSE full-width chrome strips (idx0 blank 3.4-4.8%, all 48 rows non-uniform; 902 = 3-panel variant, 903 = 5-panel variant with star + arrow icons) — an enter/exit swap would be massively pixel-visible, yet bioclass is byte-identical (7.9396, whole-window crop) ⇒ NO visible swap fires inside the measured golden windows, and demo residual 31.5918 names only marquee blanks + stage-art (movie-vs-Im08), not this strip. Recomp does not model it (visibility/shot are boolean flags: player.rs @1132 `state != 0`, @1150 restage; no +0xf9/+0xfa latches, no art-id swap, no face-slot resets — the would-be port surface if unblocked). 2026-10-12 WAVE-11 VERDICT → deferred (editor/narrator-side object maintenance; no playback surface — 3 captured theater states show static 961/962 furniture): the W8 missing-evidence state is now measured. theater-idle-capture 62 frames @2fps (12 idle + click@1791848794.538 + 34 playing + 8 post-play): caption-well band (rows 356..390 + 411..541, ink rows 391..411 excluded, vs idle base) differs only by the parked cursor's click-ring (mean|d| ≤1.0, max confined to ring rows 521..530) + caption ink; furniture UNCHANGED f21..54; post-play f55..62 upper band = 0.00 vs idle (byte-identical restore). demo-vm-capture brackets the OPEN: session f00002 = click frame with orig 9..27 byte-identical (~9s stability), band delta = press ring only (max 215, few px) + upper ≤1.1 / max 22 (marquee-blank micro-diffs). Enter bracketed at 0.56s post-click (f20@794.5 → f21@795.1); exit by f54→f55 byte-identical + demo f00186..188. Honesty bound: 2fps cannot exclude a <0.5s play-open transient, but the strip persists once Set (per-frame recomposite keeps painted chrome — how 961/962 persist) and post-play idle is byte-identical ⇒ a self-erasing transient is structurally implausible; the object is narrator/editor chrome (902 = editor Character/Narrator row, wave-10 sighting), invisible in the theater well. Deferred with the 24/26/27/63 surface class (33t): real engine code, surface unreachable in the captured corpus; revisit only if a future capture exercises 1188:141c's dispatching event on a token enter/exit. 2026-10-14 wave-24 PORTED (ActorMaintPort): capstone-verified seg 1018 ordinal 4 @ file 0xa000 body 0x0f2b-0x1273 (main16_raw.c:6881-7233); supersedes the wave-11 deferred verdict |
| FUN_1018_0ded | MAIN16 1018 | pose/verb MENU builder (player shell): create menu FUN_10d0_1968 → per-entry label loads FUN_10b8_0f0e → 18b2 append → 1ae2 commit → 1008_0d71 pop-up apply w/ pos from +0x21/+0x23, +0x44/+0x46 (6743-6848) | hwh-host::maint (pose_verb_menu_0ded) | ported | 2026-10-12 wave-10 RESCOPED: decode shows a right-click pose/verb menu builder, not scripted actor setup — and its caller is capstone-cited (wave-24): the unemitted 1018:0x1274-0x130c block calls it @0x129e, and seg-1188's compositor far-calls that @seg50+0x151b with the same 5-word frame as the 0f2b row @+0x1493 (the wave-10 'ZERO callers in the decomp' claim is RETRACTED); the playback-relevant cast law is FUN_1170_2010 (matched, 33v); old "actor SETUP pipeline" label + the never-existent hwh-logic::runtime item discharged. 2026-10-14 wave-24 PORTED (ActorMaintPort): main16_raw.c:6743-6848; dormancy refined per the capstone-cited caller |
| FUN_1008_0ef8 | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x5c with thing far-ptr (P+0xa, P=20B handle @obj+0x66); handler 1020:0a75 sets thing+0x34=−2 (ignores both args) | hwh-host::anim (thing+0x34 spread flag; VM consumer burst_walk) + hwh_logic::walk + hwh-app play_hhi::WalkDriver | ported | 2026-10-12 wave-10 RESCOPED deferred (walk-stepper) per the row-52 precedent. 2026-10-13 wave-13 PORTED with the stepper: thing+0x34=−2 IS the walk spread flag — the walk job (ctor 10a8:025c, row 52) defers the SetCel op-list through the VM (wait −1 per step = ONE step/engine-tick even at timescale 0, anim.rs burst_walk proves the pacing law with per-step abspos appends + completion record clear); playback-side the same law lands via play_hhi::WalkDriver (dispatch pass charge decides collapse-vs-spread; jjfood oracle verified — walk_trace.tsv 355 steps, step N lands exactly on the target, e.g. E (339,29)→(85,19) i=31/31=(85,19)). 2026-10-13 wave-14 (WalkGeom): the driver's spread path now arms the job from the per-actor entry anchor with the walk target = staged + recorded Δ (row-52 law); the same-pass op-3 pin retarget reads WalkDriver::current_pos (the job's i-th interpolated point) instead of the stale actor pos, so op-15→op-3 same-pass pairs arm as ONE entry→pin walk — walk_trace.tsv arm rows now {10: −47→348, 6: 723→328, 3: 734→339, then pins} exactly matching WalkOracle A/C+D/F+E; unlisted slots keep the frozen staged-pos path (gates byte-identical) |
| FUN_1008_100d | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x74; handler 1020:0bf6 sets thing+0x32=word (SetThingSync; run-enable gate) | hwh-host::anim (thing+0x32) | ported | 2026-10-10 33u: NOT a sound op + NOT 'exact math' — zero arithmetic; caller FUN_1148_3d8d treats nonzero AL as done |
| FUN_1008_103c | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x78; handler 1020:1dec PURE GETTER — returns *(u16*)*(far*)(thing+0x14) (cel descriptor first word); dword arg never read | hwh-host::anim (thing+0x14) | ported | 2026-10-10 33u: NOT a sound op + NOT 'exact math' — zero arithmetic; sole relevant caller FUN_1148_3d8d discards the return |
| FUN_1148_02f8 | MAIN16 1148 | SceneToken ctor (~880 lines) | hwh_logic::tokens | matched | |
| FUN_1148_196e | MAIN16 1148 | editor-record event creation: FUN_1148_1b16 ctor call @24785 + kind-7/0x12 legs via FUN_1008_0d71 apply (24817/24862) + FUN_1148_33a6 inserts (24832/24875) + FUN_1158_11fa (24890) + FUN_1148_3b9d tail (24903); funnel FUN_1148_1829 passes the scene char-pos +0x28/+0x2a (24701-24715) | hwh_logic::dispatch (insert_token_general record funnel) | matched | 2026-10-08: calls EventToken ctor w/ char pos +0x28/+0x2a (decomp:24701-15). 2026-10-12 wave-10 FLIPPED: editor-record-side proven — FUN_1148_1829's only callers are the four editor recorders (25612/25789/26222/26389), so the playback surface is the recorded op TEXT re-entering through the ported hwh-hhi parse (wave-8 round trip, rows 70-73); char-pos law modeled as the tokens.rs monotonic compile cursor w/ end-exclusive SubString spans (main16_raw.c:25061-25062, cited in tokens.rs docs); insert funnel FUN_1148_33a6 ported (dispatch.rs:240 insert_token_general + tests); stale item hwh_logic::tokens corrected (tokens.rs = row 67's para-compile product, already matched) |
| FUN_1148_1b16 | MAIN16 1148 | EventToken ctor | hwh_logic::shot | matched | 2026-10-10 33l: item corrected to hwh_logic::shot (byte-exact op-18 serializer landed; see 33l addendum). 2026-10-09: op-18 layout BYTE-EXACT via serializer @MAIN16 file 0x5561d: `<< %2d %2d %2d` (18, sceneId, count) + per record slot `%2d` + (x,y,pose,mood,z) `%3d %3d %2d %2d %2d`; record array @token+0x44, actor refs @+0x54 (slot @+0x15). 2026-10-12 wave-10 FLIPPED: op-18 byte-exact vs BOTH corpus files (shot.rs tests demo_placements + bioclass_placements) + shot_scene=feature+24 VM-proven ×5 (shot_cuts_scene_plus_24; 2026-10-08 corpus check, re-anchored 2026-10-12 stream-parse, wave-5 VM NCC); ctor body (main16_raw.c:24916-25215 — raw-buffer stream walker, formats @11c0:1b7f/1b99/1d8b, SubString (pos+1,pos+2)/(pos−1,pos) pairs 25061-25062) is editor-record-side only (caller graph: funnel 1829 → four editor recorders), playback counterpart = the ported parse/serializer law |
| FUN_1148_24cb | MAIN16 1148 | EDITOR command recorder (NOT the playback processor — mislabel) | hwh_logic::dispatch | matched | 2026-10-09: validates then FUN_1148_1829 record funnel; assertion strings = editor texts. 2026-10-12 wave8: records opcode 2 — record {scene far, 2, bool(FUN_10e8_16b2==0), movement long (FUN_1000_402a), pose long (FUN_1058_071c), 1} → FUN_1148_1829 (decomp 25635-25799); recorded ops re-enter playback via the ported applier chain — applier LOCATED: FUN_1158_24f1 je-chain + FUN_1198_03db→FUN_1008_0ef8→FUN_1148_3d8d (asm 1158:0x24f1-0x2a1c), kind 2 = MAIN16 table 1110:176c (jobs.rs); see wave-8 EditorApplier addendum |
| FUN_1148_27d6 | MAIN16 1148 | editor recorder (movement intent) | hwh_logic::dispatch | matched | 2026-10-12 wave8: move/flip path records via FUN_10a8_081e DIRECTLY (not the 1829 funnel): gate FUN_1148_133e → FUN_1120_152a/FUN_1120_1472 (nil flag at +0xc picks) → FUN_1000_402a long → job {(nil-flag<<8) \| long-lo, long, farptr(FUN_1120 result), long} → FUN_10a8_081e (14 bytes, ds:0x10 −0xe) (decomp 25801-25960); also driven by FUN_1148_2b64 with bool=(FUN_1058_11df==2); playback kind 3 = MAIN16 table 1110:1806 (jobs.rs); see wave-8 EditorApplier addendum |
| FUN_1148_2b64 | MAIN16 1148 | editor recorder (animation intent, opcode 4) | hwh_logic::dispatch | matched | 2026-10-12 wave8: record {scene far, 4, bool(FUN_10d0_0c6a==0), longA, longB (both FUN_1000_402a), 1} → FUN_1148_1829 (decomp 25962-26232); the same body runs the animation inline first: FUN_1008_1165 record {4, count−1, scene+0x66/0x68} with the per-instruction vtable at job+0x48 ("Bad instruction type in ActionSe…", 11c0:2cc8), and drives FUN_1148_27d6 with bool=(FUN_1058_11df==2); playback: op 4 in hwh-hhi parse + kind 4 = MAIN16 table 1110:17b9 (jobs.rs); see wave-8 EditorApplier addendum |
| FUN_1148_2dee | MAIN16 1148 | editor recorder for opcode 19 (`%2hd%2hd%2hd%s` header) | hwh_logic::dispatch | matched | 2026-10-12 wave8: playback applier LOCATED — NOT a lost vtable: FUN_1158_24f1 is a je-chain on FUN_1198_039f kind (pass1 mask&kind, pass2 cmp 1 @0x26f6→bit0, pass3 cmp 2 @0x2898→bit1) with apply funnel FUN_1198_03db→FUN_1008_0ef8→FUN_1148_3d8d and mark `or dword es:[bx+0x8c],kind`; record {19(0x13), bool(FUN_1090_10cc==0), longA, longB, 1} → FUN_1148_1829 (decomp 26234-26416, FUN_1058_11df short feeds the validator); kind 0x13 = MAIN16 table 1110:1869 (jobs.rs); `%2hd%2hd%2hd%s` (11c0:2dfb) = opcode + 2 short args + free text, round-trips via hwh_hhi::parse (Command + free text); see wave-8 EditorApplier addendum |
| FUN_1148_33a6 | MAIN16 1148 | get-instruction | hwh_logic::dispatch | ported | 2026-10-12: actually Show::insertTokenGeneral(scene, token, index) — 12-byte far args, VOID retf; asm-verified 1148:33a6-3501 (capstone on MAIN16.DLL NE, seg 1148 @ file 0x63600; decomp 26506-26689 stack-garbled per 26504 WARNING): nil → raise "Attempt to insert a nil token in Show::insertTokenGeneral" (11c0:2b06) — the prior "Bad_instruction_type_in_ActionSe" attribution AND the 6 scout caller error strings are Ghidra stack-garble (14 near-call sites push only scene/token/idx; 4 sites verified 0x3384/0x1a0e/0x1f46/0x28d3; 11c0:2cc8 raises at 1178:0x04ec runStage sibling) → vt+0x34 walk ×3 (args = obj only, AX discarded) → 1796 predecessor lookup → api+0x90 record fetch via 1008:1165 (thing+0xa, −1, idx+1, and-out) → record∉{0,token}: 1190:1be4 unlink + walk + 3b4b (pred 1190:1e56 gates api+0x8c via 1008:112f) → token tail same → index −1: pos = 3be5 resolve −1 (cache scene+0xbb → +0x9a−1 else api+0x58 via 1008:0ec1) else pos = index → 3d8d(scene,−1,−1) reset → scene→+0x60→byte +0x14 = 1 dirty. Port: hwh_logic::dispatch::insert_token_general + InsertTokenVt/InsertEngine traits, 6 tests. Residuals: HH16 handler semantics api+0x58/0x8c/0x90 (1020:013b), vt slot-13 identity (1148:02a2 = data), 1190:1e56/1de1 bodies. |
| FUN_1158_02ea | MAIN16 1158 | tick body: flush job list vt[1] → token select (0x12 = single-tick atomic sentinel; count>1&&dur>0&&dur≠0x12 → indefinite −1) → envelope vt[1] → classify token+4 (0x12 narrator, 7 speech) → per-actor kind→armed-slot loop (4→+0x04, 0x13→+0x0e, 2→+0x18, {3,0xf,0x10}→+0x22, 0xe→+0x2c via 1160:0324) → finish jobs 1158_10a0 → drain scene+0x6e executor (head vt[1] dispatch; popped vt[0] = 1198:1662 dtor) | hwh-host::player (queue + PendingStateOp ports of the routing) | ported | 2026-10-10 33h: FULL 10-step decode (disasm, /tmp/hh/w016); the routing table is this loop — matches the armed-slot semantics already implemented in player.rs; per-tick stepper NOT here (engine-side, see 2daa row). 2026-10-12 wave7 SlotDrain: slot record decoded + asm-verified (1160:0324/0389/03d1 capstone on MAIN16.DLL seg 1160 @ file 0x6f000): record = one per thing in the scene+0x18 container (GetAt at the thing's index), layout +0 armed kind / +4 armed token / +8 finish-pending byte / +9 fresh-this-tick byte; 0324 arm writes kind/token/+8 and runs 047c (scene+0x88 kind accumulator: 0 or equal → kind, 0x12 pair → −2, else −1), +9:=1 unconditional; 0389 stale-cancel zeroes kind/token of slots NOT re-armed this tick and sets +8:=1 (decomp-suspect, ASM-CONFIRMED — stale ops never fire their old token); 03d1 fire = 1158_10a0(scene, slot far, slot+4 token, kind, thing idx) + GetAt(scene+8, idx) → 1160:0536, clears ONLY +8/+9 (kind/token dwords persist across ticks). Slot drain loop decomp 28502-28687: bound = scene+0x1c re-read per iter, GetAt scene+8, gate thing+0x17 (28520) — a skipped (dead) thing's +9 survives, so its armed op fires on revival instead of at fire_tick: latent divergence vs player.rs fire-at-fire_tick, unmeasurable on golden plays (measured fire_tick implies actor present; fix would live in player.rs — out of wave-7 lane). Executor tail 28725-28795: FUN_1138_0bf1 poll = scene+0x72 != 0 (:22050, not a count walk) → 10b8_0ec1 4-arg peek → head vt[1] = kind jump-table dispatcher (1198:0833 STOP-class / 11a0:0349 START-class, wave-3 vtable readout) → 1020_0aa1 pop → 11b0_030b account into ds:0x10 → popped vt[0](3) = 1198:1662 dtor family — fixed-point, so ops posted by a dispatched body drain the SAME tick; prior 'executor 1198:1662' attribution corrected (1662 is the popped job's dtor, the dispatcher is vt[1]); 28745 frame −0x8c holds the peeked head's far segment — NOT the 24f1 done-mask +0x8c (no 0x8c field read in this range); 28815 tail = recursive FUN_1158_2daa pump re-entry + scene+0xbb := 0 (:28816) |
| FUN_1158_1c24 | MAIN16 1158 | speech-span backward delimiter chopper (75-char lookback) | hwh_logic::speech (chop/find_boundary), wired via hwh_host::speech | ported | 2026-10-10 33l: NOT PrepareToSpeakText — tiers CR → sentence .?!" → clause ,;: → space; refine = punct 1048_0db0 + whitespace 1048_0e98; asm /tmp/hh/w016/1158_1c24_1e01.txt. 2026-10-11 run 20261011-0036: caller corrected — chop loop FUN_1158_3c10 (31507+) driven by FUN_1158_39be (PrepareToSpeakText: WordReplace 1048_15e2 at 31327, chop call 31346, per-span 0eec posts 31394-31435); 1c24 = the per-tier backward scan only; wired into playback (play_hhi start_speech) |
| FUN_1158_1e01 | MAIN16 1158 | start speaking | hwh_logic::speech::CueQueue + hwh_host::speech::SpeechEngine::start_speech | ported | 2026-10-10 33l: posts a 27-byte START cue request (vtable 0x9af; +0x10 channel long = voice-map result; +0x14 done byte; +0x19 voiceType) onto thing+0x6e via 1158:0eec → 1020:090e (insert-at-FRONT when queue non-empty); no text param, no format string — the `<< %hd %s %s >>` attribution was a Ghidra stack artifact (string lives in segs 1018/1040/1080). 2026-10-11 run 20261011-0036: modeled as Utterance (START_RECORD_BYTES=27; channel = voice_channel of the WORD-truncated voiceType per 11a0:0492 `cmp bx,9`), one cue per chopped span (39be 31394-31435); wired into play_hhi with the dispatcher's WordReplace-processed text |
| FUN_1158_1eba | MAIN16 1158 | stop speech | hwh_logic::speech + hwh_host::speech::SpeechEngine::stop_speech | ported | 2026-10-10 33l: posts a 33-byte STOP request (ctor 1198:0772, +0x1d payload) onto the same thing+0x6e queue; dropped 'Trouble_with_StopSpeech' note — no such literal in MAIN16 (folklore). 2026-10-11 run 20261011-0036: modeled as STOP_RECORD_BYTES=33 with payload = the active span id, plus the seg-1130 abort latch (SvtState::abort — one SVAbort per open session, FUN_1130_0079 sync_enabled); wired into play_hhi at LUT hold end |
| FUN_1158_24f1 | MAIN16 1158 | play loader AND scene+0x6e job-list apply pass (3 passes gated on scene+0x72; per-kind done-mask +0x8c) | hwh-host::speech::apply_passes (+ play loader = slices 22-23) | ported | 2026-10-09: 'text buffer' label superseded (loader = slices 22-23; apply pass asm-verified 29506+). 2026-10-11 run 20261011-0036: 3 sequential passes — Rust `apply_passes` is the model-shaped reading; in the decomp, the +0xbb gate and done-poll(+0x7f) gate only guard the apply body, not RemoveAt. Mask test = the job's kind word verbatim (29646: kind 0 sets/tests no bit; 29822-23: kind 1 ↔ bit 0; 29998-99: kind 2 ↔ bit 1), +0xbb class gate (29648/29824/30000), done-poll FUN_1198_03bf + +0x7f gate (29667-69/29844-46/30019-21), RemoveAt + kind-word OR (29764+29751-52 / 29941+29928-29 / 30115+30105-06); mask zeroed at batch end by FUN_1158_2f79 (30363). 2026-10-12 wave7: confirmed apply-pass-only — 02ea's drains (28502-28687 slot drain, 28725-28795 executor drain) contain NO +0x8c field read (02ea:28745's frame −0x8c is a stack slot holding the peeked executor head's far segment); done-mask +0x8c attribution unchanged |
| FUN_1158_2daa | MAIN16 1158 | playback pump: flag chain +0x93→0b96 / +0x92 (gated +0x84&1)→1190:03fc→02ea / +0x94→0bc9 / +0x91→0c11; else drain scene+0x38 container while count +0x3c≠0 (1020_0aa1 RemoveAt — +0x3c is a container COUNT, not a walk step counter) | hwh-host::player step loop | ported | 2026-10-10 33h: scheduler fully decoded; the per-tick WALK STEPPER is NOT in MAIN16 — movement is deferred to the walk-job subclass overriding pure slots vt[15]/vt[16] (thunks 1190:1821/1849), engine-side (HH16.EXE; candidate loop hh16_raw.c:7280-7330). Next: 1058 wrapper layer decode |
| FUN_11a0_047d | MAIN16 11a0 | voiceType→channel mapping | hwh_logic::speech::voice_channel | matched | 2026-10-10 33v: already ported + tested (speech.rs voice_channel, table 11a0:04d4): 1,2,3→3; 4,5→0; 6,7→2; 8,9→3; 10→2; out-of-range = caller-DX passthrough (the pre-33l note was right except dflt; the 33l "correction" read the jump table in address order — fixed) |
| FUN_1080_1150 | MAIN16 1080 | RegistrationDlgProc | deferred (UI shell; no window in headless recomp) | ported | 2026-10-12 W8 LEDGER-SWEEP: keygen ALGORITHM is matched+frozen+tested in hwh_logic::registration (canonical 6 K 7 B → M C B, table_not_simplified checksum, oracle_vectors) — this row is the DlgProc UI plumbing (ticket 027 UI leg, depends 025); hwh-app is a println! scaffold, tickets 024-027 all unchecked; 33t precedent (window/WndProc/pump rows → deferred (Win16 shell)) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1080_2633 | MAIN16 1080 | VoiceSelectDlgProc | deferred (UI shell) | ported | 2026-10-12 W8 LEDGER-SWEEP: voiceType picker UI = ticket 026 scope over ticket 024's voice catalog; the voiceType→channel LAW it feeds is matched (FUN_11a0_047d, hwh_logic::speech::voice_channel); no dialog surface headless (33t precedent) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1080_08af | MAIN16 1080 | CharacterSelectDlgProc | deferred (UI shell) | ported | 2026-10-12 W8 LEDGER-SWEEP: cast-selection UI (ticket 026); the cast/staging LAW it feeds is matched separately (FUN_1170_2010; op-18 placement = complete onstage cast); no window shell headless (33t precedent) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_1080_111f | MAIN16 1080 | AboutBox | deferred (UI shell) | ported | 2026-10-12 W8 LEDGER-SWEEP: static About text/template (HOLLYWD.RF, ticket 026 extraction); headless recomp renders no chrome (33t precedent) 2026-10-14 wave-26 PORTED (ShellRowsA2/B2, 1:1 decomp port; see hwh-host/src/win16shell_hh16.rs / win16shell_1080.rs) |
| FUN_10b0_0321 | UNLOCK.EXE 10b0 | LoadLibraryUsingPath | hwh-host::unlock_loader | ported | no shell in recomp. 2026-10-14 wave-24 PORTED (ShellLoaders): unlock_raw.c:24882-24899; asm 10b0:0321-0372 |
| FUN_10b0_0373 | UNLOCK.EXE 10b0 | GetProcAddress("_SCRIPTMAIN") | hwh-host::unlock_loader | ported | dispatch-table seam; 2026-10-10 33t: hwh-host::dispatch deleted (fabricated wrapper). 2026-10-14 wave-24 PORTED (ShellLoaders): unlock_raw.c:24903-24920; asm 10b0:0373-03bc; the decomp's literal 0x1000 GetProcAddress arg is a Ghidra DS artifact — the real arg is the word param at [bp+6] |
| — | MAIN16 11c0 | scanf templates (Header/Char/Map) | hwh_hhi::parse | matched | format contract; 2026-10-13: Char field 2 = the castId column (v100 art body / v110 roster slot); parsed verbatim as CharDef.cast_id alongside display_id — consumption law in hwh-host::player::cast_body (row FUN_1170_2010) |
| — | MAIN16 51 | registration algorithm | hwh_logic::registration | matched | FROZEN — keygen.py oracle |
| — | UNMAIN16 | Unlock Hollywood script-engine DLL (2 exports: WEP teardown; _SCRIPTMAIN handshake 0x6a/0x5c4/0x7c + msg dispatchers 0x3b7/0x3ea/0x3ef/0x3b8, 0xc8-cb→host info+0x400) — NOT the RF manager; RF loading is static HH16/UNLOCK seg 10a0 | hwh-host::startup | ported | 2026-10-10 33n: export-table decode /tmp/hh/unmain/; premise corrected (was 'resource manager→hwh-assets' — a category error; hwh-assets remains the correct data-format port); 2026-10-13 UnmainPort: handshake+dispatchers decoded from raw bytes + NE relocs (Ghidra recovered only 4 seg-2 fns) and ported as the seam (`hwh-host::startup`); unlock predicate verdict = HOST-SIDE (keygen row 89; registration.rs unchanged); engine string-formatter internals (1008:0x74c tail, 0x6cf's 0x617/0xb61) undecoded — modeled at call shape, see addendum |

## Session addendum 2026-10-09 (slices 33a-33e) — ported-surface changes

| Decomp contract | Rust item | Status | Notes |
|---|---|---|---|
| op-18 serializer (MAIN16 0x5561d, byte-exact) | hwh_logic::shot::shot_placements + shot_scene_id | matched | `<< %2d %2d %2d` (18, sceneId, count) + (slot %2d, x/y %3d %3d, pose/mood/z %2d ×3); rec+2=x rec+0=y (QD Point) |
| roster = slot+10; id = {roster}{pose 2d}{frame 2d} | hwh-host player cast/actor_sprite | matched | DB key FUN_1170_2010; frames 51-99 pre-mirrored; ACTR ids = rosters |
| blit dest = viewobj_xy + cache[0x14]/[0x16] (anchor), dims = sprite dims, NO scaling | hwh-host blit_masked + placement (record + anchor + K) | matched | 2026-10-10 33g: VERBATIM-anchor law landed — net top-left = record_xy + sprite_anchor + ACTOR_K(59,29); engine FUN_10f0_3e52 adds cache[0x14]/[0x16] verbatim (hh16_raw.c:33560-61), caller passes record+K+2*anchor; head overlay same law. 36.74 (anchor-cancel, 33f) → **34.9666**. Axis pairing settled: ACTORS4.RF BE bytes (62,175,217,84) — dumper labels correct, callee X←word@+0 transposed by the QD-Point y-first caller; net ΔX=word@+2, ΔY=word@+0 |
| caption pages per sentence; golden tick = round(s·30)−396 | play_hhi JSON LUT + CaptionPage | matched | durations.json segments; 4 speak ops bound (1-825/969-1061/1123-1515/1537-1688); null-end clamps 1688 |
| ops 2/4 fire one caption boundary late → pose-list family | hwh-host PendingStateOp + pose_list_family | porting | 5 measured pairs (family column; loader-derived, no RF source) — list IDENTITY now ACTN-backed (hwh-assets::actn): 1502 'laugh', 1503 'get angry', 1601 'open a book', 1604 'growl', 2002 'cry' |
| mirror = FUN_1060_0563 facing | hwh-host select_actor_art | matched | 15/16 initial mirrored; flip-back law landed 2026-10-12 (row 36 — speaking-keyed window, A/B 7.9396→7.9396 byte-identical); initial-facing source RECOVERED wave-11 = 1170:1c97 boolean (cast-DB record ∈ opening token's +0x54 actor refs; old "1060:1c97" was a garble), recomp constant = corpus projection — row 36 flipped matched |
| talk overlays (Stella base+head 04/54) | hwh-host select_actor_art overlays | porting | body-20 only per instrument verdict (d) |
| op-1/5/9/13/17 never become jobs | hwh-host (op-1 stores only) | matched | op-5 = Sound → wav mixdown; op-13 proven absent from all routes |

Metric state after 33e: working tree = **37.4592** @1689 pairs (full-size
correct art on the exact timeline), suite **101/0**; canonical baseline
**36.1746** (dscale-era, preserved in golden/baselines/). Whole-frame
250×125 MAE is INSENSITIVE to actor art — the gap is the canonical's
tiny-sprite advantage + dither phase + h264 softness. Next levers:
V registration sweep (±2, now that art matches), Stella head-patch
compositing, anchor axis-pairing, font atlas 13px × 0.90 (see recomp/PLAN.md).

## Session addendum 2026-10-10 (slice 33f) — placement K + font atlas

- REPAIR: an earlier session's "structural shell" (hwh-logic::runtime
  PlaybackPump, armed-slot PumpEvents, %12 walk cadence, STELLA_HEAD_PATCH
  rect, Player::new(lib,pal,scene), --metric mode) was FABRICATED, never
  compiled, and is REMOVED. player.rs/lib.rs/anim.rs/play_hhi.rs restored
  to the verified-green 33e surface (101/0). FUN_1158_02ea/2daa rows
  downgraded accordingly.
- LANDED (33f-1): per-sprite anchor placement law kept; K registration
  sweep with the frozen procedure over K in [54..57]×[16..34]: monotone
  descent from (59,16)=37.45 to **(56,29)=36.74**, rising at y≥30/x≥57.
  Winner landed as ACTOR_K; HWH_ACTOR_K probe removed. The instrument
  residual (−9,−5) was capture-space px under the (153,89) origin and was
  never converted — the sweep supersedes it. Stella's per-kid vx (−17 vs
  −9) says the global K is a compromise; remaining offset lives in the
  head-overlay/anchor axis-pairing pass.
- LANDED (33f-2): caption atlas regenerated 13px×0.90 bearing-aware
  (tools/font_extract/gen_helv13_s090.py; full-advance-box glyphs +
  trailing 1/16-px advance table read by text.rs adv_q4). font.bin =
  font-helv13-s090.bin. A/B at K=(56,29): 10px atlas 36.68 vs s090 36.74
  — the 250×125 metric is nearly font-blind; s090 kept for correctness
  (oracle card-width MAE 4.4 vs 77.7 stage px, /tmp/s38_font_squeeze.json).
- Metric state: working tree = **36.7436** @1689 pairs (new frozen
  baseline written via tools/goldendiff/baseline.sh bioclass), suite
  **101/0**. Canonical 36.1746 remains the dscale-era floor (wrong-model
  tiny sprites); the no-resize floor is above it.
- STILL OPEN: Stella occluded head-patch compositing (worst cluster
  g1572-1701 ≈ 38.7 — now the top lever: the 1400+ band runs ~1.3 above
  the 300-1300 band), anchor axis-pairing asm pass, walk-cadence disasm
  (MAIN16 1158, /tmp/hh/ne3.py).

## Session addendum 2026-10-10 (slice 33g) — verbatim-anchor law landed

- MECHANISM: 33f's anchor-cancel law was WRONG. The engine's blit callee
  (FUN_10f0_3e52, hh16_raw.c:33560-33561) computes dest = viewobj_xy +
  cache[0x14]/[0x16] VERBATIM — no cancellation anywhere. The 33a-4
  "needs one more asm pass" flag is closed: the callee's literal pairing
  (X←cache[0x14]←word@+0) is transposed by the QD-Point y-first caller
  (FUN_1020_01b0, arg order garbled in decomp); physical evidence —
  ACTORS4.RF BE words for the 20152-shaped sprite read (62,175,217,84),
  dumper labels correct — so net ΔX=word@+2, ΔY=word@+0, exactly what
  pixels fit. The 33e head overlay already followed this law (it passed
  2*head.anchor) — under 33f's law-A the base and overlay were mutually
  misregistered by the anchor delta; that was the "Stella head-patch"
  worst cluster's true cause (g1572-1701: 38.12 → 35.55, no patch rect).
- LANDED (33g): law B default (base blit passes record+K+2*anchor);
  HWH_LAWB/HWH_ACTOR_K probes removed. K sweep (frozen procedure, grid
  [52..64]×[16..34]): trough flat ±0.05 over [57..60]×[27..31], winner
  **(59,29)=34.9666** (ties 59,28; 36.74 → 35.06 at old K → 34.97).
- VALIDATED: suite 101/0; baseline.sh bioclass re-run —
  golden/baselines mean_mae **34.9666** @1689 (validator evidence
  2026-10-10T15:10Z). This beats the dscale-era canonical 36.1746 with
  correct no-resize art — new best honest number.
- STILL OPEN: walk-cadence disasm (MAIN16 1158 chain, scoped 02ea-0eec /
  24f1-2a00 / 1120:1472+152a, /tmp/hh/ne3.py; scene+0x3c is a container
  count drained by FUN_1020_0aa1 RemoveAt, NOT a step counter — the old
  ledger note mislabeled it); per-band residual now uniform 34.5-35.6,
  worst band g1600-1699 (Susan speech) 35.56.

## Session addendum 2026-10-10 (slice 33j) — AMENDMENT 2 + true registration (v2 12.90)

- AMENDMENT 2 (frozen-procedure change, documented in .taskloom/OBJECTIVE.md
  + baseline.sh): v1 compared whole-window golden (incl. OS chrome) against
  the 640×455 stage squashed to one 250×125 — a 2.2%x/7.5%y aspect stretch
  + 21.3% chrome penalty that INVERTED registration decisions (true
  registration: 42.87 under v1, 13.71 under v2). v2 = goldendiff
  --crop-golden 16,48,1296,964 → resample to recomp geometry → common
  250×125. All pre-amendment chain numbers are v1.
- LANDED: SCENE_AT=(69,21) (viewport NCC 0.416→0.829), ACTOR_K=(59,14)
  (v2 joint sweep; matches the original instrument derivation (59.5,15.5)
  — v1's stretch had dragged it to (59,29)), caption y0=311 (s38 oracle
  ink band 314..326.5). v2 metric 29.79 → **12.90 @1689, all <20**
  (ticket-003 gate green on every pair). Suite 114/0.
- goldendiff --audio COMPLETE (ticket 003 spec, 17 tests): integer
  decimation resample + downmix-before-rate-align + containment-window
  auto-probe fix. Structural verdict: demo golden audio = 6.33s play
  window holding ONLY TTS speech (our render: only sfx) — gate blocked
  on TTS + a play-anchored full-play capture; bioclass golden audio is
  silent AT SOURCE (mov AAC track). Phantom-cue question scoped (demo
  `<<5 1538>>` at t0, golden digitally zero — unresolved, no golden
  evidence to arbitrate).
- Walk cadence FULLY RECOVERED (/tmp/hh/w016/WALK_CADENCE_0624.md +
  W016 APPEND): N=trunc(dist/speed); x_i=x0+dx·i/N 16-bit C-trunc i≤N;
  ONE STEP PER ENGINE TICK (burst-compiled, thing-VM-drained; op6 pos,
  op3 wait |arg|×timescale); cel via op-list tag0 SetCel(param+250-block)
  with tag3 waits; speed=word[job+0x2b], writer engine-side (inferred
  actor thing speed; demo ⇒ 8 → N 15). Implementation DEFERRED: walks
  are unverifiable today (no golden demo frames; audio window predates
  the walk).
- VIDEO LEVER CLOSED AT CAPTURE FLOOR: v2 12.90 residual = static field,
  registration perfect (NCC 0.963 @0); remainder = capture tone
  (bt709/tv-range), h264 softening, JPEG margin noise. Next verification
  surfaces: audio (TTS + capture), events harness, per-function porting.

## Session addendum 2026-10-10 (slice 33n) — premise correction + fades (doc-only)

- UNMAIN16 IS NOT the resource manager (was 'resource manager (all exports)' →
  hwh-assets — a category error). Export-table decode (/tmp/hh/unmain/): 2
  exports only (WEP teardown; _SCRIPTMAIN handshake 0x6a/0x5c4/0x7c, msg
  dispatchers 0x3b7/0x3ea/0x3ef/0x3b8, 0xc8-cb→host info+0x400), zero file I/O
  — the Unlock Hollywood script-engine DLL loaded by UNLOCK.EXE; RF/resource
  loading lives statically in HH16/UNLOCK seg 10a0. Row + ticket 006 rewritten.
- Fades not exercised in bioclass (luma flat at all chunk boundaries — checked
  g1215-1933); fade.rs stays unwired pending a play that uses them.

## Session addendum 2026-10-10 (slice 33o) — thing-VM ported

- LANDED: anim.rs is now the real HH16 1020 AnimateIdle interpreter
  (FUN_1020_1412): 13-byte records, ops 1-11 (verified vs asm 1020:163c table
  @1944), virtual clock, catch-up; RateClock 187d (HW 3005/50000, MIDI 3/50);
  front-compaction. The old ticket-015 model (MAIN16-side records — a
  different system) was deleted (+850/-213). Reviewer APPROVED (0 major/5
  minor, 2 doc fixes); suite 166/0. UNWIRED: player.rs untouched, v2 12.90
  @1689 preserved.
- HONEST GAP: no golden capture exercises walks/idle animation yet, so
  behavioral verification is still absent (same blocker as 33j walk deferral).

## Session addendum 2026-10-10 (slice 33p) — pose-list model corrected + ACTN ported

- LANDED: hwh-assets::actn decodes the ACTN pose lists (`pose_list[p]` = ACTN id
  roster*100+p, 186 records across ACTORS1-4, byte-exact consumption): u16be
  name_len + name, u16be name3_len (stored+1) + name3, u8 nops, nops × {u16be
  op, u16be arg}; ops 0 body / 1 face = roster*1000+n, 3 turn 1-8. The 5
  measured op-2/op-4 pairs are now IDENTITY-backed (1604 = "growl", not
  "crawl" — stale boilerplate); the family column stays measured (no RF
  source). UNWIRED: player/state_ops bodies untouched, v2 12.90 @1689 preserved.

## Session addendum 2026-10-10 (slice 33q) — TTS loader ported

- LANDED: hwh-tts rewritten from a fabricated mock (now deleted) into the real
  HH16 seg-1130 loader/WndProc/voice-param state machine (rows 47-50 → ported).
  17 SV stdcall exports; resolve ladder is a 6-call sequence with in-place
  @-truncation — the spec's 7-call ladder was an error, corrected to binary-exact 6.
- UNWIRED: no playback change; v2 12.90 @1689 preserved. Suite 184/0.
- Reviewer APPROVED (5 minors → 2 fixed, 3 documented).

## Session addendum 2026-10-10 (slice 33r) — queue premise refuted + heap ported

- REFUTED: seg 1120 is the FAR-HEAP MEMORY MANAGER (16-byte block headers, tags
  0x11111111/0x22222222/0x33333333, freed stamp 0x99999999, DS:0x8da0 sentinel,
  next-fit cursor 0x8db4, 0xfff8-byte handle table) — NOT a timer queue; queue.rs
  was fabricated from a non-existent src/engine/animation.cpp cover doc — DELETED.
- LANDED: hwh-host::heap (rows 33-35 → ported): malloc/free/alloc_handle/
  dispose_handle/size_of/realloc/strdup/unique_id with the one-wrap next-fit slot
  scan (0xff94 → None when full). Rows 36-40 → deferred: seg 1068 is a TEXT
  piece-tree (rope) engine, not animation (thing-VM is seg 1020, 33o).
- REMOVED: Player's dead TickQueue field + timer_fire heartbeat (never scheduled
  into). Suite 191/0; fresh v2 render (target/gd-33r): 12.90 @1689, all <20.

## Session addendum 2026-10-10 (slice 33s) — render surface reconciled

- compose.rs deleted (dead — not in lib.rs — '1412 = stable z-sort' claim
  wrong; engine has NO z: draw order = 0x5648 ring walk,
  hh16_raw.c:6820-6906 + 7940-7979).
- layers.rs: DirtyRects VERIFIED correct (kept, tag-domain note added);
  dead z_sort + its test removed; docs relabeled — engine layers are N≤10
  generic MAIN16-queried (10c9 via api+0x48, root sync 1321); the 3 named
  layers are a recomp-side model. player.rs comment attributions fixed —
  no behavior change, v2 12.90 @1689 preserved. Rows 28/29 → ported.

## Session addendum 2026-10-10 (slice 33t) — fabricated dead host files removed

- DELETED: crates/hwh-host/src/{dispatch,pump,sound,window}.rs — all four were
  never declared in lib.rs (uncompiled) and were fabricated structural-shell:
  sound.rs used f32 (violates the no-floats rule), dispatch.rs duplicated the
  live hwh_logic::dispatch::HostDispatch seam with unverified ApiFunc mappings,
  window.rs carried an explicit "messages can be added later" scaffold marker,
  pump.rs referenced the already-deleted TimerDispatcher. Zero external refs.
- RE-POINTED 5 ledger rows: 14/16/17 (window+pump → deferred Win16 shell),
  24 (FUN_1078_036d → the live hwh_logic::dispatch::HostDispatch seam, ported),
  77 (UNLOCK GetProcAddress → deferred with the shell).
- hwh-host lib.rs crate-doc dropped stale "audio". No render-behavior change
  (files were dead): suite 193/0; fresh v2 render 12.90 @1689, all <20.

## Session addendum 2026-10-10 (slice 33u) — sound-op premise corrected

- CORRECTED: FUN_1008_0ef8/100d/103c are NOT sound ops and NOT "exact math".
  Disasm (/tmp/hh/scout_33u.txt) proves they are thin api-dispatch forwarders over the
  HH16 thing-engine (trace + lcall DAT_11c0_4f10 with a thing far-ptr from P+0xa,
  P = 20B handle @obj+0x66). Engine handlers: +0x5c→thing+0x34=−2 (args ignored);
  +0x74→thing+0x32=word (SetThingSync, run-enable gate); +0x78→cel-id getter
  *(u16*)*(far*)(thing+0x14), return discarded by caller FUN_1148_3d8d. Zero arithmetic.
- Rows 54-56 relabeled; dispatch.rs + tickets 001/009/018 provenance comments corrected.
  Real sound path = HH16 record-op 8 → FUN_1018_1c51 → table[0x55ec] → FUN_1080_065d
  (volume math still to find there). thing+0x34 (−2) effect unmodeled (walk-stepper port).
- LEGACY out-of-scope: src/util/module_utility.cpp still annotates the 3 wrappers
  "play/stop/set volume" — flag for next touch of that workspace. Suite 193/0; v2
  unchanged (no code path touched).

## Session addendum 2026-10-10 (slice 33v) — ledger-consistency sweep

- CORRECTED 9 rows whose Rust items pointed at NONEXISTENT modules or carried
  wrong binary/role labels (recon agent://LedgerReconcile): 3ef8→player::render
  (subsumed by 33s full-redraw), 1ca9→im08::decode flipped matched, 0667→deferred
  (MAIN16 ResProxy, NOT movement/HH16), 134c→anim stepper deferred, 18b2/1968/1ae2
  →pose-list machinery matched (33p; NOT 'expression/sprite lookup'), 0f2b/0ded→
  actor lifecycle/setup (NOT 'main game loop'), 047d→speech::voice_channel matched,
  011e→unported (no startup module).
- hwh-host::sprites/movement/actors/startup + hwh-logic::runtime/voice confirmed
  never existed. 'tickets/015' cite was a missing file (tickets/ has 001/006/009/
  016/018 only). No code change — doc/ledger only; suite 193/0, v2 12.90 unchanged.

## Session addendum 2026-10-11 (run 20261011-0036) — speech pipeline ported + hwh-tts wired

- LANDED: hwh-host::speech (new; hwh-host now depends on hwh-tts): SpeechEngine
  = the seg-1158 cue pipeline over hwh-tts's SvtState. START cue = Utterance
  (START_RECORD_BYTES=27: +0x10 channel = voice_channel of the WORD-truncated
  voiceType per 11a0:0492 `cmp bx,9`, +0x14 done byte, +0x19 voiceType word);
  STOP = STOP_RECORD_BYTES=33, payload (+0x1d) = the active span id, then the
  seg-1130 abort latch (SvtState::abort — one SVAbort per open session);
  thing+0x6e-shaped queue with the 1020:090e front-insert-when-non-empty /
  1020:0aa1 RemoveAt(0) semantics (drain-to-empty per tick, 28725-95); poll =
  the 1198:03bf done-byte poll (unavailable-engine term is the deterministic
  NullHost path; LUT-window term rides the host's stop pacing). apply_passes =
 3 sequential passes — Rust `apply_passes` is the model-shaped reading; in the decomp, the +0xbb gate and done-poll(+0x7f) gate only guard the apply body, not RemoveAt. Mask test = the job's kind word verbatim (29646 — kind 0 sets/tests NO bit; 29822-23: kind 1 ↔ bit 0, 29998-99: kind 2 ↔ bit 1), +0xbb gate, done-poll FUN_1198_03bf + +0x7f gate (29667-69/29844-46/30019-21), RemoveAt + kind-word OR (29751-52/29928-29/30105-06);
  (29751-52/29928-29/30105-06); batch_end = the 2f79 +0x8c zeroing (30363).
- WIRED: play_hhi constructs SpeechEngine::new(&hwh_tts::NullHost) after
  Player::new; golden path posts start_speech(WordReplace-processed text — the
  exact string the dispatcher speaks, dispatcher.rs:151) at the para's
  first-segment start, polls per tick inside advance_capped, and calls
  stop_speech at last-page end; unbound fallback same law with the heuristic
  hold. voiceType = CharDef::voice_type (char_by_slot, fallback 1).
- FIXED (doc citations): PrepareToSpeakText = FUN_1158_39be (WordReplace at
  31327 → chop loop FUN_1158_3c10 at 31346 → per-span 0eec posts 31394-31435);
  FUN_1158_1c24 is the backward scan only. hwh-logic speech.rs + dispatcher.rs
  module docs corrected ("1158:1560"/"1c24" attributions were wrong).
- UNKNOWN kept (never fabricated): seg-1198 executor interior (1198:1662) is
  absent from the decomp — a consumed STOP is modeled at the seam as closing
  the active spans. SVTextToPhon→SVNarrate ordering stays [INFERENCE] (no
  MAIN16 call site in evidence; modeled state effect = SvtState::pending).
- Rows FUN_1158_1e01 / FUN_1158_1eba / FUN_1158_1c24 / FUN_1158_24f1 → ported.
- Suite 205/0 (was 193; +12 new tests: 10 engine/cue/apply in hwh-host::speech,
  2 chopper tier-order in hwh-logic). Fresh v2 render (target/
  gd-post-20261011-0036): **12.90 @1689, all <20** — baseline preserved; the
  full session (events.jsonl, meta.toml, audio.wav, all 1689 frames)
  byte-identical to the pre-change run.

## Session addendum 2026-10-11 (run 20261011-1306) — scene-rect clip law landed

- SYMPTOM (user-observed, ground truth): actor feet plunge beneath the scene in
  playback. Vision scout (read-only) pinned two desk-front feet-sprite events;
  the decode lane then proved the mask IS a scissor: the scene graphics-port
  rect (bottom = stage row 273). Law: port object [0x62d2] bounds via
  FUN_1098_0e39 (hh16_raw.c:19676-19700), stage FUN_1020_1f10 (7622, double
  FUN_1118_0de0 intersect + union), per-blit reject-empty (@10f0:3fa3-3fe0)
  else per-edge clamp x/y-independent (FUN_1118_0de0, file 0x655E0). Thing
  blits only — bg IS the port extent, text layer renders below the band by
  design.
- LANDED: framebuf blit_masked clip param + player::SCENE_CLIP=(69,21,571,273);
  three actor callsites migrated (player.rs:554 base / 576 head / 645 fg);
  4 clip tests. Judge verified the math against the decomp independently and
  confirmed whole-timeline rows 0-272 byte-identical pre→post (no in-band
  regression).
- METRIC: v2 **12.90 → 12.07** mean MAE @1689 (median 12.01, max pair 13.37
  @1667), 0 pairs > 20; bands non-event 11.98 / Event A 12.21 / Event B 12.05.
  Suite 221/0. events.jsonl/meta.toml byte-identical; audio.wav sha unchanged.
- OPEN (placement question, NOT clip): Event A rows 271-272 × 48 cols —
  recomp desk-front student sprites sit ~2 rows high in-band; residual
  66.3-66.4 RGB meanAbsDiff, static, ~0.015 whole-frame MAE. Candidates:
  per-thing placement delta or the default-off per-thing clip
  (thing+0x24..0x2b, flag thing+0x2c, decomp 8187-8190). Do not chase with
  clip hacks.
- CONVENTIONS: goldendiff report event bands key on RECOMP frames
  (report col1 − 395); meta.toml `stage = "640x320"` label is pre-existing
  stale (canvas 640×455), preserved by the byte-identity gate.

## Session addendum 2026-10-11 (run 20261011-1403) — caption law + pagination

- CAPTION LAW SETTLED: no type-in exists on either side — every page appears
  at full width in one frame (golden ink constant ±2px across spans); the
  recomp's per-page static blit model already matched. ~96% of the non-event
  residual is diffuse full-frame capture noise (resample/JPEG); empty-band
  frames carry MAE 12.29 ≈ global mean → the v2 metric is at the capture
  floor for everything except localized structural divergences.
- PAGINATION LAW LANDED: one caption page per CHOPPED SPEECH SPAN
  (FUN_1158_39be WordReplace→FUN_1158_3c10 chop, 76-byte cap; one 1158:0eec
  cue per span). Census: 14/15 LUT segments chop 1:1; segment 10 (113 chars)
  chops 75+38 = the golden's extra page flip at 1308. play_hhi
  `paginate_segment`: 1 span → LUT window byte-exact; >1 spans → proportional
  tiling of [start, next_segment.start) by span bytes (match-mode policy,
  round-half-up). fire-table index 2→3: the 1308 split is a speech-stream
  page mark, not a compositor STATE record (state fires unchanged, verified
  byte-identical at 1372).
- FLIP BINDING MECHANISM (2026-10-12, Δ3): `CaptionPage` gained a
  display-only `flip_window` (player.rs `page_at` override) plus LUT
  `"flips"` parsing / play_hhi `attach_flip_windows` — the golden flips
  [1171,1308,1370] render exactly when bound (caption-band probe
  verified) while events.jsonl stays byte-identical (timing channel
  untouched). MEASURED: mean 7.9396 bound == 7.9396 baseline —
  goldendiff's ±4-frame best-match pairing is flip-phase-blind, so the
  durations.json flips data stays REVERTED; the mechanism ships dormant,
  exercised synthetically in the pagination test. Suite 0 failed; no new
  test fns.
- METRIC: v2 **12.0744 → 12.0279** @1689 (median 12.01, max 13.3689
  unchanged); seg-3 window 12.256→12.058; non-event/Event-B bands
  byte-stable. Suite 222/0. events.jsonl: exactly one justified line
  (Susan speak_pages 3→4). audio.wav/meta.toml identical. Baseline
  re-frozen at 12.0279.
- OPEN (Δ3 split residual, judge accept-as-open): split lands 1305 vs
  golden 1308 (±3 quantization edge); true pacer = the speech audio stream
  (per-phrase char rates 10.2-18.4 c/s — no text law). 2026-10-12: the
  exact golden flips are now BINDABLE (flip_window mechanism above), but
  the v2 metric cannot score them (±4-frame best-match absorbs the
  phase; bound run mean 7.9396 == baseline) — the ≲0.003 upside is
  unmeasurable without a phase-sensitive diff. Data reverted, mechanism
  dormant.
- PARKED (atlas face): golden captions are a light serif (Times-like; face
  chain incl. 'Times' at HH16 10e0:14ff, file 0x50aff) vs the frozen
  Helvetica-s090 atlas (+19.5% ink, +13px median width) ≈ 0.5-0.6 MAE
  upside. Requires the engine's own glyph bitmaps (seg 1bf0 capture via
  goldencap) — regenerating another approximation would repeat 33f-2;
  gated on the VM capture harness.
- CONVENTIONS (binding on all future lanes): the frozen render invocation
  MUST pin `--fps 30 --lut <durations.json> --bg 600 --font
  font-helv13-s090.bin` — omitting `--font` silently renders caption-less
  frames with identical meta/audio (judge burned two renders on this);
  goldendiff event bands key on RECOMP frames (col1 − 395);
  `measured_fire_page` page indices are LUT-transcription-specific
  (re-check on any LUT re-transcription). Dead code `split_sentences` +
  unused `sched` field DELETED in run 20261011-1519 (queue fulfilled).

## Session addendum 2026-10-11 (run 20261011-1519) — stage-port chrome law

- MECHANISM (Event A resolved): the port's bottom rows are STAGE CHROME
  painted by the engine — row 270 = 50% blend with yellow (117,128,30),
  rows 271/272 = flat palette (46,47,25)/(20,20,19), static from tick 0,
  full port width x∈[69,571). Neither prior candidate survived the decode:
  per-thing clip (thing+0x24..0x2c) has NO scene-op writer (ctor zeroes it;
  only sprite-cache stamp writes exist), and the 33g placement law verified
  correct via the Gary control (slot-6 sprite matches golden at floor).
- LANDED: bg blit 252→250 rows (1:1, single callsite player.rs:528) +
  unconditional paint_stage_chrome post-flatten pre-promote (blend LUT +
  Manhattan nearest-palette; geometry from SCENE_CLIP). Dead code
  `split_sentences` + `PlayerHooks.sched` deleted. 5 new tests.
- METRIC: v2 **12.0279 → 11.3658** @1689 (judge-reproduced exactly on a
  fresh render; max pair 12.7471 @2062); gains port-wide uniform
  (non-event 11.314 / Event A 11.441 / Event B 12.050); Event A box
  56.8/59.3 → 8.9 (at/below content floor). Suite 227/0. events/meta/audio
  identity intact. Baseline re-frozen 11.3658 (AMENDMENT in
  .taskloom/OBJECTIVE.md).
- OPEN (row-270 blend residual, judge accept-as-open): 17.3 MAD ≈ content
  floor — realized-palette quantization + golden h264/resample tone; a
  raw-RGB paint would break the palette law. Parked.
- BACKLOG (judge): camera-arm 252-based constants (player.rs:603/705,
  dirty.add h:252) pre-date the 250-row law, unexercised by the frozen
  invocation/suite — reconcile when a camera-arm lane next touches
  player.rs.
- NEXT LEVER: the below-band dark well (rows 273-455): golden paints a dark
  well (mean ≈15.8; 12.7 in the empty caption area) vs recomp black (2.0)
  ≈ 5 MAE of the old baseline — largest remaining chunk. Then parked
  threads: atlas face (gated on seg-1bf0 glyph capture), walk stepper
  (awaits golden walk frames).

## Session addendum 2026-10-11 (run 20261011-1630) — theater backdrop law

- DECODED: the below-band well is the game's OWN theater backdrop — MAIN.RF
  Im08 961 (anchor (0,273), 640×72: projector + beam top) + Im08 962
  ((0,344), 640×117: beam + EXIT sign) — painted by the MAIN16 UI layer
  through the engine SetImage slot path (FUN_1020_07bc/083c, loader
  10f0:2a0f, driver FUN_1078_0758). Static across all 3691 golden frames;
  under port content and captions in the recomposite. NOT shell content
  (the well is inside the gFinal canvas; OS owns only the title bar).
- LANDED: player.rs loads 961+962 once in Player::new (mandatory), blits
  unconditionally after the dressed black fill at slot-top-left + anchor
  (blit_masked dest semantics: dest is where the sprite's ANCHOR lands —
  the ticket's literal dest=anchor would have landed 961 at (0,0);
  judge-confirmed the slot law mirrors the actor 2×anchor pattern). 4 new
  tests; index-255 transparent; 962 canvas-clamped at row 455.
- METRIC: v2 **11.3658 → 8.0461** @1689 (median 8.07, max 9.2353 @2062);
  ALL 1689 pairs improved (−3.24…−3.53), 0 worsened; rows 0-272 PNG-exact
  every frame (every changed px was pure black pre-change); captions/
  events/meta/audio byte-identical. Suite 231/0. Baseline re-frozen 8.0461
  (AMENDMENT recorded; ticket-002's ≤8.0 gate was mis-derived from a
  nearest-2x number — judge corrected: in-metric pre band 14.23-15.43 →
  expected ≈7.7-8.1, landed inside; well band at the decode composite
  floor 4.97-6.36, no lawful headroom left).
- PORT BAND is now the dominant residual (≈9.6 in-metric, rows 0-270) —
  per 33j this is capture-chain noise (bt709/tv-range tone, h264
  softening, JPEG margin), not code-addressable; floor-scoping next for
  the certification report.
- NOTE (judge): decode readout 001's sprite data file offsets are 4 bytes
  low (len-word vs data); header values correct, not load-bearing.

## Session addendum 2026-10-11 (run 20261011-1750) — capture floor certified

- VERDICT: FLOOR CERTIFIED — no structural lever remains in the port band or
  anywhere in the video surface. The v2 residual 8.0461 @1689 decomposes
  (frozen chain replicated to 4 decimals on 39/39 sampled frames):
  **46.8% recorder tone curve** (one GLOBAL monotone luma LUT,
  gamma_eff≈1.171, endpoints preserved — NOT bt709/tv-range linear; corrects
  the 33j wording) + **13.7% measured forward capture chain** (2× scale
  round-trip + h264 crf20 + jpeg q94, bracketed crf20→38) + **≈39%
  structure-free remainder** (era-encoder internals; recorder-modeling ban).
- CLEAN SCANS: timing flat (lever ≤0.0004), registration (0,0) optimal in
  all 8 port bands (±1px ≥ +48% MAE), temporal near-constant (motion corr
  −0.013), spatial: no block > mean+2σ after tone removal. Rejected:
  linear tone map (worsens every band), per-channel LUTs (overfit +24.7%).
- CEO RULING: tone curve RATIFIED as capture chain per the 33j convention —
  it is the recorder's treatment of the signal, not the game binary's
  output; modeling it would emulate the 1996 capture pipeline, violating
  the byte-identical-to-the-binary goal. Tone LUT quantified and archived
  (does not enter the render).
- ARTIFACTS: scripts + fits + tone LUT preserved at
  .omc/org/20261011-1750/artifacts/floor/ (104K; chain.py phase1-7,
  tone_fit.json, selfnoise.json, forward_floor.json, lut_full_iso.npy).
- CERTIFICATION STATEMENT (ticket-029 draft): the recomp's bioclass v2
  render matches the golden capture at MAE 8.0461 @1689 (0 pairs >20), which
  equals the certified capture floor: 46.8% recorder tone + 13.7% measured
  capture loss + ≈39% era-encoder remainder; zero code-addressable
  divergence remains in the video surface. All landed laws ASM-grounded and
  judge-verified (clip, pagination, chrome, backdrop; session 12.90 →
  8.0461). Remaining gated threads (atlas face, walk stepper, Δ3 sub-page
  durations, audible TTS) require the QEMU goldencap VM harness to arbitrate
  — capture work, not recomp code.
  (AMENDED 1825: the caption atlas WAS a live structural lever inside the
  caption band — landed, baseline now 7.9396; the floor statement holds for
  everything outside the caption band, and the caption band's own remainder
  is in-band capture floor per the 1825 measurement.)

## Session addendum 2026-10-11 (run 20261011-1825) — caption atlas: Times-14 + golden-carved advances

- FACE IDENTIFIED: golden captions are a Times-class serif at the 14px
  strike (TNR-14 == Apple Times-14 metrics; natural advances match golden
  measured within ~1.2%). Method: 16 caption pages located frame-by-frame
  (atomic render runs), texts pixel-read, glyphs carved at native res
  (yellow-axis alpha unmix + median-stack over ~24-32 identical blits/page,
  medoid-seeded alignment voting). s38's Helvetica-Bold-13-squeezed
  superseded.
- LANDED: hybrid atlas = TNR-14 glyphs under s090 rules (threshold 128,
  band 15, caps top row 1 via shift −2, natural width) + golden-carved
  advances (45 trained chars, ridge LSQ under the renderer centering law;
  untrained chars natural TNR-14 q4). Generator
  tools/font_extract/gen_times14_gadv.py (verbatim, reproducible —
  re-run sha-equal); artifact font-times14-carvedadv.bin == pinned font.bin
  (15214 B, sha 1666b5db…; helv13-s090 preserved alongside). Atlas format +
  adv_q4 contract unchanged.
- METRIC: v2 **8.0461 → 7.9396** @1689 (judge-reproduced exactly);
  15/15 caption pages improve, 0 regressions; changed pixels confined to
  rows 312-324; deep-idle windows byte-identical at tick level; events/
  meta/audio identical. Suite 231/0. Baseline re-frozen 7.9396.
- HONEST YIELD: −0.106 realized vs 1403's −0.5..−0.6 estimate — the
  remainder is in-band capture floor (thin strokes wash out at 250×125;
  floor decomposition 1750 stands).
- KEY TRAPS (for future glyph work): coverage bytes must be 0/255 (renderer
  threshold >128); golden captions start at tick 1 (pages at ticks 1-396
  exist); the engine centers by ink/StringWidth with tight advances
  (per-page advance sum ≈ ink width).
- GIT LINEAGE (for the commit lane): font.bin tracked-M (new bytes);
  font-times14-carvedadv.bin + gen_times14_gadv.py untracked-new —
  `git add -f` decision at freeze; player.rs M is mixed (test repoint +
  pre-existing lane edits). Determinism machine-bound (PIL/FreeType +
  system TNR.ttf): re-run sha+chain gates on any other machine.
- EXECUTOR CUTOVER NOTES (merged): decoded per readout 001-task-face-decode;
  coverage bytes are 0/255 (renderer threshold >128 — 0/1 renders nothing);
  no renderer code change (atlas format + adv_q4 contract unchanged);
  baseline.sh needs no change (reads font.bin); player.rs caption test
  repointed to the deployed atlas.

## Session addendum 2026-10-12 (run golden-caps wave) — demo.hhi verification stood up; flip mechanism dormant

- FLIP BINDING MECHANISM (Δ3): durations.json segments now accept optional
  "flips":[absolute golden ticks]; paginate_segment/Caption::page_at bind
  flip windows when flips.len()==pages+1 (proportional fallback otherwise;
  speak windows + state fires untouched — events byte-identical, proven by
  diff). DATA NOT SHIPPED: binding seg-10 flips [1171,1308,1370] measured
  7.9396 == baseline (per-frame MAEs byte-identical; only 5 tie-break rows
  moved) — the ±4-frame best-match slide makes flip PHASE metric-invisible.
  Δ3 stays OPEN, relabeled *bindable but metric-blind*; one JSON line
  activates it if a phase-sensitive metric (fixed pairing) ever lands.
- DEMO GOLDEN VERIFICATION (first second-play coverage): VM-capture →
  metric pipeline live. Geometry: game window on the 1280×768 1x VM
  desktop; first comparison crop 386,106,886,355 (stage interior 500×249,
  later superseded by the whole-window crop — see DEMO METRIC below);
  vm_manifest.tsv maps each 2fps captured frame → absolute tick from the
  click epoch. goldendiff --vm-manifest mode added (v1/v2 modes regression-
  verified byte-identical vs bioclass.perframe.txt).
- DEMO LUT: durations.json for demo built from the capture (21 caption
  segments, ±0.5s granularity at 2fps); play_hhi gained
  --capture-start-frame/--render-clamp-tick (bioclass defaults 396/1688 —
  bioclass numbers untouched). LUT-timed demo render: 4815 frames,
  19/19 speak ops bound, full text span 0..160.5s.
- DEMO METRIC: mean **39.9026** @180 pairs (median 41.83) under the
  whole-window golden crop 310,60,962,548 (652×488 game window,
  bioclass-v2 chain semantics) on the SHOT-LAW render. Progression:
  73.4078 (stage-interior crop, RED first number) → 48.5777 (whole-window
  crop, old field0→scene bg) → **39.9026** (shot-law render). SHOT LAW
  DECODED (main16_raw.c:18491-92): op-18 field0 = FEATURED-ACTOR selector
  (close-up subject; `[68,0]` = wide shot), NEVER the scene; backdrop
  switches via op-5 SCENE SOUNDS id≥1500 → scene=id−1500 → Im08
  scene×10. Explains demo tick-315 living room (sound 1538→380),
  bioclass 36-vs-35, absent SCNE 68. Old field0→scene derivation deleted
  from player.shot(); play_snd drives set_bg_id behind bg_override
  (bioclass pinned, byte-identical). Residual decomposition: (1)
  close-up/zoom framing channel (the movie's phone close-ups are not
  full-room Im08 backdrops), (2) actor placement within shots, (3)
  pagination phase ±0.5s = LUT granularity. CAPTION CHANNEL FINDING
  REFUTED: the earlier claim "DEMO.HHI draws captions BELOW the stage vs
  BIOCLASS on-stage — per-play caption channel" was a comparison-crop
  artifact: the stage-interior crop mapped the stage onto the whole
  640×455 canvas, leaving golden captions outside while recomp captions
  (canvas rows 278..331) stayed inside. Engine law: NO per-play caption
  channel exists — BOTH plays draw captions in the SAME fixed band below
  the port (demo stage-relative 291..303; bioclass port-relative
  293..305); bioclass's whole-window crop kept them inside on both sides
  (canvas y0=311 match). Renderer deliberately unchanged (evidence crops
  in recomp-demo-hhi-lut/caption-evidence/).
- SUITE 237/0. Bioclass baseline 7.9396 re-frozen twice during the flip
  experiment — byte-identical both times. NEW ASSETS: demo.perframe.txt +
  demo.meta.json baselines; sessions demo-original/ (LUT) +
  recomp-demo-hhi-lut/ (LUT render); docs/golden-capture.md §8.
- DEMO NEXT LEVERS (byte-match order): demo scene BG art mapping (parallel
  lane re-render in flight), the shot law (parallel lane), 30fps demo
  golden (needs guest-audio-free fast capture or editor re-record) to
  refine the LUT. The demo caption-channel lever is DEAD — it was a
  comparison-crop artifact, not an engine divergence; the window-crop
  metric landed (48.5777 @180).

## Session addendum 2026-10-12 (run ledger-push wave) — flip-back law landed; fades decoded; WM_TIMER body corrected

- FLIP-BACK LAW LANDED (FUN_1060_0563 row, row 36): the speech poll chain
  FUN_1018_2150 (kind==1) → FUN_1170_18f9 slot loop → FUN_1170_1b03
  un-mirrors a speaker when its own speech ends — getter
  FUN_1060_05f0(token+0x14)==0 → 0563(token,1) at the own speech start
  (main16_raw.c:33040); getter≠0 && param_4≠0 → 0563(token,0) at the own
  speech end (33045); speech teardown FUN_11a8_085d 0563(+0x9a,0) (35953);
  the fade-out sweep FUN_10f8_064a clears +0x14 scene-wide (18601). The
  old 33e "never resets" verdict modeled the FAMILY channel only.
  Recomp: select_actor_art mirror now keyed on `speaking` (the 0563
  facing window), `has_spoken` demoted to the never-reset post-speech
  family latch (different token channel — 0563 touches facing only);
  bodies 15/16 keep the instrument-derived unconditional mirror
  (initial-facing values stack-garbled at 1060:1c97). player.rs one-line
  law change + docs; player_art.rs: after-para test rewritten to the
  flip-back expectation + new flip-back/re-flip lifecycle test.
- FLIP-BACK A/B: bioclass goldendiff mean **7.9396 → 7.9396** @1689
  pairs, <20: 1689/1689 — byte-identical metric, as predicted: Stella's
  (body 20) speech span ends at tick 1688 = the last rendered tick, so
  no post-speech mirrored frame is visible in-window; Gary/Susan (15/16)
  are the unconditional exceptions. Law kept regardless (ASM truth).
- FADES DECODED, ROWS FLIPPED (FUN_1028_155f/15fe → ported, unwired):
  14fa stamps begin state 0x6e at scene+0x117 and pushes the scene object
  to the engine element at +0x17 (main16_raw.c:9148-9164); 155f = the
  "fade in" scriptmode host call rebuilding speech-wave headers
  0x776f6853/0x444e5553 via vtable DAT_11c0_4f0c+0x4fc (9173-9257);
  15fe = loads the element-container far ptr at scene+0xa/+0xc and calls
  FUN_10f8_064a (9264-9274, caller 15474 passes scene DAT_11c0_4f48/4f4a).
  DRIFT CORRECTED in fade.rs docs: 064a is NOT a full-frame
  present/copy or a Mac FadeToBlack toolbox call — it sweeps the five
  element lists (FUN_10f8_1aab from container+0x17, indices 0..4)
  clearing each element target's +0x14 facing byte (18594-18604): the
  0563 law scene-wide. FadeOutDims "dims" reading refuted (the pair is a
  far pointer; 2×u16 carrier kept, docs corrected). Still unwired — not
  exercised by bioclass/demo (9 hard cuts, luma flat). Ticket-012's
  refuted "palette ramps" premise line corrected with line cites (no
  clut mutation anywhere in seg 1028).
- WM_TIMER ROW CORRECTED (FUN_1098_015b → porting, row 28): the
  callback body is the deferred rect-batch drain + palette-half reload
  (pending count at *param_1+4 with −1 sentinel; 8-byte rect records
  drained 18554-18585; palette halves via FUN_1120_1c90 18586-18610;
  `Too_many_rects_in_one_time_slice` cap 18611). The
  src/engine/window_manager.cpp:133-134 gloss "advances animation
  frames, processes sprite movement" is annotation embellishment —
  movement is the thing-VM (FUN_1020_1412, 33o). clock.rs header doc
  corrected; interval+catch-up modeling (TICK_HZ=30, Real carry) is the
  ported part; body unwired (33n precedent).
- TALK-OVERLAY ROW NOTE CORRECTED (FUN_1188_0e6e, row 35, stays todo):
  "eye overlay frame 0x38 hidden" is NOT literal in FUN_1078_0698/0758 —
  show 0698 = SetImage(vt+0x34) id 1 + token ids at +0x56/+0x58 and
  +0x65/+0x67, +0x3e=1, then FUN_10a0_049a (12483-12508); hide 0758 =
  ids 0x3bb/0x3bc/0x3bd, +0x3e=0, FUN_10a0_04f4 (12515-12540); 0x38 must
  live in the unchecked FUN_10a0_049a/04f4. Six painter pairs
  33741-33767 enumerated in the row.
- FILES: recomp/crates/hwh-host/src/{player.rs,fade.rs,clock.rs},
  tests/player_art.rs, tickets/012-hwh-host-sprites-fades.md (premise
  line), this ledger. SUITE: cargo test -p hwh-host = 97/0 (81 lib +
  13 player_art incl. the new lifecycle test + 3 player_moves).


## Session addendum 2026-10-12 (wave-4 lane GetInstr) — FUN_1148_33a6 asm-recovered as Show::insertTokenGeneral, row flipped to ported

- Row 74 (FUN_1148_33a6, ledger label "get-instruction") recovered by
  disassembling the raw NE bytes — capstone 5.0.7 on
  iso_extract/MAIN16.DLL, ordinal-42 segment at file offset 0x63600, body
  0x33a6-0x3501 ending in a void `retf` — replacing the stack-garbled decomp
  (main16_raw.c:26504 WARNING, body 26506-26689). Contract: nil-token raise
  ("Attempt to insert a nil token in Show::insertTokenGeneral", 11c0:2b06),
  vt+0x34 walk ×3 (token/record/token, obj-only arg, AX discarded), 1796
  predecessor lookup, api+0x90 record fetch (1008:1165, thing+0xa inner, −1,
  idx+1, and-out), record∉{0,token} branch (1190:1be4 + walk + 3b4b where
  pred 1190:1e56 gates api+0x8c via 1008:112f), index −1 → cached
  (scene+0xbb → +0x9a−1) else api+0x58 resolve (1008:0ec1) − 1, 3d8d(−1,−1)
  reset, scene→+0x60→byte +0x14 dirty flag. The prior
  "Bad_instruction_type_in_ActionSe" attribution and the six scout caller
  error strings are Ghidra stack artifacts: the 14 near-call sites push only
  scene/token/index (4 sites verified at 0x3384/0x1a0e/0x1f46/0x28d3), and
  11c0:2cc8 is raised at 1178:0x04ec (a runStage sibling), not by 33a6.
- Port: recomp/crates/hwh-logic/src/dispatch.rs —
  `insert_token_general` over `InsertTokenVt`/`InsertEngine` traits with the
  full asm contract in doc cites; errors const
  ATTEMPT_TO_INSERT_A_NIL_TOKEN (raw-binary string with spaces, NE data base
  0x8C000). SUITE: cargo test --workspace = 158 passed / 0 failed (hwh-logic
  12 = 6 new insert_tests). Residuals: HH16 handler semantics for api
  slots +0x58/+0x8c/+0x90 (1020:013b), vt slot-13 identity (1148:02a2
  disassembles as data, not code pointers), and 1190:1e56/1de1 bodies.

## Session addendum 2026-10-12 (wave-4 lane Compositor) — FUN_1188_0e6e ported as the compositor kind state machine

- TRIGGER LAW (reloc-xref, `tools/xref_0e6e.py`; NE seg table @ file 0xd0,
  entry k → ordinal 0x1000+8*(k-1), target1 1-BASED — calibrated on decomp
  15471-15474 where seg-1098 fixups 0x093f/0x0951/0x0963/0x0973 resolve to
  1148:3502 / 1188:0e6e / 1160:02ca / 1028:15fe exactly): the applier has
  exactly 8 far-call sites, by kind — push 1: 1098:0x0946 (fresh play-open,
  15472), 10e0:0x15f7 + 10e0:0x1638 (each after 1170:1aa7(DAT_11c0_2c8c,
  1/0)); push 2: 1098:0x0c9f + 1098:0x0e6d (restart/resume play-open
  variants), 10e0:0x0f33 (guarded `cmp dword [0x2c8c],0`, teardown
  1170:0a91 first), 11a8:0x0bf6 (speech-start: 1060:0563 mirror @0x0b95 →
  1158:2046 @0x0bef → applier; the 11a8 method applies to a member record
  this+8, the 1098/10e0 sites to the 4f4c singleton); push 3: 10e0:0x136c
  (idle). 10e0/11a8 sites live in Ghidra-unemitted code — kinds read from
  capstone pushes. The 12 painters have no callers outside 0e6e, and
  1178:1d80's callers are exactly the 6 hide painters + the applier, so no
  hidden kind writers exist. Mirror flip path reads the SAME record kind
  (FUN_1018_2150 poll 7754/7761 → 1170_1b03 33038-33045).
* Applier order (main16_raw.c:33733-33768): 1d80 shift (prev +0x16 ←
  +0x14, new kind written; UNCONDITIONAL — 33739, no equality guard) →
  1190_03fc END-batch (33740) → six painter pairs keyed on rec+0x14
  (33741-33764: 1078_08b1/08e1 @+0x18/+0x1a — 08b1 kind≠2→0698 talk
  overlay show, 08e1 kind==2→0758 hide; 1120_1c81/1ccc @+0x1c/+0x1e;
  1018_2790/27c0 @+0x20/+0x22 — 2790 kind==3→1c8c lobby hint, 27c0 kind
  1|2; 10e0_0951/0a51 @+0x28/+0x2a; 1170_0a60/0b88 @+0x2c/+0x2e;
  11a8_0c38/0c60 @+0x30/+0x32 — 0c60 kind==3→085d speech teardown) →
  prev==1 → FUN_1148_3502 narrator erase (33765-33767) → FUN_1138_1f09
  (33768). Kind branches decoded: 1→FUN_10d0_1a68+FUN_1008_0a43
  (7934-7938); 2→FUN_1078_0758 (12570-12574); ≠3→FUN_1118_0788 ×2
  (18156-18160); ==3→FUN_11a8_085d (35986-35990).
* Port: recomp/crates/hwh-host/src/player.rs — `CompositorKind`
  {Narrator=1, CharacterSpeech=2, Idle=3} + `CompositorState{kind, prev}`
  on Player; `apply_compositor_kind` replicates the 0e6e order with line
  cites (shift always; prev==1 erase leg and 1f09 are logged events only —
  the recomp caption is replaced wholesale per speak op, and 3502 erases
  the unmodeled narrator token 4f50); `set_speak_state` tail routes
  apply(CharacterSpeech) AFTER its speaking/0563 actor loop (engine order
  11a8:0b95→0bfe); `speak_stop` applies nothing — no end-of-speech 0e6e
  site exists in the reloc table (teardown = 2150 poll + 085d, per-token).
  select_actor_art and all render math untouched by construction.
* A/B (frozen procedure, scratch dirs — baselines untouched): bioclass
  `target/gd-compositor-bioclass` mean **7.9396 @1689 pairs**, <20:
  1689/1689 — perframe data lines byte-identical to
  golden/baselines/bioclass.perframe.txt; demo
  `target/gd-compositor-demo` (--capture-start-frame 0
  --render-clamp-tick 8490, 19/19 speak ops bound, 4815 frames) mean
  **37.5645 @180 pairs, skipped 7** — full perframe file byte-identical to
  golden/baselines/demo.perframe.txt. Trace sanity: 19 compositor_apply
  events in demo, 4 in bioclass; 0 narrator_erase legs (kind 1 never
  fires in these plays), 19 unconditional 1f09 legs.
* SUITE: cargo test --workspace = 248 passed / 0 failed (+4 compositor
  unit tests: 1d80 shift, 33765 erase gate, speech-onset ordering,
  speak_stop no-op).
* FILES: recomp/crates/hwh-host/src/player.rs, recomp/PROGRESS.md (row 35
  + this addendum), tools/xref_0e6e.py (uncommitted scratch evidence tool).
* RESIDUALS: renderer-side painter interiors (FUN_10a0_049a/04f4), slot
  art-path fields +0x49/+0x56/+0x65, the unpainted 7th slot pair
  +0x24/+0x26, 1120/10e0/1170/11a8 sprite families, 1018_1c8c/1eb6
  lobby-hint/text-layer internals, and recomp entry points for the
  play-open (1098:0946) / 10e0 theater / idle handlers — all behind the
  public apply_compositor_kind hook, zero visible-output impact.

## 2026-10-12 (wave 5, lane OpTiming) — pump-law op timing: stage ops fire at
the speech completion; demo mean 37.5645 → 34.94

* THE LAW (decomp `FUN_1158_02ea` pump, main16_raw.c:27984-28825): per-tick
  flush of the job list → token select → envelope → classify → executor drain;
  a SPEECH token blocks its LUT window (dur>0, ≠0x12) until the done-poll
  (+0x7f); the tokens that follow a para's speech in stream order therefore
  execute at its speech completion. The stage channel (op-18 Shot, op-9
  Title) is the visible consequence: it releases at the para's last
  caption-page end. Shots are NOT in the 02ea arm table {4→+0x04, 0x13→+0x0e,
  2→+0x18, {3,0xf,0x10}→+0x22, 0xe→+0x2c} — they ride the narrator/envelope
  channel (this+0x48; 0x12 never arms), so they never wait in pending slots;
  op-2/op-4 keep the 33e armed-slot path (`measured_fire_page`, untouched).
  Ops preceding all speech (the act-0 pre-Speak para: opening shot/sound/
  title) execute at the first speech's start, before the advance. Sounds,
  poses/moves and unmeasured state ops stay at the dispatch tick — the frozen
  bioclass contract (its only shot/title is the tick-0 fallback pre-Speak
  para; frames byte-identical, re-verified by re-render + suite).
* IMPLEMENTATION (play_hhi.rs, golden path only): `dispatch_actions` gains a
  `deferred: Option<&mut Vec<Command>>` seam — Shot/Title append to it in
  stream order and `apply_action` runs them after the page-end advance (the
  walk position = the speech completion tick). `apply_action`/`stage_op_defers`
  extracted; fallback path + first-para rule pass `None`. events.jsonl schema
  key-set identical (verified); ticks legitimately move. Fallback path and
  33e unchanged. New test `demo_stage_ops_fire_at_the_speech_window_end`
  pins the law end-to-end over the real demo stream + click-anchored LUT
  (paginated window ends: P1 1035, P11 2913).
* op-18 field0 = SCENE key (baseline note's +24 law), demo 1:1 against the 8
  VM backdrop changes: 14→380 living, 11→350 bath, 12→360 arcade, 68→clear
  (SCNE 92 absent), 20→440 school. Chunk-0 op-18 sequence: 563→14, 988→11,
  1236→12, 1510→11, 1712→14, 1830→11, 1943→14, 2106→68, 2192→20.
* PREDICTED vs VM (fires are the rendered event ticks; VM = contact-sheet
  measured onsets): 563/598/611→315 (VM ≤315 via bg override, unchanged);
  988→1035 VM 1035 EXACT (was 1095); 1236→1455 VM ~1455 EXACT (was 1470);
  1510→1938 VM 2025 (Δ-87); 1712→2115 VM 2445 (Δ-330); 1830→2235 VM 2715
  (Δ-480); 1943→2460 VM 2865 (Δ-405); 2106+2145+2192→2913 VM 3135/3135/3242
  (Δ-222/-222/-329; the two school shots still co-fire — see residual).
* RESIDUAL (open, not a fudge): the mid-play gaps between our window-end
  fires and the VM cuts grow through the play (+87…+480) and the P11 trio
  (clear, school title, school shot) co-fires at 2913 where the VM spreads
  clear/title @3135 and school @3242 (title holds ~107 ticks). The LUT's
  caption windows are CLICK-anchored (user read-time baked into segment
  ends), so no per-para function of the LUT can recover the engine's drain
  points; the 02ea slot-drain/executor detail (28502-28795) with the 24f1
  done-masks is the next decode target. LUT seg-11/12 binding is ALSO off by
  construction (school title `<<9 2>>` never shows in the caption band — it
  draws on the stage during the VM's black window; seg-11 [2580..2715] is P11
  caption page 1, seg-12 [2715..2910] merges P11 page 2 + the P12 blank
  show) — binding is out of this lane; alignment self-corrects from seg-13.
* RENDER + METRICS (frozen invocation, `target/demo-oplaw`, 4815 frames,
  19/19 speak bound, 0 unbound): goldendiff --vm-manifest demo-vm-capture,
  crop 310,60,962,548, cache warm: pairs 180, **mean 34.94** (was 37.5645),
  median 34.20 (was 34.35), <20: 0/180, skipped 7. Windows: bath1
  34.07 (was 43.76), arcade 38.54 (was 44.74), school tail-68 27.23 (was
  27.28), black rows @3135/3180 45.69 (unchanged, n=2). Mid-play bath/living
  windows absorb the early fires (40.5/38.6/52.6/40.7).
* SUITE: cargo test --workspace = 0 failed (13 play_hhi tests incl. the new
  law test; 33e/pagination/binding tests untouched and green).
* FILES: recomp/crates/hwh-app/src/bin/play_hhi.rs (op-scheduling region +
  tests), recomp/PROGRESS.md (this addendum only).

## 2026-10-12 (wave 5, lane EyeOverlay) — FUN_10a0_049a/04f4 decoded; "eye overlay frame 0x38" pronounced folklore; notes-only

* DECODE (main16_raw.c unless cited): talk-overlay show FUN_1078_0698
  (12483-12508) = SetImage(vt+0x34) id 1 ×3 (coords +0x56/+0x58, +0x65/+0x67)
  + FUN_10a0_049a(token+0x18) + 0x3e=1; hide FUN_1078_0758 (12515-12540) =
  ids 0x3bb/0x3bc/0x3bd + FUN_10a0_04f4 + 0x3e=0. The 049a/04f4 interiors
  (16156-16219 / 16223-16242) are STATIC sprite show/hide on the +0x18
  overlay (far-sprite handle +0x19/+0x1b, shown-flag +0x1d, pos +8/+0xa):
  show = vt+0x19c(1020:28cb) + vt+0x1a0(1020:28ad) (handlers Ghidra-unemitted)
  + FUN_1108_05b9 → FUN_1008_0ab9 (6259-6286) = SetImage(spr+4/+6, LITERAL 1)
  + +0x210(1080:17bb) on aux ids spr+0x10/+0x12; hide = FUN_1108_05fe →
  FUN_1008_0a43 (6227-6255) = SetImage(spr+8 stored id) + +0x20c(1080:1762)
  + FUN_10a0_035f (16136-16152) vt+0x19c(...,0x393,...). API-table entries
  resolved from the FUN_1078_036d builder (hh16_raw.c:14741+; byte = 2×index,
  anchored 0x7bc@+0x34 SetImage / 0xbf6@+0x74 SetThingSync, PROGRESS row 34):
  +0x19c→1020:28cb, +0x1a0→1020:28ad, +0x20c→1080:1762, +0x210→1080:17bb.
* VERDICT on 0x38: pure folklore. The main16 0x38 sweep finds only stack
  slots (−0x38), struct fields, the table offset DAT_11c0_4f10+0x38 (6347 =
  SetImageAndMoveBy, row 34), and the selector-family ADDRESS FUN_1060_0381;
  nearest REAL image ids are 0x386/0x387/0x3aa token art in FUN_1018_0f2b
  (7011, 7131-7136). No id-0x38 cel/frame exists in any show/hide/talk path.
* EYE-CEL MECHANISM: none animated. Face/eye/mouth overlays are BINARY,
  event-driven swaps (talk id 1 ↔ idle 0x3bb/3bc/3bd or stored spr+8) fired
  at compositor-kind flips (1078 narrator face object) and token visibility/
  talk latching (1120_0ac8/0bec 20857-20935: static 049a on token+0x49/+0x6f,
  latch +0x9d). The 1060 selector family 0381/040f/046c/04f1 (11976-12116)
  picks among THREE stored ids (obj+0xe/+0x10/+0x12) by visible +8 / talk +9 /
  facing +0x14 at enter/repaint (32531/32564/32571/35928) — binary, never
  per-frame. No per-frame eye animation exists anywhere in MAIN16.
* MAP → recomp: nothing to port. The golden bioclass window matched without
  this machinery because (a) the painters belong to the 1078 narrator
  close-up object and the 1120 token show/talk lifecycle — event-driven, and
  the recomp has no narrator-face object (arms logged, wave-4 addendum);
  (b) the stage-actor speech pixels ride talk_family/pose art
  (select_actor_art) — the only per-actor art channel the engine flips during
  speech; (c) inside a speech span the +0x49/+0x6f eye/mouth overlays flip
  ZERO times (049a latches once at talk start; its sprite id never changes
  mid-speech). Notes-only per lane decision: row 35 note settled, row 62
  (FUN_1018_0f2b) enriched with the decode.
* SUITE: cargo test --workspace = 0 failed (lane changed PROGRESS.md only;
  player.rs untouched by construction).
* FILES: recomp/PROGRESS.md (row 35 note + row 62 note + this addendum).

## 2026-10-12 (wave 6, lane Jumptable) — 10f0:02c4 "jumptable" decoded as the 7-entry
per-type resource-cache dispatch; SCNE trailer pronounced unread by runtime; notes-only

* RAW-RECON METHOD: MAIN16 seg 31 (sel 0x10f0, file 0x4ba00, len 0xeb3)
  disassembled with capstone CS_MODE_16; Ghidra's "Could not recover
  jumptable at 0x10f002c4" (main16_raw.c:18434) resolved from raw bytes:
  the "jumptable" is a COMPARE CHAIN, not an address table — 0x2a9 sets
  cx=7, bx=0x38d, compares cs:[bx] dwords against the param fourcc
  stepping bx+4; on match 0x2c0 does add cx,cx; add bx,cx; jmp
  cs:[bx+0xe] into 7 near-offset words @0x3a9..0x3b6. Key table
  @10f0:038d (dwords LE): ROLE SCNE POSE ACTN EXPR ACTR HBBY; arms
  02fa/02f0/02e6/02d2/02dc/02c8/0304 load DGROUP slots via 66a1 moffs:
  ROLE [0x507c], SCNE [0x5078], POSE [0x5074], ACTN [0x506c],
  EXPR [0x5070], ACTR [0x5068], HBBY [0x5080].
* SEMANTICS of FUN_10f0_025c (body 0x260..0x3bb): acquire a resource
  from the script registry object DAT_11c0_4f0c (installed by
  _SCRIPTMAIN; HH16 caller FUN_10b0_0373, hh16_raw.c:25091) via lcall
  es:[bx+0x4a8] with (fourcc, p2..p6); alloc a 4-byte cell
  (0x1000:0x4106), store the returned far ptr; if the fourcc is one of
  the 7 known types, lcall 0x1020:0x95b = List::append(list, ptr) —
  list object vtable@+0, count(u32)@+4, data ptr@+8, cap@+0xc, 4-byte
  entries (row 53 already uses 095b as pose-list insert). Unknown
  fourccs ('Im08' 0x38306d49) skip the append: registry call only. The
  7 arms are per-type CACHED-RESOURCE lists, not parsers: no file I/O,
  no record-body reads behind the jumptable.
* SLOT LIFECYCLE: FUN_10f0_999 (0x999..0xc92) at init allocs seven
  0x10-byte list objects (push 0x10; lcall 0x1000:0x4106; register via
  0x1068:0x02d3) and stores them into the 7 slots (mov [0x506a+4n],dx;
  mov [0x5068+4n],ax @0x9ed..0xb82) — slots never null at runtime.
  FUN_10f0_5fd (0x5fd..0x999) flushes all 7: per slot virtual vtable+4
  call, FUN_1068_02d3(list, ptr, 0) accumulated into DGROUP:0x10, then
  vtable+0 call with mode 3; seven direct far calls to 0x10f0:0e8b
  (fixups @src 0x8bd..0x911) close it. FUN_10f0_c92 (0xc92..0xde4) is
  the boot preload: FUN_10f0_025c('SCNE',9,9,0,0,9) then alternating
  FUN_10f0_04c1(Im08 ids 0x23/0xb/0x1c/0x2a/0x1d/0x35, DGROUP name
  strings 0x2180/0x2188/0x2190/0x2198) and FUN_10f0_025c('snd ',ids
  0x5ff/0x610/0x611/0x61e,...). DGROUP:0x5084 (just past the 7 slots)
  is a separate global set by a 1120 context-setter (mov [0x5084],param
  @1120:03cc; registry method +0x50) — not an 8th type slot.
* SCNE TRAILER VERDICT (parked [A,X,A,Y] law, A=306/0x132 except SCNE
  62=320/0x140, Y=500/0x1f4): NOT READ BY THE RUNTIME. Byte-level:
  'SCNE' (53 43 4e 45) exists as immediate in exactly 5 sites, ALL in
  MAIN16 — key table 10f0:0391; preload call 10f0:04e7 in FUN_10f0_04c5
  (decomp 18491); boot preload 10f0:0ca2 in FUN_10f0_c92; the 10b8:032f
  type-directory builder (writes 'SCNE' into obj+0x12 element 2);
  ResProxy's packed table 10c0:0b6c. HH16.EXE, UNLOCK.EXE and
  UNMAIN16.DLL contain ZERO 'SCNE' immediates. The SCNE dispatch arm
  does acquire+append only (above); preloads only call the acquire;
  both builders write fourccs, never read record bytes. Dwords 0x132/
  0x140/0x1f4: MAIN16 0 hits; HH16/UNLOCK x1/x2/x1 isolated byte
  coincidences with no SCNE anywhere in those files. Verdict: the SCNE
  body (name/long blocks AND the [A,X,A,Y] trailer) is editor-side
  data; playback treats SCNE as an opaque acquired resource (cache +
  existence). Closes the parked claim in shot.rs header ("per-type
  loaders behind the unrecovered jumptable" = the cache layer decoded
  here; no parse exists beyond it).
* TYPE DIRECTORY (new, 10b8:02c0..0x460): a builder writes 12 fourccs
  into obj+0x12 elements: 0 ACTR, 1 AMBT (ambience table), 2 SCNE,
  [3 hole], 4 'VOX ', 5 ROLE, 6 HBBY, 7 ACTN, 8 POSE, 9 MOOD, 10 EXPR,
  11 'Im08', 12 'snd ' — new store types AMBT / 'VOX ' / MOOD recorded
  for the editor resource shell; ResProxy::load's 13-entry table
  (row 51, 10c0:0b6c) is a separate dispatch over the overlapping set.
* FIXUP LAW (extends wave-4 GetInstr segment-tail note): per-segment NE
  fixups live in the inter-segment ALIGNMENT GAP: seg 31 gap
  0x4c8b3..0x4cc00 starts with count word 109, then 8-byte records
  {type,flags,src:2,tseg:2,toff:2}; type 3 = far pointer, src =
  call-site+1. Resolved: dispatch helper 0x360→0x1020:0x95b, error
  0x29a→0x1190:0x6a4, alloc 0x26a→0x1000:0x4106, slot registers
  0x9d2..→0x1068:0x02d3 — byte-consistent with main16_raw.c names.
* MAP → recomp: nothing to port (notes-only). The cache/registry layer
  has no golden-capture surface (demo.hhi scripts acquire via script
  ops, already ported); row 51 remains deferred. FUN_10f0_025c/04c1/
  5fd/999/c92/0e8b and the 10b8 builder are documented here only.
* SUITE: cargo test --workspace = 0 failed (lane changed PROGRESS.md
  only; no Rust source touched by construction).
* FILES: recomp/PROGRESS.md (row 51 note + this addendum).

## 2026-10-12 (wave 7, lane raw-binary-recon) — AMBT/'VOX '/MOOD census + disposition;
the 13th directory type is 'sndF'; all three census types are editor-side/store-only, no rows

* METHOD: corpus via the Mac resource-map walker (type list @map+24, ref
  lists rel to type list, 3-byte BE data offsets — same layout as
  hollywood-asset-dumper/src/rsrc.rs); runtime via capstone CS_MODE_16
  over raw NE bytes (seg table @0xd0, per-segment relocs in the
  inter-segment gap) + fixup sweep, the wave-6/6-Jumptable method.
  Scratch: tools/census_ambt_vox_mood.py.
* CORPUS CENSUS: 'AMBT' 1 resource (MAIN.RF id 0, name '', body = single
  00 byte — an empty placeholder). 'VOX ' 26 (MAIN.RF ids 0-25, names =
  voice presets "female 1".."weird 4"; bodies 130-152 bytes holding
  MacinTalk voice names — Victoria/Kathy/Brenda/mtk2/mtk3/gala — plus
  sv_PERS_FEMALE and u16be numeric fields; per-field layout NOT
  trivially evident, not invented here). MOOD 20 (MAIN.RF ids 1-20,
  names happy..wistful). Absent from every other RF fork.
* MOOD RECORD LAW (trivially evident from all 20 bodies): { u16be
  nameFieldLen (= 2 + len(name) + NUL pad, total 4-aligned), NUL-padded
  name, u16be id, u16be 0000 }. For ids 1-17 the id field equals the
  resource id; 18 'content'→4, 19 'reflective'→6, 20 'wistful'→14 —
  pointers at 'cool'/'shy'/'bored', i.e. the last three moods are
  aliases of earlier ones (interpretation flagged; raw bytes above).
* 13TH DIRECTORY TYPE = 'sndF'. The 10b8 builder's documented range
  (02c0..0x460) stopped one store short: @10b8:0475 it writes 0x46646e73
  ('sndF') into element 14, then `inc dword ss:[0x10]` and retf @048c.
  True store set: 13 fourccs into 16 element slots — 0 ACTR, 1 AMBT,
  2 SCNE, [3 SKIPPED — `push 4` directly follows the SCNE store, no
  element-3 code exists], 4 'VOX ', 5 ROLE, 6 HBBY, 7 ACTN, 8 POSE,
  9 MOOD, 0xa EXPR, 0xb 'Im08', 0xc 'snd ', [13 SKIPPED], 0xe 'sndF';
  element 0xf never written. The destructor @048d loops di<0x10 over
  obj+6, confirming a 16-slot array with holes {3,13,15}.
* sndF CORPUS: 28 resources — MAIN.RF 14 + ACTORS1.RF 14 — sound-family
  catalogs: { pstring category ("Animals", "Bells and Alarms", ...,
  "Weather"), u16be entry count, then { pstring sound name, u16be snd id }
  entries } ("biting food"→0x191, "bus drives by", "arrow hit", ...).
  Editor sound-picker index data.
* RUNTIME CENSUS (immediates): AMBT/VOX /MOOD — MAIN16.DLL only, exactly
  2 sites each: the 10b8 directory builder (10b8:030a/0350/03f5) and the
  10c0 ResProxy table (10c0:0b84/0b5c/0b64). HH16.EXE, UNLOCK.EXE,
  UNMAIN16.DLL: ZERO hits (matches the wave-6 SCNE law). None of the
  three appears in seg 10f0 — NOT in the 7-entry cache key table, NOT in
  the FUN_10f0_c92 boot preload (which now measures 0xc92..~0xe8b, past
  the wave-6 0xde4 endpoint; block 0xdd0-0xe7d keeps acquiring snd /
  Im08/ROLE/HBBY and ONE 'sndF' @0e42 via FUN_10f0_025c — registry
  acquire only, no cache list, like Im08).
* RESPROXY TABLE CORRECTED (row 51): the dispatch is a cx=0xc compare
  chain (10c0:069e `mov cx,12; mov bx,0xb5c; cmp cs:[bx],fourcc`) over
  TWELVE 4-byte fourccs @10c0:0b5c (VOX  snd  MOOD ROLE SCNE POSE sndF
  ACTN EXPR ACTR AMBT HBBY — directory minus Im08), then
  `add cx,cx; add bx,cx; jmp cs:[bx+0x18]` into handler words @10c0:0b8c
  (12 entries, 0xffff @0ba4 unreachable sentinel — "13-entry" and the
  0xb6c base in row 51 were the SCNE slot mid-table). Handlers alloc
  fixed-size proxy objects: VOX 0xb2, snd 0x1e, MOOD 0x22, ROLE 0x42,
  SCNE 0x46, POSE 0x20, sndF 0x40, ACTN 0x3f, EXPR 0x28, ACTR 0x60,
  AMBT 0x22, HBBY 0x42; no-match → 0xa29 error path ("Bad proxy type").
* SHELL LAYER: ResProxy::load FUN_10c0_0667 has exactly ONE intra-DLL
  caller (fixup @10b8:07db): FUN_10b8_07a5 = shell get-or-load
  (FUN_10b8_0575 finds a loaded proxy by id in shell obj+6, else
  constructs via FUN_10c0_0331 with the fourcc read from the obj+0x12
  directory slot, then loads). Seven typed accessors wrap it on the
  global shell DAT_11c0_4f44 (stored by seg-10b0 init @10b0:05b8/07e5):
  ACTR←FUN_1068_0dfc(0), SCNE←FUN_1178_105f(2), 'VOX '←FUN_1180_0f9c(4),
  ROLE←FUN_1100_0af5(5), HBBY←FUN_1088_1d63(6), MOOD←FUN_10e8_1c73(9),
  snd←FUN_1168_0cb3(0xc). NO accessor exists for AMBT(1), Im08(0xb) or
  sndF(0xe) — no FUN_10b8_07a5 call site passes those elements, so
  AMBT/sndF proxies are never constructed by any MAIN16 code path.
* MOOD/VOX consumers: GetMood is called by FUN_1018_2259/FUN_1018_23d0
  (seg 1018; 23d0 drives the pose-list family FUN_10d0_1968/18b2, rows
  53/54) and GetVox via FUN_1058_025c under FUN_1028_0498 (preload loop)
  — all vtable-reachable shell-proxy paths, none exercised by the
  golden capture, none ported.
* DISPOSITIONS:
  - AMBT: store-only. Directory slot + 34-byte proxy + dispatch row
    exist, but zero accessors → never constructed, body never read; the
    corpus body is one 00 byte. Not playback-relevant. No row.
  - 'VOX ': editor-side. Voice-preset table (persona → MacinTalk voice)
    behind the editor voice picker via the deferred ResProxy shell
    (row 51); recomp speech is hwh-tts/espeak and consumes nothing from
    VOX (zero references in recomp crates). Not playback-relevant. No row.
  - MOOD: editor-side names/aliases for the mood picker; playback op-2
    carries the mood NUMBER (1-based pose-list index, state_ops.rs) and
    selects art through ACTN lists — the MOOD resource bytes are never
    consulted on the ported path (golden parity holds without them).
    The seg-1018 GetMood/pose-list proxy path above is dormant in the
    recomp's scope. Not playback-relevant. No row.
  - 'sndF' (13th type): editor-side catalog (sound picker categories),
    boot-acquired ONCE through FUN_10f0_025c as an opaque registry
    resource (same class as SCNE: acquired, never parsed by playback).
    Not playback-relevant. No row.
* MAP → recomp: nothing to port (notes-only). No ledger rows added —
  none of the four types proved playback-relevant; the denominator is
  unchanged. Corrections to existing notes are recorded here only
  (row 51: table base 0xb5c, 12 entries + sentinel, not 13 @0xb6c;
  wave-6 addendum: the directory holds 13 fourccs, not 12 — element 14
  'sndF' @10b8:0475 sits past the documented 0x460 cutoff — and the
  boot preload extends to ~0xe8b, acquiring sndF once).
* SUITE: cargo test --workspace = 0 failed (lane changed PROGRESS.md +
  tools/census_ambt_vox_mood.py only; no Rust source touched).
* FILES: recomp/PROGRESS.md (this addendum), tools/census_ambt_vox_mood.py.

## 2026-10-12 (wave 7, lane SlotDrain) — 02ea slot-drain + executor-drain decode; docs reconciled, no code change;

* SCOPE: decode the remaining FUN_1158_02ea detail — slot-drain body
  (decomp/main16_raw.c:28502-28687) + executor drain (:28725-28795),
  then reconcile against hwh-logic (jobs.rs/state_ops.rs/dispatcher.rs)
  and player.rs PendingStateOp paths.
* SLOT RECORD (asm-verified: capstone on iso_extract/MAIN16.DLL seg
  1160 @ file 0x6f000 — ne_tool.py, seg map 1158→44→0x69600,
  1160→45→0x6f000, 1198→52→0x80400): one record per thing in the
  scene+0x18 container (GetAt at the thing's index; thing list
  scene+8, counts scene+0xc / scene+0x1c — drain iterates things with
  the record-count bound: positional mirror, recomp keys by char_id
  instead). Layout: +0 armed kind (long), +4 armed token (long),
  +8 finish-pending byte, +9 fresh-this-tick byte.
* PRIMITIVES (:31955-32037 + asm 0x324/0x389/0x3d1):
  1160:0324 arm = if slot.kind≠kind && !slot.+9 { kind/token write,
  +8:=1, FUN_1160_047c scene+0x88 kind accumulator (0 or equal →
  kind; 0x12 pair → −2; else −1) } ; +9:=1 unconditional.
  1160:0389 stale-cancel = if !+9 && kind≠0 { kind:=0, token:=0,
  +8:=1 } — the decomp-typed `+8:=1` is REAL asm, not typing noise:
  stale arms are invalidated, never fire their old token.
  1160:03d1 fire = if +8 { FUN_1158_10a0(scene, slot far, slot+4
  token, kind, thing idx); if kind==0 → 047c; GetAt(scene+8, idx) →
  1160:0536 } ; +8:=0, +9:=0 — kind/token dwords persist.
  FUN_1158_10a0 (:29132) = null-slot path runs the per-thing kind
  cleanup (1198:15da), else runs the armed token via 1198:14e7; both
  decrement the ds:0x10 alloc counter.
* DRAIN LAWS: slot drain 28502-28687 (bound scene+0x1c re-read per
  iter :28506, GetAt scene+8 :28511, gate thing+0x17 :28520) runs
  0389 then the kind chain per thing; a thing gated OFF (+0x17==0) is
  skipped WITHOUT touching its slots, so +9 survives and the armed op
  fires on revival — a latent divergence from player.rs
  fire-at-fire_tick (fix lives in player.rs, out of lane; unmeasurable
  on golden plays since a measured fire_tick implies the actor was
  present). Fire-once: 03d1 clears +8/+9 after firing; recomp
  retain(>tick) matches.
* EXECUTOR SHAPE: flush :28099-28114 = head vt[1](scene+0x6e, sel)
  once when FUN_1138_0bf1(scene) (= scene+0x72≠0, :22050 — not a
  count walk); drain :28725-28795 = fixed-point poll: 10b8_0ec1
  4-arg peek → head vt[1] = kind jump-table dispatcher (1198:0833
  STOP-class / 11a0:0349 START-class, wave-3 vtable readout) →
  1020_0aa1 pop → 11b0_030b account into ds:0x10 → popped vt[0](3)
  = 1198:1662 dtor family → loop re-polls, so ops posted by a
  dispatched body drain the SAME tick.
* CORRECTIONS: (1) row 75's "executor 1198:1662" mislabeled the
  popped job's DESTRUCTOR as the drain dispatcher — the dispatcher is
  the head's vt[1]; 1662 is one of five same-shape dtor bodies (wave-3
  readout). (2) The brief's "done-mask +0x8c interplay" premise is
  false for this range: 02ea:28745's frame −0x8c is a stack slot
  holding the peeked head's far segment; no 0x8c field read in
  28502-28687/28725-28795 — done-mask +0x8c stays 24f1-apply-pass-only
  (row 79 clause added). (3) state_ops.rs doc conflated the scene+0x18
  container with per-kind "scene+4/scene+0x18" targets — all kinds arm
  through the scene+0x18 container's per-thing records (kind-2 →
  record+0x18, kind-4 → record+0x04).
* VERDICT: model already faithful — jobs.rs `armed_slot()` matches
  the arm chain AND drain offsets exactly; PendingStateOp fire-once
  matches 03d1; jobs.rs unwired executor model consistent with the
  decoded shape. No behavioral code change → no A/B required.
* SUITE: cargo test --workspace (from recomp/) = 0 failed, 253 passed
  (doc-comment-only Rust edits; pre-existing `unused variable: raw`
  warning in hwh-logic lib tests unchanged).
* FILES: recomp/crates/hwh-logic/src/state_ops.rs (PendingStateOp doc:
  container/record precision + drain cites), recomp/crates/hwh-logic/src/jobs.rs
  (module doc: drain call shape; armed_slot doc: durable decomp cites),
  recomp/PROGRESS.md (rows FUN_1158_02ea / FUN_1158_24f1 + this
  addendum).

## 2026-10-12 (wave 8, lane LedgerSweep) — 5-row ledger sweep: dialog rows re-scoped to UI shell; FUN_1018_0f2b caller + art ids pinned, stays todo;

* SCOPE: honesty sweep of five ledger rows — FUN_1018_0f2b (row 62,
  token enter/exit maintenance, wave-5-decoded but todo) and the four
  dialog rows FUN_1080_1150/2633/08af/111f (rows 82-85, hwh-app todo) —
  deciding ported vs todo vs deferred per row from recomp reality.
* METHOD: hwh-app inventory (src/main.rs = `println!("hwh-app
  scaffold")` + bin/play_hhi.rs; workspace-wide grep for
  dialog/registration/AboutBox/VoiceSelect/CharacterSelect = only
  hwh-logic/src/registration.rs algorithm code); tickets/024-027 read
  (ALL task checkboxes unchecked; 026/027 depend on 024/025);
  player.rs visibility/shot re-read (boolean flags, no art
  maintenance); decomp 6881-7240 re-read; reloc+xref scan
  (/tmp/hh/w8/xref_0f2b.py, NE relocation tables per
  tools/xref_0e6e.py layout) + capstone 16-bit disasm of seg 1188;
  Im08 902/903/938 PackBits census + SVG renders
  (/tmp/hh/w8/dump_token_art3.py) with layout per
  tools/census_ambt_vox_mood.py.
* ROW FINDINGS:
  ** Rows 82-85 → deferred (UI shell). No window/dialog/widget surface
  exists anywhere in recomp/crates (hwh-app = scaffold; tickets 024
  settings window, 025 dialog manager, 026 select dialogs, 027
  registration UI all not started; 026/027 gate on 024/025). Matches
  the 33t precedent (rows 24/26/27: window class/WndProc/message pump
  → `deferred (Win16 shell; ...)` after the fabricated hwh-host
  scaffolds were deleted). Row 82 note separates the MATCHED keygen
  algorithm (hwh_logic::registration, frozen, canonical vector +
  table checksum + oracle tests) from the DlgProc plumbing this row
  actually names; rows 83/84 cross-reference the matched laws they
  feed (FUN_11a0_047d voiceType→channel row 81; FUN_1170_2010 cast
  law row 37).
  ** Row 62 stays todo, gap now sharply evidenced. Caller pinned:
  1018:0f2b is far-called from the seg-1188 compositor dispatcher
  (unnamed fn at 1188:0x141c; capstone: obj-table far @bp+6, event
  far @bp+a, index @bp+e; pushes entry +0x20/+0x22 far ptr + event +
  index = 0f2b's 5-word arg frame) at MAIN16 file 0x7be93 (seg off
  0x1493) — the wave-5 "zero xrefs" note is superseded (decomp
  xrefs are still empty; the caller lives in undiscovered seg-1188
  code). DAT_11c0_4f4c = the object passed to FUN_1188_0e6e (decomp
  15472) → its +0x14 kind (row-35 compositor kinds, 1=narrator)
  gates the exit art 0x3aa vs 0x387. Art ids RESOLVED: 0x386=Im08
  902, 0x387=903, 0x3aa=938 (MAIN.RF) are 628x48 (938: 631x48)
  dense full-width chrome strips (3.4-4.8% blank; 902 three-panel
  variant, 903 five-panel variant with star + arrow icons) — the
  enter/exit swap is enormously pixel-visible WHERE IT FIRES.
  Golden-path proof it does not fire in the measured windows:
  bioclass is byte-identical to its baseline (7.9396, 1689 pairs)
  under the whole-window crop (the strip would sit inside it) while
  the recomp never draws these ids, and demo's residual 31.5918
  (181 pairs) names only sub-page marquee blanks + stage-art
  (movie-vs-Im08) — no change-point signature. Behavior is NOT
  modeled (visibility/shot = booleans; no +0xf9/+0xfa latches, no
  art-id maintenance, no face-slot resets) and the port surface is
  hwh-host::player — out of the wave-8 lane, wave-7 SlotDrain
  precedent (player.rs-resident fix, notes-only, unmeasurable on
  golden plays as captured).
* VERDICT: no behavioral code change → no A/B runs, no test churn.
  Rows 82-85 re-scoped todo → deferred (UI shell) per 33t. Row 62
  stays todo with decode intact + caller pinned + art ids resolved +
  missing evidence named (the VM state where the strip swap is
  visible, e.g. theater idle / between plays, and the 1188:141c
  caller's own trigger condition).
* SUITE: cargo test --workspace NOT run by this lane (PROGRESS.md-only
  edits; wave-5 precedent). Last measured: 0 failed / 253 passed
  (wave-7 SlotDrain, 2026-10-12). A/B baselines cited as evidence,
  not re-run: bioclass 7.9396 byte-identical (1689 pairs), demo
  31.5918 (181 pairs, wave-7 LUT re-bind).
* FILES: recomp/PROGRESS.md (rows 62 / 82 / 83 / 84 / 85 + this
  addendum). Scratch (not committed): /tmp/hh/w8/{xref_0f2b.py,
  dump_token_art3.py, im902.svg, im903.svg, im938.svg}.

## 2026-10-12 (wave 8, lane EditorApplier) — editor-recorder op codes matched to the playback applier; 24f1 dispatch = je-chain, no jump table

* TRIGGER: rows FUN_1148_24cb/27d6/2b64/2dee were todo on "playback applier
  still unlocated (vtable dispatch)" (row 73, 2026-10-09). This lane decoded
  the applier from raw bytes and matched every recorded op code to it.
* NE FIXUP PAIRING RULE (method, reusable): a segment's NE fixup block is
  `WORD count` then count×8-byte records read `<HHHH` = (A, loc, src, tseg);
  loc 2=OFF / 3=POI(far) / 5=LOB; src = the operand byte position
  (seg-relative, low byte of the operand); tseg = 1-based NE segment index
  (target para = 0x1000 + 8*(idx−1)). The record's OWN A is the NEXT
  record's true toff: true fixup k = (toff = A[k+1], loc/src/tseg from k) —
  the file stores toffs shifted one record down the descending-src stream.
  Verified on seg 44 (block @ file 0x6DA5A, count 610): 40/45 body far
  calls hit the Borland smart prologue `b8 ff ff 45 55` (5-BYTE compare)
  when paired with the next record's A; the 5 misses are library entries
  with other prologues that still match decomp names (FUN_1000_4106,
  FUN_11b0_0000, FUN_11b0_030b). Sample: records @0x6e572
  (0x039f,3,0x2544,24) + next A=0x0ec1 → lcall @24f1:0x2543 = 10b8:0ec1;
  likewise 0x2528 = 1138:0bf1, 0x254d = 1198:039f, 0x25e1 = 1008:0ef8,
  0x25f7 = 1148:3d8d.
* APPLY DISPATCH = JE-CHAIN, NOT A LOST JUMP TABLE: the decomp's garbled
  24f1 body (main16_raw.c ~29506-30143, "jump table lost" / unreachable
  case stubs) is three sequential list passes, decoded from capstone disasm
  of 1158:0x24f1-0x2a1c (iso_extract/MAIN16.DLL, seg 44 @ file 0x69600):
  prologue → FUN_1138_0bf1(scene) gate (scene+0x72; fail → pump @0x2a00) →
  pass 1: head FUN_10b8_0ec1 + kind FUN_1198_039f (job+0x10) + done
  FUN_1198_03bf (job+0x14) + scene+0xbb / scene+0x7f gates; apply body =
  FUN_1198_03db (build pose into [bp−0x34]/[bp−0x30]) →
  FUN_1008_0ef8(pose, scene+0x68, scene+0x66) → FUN_1148_3d8d → RemoveAt
  FUN_1020_0aa1 + head vt[1]/vt[0](3) self-delete + `or dword
  es:[bx+0x8c],kind` (@0x263a) + FUN_11b0_030b alloc accounting into
  ds:0x10; pass 2 selects kind==1 (`cmp eax,1` @0x26f6, test bit0), pass 3
  kind==2 (`cmp eax,2` @0x2898, test bit1); tail calls pump FUN_1158_2daa
  (rel call @0x2a08). The 0xe/0x16/0x1e/0x2e→6/0x16/0x26 frame constants
  are Borland try cookies (identical pattern inside the recorders), NOT op
  codes.
* RECORDER OPCODE MAP (decomp bodies read end-to-end):
  - FUN_1148_24cb → op 2: {scene far, 2, bool(FUN_10e8_16b2==0), movement
    long (FUN_1000_402a), pose long (FUN_1058_071c), 1} → FUN_1148_1829
    (25635-25799).
  - FUN_1148_2b64 → op 4: {scene far, 4, bool(FUN_10d0_0c6a==0), longA,
    longB (both FUN_1000_402a), 1} → FUN_1148_1829 (25962-26232); runs the
    animation inline via FUN_1008_1165({4, count−1, scene+0x66/0x68}) with
    the per-instruction vtable at job+0x48, and drives FUN_1148_27d6 with
    bool=(FUN_1058_11df==2).
  - FUN_1148_2dee → op 19 (0x13): {19, bool(FUN_1090_10cc==0), longA,
    longB, 1} → FUN_1148_1829 (26234-26416); header format `%2hd%2hd%2hd%s`
    (11c0:2dfb) = opcode + 2 short args + free text.
  - FUN_1148_27d6 → records via FUN_10a8_081e DIRECTLY, not the funnel:
    gate FUN_1148_133e → FUN_1120_152a/FUN_1120_1472 (nil flag +0xc picks)
    → FUN_1000_402a long → job {(nil-flag<<8)|long-lo, long,
    farptr(FUN_1120 result), long} → FUN_10a8_081e, 14 bytes, ds:0x10 −0xe
    (25801-25960).
  - FUN_1148_1829 funnel (24681+): param_3==0 → FUN_1148_1b16, else
    FUN_1148_196e (recording path); both free the job via vt[0] and account
    FUN_11b0_030b into the long at ds:0x10.
* ROUND-TRIP VERDICT (recomp): every recorded op number re-enters playback
  through ported code — hwh-hhi parse.rs (match opcode: 2/4/19 →
  Mood/Facing/Action commands, Command + free-text model) → hwh-logic
  dispatcher.rs (op2/op4 gate→arm_state_op, op19 immediate) + state_ops.rs
  (per-kind armed record slots incl. 0x13→+0x0e) + jobs.rs JobKind model of
  the MAIN16 executor kind table verbatim (MAIN16 file 0x81cbc: 2→1110:176c,
  3→1806, 4→17b9, 0x13→1869) + hwh-host::speech::apply_passes = the 24f1
  apply pass itself (row 79, ported). No handler is missing → no dispatch.rs
  change; the four rows flip to matched.
* LABEL DIVERGENCE (documented, other lanes' files): hwh-hhi parse reads
  1=Pose/2=Mood/4=Facing while the MAIN16 kind table (jobs.rs) reads
  2=Pose/4=Mood; play_hhi.rs maps op2→Mood/op4→Facing per the parse reading.
  Numeric dispatch identical, semantic labels disagree — left as-is
  (parse.rs / play_hhi.rs owned elsewhere).
* SUITE: cargo test --workspace (from recomp/) = 0 failed, 253 passed
  (9 doc-test suites at 0 + 11 unit suites; pre-existing warnings only).
* FILES: recomp/PROGRESS.md (rows FUN_1148_24cb/27d6/2b64/2dee + this
  addendum). Scratch (not committed): /tmp/hwh24.py, /tmp/hwh24_24f1.txt
  (24f1 capstone disasm).

## 2026-10-12 (wave 9, lane InitOrder) — boot/init order decoded: ctor tables are CRT-only

* TRIGGER: rows FUN_1138_0363 + FUN_1000_011e were todo on "init order matters
  (priority ctor tables)". Both resolved from raw asm (capstone CS_MODE_16 over
  HH16.exe) + a full NE relocation decode. No startup.rs: the tables carry ZERO
  engine init (details below), so a walker module would be a 33v-style scaffold;
  hwh-host::startup stays deleted, lib.rs/main.rs untouched.
* BOOT LAW (entry @ seg1:0x0000, file 0xa00; Ghidra's `entry @ 1000:0000`):
  1. FUN_1138_0363(0) — EH/typeinfo registry (row 22), pre-INITTASK.
  2. INITTASK (lcall @0x1b, ax≠0 gate → fail path 0x10f); INITTASK regs stored:
     ES→[0x38], BX→[0x3e], SI→[0x3c], DI→[0x3a] (cmdshow), DX→[0x40] (hInstance).
  3. BSS clear DGROUP 0x4eb6..0x8ed2 = 0x401c bytes (asm 0x42-0x4f).
  4. WAITEVENT(); INITAPP(name) (decomp 76-78); [0xb8]≠0 → msgbox + fail 0x10f.
  5. DOS ver (int 21h ah=30) → [0x42]; GETWINFLAGS → [0x32]=8 if f&1, [0x36]=1 if
     f&0x400, [0x34]=(f&0xe)>>1 then +1 if (v&4)==0 && v≠0.
  6. INIT WALK FUN_1000_011e: es:=ds, si=0x4e68, di=0x4e98 (asm 0xba-0xc4).
  7. WinMain = FUN_1110_05be([0x40],[0x3e],[0x38],[0x3c],[0x3a]) (lcall @0xdb).
  8. [0x49]==0 → FUN_1000_4a0c(ret) = __exit core FUN_1000_498b(ret,0,0): flush
     1000_4fb4, module-usage/reentry latch [0x4c3e], atexit-stack drain (count
     [0x4c30]), FAR-CALL FUN_1000_00f2 = the walk block itself (es:=ds, si=0x4e98,
     di=0x4eb6, call 0x162; entry tail 0xf2-0x103, retf-terminated), terminator
     thunks [0x4c32]/[0x4c36]/[0x4c3a] (all = seg1:0x4986), FUN_1000_0106 → int
     21h ah=4Ch. [0x49]≠0 → FUN_1000_4a21(ret,0,1) (flush only) then the same
     00f2 block, retf. Either way the EXIT TABLE runs exactly once.
* RELOC DECODE (needed for the far entries): NE @0x250, DGROUP = segment 43
  (file 0x70400, len 0x8ed2, 144 relocs @file 0x792d2). Record = 8 bytes
  (flags H, src-off H, tgt-seg H, tgt-off H) at count+2, stride 8; src-off
  points at the call operand, not the opcode. Ghidra base law 0x1000+8·(seg−1).
* INIT TABLE DGROUP:0x4e68..0x4e98 (8×6B {kind, prio, ptr}), ascending, strict
  `<`, table-order ties → run order + dispositions (E# = table order):
  | order | entry | prio | target | disposition |
  | 1 | E5 @4e80 | 0x00 | 1000:3ebe far | CRT (seg1 RTL; worker 40f2, global far-ptr 0x8e2c/2e) |
  | 2 | E4 @4e7a | 0x01 | 1000:3df0 near | CRT — WIN87EM.DLL: LoadLibrary "WIN87EM"@0x4ba8 gated [0x47]==1 (file value 1), thunks seg4:0x5f/seg7:0x1; result →[0x4bb0] |
  | 3 | E3 @4e74 | 0x02 | 1000:1d02 near | CRT — stdio FILE table: 20-byte recs @0x41c2, fd=0xff@rec+4, [0x45ac] word array, streams 5.._nfile−1, _nfile=0x32@0x45aa |
  | 4 | E8 @4e92 | 0x09 | 1000:4aee far | CRT — `_setargv0`: alloc 0x51 via 4598→4614(size,0,[0x45]), 'Out of memory in _setargv0'@0x4c64 on failure, ptr →[0x4c60/62] |
  | 5 | E7 @4e8c | 0x14 | 1000:4120 far | CRT — alloc 0x40 via 4598 → [0x8e30/32] (no decompiled reader) |
  | 6 | E1 @4e68 | 0x20 | seg8:0x1484 far | APP static — ds:=ss, stkchk 1000:41cb(0), DGROUP:0x572e=0 |
  | 7 | E2 @4e6e | 0x20 | seg14:0x65c7 far | APP static — ds:=ss, stkchk, DGROUP:0x6144..0x6158 = −10000 ×6 (i32) |
  | 8 | E6 @4e86 | 0x20 | 1000:3f3c far | CRT — seg40 EH: lcall 3cdd(−1,−1); 'Out of memory'@0x4bb8 guard path |
* EXIT TABLE DGROUP:0x4e98..0x4eb6 (5×6B; ends exactly at BSS start 0x4eb6),
  descending via FUN_1000_0162 (`<=` keeps LAST max) → order + dispositions:
  | order | entry | prio | target | disposition |
  | 1 | I3 @4ea4 | 0x20 | 1000:3f95 far | CRT — seg40 EH release: far ptr from 3cb6, dword refcount−− at [ptr], lcall 0x778 |
  | 2 | I4 @4eaa | 0x14 | 1000:4134 far | CRT — free [0x8e30/32] if set (decomp 4719-4722), pairs E7 |
  | 3 | I5 @4eb0 | 0x02 | 1000:4b29 far | CRT — free [0x4c60/62], pairs E8 |
  | 4 | I1 @4e98 | 0x02 | 1000:1da0 near | CRT — per-FILE flags&4 → close 1000_292c + free buffer [0x41ca/cc], zero rec, pairs E3 |
  | 5 | I2 @4e9e | 0x01 | 1000:3dd7 near | CRT — seg7:0x1(bx=2); FreeLibrary [0x4bb0] if [0x47], pairs E4 |
* VERDICT (both rows → no-op): 13/13 table targets = Borland CRT (stdio,
  WIN87EM math, _setargv0 argv buffer, 2 heap scratch allocs, seg40 EH pair,
  stack-probe stubs) + 2 app static writes (E1/E2; their DGROUP readers are not
  in the 1266-function decompiled set [INFERENCE: consumed by non-decompiled
  seg8/seg14 code]). Engine-visible state at WinMain is unaffected by walk
  order beyond CRT self-consistency — every engine init (palette, api table
  FUN_1078_036d, layers FUN_1020_10c9, render) runs inside WinMain
  FUN_1110_05be, already tracked by its own rows. Native recomp init order is
  therefore byte-equivalent for engine state; the CRT-only walk is not ported.
  FUN_1138_0363's old note discharged (EH registry, not a ctor table).
* FILES: recomp/PROGRESS.md (rows FUN_1138_0363 + FUN_1000_011e + this
  addendum). Scratch (not committed): scripts/ne_init_tables.py superseded by
  inline python (reloc layout (flags,soff,tseg,toff) at rl+2, stride 8).
* SUITE: cargo test --workspace (recomp/) = 0 failed, 253 passed (20 suites,
  incl. 9 doc-test suites at 0; pre-existing `unused variable: raw` warning
  only). No code path touched — ledger-only wave.

## 2026-10-12 (wave 10, lane PortingSweep) — 9 porting rows verified: 4 flipped matched, 3 rescoped deferred, 2 confirmed porting

* TRIGGER: all nine `porting` rows in the main table audited against the raw decomp
  (decomp/ = truth) and the landed recomp surface. Ledger-only wave — no code
  changed; every verdict cites decomp law + recomp implementation.
* FLIPPED matched (4): FUN_10f0_1651 (row 30 — GPort copy-bits wrapper 1651→15fc→14fb,
  semantics land in FUN_10f0_3e52 = the matched row-31 law, scaled variant
  FUN_1118_0c32; recomp blit_masked + final-Frame present, exercised by every
  goldendiff run), FUN_1018_1429 (row 60 — the 1403 "true glyph source" gate
  satisfied by run 20261011-1825: font-times14-carvedadv.bin == pinned font.bin,
  15214 B, sha 1666b5db…, metric 8.0461→7.9396, 15/15 pages improved; GDI config
  chain superseded by the atlas by design), FUN_1148_196e (row 68 —
  editor-record-side proven: funnel FUN_1148_1829's only callers are the four
  editor recorders 25612/25789/26222/26389; recorded-op text round-trips through
  the ported parse per wave-8; insert funnel ported dispatch.rs:240
  insert_token_general; stale item hwh_logic::tokens → hwh_logic::dispatch),
  FUN_1148_1b16 (row 69 — op-18 byte-exact vs both corpora in shot.rs tests +
  shot_scene=feature+24 VM-proven ×5; ctor body 24916-25215 is record-side only;
  SubString end-exclusive law 25061-25062 cited in tokens.rs docs).
* RESCOPED deferred (3): FUN_1030_0ed2 (row 25 RELABELED — body 8585-8601 is a
  3-line seg-1068 text-rope offset getter, callee FUN_1068_138a 11712-11747 =
  recursive left-subtree walk; the "double-buffer init / gFinal+gDressed" gloss
  (src/engine/window_manager.cpp:79-81) is cover-doc embellishment, refuted like
  its WM_TIMER gloss; seg-1068 disposition per 33r rows 45-50), FUN_1018_0ded
  (row 63 — pose/verb MENU builder 6743-6848 with ZERO decomp callers; wave-7
  dormant finding confirmed; cast law already matched via FUN_1170_2010 33v),
  FUN_1008_0ef8 (row 64 — forwarder re-verified 6424-6437; entire behavior =
  thing+0x34=−2 walk effect owned by the deferred stepper; row-52 precedent).
* CONFIRMED porting (2): FUN_1098_015b (row 28 — body re-read 18534-18616, decode
  confirmed verbatim: −1 sentinel @+4, rect drain 18559-18585, palette halves
  FUN_1120_1c90 @18589 w/ 0x100 cap, reload 18597-18610, cap string 18611; cadence
  ported in clock.rs, callback body Win16-shell-owned), FUN_1060_0563 (row 36 —
  select_actor_art re-read: speaking-keyed mirror + 15/16 initial facing +
  pre-mirrored-twin law all landed; remaining item only the initial-facing SOURCE,
  instrument-derived, decomp stack-garbled 1060:1c97).
* TRACKING ROW: the mirror tracking row (FUN_1060_0563 facing) note updated to
  match row 36.
* HEADER COUNTS stale until the closing gate recomputes. Wave-10 deltas: matched
  17→21 (+30/60/68/69), deferred 16→19 (+25/63/64), porting 9→2 (28/36 remain).
* FILES: recomp/PROGRESS.md (rows FUN_1030_0ed2, FUN_1098_015b, FUN_10f0_1651,
  FUN_1060_0563, FUN_1018_1429, FUN_1018_0ded, FUN_1008_0ef8, FUN_1148_196e,
  FUN_1148_1b16, mirror tracking row + this addendum). No code touched.

## 2026-10-12 (wave 10, lane IdleCapture) — 0f2b chrome-strip swap never manifests in the theater: caption well is static 961/962 furniture

* TRIGGER: FUN_1018_0f2b (actor enter/exit token maintenance; pinned caller
  FUN_1018_1188 @0x141c) swaps Im08 chrome strips on enter/exit — 902
  (three-panel) / 903 (five-panel star+arrow) for kind≠1, 938 for kind==1
  (958..962 free). Wave-8 proved the golden path statically; this wave asked
  the VM which strip is VISIBLE in the caption well (desktop rows ~356..542)
  in theater idle, during play, and post-play.
* METHOD: reused the wave-10 VM (pid 19296, ~20 h up, -snapshot; display-sleep
  woke by mouse wiggle — no relaunch). Quit the leftover game (sendkey
  meta_l-q), fresh-launched from the folder window, hit a NEW law: the Theater
  button NO-OPS with no play loaded (two verified clicks on the "Untitled"
  editor) — loaded DEMO.HHI via sendkey meta_l-o + dialog clicks (550,195)/
  (760,283), THEN Theater (897,204) = step12 precedent. Captured 62 frames
  @2 fps, one mon.sock client, absolute next-due pacing: idle f00001-12
  (byte-identical, 0.0), play click epoch 1791848794.538 (orch6 300 ms press,
  cursor parked (450,526) per step13), playing f00021-54, post-play f00055-62.
* VERDICT — strip swap NOT visible in any captured theater state:
  - Theater idle: well = Im08 961 (640x72 @canvas y273, wedge+EXIT) ABOVE
    Im08 962 (640x117 @canvas y344, projector+beam) — re-rendered from
    MAIN.RF PackBits (wave-8 layout). NO light-gray 628x48 chrome strip
    (f00001-band-idle-2x.png).
  - Playing: SAME furniture; only change is yellow caption ink
    (RGB≈206,211,147) over the beam, present f00042..f00054
    (click+13.5..20.1 s; f00044-band-playing-caption-2x.png). No swap on
    play ENTER.
  - Post-play: the play ended naturally (a stop-click attempt hung 150 s —
    drive3.goto cannot converge while a play hides the cursor sprite; no
    click was delivered). Theater idle restored byte-identical (window
    mean|d| 0.08 vs pre-play; f00062-band-postplay-2x.png). Exit-moment
    coverage: yesterday's demo-vm-capture f00186..f00188 end-hold frames —
    same furniture, no strip.
  - Editor bonus sighting: the fresh-launch editor's Character/Narrator row
    IS a three-panel chrome strip structurally matching 902 (label panels +
    star cell + wide panel, no arrows; editor-character-narrator-strip-2x.png
    vs Im08 902/903/938 renders). Structural ID only — art-id equality not
    proven from pixels.
  - CONCLUSION: if 0f2b's enter/exit SetImage fires at all in these states,
    its target is invisible — consistent with wave-8's read that the strips
    dress the narrator-face object (kind==1 → 938/903), which never appears
    in the theater well. The theater's visible chrome is 961/962 furniture
    in ALL states; the 902-family lives in the editor UI.
* FILES: golden/macos9/sessions/theater-idle-capture/ (frames/f00001..00062
  .jpg, timestamps.tsv (rebuilt from PPM mtimes after a capturer rerun
  truncated it — "w"-mode trap; click epoch preserved in play_click.tsv),
  play_click.tsv, meta.txt (flow, timeline, incidents), band-evidence/ 4
  PNGs), recomp/docs/golden-capture.md §8 theater-idle subsection, this
  addendum. No code touched.
* SUITE: cargo test --workspace = 0 failed, 253 passed (13 non-empty suites
  + 9 empty doc suites; pre-existing `unused variable: raw` warning only).

## 2026-10-12 (wave 11, lane CorpusSmoke) — user-corpus smoke (5 plays): version-100 layout, ops 8/12/14, per-act cue re-walk divergence

* CORPUS: `example hhi/` — 005.hhi 3318B, Brndead.hhi 3470B, hippie.hhi 2698B,
  jjfood.hhi 4079B, philned.hhi 12193B. hhi-reader parse: 5/5 exit 0, zero
  cast-slot/range violations, well-formed sentinels. 005 is version-110
  demo-derived (13-char demo cast, `Chunk: 0` + CRLF layout, header carries
  replayed `<<9 …>>`/`<<18 68 …>>`/`<<7 6>>` fragments in the 128-byte
  header-line junk); the other four are version-100 writer output.

* PARSE/RENDER TABLE (render = play_hhi with the frozen flags minus the bg
  and lut pins: `--fps 30 --font golden/macos9/sessions/original-bioclass/
  font/font.bin --capture-start-frame 0 --render-clamp-tick 20000`;
  heuristic timing, 0 LUT binds as expected):
  ~ 005:     hdr 110, cast 13, 1 act, 75 chunk ops {1:2 2:10 3:3 4:7 5:7
    7:26 9:2 15:2 16:1 17:5 18:7 19:3}, unknown 0, titles 2, sounds 7
    (960×3 1014×2 515 509), shots 7, speech 25, exit 0, 926 ticks/frames.
  ~ Brndead: hdr 100, cast 11, 1 act, 99 ops {1:5 2:18 3:6 4:20 5:8 7:30
    8:1 12:7 13:1 15:1 16:2}, unknown 12×7+8×1, sounds 8 distinct, shots 0,
    speech 25, exit 0, 892 ticks/frames.
  ~ hippie:  hdr 100, cast 11, 1 act, 71 ops {1:5 2:12 3:14 4:15 5:4 7:16
    8:1 12:4}, unknown 12×3+8×1, sounds 4, shots 0, speech 16, exit 0,
    622 ticks/frames.
  ~ jjfood:  hdr 100, cast 11, 1 act, 128 ops {1:13 2:16 3:10 4:23 5:6 7:38
    8:1 12:17 15:3 16:1}, unknown 12×17+8×1, sounds 6, shots 0, speech 25,
    exit 0, 933 ticks/frames.
  ~ philned: hdr 100, cast 12 compiled (hdr says 11; `Char: 1 1 Ned` sits at
    raw 1403 BETWEEN Map@1201 and Chunk@1436; `Char: 4 4 Phil` duplicated at
    raw 226 and 262, costume 51 vs 5 — last wins), 2 acts, 402 ops {1:10
    2:95 3:24 4:44 5:35 7:123 8:1 12:60 13:1 14:6 15:3}, unknown 12×60+
    14×6+8×1, sounds 35, shots 0, speech 40 (37 act-0 + 3 act-1), exit 0,
    1447 ticks/frames.

* ANOMALY 1 — version-100 Chunk-line layout vs hwh_hhi::parse (report-only;
  guard fix out of lane): the four 100-plays ride the body on the SAME line
  as the chunk header (`Chunk: 0 <<  8 26  1 Braindead\sin\sthe\sO.R.\0 …`),
  so the strict `decode(rest).trim().parse::<i32>()` at parse.rs:183-186
  fails "bad Chunk index" and play_hhi panics exit 101: philned normalized
  byte 1421 (raw `Chunk:` at 1436), Brndead 487 (raw 499), hippie 486 (raw
  498), jjfood 489 (raw 501). The 110-plays (demo, bioclass, 005) break the
  line after `Chunk: 0 `. Smoke workaround: length-preserving normalized
  copies under recomp/target/user-corpus-smoke/normalized/ (the single
  space after `Chunk: 0` → LF; every raw Map offset stays exact) — all four
  then render exit 0. The original engine is a linear scanf scan and reads
  these files fine, so the corpus is a valid parse-guard arbitration set.

* ANOMALY 2 — op 8 (1 per version-100 play; absent from demo/bioclass/005):
  compound title + staging `<< 8 <a> <b> <Title\0> <count> (slot x y)×count
  >>` — Brndead `<< 8 26  1 Braindead\sin\sthe\sO.R.\0  2  9 120  34  4 317
  46 >>` (slots 9@(120,34), 4@(317,46)), hippie `8 19 1 … 2 1 299 40 3 58
  48`, jjfood `8 17 0 J.J.\sOxnard,\sFood\sInspector\0 2 8 379 13 7 -67 56`
  (negative offstage x −67), philned `8 11 1 Phil\sand\sNed's…\0 2 4 72 88
  1 213 65`. The version-100 analog of op-9 with two embedded position
  records where op-9 carries style/text/align only.

* ANOMALY 3 — op 12 (88 hits corpus-wide; ZERO in demo/bioclass): pairs
  (slot, state) with state ∈ {1,2} per character — philned slot 4 →
  {1:21, 2:19}, slot 1 → {1:9, 2:9}; jjfood slot 8 → {1:5, 2:4}. A per-char
  two-state toggle (enter/exit or facing-ish) — decode candidate.

* ANOMALY 4 — op 14 (philned only, 6×): `<< 14 1 0 >>` / `<< 14 1 1 >>` ×3
  each — the first corpus fade in/out candidates (0/1 polarity).

* ANOMALY 5 — philned structure nothing in the samples shows: 2 Map sections
  (raw 495, 1201); type-2 act regions OUT OF FILE ORDER — Map@495 names
  `<<1434 3959 0 2>>` (the post-Chunk act) while Map@1201 names `<<493 706
  0 2>>` (a 706-byte act body sitting BETWEEN the maps with no `Chunk:`
  header at all); plus the late Ned Char line and duplicate Phil slot.
  Header lines are exactly 128 bytes in ALL 5 files, and the post-field-9
  junk is NOT the 0xF1 fill documented in HHI_FORMAT.md §1 (that holds only
  for the two samples): 005 replays command fragments, Brndead/philned carry
  Map-slot fragments, hippie binary junk + play text, jjfood noise bytes.

* RENDER FACTS: 0 MISSING sounds corpus-wide (every op-5 id resolves in
  iso_extract); 0 panics after normalization. The scene-sound backdrop law
  never fires: every corpus op-5 id is < 1500 (sfx band) and only 005 has
  op-18 — the four version-100 plays render their whole timeline on the
  palette background. 005's one backdrop cut: feature 13 + 24 = SCNE 37 →
  Im08 370 (the +24 law, tick 0); its features 68→SCNE 92 and 67→SCNE 91
  are absent → stage cleared ×6 (legal per the shot law).

* DIVERGENCE EXPOSED (candidate, report-only): compile_act
  (hwh-logic/src/tokens.rs:167-171) walks the cues of ALL chunks for EVERY
  type-2 region, so philned's two regions each re-walk the same 126-cue
  stream: 124 paras per act and the whole op stream DISPATCHES TWICE
  (events: mood 190 = 95×2, face 88 = 44×2, move 48 = 24×2, sound 70 =
  35×2, unknown-op 134 = 67×2; act-1 is the same paras re-walked textless,
  104 ticks of re-dispatch). Speech binding also drops dense-handoff paras
  corpus-wide (op-7 cues → speech records: 005 27→25, Brndead 30→25,
  hippie 16→16, jjfood 38→25, philned 124→37+3) because locate_text's
  16-byte probe misses the version-100 interleave, where the engine binds
  by stream SubString (FUN_1158_24f1). Neither fires on demo/bioclass's
  one-chunk-per-act shape — only this corpus can arbitrate.

* GOLDEN-CAPTURE CANDIDATES (ranked): 1) 005.hhi — renders from ORIGINAL
  bytes, only corpus op-18/op-9/op-17 source, demo-cast overlap, cheapest
  capture (926 ticks); 2) philned.hhi — only op-14 fade source, 60× op-12,
  35 sounds, 2-act: a capture instantly arbitrates the per-act cue re-walk;
  3) Brndead.hhi — op-8 + op-12 pairs + 8 sounds, 892 ticks; 4) jjfood.hhi —
  densest op-12 (17) and the negative offstage op-8 record; 5) hippie.hhi —
  smallest, least new coverage.

* FILES: recomp/target/user-corpus-smoke/ (parse-*.txt ×5, render-*.log ×5,
  normalized/{Brndead,hippie,jjfood,philned}.hhi, per-play
  {005,Brndead,hippie,jjfood,philned}/frames/ + audio.wav + events.jsonl +
  meta.toml), this addendum. No source, baseline, golden, or header-row
  changes.

* SUITE: cargo test --workspace = 0 failed, 253 passed (22 suites; tree
  untouched beyond target/ artifacts and this addendum).

## 2026-10-12 (wave 11, lane LedgerFinal) — 0f2b verdict settled (deferred); 19-row deferred audit all confirmed; porting-2 resolved (015b stays porting, 0563 flipped matched via the 1c97 asm pass)

Ledger-only pass; no code touched. Header counts above are STALE after this pass
(todo 1→0, deferred 19→20, porting 2→1, matched 19→20) — the closing gate recomputes.

* 0F2B (row 62) → deferred. Evidence: (a) wave-10 IdleCapture 62 frames — furniture
  static idle/play/post-play (recorded in the addendum above); (b) NEW enter/exit
  band check (/tmp/hh/w11/well_check.py): caption-well band (rows 356..390 +
  411..541, ink excluded) vs idle base — theater-idle-capture f17..25 & f53..62:
  only the parked cursor's click-ring + caption ink; post-play upper band 0.00
  (byte-identical restore); demo-vm-capture f1..14: the click frame is session
  f00002 (orig 9..27 byte-identical ≈9s stability), delta = press ring only +
  marquee-blank micro-diffs (upper ≤1.1 / max 22). Enter bracketed 0.56s
  post-click (f20@794.5 → f21@795.1); exit byte-identical (f54→f55 + demo
  f00186..188). 2fps bound stated in the row: a sub-0.5s play-open transient is
  not frame-excludable but structurally implausible (the strip persists once Set;
  per-frame recomposite keeps painted chrome — exactly how 961/962 persist).
* DEFERRED AUDIT (19 rows) — all CONFIRMED, none todo-in-disguise:
  24 FUN_1030_0be4 Win16 window-class shell (33t; hwh-host::window deleted as
  fabricated scaffold); 25 FUN_1030_0ed2 text piece-tree getter, editor path
  (wave-10 relabel); 26 FUN_1030_1378 WndProc shell (33t); 27 FUN_1098_1fa3 pump
  shell (33t; cadence law already landed in clock.rs); 45-50 FUN_1068_
  0290/0ea7/2499/3cdd/4e4e seg-1068 text rope, editor-only (33r; row 49's bogus
  "op 15 payload" claim already dropped); 51 FUN_10c0_0667 ResProxy editor
  resource shell (33v + wave-6/7 slot-drain: editor-only callers); 52
  FUN_10c0_134c + 64 FUN_1008_0ef8 walk-stepper pair — genuine shared deferral,
  unblock = a golden capture with a VISIBLE walk (demo walk-in disproven
  on-screen in DEMO.HHI; bioclass-vm-capture between-scene walking named as the
  material) — the unblock is named in the ledger, so confirmed, not flagged;
  63 FUN_1018_0ded player menu builder, dormant in headless chrome-less recomp
  (wave-10); 82-85 FUN_1080_1150/2633/08af/111f dialog UI shells whose LAW halves
  are already matched (keygen in hwh_logic::registration, FUN_11a0_047d voice
  law, FUN_1170_2010 cast law) (wave-8); 86-87 FUN_10b0_0321/0373 UNLOCK.EXE
  shell seams (33t; hwh-host::dispatch deleted as fabricated wrapper).
* PORTING-2 (wave-10 PortingSweep leftovers): 28 FUN_1098_015b STAYS porting —
  body is Win16 timer/WndProc surface (rect-batch drain, palette halves
  FUN_1120_1c90, `Too_many_rects_in_one_time_slice`); unblock = a Win16 shell
  timer surface, out of headless scope; cadence law already landed (clock.rs
  TICK_HZ=30). 36 FUN_1060_0563 FLIPPED porting → matched — initial-facing
  source RECOVERED (/tmp/hh/w11/disasm_1c97.py + /tmp/hh/w11/resolve_fixups.py;
  NE seg 47 @ file 0x72800, wave-7 anchors OK): 1170:1c97 (old "1060:1c97" =
  garble) is 56 clean insns returning the BOOLEAN "slot's cast-DB record ∈
  opening token's +0x54 actor refs": FUN_1170_203d near-scans *(cast+8/0xa)+8
  elements for +0x17 == key FUN_1170_2010 (row 37); FUN_1148_1db5(*(cast+8/0xa),
  0L) → token; FUN_1020_0b5b(elem, token+0x54) != −1 → 1. Fixup resolution:
  0x1ca4 → 0x1000:0x4106 = Borland __stkchk probe (the decomp's first-call
  garble; the real 203d = near call @0x1cb8), 0x1cd2 → 0x1150:0x1db5, 0x1cff →
  0x1020:0x0b5b; zero fixups target 1170:0x1c97 ⇒ sole caller FUN_1170_1e55
  (cast setup, member-present gate), evaluated once per slot at play-open and
  fed straight to 0563 (decomp 33261-33263). Recomp constant 15/16 = corpus
  projection of the membership law, byte-identical on every captured state;
  general-form divergence (opening cast without 15/16 onstage) has no captured
  surface — documented, row-37 measured-column standing. Tracking row updated.
* FILES: recomp/PROGRESS.md only (rows 36/62/101 + this addendum). Suite state
  stands (wave-10: cargo test --workspace = 0 failed, 253 passed) — no code
  changed.

## 2026-10-12 (wave 12, lane FadeWire) — op-14 transition channel wired headless

* WIRING: hwh-host::fade gained `fade_level_at(fires, tick, ramp_ticks) -> f32`
  (pure level law; symmetric linear ramp, out falls 1−k/15, in rises k/15;
  same-tick fires → last fire wins; outside any window → 1.0). play_hhi op-14
  handling: decode accepts ONLY `Unknown{opcode:14, args:[1,0]|[1,1]}` (sel!=1,
  dir outside {0,1}, wrong arity → existing unknown-op log); dispatch drives
  TransitionPlayer::fade_out(640,455)/fade_in, records (tick, dir) fires, and a
  frame pass applies `fade_level_at` through a 256-entry nearest-palette blend
  LUT before PNG write — pass skipped entirely when fires is empty.
* CONTRACT: armed slot (scene+0x2c, main16_raw.c:28353-28382) collapses to the
  dispatch tick in the headless fallback — no write-drain seam exists (same
  contract as op-2/op-4 no-pages, slice 33e). FADE_RAMP_TICKS=15 (0.5 s @30
  tps) is policy, not decode: the op carries no duration and the original
  transition was host-paced outside modeled code.
* EVIDENCE: philned.hhi (only op-14 corpus surface) → 483 frames, 1447 ticks,
  exactly 6 fade events (3 out + 3 in; credit-roll textless paragraphs collapse
  to one tick — last-fire-wins correct); unknown-op count 128→122 (the 6 op-14s
  reclassified); luma ramp verified per-frame: tick 684→7.1, 690→5.2, 696→2.4,
  702–741→0.0 (black hold), 747→2.4, 753→5.2, 759→7.1 — symmetric.
* A/B: bioclass pre/post (lane files stashed → render → popped): frames (563
  PNGs), audio.wav, events.jsonl, meta.toml all byte-identical. demo same A/B:
  byte-identical (zero op-14 in demo.hhi — 0 fade events; pre-existing drift vs
  the committed baseline predates this lane: sibling tree carries parse.rs
  changes; baseline renders 568-frame bioclass vs current 563). fires-empty →
  byte-identity is by construction.
* SUITE: cargo test --workspace = 0 failed (hwh-host 87 incl. 2 fade-level
  tests; hwh-app 25 incl. 3 op-14 tests: decode whitelist, darken/restore
  window math, philned schedule shape through FadeWiring).
* FILES: recomp/crates/hwh-host/src/fade.rs, recomp/crates/hwh-app/src/bin/
  play_hhi.rs, this addendum + rows 33/34 notes. ParseGuard dependency: hwh-hhi
  parse still yields op-14 as Command::Unknown — dispatch reads the raw form and
  survives a future typed variant either way.

## 2026-10-12 (wave 12 GATE) — wave frozen: suite 263/0, bioclass byte-identical 7.9396 @1689, demo untouched 5.4161 @181; recount 47/69

* LANES ABSORBED: ParseGuard (v100 scanf parse — Chunk index = scanf
  whitespace-skip + signed digits, any remainder on the header line is NOT the
  index; v100 body offset = first `<<` after the index; parse.rs:184-217, the
  CorpusSmoke exit-101 arbitration set now parses unmodified). CompileActLaw
  (per-act compile — Act = type-2 Map slot region, SubString = end-exclusive
  (start,end) raw-buffer span, paragraphs compiled per act in Map-section
  order; tokens.rs:6-69). FadeWire (op-14 → TransitionPlayer fade_out/fade_in +
  fade_level_at frame pass; philned 6 fades, symmetric luma ramp to 0.0 black
  hold; bioclass/demo A/B byte-identical — see its addendum above). AnchorLaw
  (L2 per-sprite anchor_x REFUTED as the demo residual owner — the demo CHAIN
  carries a y-dependent registration warp: +16.8 px at head height vs +2.0 px
  at desk level, effective vertical scale ~0.95 vs the chain's assumed 1.0725
  squeeze; measured via 4 background-patch template matches in R→VM raw space
  under the realized palette; handed to the next ticket). LedgerFinal (0563 →
  matched via the 1c97 asm pass; 0f2b → deferred, 19-row deferred audit all
  confirmed; 015b stays porting — see its addendum above). CorpusSmoke (5/5
  user-corpus plays parse+render: version-100 layout, ops 8/12/14, per-act cue
  re-walk divergence — see its addendum above). CorpusGolden (NOT completed —
  ZERO captures; VM infra ~80% ready: orch_corpus.py v2, corpus.iso hot-mounted
  on ide1-c0, Open flow proven once, dialog pixel signatures documented; new
  traps T14 QEMU mouse silently ADB→HID (`mouse_set 2`), T15 HMP input wedge
  >21h uptime (all input must go QMP), T16 vision hallucinations → pixel-
  signature law; double-click non-registration unresolved; 005 pre-play stage
  BLACK + game silent quit = suspected ORIGINAL op-18/9/17 crash, capture-worthy
  as golden behavior; full resume plan preserved in the wave-12 gate readout
  .omc/org/20261012-2015/readouts/001-task-wave12-gate.md — do NOT re-derive).
* GATE: cargo test --workspace = 263 passed / 0 failed (matches the
  post-CompileActLaw count). Bioclass regression: fresh render per baseline.sh
  flags (1689 frames) → goldendiff mean 7.9396 @1689 pairs (<20: 1689/1689),
  perframe data byte-identical to golden/baselines/bioclass.perframe.txt (cmp
  exit 0). Demo integrity: golden/baselines/demo.perframe.txt untouched —
  pairs 181, mean 5.4161, matches the run-open record; mtime 2026-10-12 19:17
  predates the wave-11/12 lanes; golden/ is gitignored so no HEAD blob exists
  (a sha-vs-wave-9-freeze comparison is impossible — content values + mtime
  stand as the integrity evidence); demo.meta.json mtime 19:44 = the wave-10
  stage_term_wave10 analysis key append only, perframe untouched.
* RECOUNT (standing rule): matched 22 · ported 22 · no-op 3 · porting 1 ·
  todo 1 · deferred 20 — 47/69 landed (68.1%; 95.9% of non-deferred). Delta vs
  the wave-11 header: +1 matched (0563), porting 2→1, todo 2→1, deferred 19→20
  (0f2b). Residual todo = UNMAIN16 unlock-shell row (unchanged this wave —
  LedgerFinal's "todo 0" was slice-scoped to its own rows); residual porting =
  FUN_1098_015b WM_TIMER (standing).
* NEXT: ticket 002 (slow) — demo chain registration law from the AnchorLaw
  y-warp finding; then implement → judge → ticket-029 certification.

## 2026-10-12 (org 20261012-2015, lane RegLaw → task 003) — demo REGISTRATION LAW: NO y-warp, chain already optimal; disposition = docs + tool + stale-geometry warning, expected numbers UNCHANGED

* The LAW (readout 002, `tools/demo_registration_law.py`, piecewise
  under the 1:1 content-rect law raw=(316+x,84+y); 3 frames / 2 scenes /
  156 patches): port band (canvas y ≲ 271) = (+1, 0) school-shot, x
  per-shot ±1, **dy ≡ 0 in every scene**; well band (canvas y ≳ 272) =
  (0, −2) global (sub-pixel −1.96..−2.03). No y-dependent registration
  warp exists anywhere in the chain; **+16.8 exists nowhere**.
* REFUTATION one-liner: AnchorLaw's +16.8@head/+2.0@desk lie exactly on
  dy_ww(y) = 24 − (33/455)·y (+16.80 at y=99.3, +2.00 at y=303.4) — the
  displacement of the SUPERSEDED whole-window placement (652×488
  GEOMETRY-V2 rect; 488/455 = 1.0725) against the true 455-row content
  rect: an analysis-placement artifact, not a chain/renderer property.
  This SUPERSEDES the AnchorLaw y-warp hand-off recorded in the wave-12
  GATE section above (its "+16.8/+2.0, ~0.95 vs 1.0725" numbers are the
  stale-geometry fingerprint). Their "L2 collapse" is also not
  reproducible under the correct law: actor A/B stays Matt (+16, 0) /
  Gary (−12, ~0), horizontal, per-actor, dy 0 — wave-10 L2 remains REAL.
* DISPOSITION (no-change, three legs): (1) frozen chain is the measured
  optimum — crop-shift A/B on 26 stratified ticks: V0 drift 0.0000 [gate],
  every "corrected" variant LOSES (V1 y−2 +1.95, V2 x+1 +1.73, V3 both
  +3.48); (2) renderer-side constants (well −2, port +1, SCENE_CLIP 502)
  are bioclass-guarded shared code, ≈0.1–0.3 MAE sub-threshold upside vs
  the cmp-exit-0 HARD guard; (3) the "warp" was stale analysis geometry,
  nothing to fix. Expected demo numbers UNCHANGED: 5.4161 @181, per-window
  values unchanged (living 30.98, school 5.2990, clear/title 15.89/18.35,
  phone/bath/arcade 4.5–5.9). No re-render (nothing metric-facing
  changed); goldendiff/baseline.sh/renderer/durations.json/font.bin
  untouched.
* FILES LANDED: `tools/demo_registration_law.py` (new; six sections,
  rerunnable; section-5 V0 drift print is the built-in gate),
  `recomp/docs/golden-capture.md` §8 wave-12 registration-law subsection
  (law table, fingerprint arithmetic, 1.0725 provenance, arbitration
  table, bioclass cross-check, crop A/B, disposition),
  `golden/baselines/demo.meta.json` (`registration_law` key; perframe
  untouched), `golden/macos9/sessions/demo-vm-capture/meta.txt`
  (GEOMETRY-V2 stale-carrier warning: window rect is OS geometry, not a
  canvas mapping — use the content-rect law), this addendum. No ledger
  rows change (header recount not required).
* GATES: shasum -a 256 demo.perframe.txt `8dd99204…` / bioclass.perframe.txt
  `441a7b79…` unchanged; full tool run exit 0 reproducing readout-002
  numbers (histograms as recorded; synthetic sips constant +0.50, 641→640
  squeeze ±0.45; fingerprint +16.80/+2.00; V0 drift 0.0000; V1/V2/V3 in
  the +1.7…+3.5 losing range); `cargo test --workspace` 263 passed / 0
  failed (no Rust change — accidental-touch guard); git status shows only
  the intended files (+ the pre-existing wave-12-gate PROGRESS.md M and
  ticket-029 untracked file from sibling lanes).

## 2026-10-13 (org 20261012-2015, VM mission) — user-corpus goldens: 005 captured; v100 unlock gate discovered

- 005.hhi CAPTURED (first user-corpus golden): golden/macos9/sessions/
  user-corpus-captures/005/ — 362 frames @2fps, click epoch 1791864507.927,
  175.7s natural end, ORIGINAL bytes. Exercises: +24 scene law at tick 0,
  68/67 stage clears, op-17, demo cast.
- NEW ENGINE LAW: the system REFUSES original-Hollywood (v100) shows without
  "Unlock Hollywood" — dialog evidence w31/w32.ppm in user-corpus-captures/
  v100-unlock-gate/ (confirmed philned + Brndead). The 4 v100 corpus plays
  are authoring-system shows (hence op-8/12/14/19). Recomp divergence note:
  our recomp plays them (headless-by-design); the original gates behind the
  unlock seam (rows 89/90). Runtime verification of op-8/12/14 requires
  UNLOCK.EXE in the VM (iso_extract has it; keygen matched) — future lane.
- Traps T14-T18 recorded (mouse_set ADB/HID, 21h HMP input wedge → relaunch,
  vision hallucinations, relative mouse_move, game menu offsets). Mission
  record: user-corpus-captures/MISSION.md.

## 2026-10-13 (org 20261012-2015, lane Golden005) — 005 verification pipeline: LUT + LUT-timed render + first vm-manifest metric (RED-by-design, structure mapped)

- LAW (pipeline transfer): the demo chain works on a second play unchanged —
  geometry re-measured per GEOMETRY-V2 (005 boot window at the same desktop
  position; border rows 60/547, cols 310/961; port lines 104/355 / 385/886;
  caption ink rows 397..409) → content rect **(316,84,957,539)** identical to
  demo, independently measured (canvas registration 385−69/105−21, 641×455;
  361-frame stability). LUT per wave-7: caption-band ink mask (RGB
  ≈(213,216,148), max-channel < 45, > 60 px) → 37 page runs → **25 segments**
  aligning 1:1 IN ORDER to the 25 speech paras (vision transcription of every
  band-crop page confirms boundaries; typos preserved verbatim). Reading law
  onset/first-clear, ±0.5 s (2 fps), DESCENDING order, playback_start_s 0;
  titles on-stage → excluded (demo precedent). Span 13.0..140.0 s.
- FILES: golden/macos9/sessions/user-corpus-captures/005-lut/ (NEW render
  dir: durations.json, vm_manifest.tsv 353 rows, frames/ 4200 JPGs, meta.toml,
  events.jsonl, audio.wav, 005.perframe.txt) + durations.json copy in 005/.
  Render: **4200 frames / 4200 ticks (140.0 s), 157 events, 25/25 speak ops
  bound, 0 unbound** (heuristic scratch had 4 fallbacks — all bind under the
  LUT); scene cuts fire: bg Im08 370 @585, clears @1845/2430/2745/3930,
  THE END @4200.
- METRIC: goldendiff --vm-manifest, crop 316,84,957,539 → **pairs 281, mean
  MAE 20.06, median 10.21 (<20: 198/281), skipped 72** (static VM tail
  140.2..175.7 s, render-coverage convention). Per-window: 0..91.5 s channel
  floor 7.1–10.9; **91.5..131 s ≈48 wrong-scene channel** (VM cuts at 93.0 /
  122.5 / 123.5 s vs a chain silent between ticks 2745 and 3930 — candidate
  .hhi op-chain gap, NOT a capture defect); 131..140 s clean **3.58**; blank
  transients 33–38.5 = shots firing 1.0–3.0 s ahead of VM cuts (speech-LUT
  re-timing only). Ex-structural mean ≈10.
- GATE: cargo test --workspace 263 passed / 0 failed (no Rust change);
  baselines sha256 unchanged pre/post metric: demo.perframe.txt `8dd99204…`,
  bioclass.perframe.txt `441a7b79…`. Docs: golden-capture.md §8 wave-13
  subsection. NEXT: engine-side scene-chain audit for the 93–131 s stretch
  (owner: compile/analysis lane).

## 2026-10-13 (ultrawork, lane UnmainPort) — row 90 UNMAIN16: `_SCRIPTMAIN` handshake + msg-dispatch seam ported (`hwh-host::startup`); unlock predicate verdict = HOST-SIDE

- HANDSHAKE LAW (both sides): host `FUN_10b0_0529` (unlock_raw.c:25102-25111)
  zeroes a 0x7c-byte api block (`FUN_10b0_03bd`, unlock_raw.c:24927),
  pre-stamps `api+8 = 0xFFFFFF84` (capability request; unlock_raw.c:25108),
  then calls `_SCRIPTMAIN(info, api)` resolved via GetProcAddress
  (unlock_raw.c:24914). DLL `_SCRIPTMAIN` @ 1008:0x0056
  (unmain16_raw.c:2404-2428): stores info[0]/info[1] → DGROUP:0xfa6/0xfaa; if
  the magic matches, `FUN_1008_108e` (unmain16_raw.c:2432-2454) installs 4
  far dispatchers at api+0x14/0x70/0x74/0x78 → 1008:0x1060/0xcd3/0xd6d/0xdea
  (NE relocs file 0x3ea6-0x3ed9; seg 1008 file base 0x3e00, DGROUP seg 1010
  base 0x5400); ALWAYS stamps api[0]=0x6a, api[1]=0x5c4 (1476=369*4),
  api[2]=0x7c; api+0x28 = far 1008:0x0041 no-op thunk. Host validation
  `FUN_10b0_0401` (unlock_raw.c:24987-25007) checks in order 0x6a / 0x5c4 /
  0x7c / api+0x14≠0 — a DLL that never saw the magic leaves +0x14 zero and
  fails exactly there ("script %s has no play function").
- DISPATCHER ROUTING (msg id at msg+0x20; field at msg+0x26): +0x14
  (1008:0x1060) hands DLL callback 1008:0xe96 to host slot +0x3b8 with id 0xa
  (1008:0x1071-0x107d), ret 1. +0x70 (1008:0x0cd3): 0x3b7/0x3ea/0x3ef →
  handler 0x6cf (acquire(5) via host +0x594 → relay host +0x400 mode 0xa →
  release); 0x3b8 → 0x884 no-op ret 1; 0xc8..=0xcb → host +0x400
  (msg, word, 0xa, bound table DGROUP:0x1ac) (relay arm 1008:0xd4a-0xd63);
  fall-through stamps ax=1. +0x74 (1008:0x0d6d): 0x3b7/0x3ea/0x3ef → 0x74c
  (4 args; body tail past 1008:0x7b8 UNDECODED); 0x3b8 → 0x89c (fully
  decoded: w1==1 → host +0x3f8 fetch(buf cap 0x32) + relay mode 0xb;
  w1==0xa → relay mode 0xb with static far DGROUP:0x1a9, 1008:0x8b7-0x93f);
  NO 0xc8-cb arm; every arm exits plain retf (ax unclaimed). +0x78
  (1008:0x0dea): snapshots msg+0x26 → DGROUP:0xfae on EVERY call
  (1008:0xdfb-0xe02); 0x3b7/0x3ea/0x3ef → 0x841 stub; 0x3b8 → 0x94a stub;
  0xc8..=0xcb → records msg+0x26 into DGROUP:0x1b0 (1008:0xe73-0xe7a), ax
  holds field26. `FUN_1008_0c96(table, idx)` (1008:0x0c96) installs the
  relay table at DGROUP:0x1ac/0x1ae, clears 0x1b0, re-binds via host +0x3e0
  as (0xc8+idx, -1, -1).
- HOST INFO-TABLE SLOTS (via info[0]): +0x3b8 cb-register, +0x3e0 bind,
  +0x3f8 str-fetch (msg, word, mode, ss:buf, cap), +0x400 dispatch
  (msg, word, mode, far data), +0x580 query, +0x594 acquire/release.
- UNLOCK PREDICATE VERDICT: HOST-SIDE. The handshake and the 0xc8-0xcb
  relay carry NO registration state — pure version/capability negotiation +
  message plumbing. The game's registration gate is the MAIN16 51 keygen law
  already ported+frozen in `hwh_logic::registration` (row 89); the DLL's
  only self-gate is its CD-check string in DGROUP ("Unlock Hollywood must be
  run from the directory containing Hollywood High, not from the CD",
  1010:0x025a, unmain16_raw.c:1105). `hwh-logic/src/registration.rs`
  deliberately UNCHANGED. This connects to the v100 gate discovery
  (addendum 2026-10-13, VM mission): the unlock seam is negotiation, not the
  key check.
- FILES: recomp/crates/hwh-host/src/startup.rs (NEW — consts, FarPtr,
  ApiTable (31 dwords, size pinned = 0x7c), EngineState (DGROUP
  0xfa6/0xfaa/0xfae/0x1ac/0x1ae/0x1b0), HostSink/HostCall, script_main,
  check_script_api, routing + 4 dispatchers, register_relay_table; 10 tests
  pinning every query/answer pair incl. magic-gate and relay-table carry) +
  lib.rs `pub mod startup;`. hwh-host 72→97 lib tests.
- GATE: `cargo test --workspace` 275 passed / 0 failed (9.8 s).
- RESIDUALS (undecoded, modeled at call shape only): 1008:0x74c body tail
  past 0x7b8; 0x6cf's buffer content (formatters 0x617/0xb61); 0xe96 pump
  body decoded only at call level (registered, never driven here). DGROUP
  strings noted: 0x1b2 "Unlock Hollywood", 0x80 " Intl.", 0x1a0 "ini"/"rite ".
  tickets/006 left untouched deliberately (outside lane files).

## Addendum 2026-10-13 (UnlockVM lane) — v100 gate UNLOCKED in the golden VM
- The Mac "Unlock Hollywood" app (installed-folder unlocker; Win16
  iso_extract/UNLOCK.EXE is its DDE sibling, unrunnable on PPC) accepted
  challenge **C K G 3** → key **G F G D** and unlocked the golden VM's
  install. The displayed challenge differs from the Win default
  (6 K 7 B / 32052): the Mac port shows its own fixed code. Response
  computed with `keygen/keygen.py 'C K G 3'` (same segment-51 law as
  row 89: base26 → table[n%20] mult/div → base26; no code change).
- End-to-end verified in-VM: post-unlock, philned.hhi (v100) OPENS with
  no refusal (pre-unlock evidence w31/w32.ppm); capture run follows in
  golden/macos9/sessions/user-corpus-captures/philned/.
-Unlock flow + evidence: golden-capture.md §Wave 14; MISSION.md
  "UNLOCK ACCOMPLISHED"; unlock/01-06 PNGs under v100-unlock-gate/.
- `hwh-logic/src/registration.rs` oracle_vectors keeps 6 K 7 B → M C B
  (Win law, row 89) UNCHANGED — the Mac oracle pair (C K G 3 → G F G D)
  is recorded here only; no Rust change requested.

## Addendum 2026-10-13 (WalkOracle lane) — walk-IN oracle MEASURED: multi-tick interpolation CONFIRMED (rows 52/64 verifier satisfied)
Question: do VM walk-INS interpolate position across ticks (the recovered law:
N=trunc(dist/speed), x_i=x0+(x1-x0)*i/N 16-bit C-trunc, one step/tick) or snap
in one tick? Golden jjfood capture (443 frames @2fps, dedup'd): EVERY walk event
translates its walker across 3-11 consecutive captured frames with monotonic
drift; zero snaps. Rows 52 (FUN_10c0_134c) + 64 (FUN_1008_0ef8) are UNBLOCKED:
golden verifier = frames f19-f22 / f112-f170 / f243-f261 of
golden/macos9/sessions/user-corpus-captures/jjfood/.
- Event A (walk-IN #1, rightward, op-15 tick 193 slot 10): f19 74-176 → f20
  74-240 → f21 117-303 → f22 180-325 crop-px, parks f23+ (right-edge steps
  +64,+63,+22). Rightward ✓ = the only walk with x0<x1 per parse (−47→348).
- Event B (walk-OUT, leftward): f52 490-573(clip) → f53 427-573 → f54 367-519 →
  f55 323-462 → [pause f56-59] → f60 202-311.
- Events C+D (walk-IN #2, leftward, ONE walk split by a ~12s mid-walk speech
  pause): f112 490-573(clip) → f113 443-573 → f116 423-538 → f118 424-562 →
  [static f119-162, walker holds mid-walk] → f163 361-518 → f164 320-459 →
  f165 258-415 → f166 196-356 → f167 134-294 → f168 92-232 → f169 74-191 →
  f170 74-165 parks. Left-edge steps −20,−35,−61,−62,−58,−42,−18.
- Events F+E (walk-IN #3, leftward): f243 431-573(clip) → f246/f247 → [pause] →
  f255 411-534 → f256 351-517 → f257 310-462 → f258 249-426 → f259 189-365 →
  f260 149-305 → f261 108-264 parks. Steps −54,−61,−60,−60,−41.
- Also measured: late leftward sweep f318-f326; op-16 JJ exit RIGHTWARD f384
  418-570 → f385 481-573 (clipped = leaves through right edge).
- philned independent confirmation: walk (animate 5 @ tick 1139) = f393 523-573
  → f394-f399 drifting left to 149-497.
- 2fps undersampling vs the law: N=49 ticks ≈1.63s ≈ 3-4 capture frames per
  walk-IN at 30tps; observed 4-11 changing frames because the VM is speech-paced
  (pauses freeze the walker mid-walk between capture frames). A 1-tick snap
  would be ONE transition per walk; observed 3-8 DISTINCT intermediate
  positions per walk ⇒ per-tick interpolation in the VM.
- DIVERGENCE for the walk-stepper port lane: walk-INS B/C+D/F+E all ENTER FROM
  OFFSTAGE-RIGHT (clipped at window edge crop x≈573) and walk left; only A
  (x0<x1) enters from the left. Engine op decode (`animate Δ(395,5)` then
  absolute move to (348,17)/(328,16)/(339,29)) does not reproduce observed
  source geometry; stage→crop affine ≈0.895 scale [INFERENCE], uncalibrated.
- OP-12 (philned bonus): VISIBLE EFFECT CONFIRMED, not log-only. Three isolated
  slot-state ticks show full-sprite state swaps on the slot actor (same
  position): ~tick 741 crocodile eyes open→closed + snout re-angle (f256→f257,
  grows f257-262); ~tick 1049 yellow weasel actor HORIZONTALLY MIRRORED
  (faces right→left, f363→f364); ~tick 1299 head-raised→level pose swap
  (f438→f439). op-12 toggles the slot actor between two sprite states
  (expression/pose variants; one pair is a facing flip). Tick↔frame pairing
  linear-map [INFERENCE]; the visible swaps are measured (see
  jjfood/analysis/philned_op12_pairs.png).
- Full tables + evidence: golden/macos9/sessions/user-corpus-captures/jjfood/
  analysis/walk_oracle_results.md (per-frame changed-region bboxes, identities
  as visual descriptions, scripts under tools/).

## Addendum 2026-10-13 (CorpusLuts lane) — user-corpus caption LUTs: jjfood 25 / philned 37 segments, act-1 + two-line-band findings
Caption LUTs (durations.json + vm_manifest.tsv) built for the jjfood and philned
VM golden captures with the proven 005/demo method (wave 13 transfer), data-only
lane: NO Rust touched, NO renders/metrics (gate wave runs those after the
walk/op-12 ports land). Files:
golden/macos9/sessions/user-corpus-captures/{jjfood,philned}/{durations.json,
vm_manifest.tsv}. Segments sorted DESCENDING start, playback_start_s 0, ±0.5 s
granularity; manifests headerless `<path>\t<tick>` relative to the TSV dir,
ticks = round((epoch − click)·30), pre-click rows excluded.
- jjfood: 443 frames @2fps (per-frame epochs in frames/timestamps.tsv; click
  1791871916.760363, f9 → tick 0). 47 page runs (XOR-flip > 0.45) → 25 segments
  = the 25 parse speech paras 1:1 IN ORDER (vision-transcribed every page;
  typos preserved: "speciality", "Alimentary", "appeteat"). 22.5–186.5 s.
  Zero line-2 ink anywhere; its 4 `\r` paras chop into sequential single-line
  pages. Op-8 title "J.J. Oxnard, Food Inspector" never shows on stage (open
  flag 0). Interior band blanks absorbed by segment windows: seqs 156, 220–226,
  331–335, 370–373+378–380. Manifest 435 rows `frames/f%05d.jpg` f9..f443,
  ticks 0..6501 (real timestamp jitter: 6 then 12–18).
- philned: 515 frames at capture root, NO timestamps file — epochs modeled as
  capture start 1791871332.300 + (k−1)·0.5 s (reproduces logged play end
  1589.318 at f515 = 1589.300); click 1791871336.6185532, first kept frame f10
  → tick 5, exact 15-tick stride, 506 rows `f%05d.jpg` f10..f515 (ticks
  5..7580). 55 detected page runs + 4 sub-threshold short captions (below the
  >60 px law; >30 px supplemental scan) = 59 pages → 37 segments = ALL 37 act-0
  parse paras 1:1 IN ORDER (typos preserved: "privleges", "lazer", "Smokin").
  10.0–222.5 s.
- FINDING (two-line band): philned line-2 slot rows 419..431 used by exactly 2
  pages — f266–273 "Oh no, I fell asleep." + "Where's Ned?" and f411–419
  "I've been beamed over to escort you" + "back for a heroes welcome." — both
  `\r`-paras shown ON ONE PAGE. jjfood instead chops `\r` paras into sequential
  single-line pages; both laws now evidenced.
- FINDING (both alternatives display): after the Snootian "landing privleges?"
  prompt, "Yes." f203–204 (47 px) AND "No." f205–206 (45 px) display
  back-to-back (XOR 1.36 = distinct texts), 1.0 s each; also "Lab." f38–39
  (56 px) and "Ok." f319–320 (47 px). Stray 21 px "p" at f10 = click transient.
- FINDING (act-1 non-display): philned parse records 37–39 (act-1 loop) are
  NEVER band-displayed — band fully blank ~f455 → natural end 253.0 s (last
  motion ~f474; 40-identical-frames end law; no THE END on stage in either
  play). 37 of 40 paras bind; no segments fabricated (same convention as 005's
  THE END exclusion).
- philned op-8 title "Phil and Ned's Excellent Space Adventure" displays ON
  STAGE from play start (open flag 1, confirmed f12–f28) — excluded per title
  law. Geometry both boots identical to demo/005 (border 60/547, 310/961; port
  lines 104/355, 385/886; ink rows 397..409; philned line-2 rows 419..431).
Build inputs (masks, page lists, montages) in /tmp/lutwork, kept out of the
repo. Validation: JSON parses, starts strictly descending, dur == end − start,
25/37 segments, manifest row counts 435/506, philned stride exactly 15.

## Addendum 2026-10-13 (WalkStepper lane) — walk-stepper PORTED (rows 52/64): cadence law + op-list runner + charge law; jjfood oracle verified in-render
PORT: `recomp/crates/hwh-logic/src/walk.rs` (new, pure): `WalkJob` = the 1178:0624 stepper — N=trunc(√(dx²+dy²)/speed) f64 sqrt/div/trunc (1000:0ce7 x87 chop), per-step x_i=x0+(x1−x0)·i/N 16-bit imul/idiv C-trunc-toward-zero, i=1..=N INCLUSIVE, ONE step/engine-tick, step N lands exactly on the target, completion at i=N (api+0x2c); ctor fields 10a8:025c (+0x11 cel selector, +0x17 cursor, +0x1b..+0x21 endpoints, +0x23 dist, +0x2b speed=8, +0x2d N); `OpList` = the 1178:03c8 runner — records {dword,tag@+4,param@+6} stride 8, dispatch {0420,0484,04ad,04b3,04d8}, tag0=SetCel api+0x0c(elem,param+(selector?0xfa:0)) (250=walk-pose block), tag3=wait api+0x24(−param), tag2=HALT, tag4=stop-walk. 8 tests: the demo 15-step table pinned tick-exact, jjfood first-step (−39,22) from (−47,22) Δ(395,−5) N=49, trunc-toward-zero both signs, corpus cadences, op-list cel-bias/halt. `jobs.rs`: kind_body Walk/WalkTo extends the 1536-family Move/Action opening with `JobEffect::ArmWalk{speed}` (jump-table rows 0x0f/0x10 → the same 1110:1806 body — the build EXTENDS it via 134c → vtable+0x64). `anim.rs`: `burst_walk` = the VM-consumer law (op-6 abspos appends per step, wait −1 defers one tick/pass at ANY timescale → ONE step/engine-tick; completion clears records) + 2 tests. play_hhi: `WalkDriver` (arm/retarget/step/trace → walk_trace.tsv), op-15 walk-by + op-3 walk-to/pin-retarget dispatch, `advance_capped` drains one step/tick onto the actors; 3 tests.
THE CHARGE LAW (census-proven, resolves the collapse-vs-spread split): a walk collapses to the instant move iff N ≤ the dispatch pass's speech charge (the engine's catch-up burst drains the whole cadence inside the arming pass = the frozen instant behavior); else spreads ONE step/tick. Golden path charge = the para's bound golden speech span; fallback heuristic = (500+55·words, floor 900, cap 12000) ms→ticks when the para speaks, 0 when textless. Census: bioclass N=11, demo N=15, Billie N=10, JJ N=8 ≤ charges 27-82 → collapse → the frozen gates must stay byte-identical; jjfood textless walk cues floor at 27 < N=49/37/31 → spread = exactly the golden walk events, and the same law PREDICTS zero walk events for bioclass/demo/Billie/JJ.
JJFOOD ORACLE (render target/walk-verify, --fps 30, walk_trace.tsv): A char10 arm@193 op-15 (−300,8)→(95,3) N=49 immediately pin-retargeted to (348,17) N=81 → 81 ticks; OUT (348,17)→(−45,35) N=49; C+D char6 (−300,8)→(328,16) N=78 then (328,16)→(25,13) N=37 with the golden's ~12s mid-walk speech hold falling between completion@524 and re-arm@604; F+E char3 (−300,8)→(339,29) N=79 then (339,29)→(85,19) N=31, step 31/31 lands exactly (85,19); Billie/JJ walk-to pins collapse (N=10/8 ≤ 27) = no golden events ✓. Frame evidence: stage-port pixel scan marches continuously — A rightward (122,274)→(202,437)→(275,429)→(355,509)→(436,541) per 10-frame windows, OUT/D/E leftward the same, settled spans show None (no motion), zero snaps anywhere = the WalkOracle law (multi-tick interpolation) reproduced in-render. REMAINING DIVERGENCE (cast-staging, NOT the stepper — resolves WalkOracle's decode-side divergence flag): the headless cast convention stages slots at x=−300 offstage-LEFT, so op-15 Δ(+395,−5) walk-INs enter from the left; the VM capture shows C+D/F+E entering offstage-RIGHT (its staging differed). Direction/interpolation/landing laws are op-exact; entry geometry is the cast lane's surface.
GATES (lane scope per CEO arbitration): hwh-logic 70/0, hwh-host lib 104/0 (incl. burst_walk ×2), play_hhi 20/0 (incl. charge-census + WalkDriver ×3); cargo test --workspace 292/0 on the merged wave tree (Op12Facing run). BYTE-IDENTITY RUNS (both lanes measured independently, same numbers): bioclass frozen procedure → goldendiff --start 396 --crop-golden 16,48,1296,964 = PERFRAME BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (1689 pairs, mean 7.9396) — the walk port does not move a bioclass pixel; demo --vm-manifest (crop 316,84,957,539) mean 5.1766/median 4.77, 179/181 <20 vs the frozen 5.4161 — DEMO DELTA ATTRIBUTED TO Op12Facing's facing laws, NOT the walk lane: the demo walk_trace has exactly 2 rows (tick 3675: animate N=30 + move_to N=35, both COLLAPSED under charge 90 = the byte-same legacy instant apply), walks.tick is an empty no-op every other tick, so the walk lane is structurally frame-neutral wherever every walk collapses; the divergent windows (2865-2880, 3242-3780 arcade/school) are the op-12/1c97 surface. Closing gate should re-baseline demo per the wave-12 precedent (law-backed metric improvement). Files: walk.rs, jobs.rs, anim.rs, play_hhi.rs, lib.rs, PROGRESS rows 52/64; baselines/docs untouched.
## 2026-10-13 (ultrawork wave 13, lane Op12Facing) — op-12 slot-state talk swap; 1c97 per-instance facing PORTED; pose_list_family (13,1)

- LAW 1 — OP-12 SLOT-STATE (WalkOracle VM-measured, corpus {1,2} only): the
  two-state toggle swaps the slot actor between its talk-frame and idle-frame
  art THROUGH the existing select_actor_art talk path — the engine's
  0698/0758 talk-overlay id swap (show = SetImage id 1 ×3 + 049a, token+0x3e
  latch; hide = 0x3bb/3bc/3bd + 04f4) IS the talk/idle art pair; nothing new
  to decode. VM: crocodile eyes f256→f262 (~741), weasel HORIZONTAL MIRROR
  f363→f364 (~1049 — the mirrored talk twin), head-raise f438→f439 (~1299).
  Port: `StageActor.slot_talk` level latch (`slot_state(slot,2)` = on,
  anything else = off); `select_actor_art` treats `speaking || slot_talk` as
  talking (family via talk; the mirror term gains slot_talk too — the weasel
  mirror swap proves talk art = the pre-mirrored twin). Log line kept.
  Tests: `slot_state_two_swaps_talk_frame_one_restores_idle` (real sprites:
  15102 idle → 152-family talk → back), `slot_state_targets_only_the_named_slot`.
- LAW 2 — PER-INSTANCE INITIAL FACING (1170:1c97 membership, main16_raw.c:33261
  play-open `0563(token, 1c97)` off the opening token's +0x54 list): now
  PORTED — row-36 wave-11 "not ported" standing closes. `StageActor.
  mirror_init` (default TRUE = the mirrored idle twin, the corpus-constant
  projection); op-8 `opening_place` sets in-list slots facing-right (1c97
  true → 0563 param 0 → +0x10 idle twin); op-18 `shot()` restage re-applies
  the membership (`in-list → right, out-list → mirrored initial`) EXCEPT the
  play's FIRST staging (`Player.opening_staged` latch — v110 plays stage via
  their pre-Speak shot with no opening token, so it must not rewrite facing;
  bioclass's tick-0 `[10,6,5]` shot leaves Susan 326,30 = 15152 and Gary
  -102 = 16152). Measured: demo Gary draws 16102 from the first restage
  listing him (feat-14@1712, school@2192 — every measured Gary window is
  post-1712; 315-885 he is speaking so pixels unchanged; f00114 G.02 NCC
  ≈ 0.62 vs G.52 ≈ 0.06, tools/l2_cel_timeline.py), Matt re-takes 13152 at
  the school shot `[6]`; opening placements verified in renders (philned
  `[4,1]`, jjfood `[8,7]` — both match the decoded op-8 lists). Rejected:
  op-8-only (v110 has no op-8), shot-membership at play-open (bioclass
  Susan/Stella break), speech flip-back as sole facing change (breaks
  bioclass post-speech frames), x≥0 on-stage filter (decomp 1c97 has none).
  Tests: `first_shot_stages_without_a_facing_rewrite`,
  `restage_facing_follows_the_placement_membership`,
  `opening_place_membership_faces_right`.
- LAW 3 — POSE_LIST_FAMILY (13,1)→Some(2): Matt `<< 4 3 1 >>` → 13252
  turn-away during the face-1 span (VM: M.52 NCC ≈ 0.80-0.81 vs M.02 ≈ 0.30,
  school 3660-4830); state_ops table now six measured pairs; asserted in
  tests/player_art.rs.
- GATES: cargo test --workspace 0 failed (hwh-host lib 104/0 incl. 5 new;
  player_art 13/0 incl. the (13,1) assert; hwh-logic 70/0; play_hhi bins
  20/0). Bioclass FROZEN procedure (baseline.sh flags, no clamp) renders
  1689 frames → goldendiff --start 396 --crop-golden 16,48,1296,964:
  PERFRAME BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (1689
  pairs, mean 7.9396). Demo frozen invocation (--capture-start-frame 0
  --render-clamp-tick 8490) → goldendiff --vm-manifest demo-vm-capture/
  vm_manifest.tsv --crop-golden 316,84,957,539: mean 5.18, median 4.77,
  179/181 pairs <20 — beats the 5.2629 target (and the 5.4161 frozen
  record); ATTRIBUTION (corrected post-gate): the demo delta is THIS
  lane's alone — WalkStepper proved walk-neutrality in demo
  (walk_trace.tsv: 2 collapsed rows @tick 3675, N=30/N=35 under charge
  90 = the legacy apply_action path; walks.tick() empty every other
  tick) and an independent binary without my trait impls reproduced
  bioclass 7.9396 byte-identical + demo 5.1766 — identical to the
  full-tree numbers. The pre-my-delta A/B was impossible directly (my
  trait impls are required by the uncommitted dispatcher; no pre-session
  snapshot exists), so the no-trait binary is the control. Corpus
  renders: philned 1689f
  + jjfood 933f complete; slot-state ops fire end-to-end (states {1,2});
  op-12 art swap itself is pinned by the sprite-level unit test.
- FILES: hwh-host/src/player.rs (slot_talk/mirror_init/opening_staged +
  shot/opening_place/slot_state laws + 5 tests), hwh-logic/src/state_ops.rs
  ((13,1) pair), tests/player_{art,moves,shot}.rs (literal fields + pose
  assert), hwh-app/src/bin/play_hhi.rs (cast literal ONLY: two new field
  inits — shared-file touch with the walk lane, duplicate-init race
  resolved in favor of `mirror_init: true`), PROGRESS rows 35/36 notes +
  this addendum. Renders under target/op12-* (gitignored scratch).

## Session addendum 2026-10-13 (agent MissingScene) — missing-scene placeholder fill law

- LAW (op-18 absent-SCNE, feature ≠ 68): when a shot's feature addresses a
  SCNE record ABSENT from the RF corpus, the VM does NOT clear the stage —
  it shows a FLAT PLACEHOLDER FILL across the port for as long as the
  stage-set stands. Decode: stage-set FUN_10f0_04c1 (main16_raw.c:18484-
  18494) acquires SCNE + Im08(scene*10); the loader miss path (LoadSpritePtr
  FUN_10f0_1ca9, hh16_raw.c:32228-32270) zeroes the cache record
  (+0x40/+0xc/+0x10/+0x50) and posts `sprite id %d, hd ResError on load`
  with NO fallback sprite — the fill is the engine's port well showing
  through the failed draw. Measured on the 005 VM capture (feature 67 →
  absent SCNE 91, ticks 2781..3921): one flat color, dominant-bucket mean
  **(113.0,111.0,111.0)** (80-91% of port pixels; remainder = the 1 placed
  actor + h264 ringing) through the frozen sips BMP chain → nearest
  realized palette entry **127 = (111,110,113)**, Manhattan d=5 (runner-up
  123 at d=20). Note: the earlier GapAudit figure ≈(145,145,145) is NOT
  reproducible through the metric chain — superseded by the direct read.
- DISCRIMINATOR = `feature == 68`, NOT the field count: the VM renders
  BLACK for every 68 token (005 ticks 0/1845/2430 fire 68 WITH 1 placed and
  the port sits at the metric floor; demo 3135..3227 black) because SCNE 92
  never exists by design. Any OTHER feature with no SCNE record is a load
  failure → placeholder fill (005 feature 67 → SCNE 91; no SCNE 91/92 or
  Im08 91x/92x in MAIN.RF).
- IMPL: `hwh-host/src/player.rs` — new fields `stage_fill: Option<u8>` +
  `missing_fill_idx: u8` (palette-argmin computed in `new`); `shot()`
  absent-SCNE arm keeps the 5 field clears and sets `stage_fill` =
  None for 68 (log "stage cleared") / Some(missing_fill_idx) otherwise
  (log "filled (missing backdrop)"); present-SCNE path disarms via
  `set_bg_id`; `render()` fills the port rect `SCENE_CLIP` (69,21,571,273)
  with the index right after the black canvas fill — actors composite over
  it, chrome band repaints rows 270-272 after the flatten. play_snd
  absent-family branch untouched.
- 005 A/B (frozen wave-13 flags, in-place re-render 4200 frames / 157
  events / 25 speak bound; goldendiff --vm-manifest, crop 316,84,957,539):
  **pairs 281, mean 20.0613 → 8.5942**, median 10.21 → 8.69, <20: 198/281 →
  273/281, skipped 72. Windows: 0-91 s 10.23 → 10.20 (floor unchanged);
  gray window ticks 2745..3929 **46.76 → 6.05** (stable part 2781..3929:
  47.69 → 4.97); fire-lag transient 2745..2780 10.84 → 47.63 (n=2 — the
  pre-existing 1-3 s speech-LUT fire-ahead residual; the old black
  happened to diff less against the not-yet-cut VM scene than gray does);
  131-140 s tail 3.58 → 3.58. Rendered port verified: dominant palette
  index 127 = (111,110,113) at 80%+ of port samples mid-window.
- GATES: cargo test --workspace 0 failed (22 test binaries). Bioclass
  frozen procedure: 1689 frames **byte-identical** (cmp per file + md5
  aggregate e922a627…) vs target/gd-render-bioclass, and frozen goldendiff
  (--start 396 --crop-golden 16,48,1296,964) PERFRAME BYTE-IDENTICAL vs
  golden/baselines/bioclass.perframe.txt (sha 441a7b79… unchanged, mean
  7.94). Demo frozen invocation (--capture-start-frame 0
  --render-clamp-tick 8490): events.jsonl identical (0 "filled" events —
  the law never fires in demo; 68-clear @3135 unchanged) and goldendiff
  --vm-manifest PERFRAME BYTE-IDENTICAL vs golden/baselines/demo.perframe.txt
  (sha 26a32092… unchanged; mean 5.18/median 4.77 = the accepted 5.1766
  state). The byte diff of my scratch demo render vs the STALE
  recomp-demo-hhi-lut dir (frames ≥2866) is other lanes' accepted
  facing/walk deltas, not this change — the entire 68-clear window
  3135..3240 is byte-identical to that dir.
- FILES: recomp/crates/hwh-host/src/player.rs (stage-fill region only:
  2 fields + new() init + set_bg_id disarm + shot() 68-discrimination +
  render() port fill), golden/macos9/sessions/user-corpus-captures/005-lut/
  (in-place re-render: frames/, events.jsonl, meta.toml, audio.wav,
  005.perframe.txt), this addendum. Baselines untouched (shas above).

## Session addendum 2026-10-13 (agent FadeRamp) — philned fade-ramp measurement: NO visible fades; FADE_RAMP_TICKS stays 15 as policy

- PREMISE CHECKED: the philned golden capture (515 frames @2fps,
  click epoch in play_click.tsv) was expected to contain the real op-14
  fades as luma ramps at the model fire ticks (3480/3960, 7227/7281,
  8467/8521 under LUT timing; philned.hhi has exactly 3 × `<< 14 1 0 >>`
  + 3 × `<< 14 1 1 >>`).
- MEASURED (three independent passes over all 515 frames + visual
  contact strips): the capture contains NO fade events anywhere in its
  253 s. Scene-port mean luma (crop 386,106,886,355) stays 80.22..88.61
  through the whole play body (near-black only pre-click f10/f11 =
  3.05); window mean luma (crop 316,84,957,539) stays 42.36..45.95 with
  the only >8 jump at the pre-play open (f9→f10, f11→f12); the
  |Δgray|>30 consecutive-diff census yields 50 pairs >500 px, all
  caption flips/pose swaps/the wave-15 walk, no luma-collapse run. Fire
  neighborhoods are flat: out 3480 → f239–f243 port 83.15→80.36 (caption
  flip), in 3960 → f271–f275 80.48→83.34, fires 7227/7281 → f489–f497
  constant 86.74 (post-play 40-identical tail; real last motion ~f474 ≈
  tick 6975), pair 3 beyond capture end (last manifest tick 7580).
  Model-vs-golden contrast at the same ticks: render ramps 15.04 →
  9.84 → 4.67 → 0.00 (16 s black hold 3495–3959) → 4.72 → 9.92 → 15.17;
  golden flat 42.4–45.2. The modeled holds (480/54/54 ticks) are
  refuted as real-time behavior — lit cockpit and the f266–f273
  "fell asleep" caption run straight through the modeled 16 s black.
- LAW: the ramp span is UNMEASURABLE from this capture — any real
  transition completes inside one 0.5 s sample stride. FADE_RAMP_TICKS
  keeps its value 15 (policy, not a measured law); the const comment in
  play_hhi.rs now cites this measurement (comment-only change).
- RE-METRIC: landed-tree philned render is byte-identical to
  recomp/target/philned-lut (frames/events/meta/audio/walk trace; md5
  aggregate bbbf89ff…); goldendiff --vm-manifest reproduction is
  BYTE-IDENTICAL to user-corpus-captures/philned/philned.perframe.txt
  (pairs 506, mean 35.6875, median 35.07, skipped 0). Fade-window
  means: pair 1 33 rows mean 41.88 (hold 31 rows 42.31), pair 2 5 rows
  40.96, pair 3 0 rows — 38/506 rows ≈ +0.45 on the global mean; the
  hold spacing carries the damage, the 15-tick ramp is second-order.
- DEAD-CODE DRY RUNS: zero op-14 in demo.hhi/bioclass.hhi → fires
  empty → fade pass skipped by construction. Bioclass frozen procedure
  (render 1689 frames + goldendiff --start 396 --crop-golden
  16,48,1296,964): PERFRAME BYTE-IDENTICAL vs golden/baselines/
  bioclass.perframe.txt (7.9396 @1689) with the rebuilt binary. Demo:
  pre/post-comment binaries render byte-identical frames (md5 aggregate
  df329b15… both); the scratch render vs the STALE recomp-demo-hhi-lut
  dir differs on other lanes' accepted facing/walk deltas (demo metric
  on the current tree: 31.5407 @181 pairs vs the stored 37.5645 @180 —
  sibling improvement, baselines not this lane's to touch).
- GATES: cargo test --workspace 0 failed (301 passed, 14 non-empty
  test binaries).
- FILES: recomp/crates/hwh-app/src/bin/play_hhi.rs (FADE_RAMP_TICKS
  doc comment only — value unchanged), recomp/docs/golden-capture.md
  (§8 wave-17 subsection), this addendum. Analysis artifacts in
  /tmp/phil-fade-ab/ (luma profiles, diff census, contact strips,
  before/after renders, perframe reproductions).

## Session addendum 2026-10-13 (agent FireLag) — 005 op-fire LAW: ops fire at the FOLLOWING para's speech start; LUT ends extended → fire-lag transient collapsed, mean 8.5942 → 7.7082

- LAW (measured at 30 fps over all 361 VM frames; probe
  `tools/005_firelag_probe.py`, table `recomp/target/005-firelag/probe.txt`):
  the five 005 op-firing LUT window ends EQUAL the VM caption clears
  ((576,591], (1836,1851], (2421,2436], (2736,2751], (3921,3936] ticks), but
  the VM's stage ops fire at the FOLLOWING para's speech start (next ink
  onset ≤1 sample later), so the fire lead = the inter-window blank and is
  VARIABLE per boundary (VM cuts at (651,666], (1851,1866], (2436,2451]
  invisible actor-on-black, (2766,2781], (3921,3936]). The one-constant-lead
  hypothesis (+45..90) is REFUTED; fire 5's lead ≈0 because its windows are
  contiguous.
- DATA (only LUT edit, golden/macos9/sessions/user-corpus-captures/005-lut/
  durations.json): the four op-firing window ends extended into their
  measured cut windows, 0.5 s grid: 19.5→22.0, 61.5→62.0, 81.0→81.5,
  91.5→92.5; all starts kept (caption truth); fire-5 window 124.5–131.0
  untouched; law note appended (incl. the 2796 sub-threshold para-15 typing
  blip, onset 94.0 kept).
- METRIC (scratch recomp/target/005-firelag/, frozen wave-13 flags; baseline
  control perframe BYTE-IDENTICAL vs frozen 005-lut/005.perframe.txt): mean
  MAE **8.5942 → 7.7082** (281 pairs; sum 2414.97 → 2166.00). All 8 former
  ≥20 rows floored: 2751/2766 47.63→6.61, 1851 38.51→9.71, 591–651 ~37→~8.9;
  <20 coverage 273/281 → **281/281**. Only measurable cost: 2436 5.60→8.64
  (para-10 extended caption band overlap, accepted).
- FILES: golden/macos9/sessions/user-corpus-captures/005-lut/durations.json
  (4 ends + law note), tools/005_firelag_probe.py,
  recomp/docs/golden-capture.md (wave-18 section), this addendum. Scratch
  renders/metrics in recomp/target/005-firelag/. No Rust touched; bioclass
  and demo baselines untouched.

## Addendum 2026-10-13 (WalkGeom lane) — walk direction/source law: entry anchor + staged+Δ target

- THE DIVERGENCE: jjfood's VM walk-INS #1/#2/#3 (slots 10/6/3) all carry op-15
  Δ(+395,·) yet #1 ENTERS offstage-LEFT walking RIGHT (−47→348) while #2/#3
  enter OFFSTAGE-RIGHT walking LEFT (723→328, 734→339); our render staged
  everyone at x=−300 and entered left. B (Lucille→−45 walk-OUT) leftward.
- LAW 1 — TARGET = staged + (dx,dy): the op-15 record's Δ is NOT from-cur-pos;
  the recorder stores the STAGED→PIN delta. Recorder chain: FUN_1148_27d6 gate
  FUN_1148_133e → anchor calculators FUN_1120_152a (kind 0: base − origin +
  find(id)->+0x42 @155c/1573) / FUN_1120_1472 (kind≠0: +0x3e @14a4) →
  FUN_1000_402a long → job {…, farptr(anchor result), …} → FUN_10a8_081e
  (decomp hh16_raw.c:25801-25960, job+0x48 wired @25911). Arithmetic-exact on
  all 4 corpus walk-ins: −47+395=348 (Lucille), −67+395=328 (Chuck),
  −56+395=339 (Tiffanie), −262+395=133 (Charlotte, philned); y-law: player
  a.y −= dy (22−5=17, 21−5=16, 34−5=29 = the oracle pins).
- LAW 2 — START = per-actor offstage ENTRY anchor: op-15 parses
  side=(op==1)→0 (token ctor 10a8:0740 @07da); run executor 10a8:0556 walks a
  VISIBLE thing from its current pos (@057f-058b) else takes the group entry
  getter — 1058:0500 returns group +0x12 (default entry x) UNCONDITIONALLY for
  side 0 (@0528; the +0x14 left/right selector 1058:046c @04aa-04b3 serves
  op-1 enter only). Corpus entries: 10→−47 (measured cast default), 6→723,
  3→734, 5→528 (pin+395; philned bbox ≈523-573). Right-side trio satisfies
  entry = 790 − |staged_x| [INFERENCE] — Lucille (staged −47, mirrored-left
  entry) breaks the mirror, so values are frozen per-actor DATA, not a formula
  (no VM cast-table loader recovered; corpus_staged_pos/corpus_entry_x in
  walk.rs are corpus-frozen constants). N law unchanged: N=trunc(|Δ|/8)=49 for
  all walk-ins from either side (1178:0624 @0695-0705).
- LAW 3 — op-3 pin RETARGETS FROM THE JOB: the same-pass op-15→op-3 pair arms
  the pin walk from the walk JOB's current interpolated position
  (WalkDriver::current_pos), not the stale actor pos — the pair renders as ONE
  entry→pin walk N=49 (the oracle's single continuous march per walk-in).
- IMPL (lane files): hwh-logic/src/walk.rs — module doc anchor-law section,
  corpus_entry_x/corpus_staged_pos (+ tests op15_entry_anchor_law_walk_ins,
  op3_walk_out_keeps_from_current_pos: (348,17)→(−45,35) N=49); play_hhi.rs
  WalkDriver — current_pos(), apply_animate staged/entry law, apply_move_to
  job-pos retarget. Unlisted slots fall back to cur pos = frozen behavior.
- jjfood VERIFICATION (walk_trace.tsv): arm rows 193:(−47,22)→(348,17) N=49
  RIGHT + identical pin-retarget; 391:(348,17)→(−45,35) N=49 walk-OUT;
  446:(723,21)→(328,16) N=49 LEFT; 604:(328,16)→(25,13) N=37;
  631:(734,34)→(339,29) N=49 LEFT; 789:(339,29)→(85,19) N=31 — directions and
  N match WalkOracle A (f19-22), C+D (f112-170), F+E (f243-261) exactly.
- GATES: cargo test -p hwh-logic 72/0, -p hwh-app (play_hhi) 20/0, workspace
  0 failed; bioclass frozen procedure byte-identical vs
  golden/baselines/bioclass.perframe.txt (7.9396 @1689); demo --vm-manifest
  mean 5.1766 @181 pairs (both walk lanes frame-neutral there: demo/bioclass
  walk paras collapse under charge).
- [INFERENCE] notes: entry_y = staged_y (VM group +0xa; matches oracle parks);
  the ambiguous 10a8:05f3-05fa `src.x ← job+0x48` line is NOT load-bearing
  (target-side excluded by measurement); B walker identity = dog/JJ (golden
  crop·1.117 affine); recorder text 11c0:1b48/1b63 via 10a8:0320 is replay
  TEXT only. Files: recomp/crates/hwh-logic/src/walk.rs,
  recomp/crates/hwh-app/src/bin/play_hhi.rs (WalkDriver region only), this
  addendum + rows 52/64 notes. Scratch renders /tmp/{bio4,demo4,jjfood_walkgeom}.

## Session addendum 2026-10-13 (agent CertRefresh) — para-15 onset re-measurement: onset 94.0 CONFIRMED (93.5 refuted), no data change; current-tree 005 re-metric 7.7082 → 7.6929

- VERDICT (supplemental >30 px scan law per the philned wave-16 sub-threshold
  rule; band rows 394..412 × cols 330..950, ink (213,216,148) max-channel
  dist < 45, manifest grid): the 46 px blip at VM sample 2796 (93.2 s) is an
  ISOLATED 1-SAMPLE FLICKER, not a typing ramp — band ink 0 px at 2781
  (92.7 s), 46 px at 2796, 0 px at 2811 (93.7 s), full 251 px at 2826
  (94.2 s); the blip's ink occupies band cols 626..644 vs the caption's
  581..684 with only 8/46 shared px — it is not the caption's leading edge.
  Onset 93.5 REFUTED by its own grid sample (0 px); onset 94.0 CONFIRMED;
  durations.json SEGMENTS UNCHANGED (resolution note appended to the LUT
  notes only; the FireLag note's "typing may begin ~93.0 s" reading is
  superseded by this measurement).
- CONTROL RE-METRIC (owned lane item; current tree incl. MissingScene +
  FireLag + sibling ports; frozen wave-13 flags; scratch
  recomp/target/005-para15/): play_hhi 4200 frames / 157 events / 25 speak
  bound 0 unbound (byte-faithful wave-13 shape); goldendiff --vm-manifest
  crop 316,84,957,539: **281 pairs, mean 7.7082 → 7.6929**, median 8.64,
  <20: 281/281, skipped 72 (static tail, unchanged). Drift vs the FireLag
  refined perframe: 4 rows only — 3366 4.86→2.88, 3381 4.85→2.88,
  3396 3.80→2.80, 3411 4.32→4.97 — sibling-lane rows near the 112.2–113.7 s
  shot boundary; the para-15 band rows (2796..2925) are UNCHANGED, so the
  verdict above is independent of the drift.
- GATE: cargo test --workspace 0 failed (294 passed, 13 non-empty binaries).
  No baselines touched (demo/bioclass untouched; 005-lut/005.perframe.txt
  frozen control untouched); no Rust touched.
- FILES: golden/macos9/sessions/user-corpus-captures/005-lut/durations.json
  (notes append only), recomp/docs/ticket-029-certification.md (§6 corpus
  refresh: final 005/philned/jjfood numbers, unlock law, MissingScene +
  FireLag laws, walk-direction law RESOLVED stamp, para-15 verdict,
  op-14/residual IN-FLIGHT stamps), this addendum. Scratch:
  recomp/target/005-para15/ (render-current/, current.perframe.txt).

## Session addendum 2026-10-13 (agent Op14Truth) — op-14 redecoded: show/sound-wave host call, not a stage fade; fade rendering removed (log-only), philned 35.6875 → 35.1957

- DECODE (raw NE bytes + capstone 16-bit disasm at file offset 0x1035f ↔
  1028:155f; string-seg base 0x8c000 verified via 4 string anchors):
  FUN_1028_155f is ONE api host call — it builds the packet {far-ptr word
  pair (offset, segment = the caller's args 3/4), dword 'SUND'
  0x444e5553, dword 'Show' 0x776f6853, word 0} then `les bx,[0x4f0c]` +
  `lcall es:[bx+0x4fc]` on the api object DAT_11c0_4f0c. The fourccs are
  IMMEDIATE dwords in the code at file 0x10390, NOT string pointers —
  Ghidra's "method-name string at 11c0:158e+0x1d" is a dedup garble, and
  its relocated `lcall`s (FUN_1000_47c9/FUN_1000_4106) are render
  artifacts; the raw asm is authoritative. The api family proves the
  semantics: show-open FUN_1028_090a uses api+0x504, show-close
  FUN_1028_09cb api+0x508; pushed 0x9xx words are error-context code
  addresses; the error path strings are the driver/KillIO family. →
  155f is a show/sound-wave ('SUND' inside 'Show') audio-object command;
  NO palette or framebuffer mutation exists anywhere in segment 1028.
- 15fe re-confirmed with the dims refutation: +0xa/+0xc is the element
  container far ptr handed to FUN_10f8_064a (cast-facing reset); the
  wave-12 FadeOutDims "w/h carrier" was a misread of that pointer pair.
  Op-14 stays a kind-0xe token parked at scene+0x2c
  (main16_raw.c:28353-28382); the dir→function mapping (0↔15fe,
  1↔155f) remains UNDECODED (the drain handler was not found) — the
  variant names stay hedged.
- VERDICT: the golden refutation (FadeRamp wave-17) and the decode
  agree — the philned golden shows ZERO visible stage effect at the
  op-14 fires (port luma 80.22..88.61 through every fire window, lit
  cockpit straight through the modeled 16 s black; pairs 2–3 fire after
  the real play end ~tick 6975), and the decoded target mutates no
  pixels, so our render's darkening (15-tick ramps + black holds) was a
  real divergence. FIX = log-only dispatch: play_hhi keeps the decode +
  the TransitionPlayer call record + IDENTICAL events.jsonl fade lines
  ("fade-out 1 0"/"fade-in 1 1" at ticks 3480/3960, 7227/7281,
  8467/8521) and drops the frame-darkening pass entirely;
  fade_level_at/FadeOutDims/FADE_RAMP_TICKS deleted;
  TransitionPlayer::{begin,fade_in,fade_out} kept as the call record
  (fade_out now no-arg).
- A/B (frozen wave-17 chain; fresh render
  recomp/target/philned-lut-logonly →
  recomp/target/philned-logonly.perframe.txt vs stored
  user-corpus-captures/philned/philned.perframe.txt):
  **mean 35.6875 → 35.1957 @506, median 35.07 → 35.03, skipped 0**.
  Render identity: meta.toml/events.jsonl/audio.wav/walk_trace.tsv
  byte-identical; 630 frames changed, ALL inside the modeled spans
  (3480..3975 / 7227..7296 / 8467..8536) — zero collateral. Perframe:
  exactly the 38 window rows changed plus the mean header; every
  non-window row byte-identical. Fade-window means (manifest rows
  3485..3965 / 7235..7295; pair 3 has 0 rows): pair 1 33 rows 41.8810 →
  34.9407 (hold-alone 31 rows 42.3091 → 34.9482), pair 2 5 rows
  40.9611 → 36.9980 — the window rows collapse into the play's typical
  row band, as wave-17 predicted (38/506 rows ≈ +0.45 on the mean;
  measured −0.49).
- FROZEN A/B GATES: bioclass frozen procedure (baseline.sh flags) →
  goldendiff --start 396 --crop-golden 16,48,1296,964: PERFRAME
  BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (7.9396
  @1689). Demo frozen invocation (--capture-start-frame 0
  --render-clamp-tick 8490) → goldendiff --vm-manifest
  demo-vm-capture/vm_manifest.tsv --crop-golden 316,84,957,539: PERFRAME
  BYTE-IDENTICAL vs golden/baselines/demo.perframe.txt (5.1766 @181,
  skipped 6). Zero op-14 in both scripts — the deleted pass was dead
  code there, now proven byte-identical with the rebuilt binary.
- GATE: cargo test --workspace 0 failed (play_hhi 20 tests incl. the
  rewritten op14_dispatch_records_call_and_event_log_only through the
  real Player seam and the trimmed TransitionPlayer schedule test).
- COORDINATION: ResidualDecomp (wave-15 read-only lane) answered —
  windows above, render-side-only scope; their `<25 render luma`
  exclusion must re-run on the NEW render (it finds zero spans there;
  the old stored perframe remains the wave-12 record). The ticket-029
  cert doc and progress.html belong to the CertRefresh lane (not
  touched here).
- FILES: recomp/crates/hwh-host/src/fade.rs (rewritten: redecoded docs,
  dims carrier dropped, level law deleted), recomp/crates/hwh-host/src/
  lib.rs (re-export trimmed), recomp/crates/hwh-app/src/bin/play_hhi.rs
  (log-only dispatch, frame pass deleted, tests rewritten), rows 71/72
  notes, this addendum, docs/golden-capture.md §8 wave-19 subsection.
  Scratch: recomp/target/philned-lut-logonly/ and
  recomp/target/{philned-logonly,bioclass-logonly,demo-logonly}.perframe.txt.

## Session addendum 2026-10-13 (agent V100Scene) — v100 op-8 opening token WIRED: field A IS the scene's SCNE id (no +24); philned 35.1957 → 9.2232, jjfood 54.7118 → 12.9807; bioclass/demo frozen gates byte-identical

- THE LAW (verified visually + semantically, replacing the wave-12 +24
  candidate): the op-8 opening token's A field ADDRESSES THE SCNE TABLE
  DIRECTLY — scene = A, backdrop = Im08 family scene×10 (the same
  family law as the op-18 cut). The +24 shift is the op-18 FEATURE
  field's law only. Evidence: (1) NCC sweep of ALL 54 scene-family
  backdrops (realized-palette Im08 PNGs, luma 0.299/0.587/0.114, VM
  port crops (386,106)-(886,355) of the 1280×768 desktop captures) —
  jjfood opening f10-30 → Im08 170 median 0.6674 (runner-up 440:
  0.2642; the +24 candidate 410 ≈ 0); philned → Im08 110 med
  0.661-0.82 across ALL 515 frames f12-f512 incl. act loop and op-14
  fades (candidate 350 ≈ −0.03..0). (2) Scene names match the play
  titles exactly (SCENES1.RF via tools/scne_decode.py, `sd.read_res(rf,
  b'SCNE', id)`): SCNE 11 'spaceship' (philned), 17 'cafeteria / at
  the food counter' (jjfood), 19 'alien world' (hippie), 26 'operating
  room' (Brndead). The +24 candidates 35 'bathroom'/41 'basketball
  gym'/43 'dance gym'/50 'music store' (SCENES2.RF) are wrong for all
  four titles.
- ACT-1 VERDICT (byte-grounded): philned's Map type-2 slot at raw
  493..706 is a cast/act TABLE (`<<1401 33 1 1>>` records + `<<1434
  3959 0 2>>` act pointer + `<<493 208 0 4>>` sentinel), zero
  executable ops. The whole play (chunk 0, body 1430..12178) carries
  exactly ONE op-8, ZERO op-18, ZERO op-5 with id ≥ 1500 (the scene-
  sound ambience law can't fire; all sound ids < 1500) — the act loop
  repeats the same content from ~@3964 and the opening scene PERSISTS
  for the entire play. Same profile in jjfood. No scene re-set exists
  in either play.
- WIRE (engine order: scene-set → title → placements, the token's
  field order; title seams unchanged):
  - recomp/crates/hwh-logic/src/dispatch.rs: trait `fn
    opening_scene(&mut self, scene_key: i32)` in the v100 group before
    `opening_place`, full VM-proof doc; MockHost records
    `opening_scene {key}`.
  - recomp/crates/hwh-logic/src/dispatcher.rs: HostHooks Opening arm
    fires `opening_scene(*scene_key)` → `title(*open, title)` →
    `opening_place`s; test v100_opening_and_slot_state_dispatch now
    pins calls[0] = `opening_scene 26` for Brndead.
  - recomp/crates/hwh-host/src/player.rs: `fn opening_scene` mirrors
    shot()'s SCNE gate: `lib.resource(b"SCNE", scene)` present →
    `scne_bg_family(scene)` → `set_bg_id(base)` + log; missing-SCNE →
    shot()'s placeholder fill (unreachable for corpus keys
    11/17/19/26). No bg_override guard, mirroring shot() (a cut
    re-sets the same backdrop; pinned renders stay byte-identical —
    demo's `--bg 600` pin gate proves it). New tests:
    opening_scene_sets_the_corpus_backdrops (11→110, 17→170, 26→260,
    19→190 + log assert) and opening_scene_missing_scne_fills_like_
    a_failed_shot_load.
  - recomp/crates/hwh-app/src/bin/play_hhi.rs: apply_action Opening
    arm (PlayerHooks::immediate routes here — single edit point).
  - recomp/crates/hwh-hhi/src/model.rs + tests/parser.rs: docs updated
    candidate → verified law.
- A/B (fresh controls both sides, frozen corpus procedure, --fps 30
  --capture-start-frame 0 --render-clamp-tick 9182/5595, goldendiff
  --vm-manifest --crop-golden 316,84,957,539, shared gd-cache; pre =
  pre-wire binary, post = wired binary; scratch target/scene8/):
  - philned: mean **35.1957 → 9.2232 @506 pairs**, median 35.03 →
    8.54, <20: 2/506 → 504/506. Pre control reproduces the wave-19
    stored perframe (35.1957) exactly. Window split (mean over
    perframe rows): ticks ≤ 250 (n=17) 33.6196 → 13.5309; ticks > 250
    (n=489) 35.2505 → 9.0682. The two REGRESSING rows are ticks 5/20
    (10.82/10.80 → 34.74/34.72) = VM capture frames f2/f4, BEFORE the
    VM's first painted scene at f12 (the scout's NCC oracle sweep also
    starts at f12; the LUT lane's contact sheet shows the title ON
    STAGE from f12): the port stages the scene at tick 0 while the VM
    capture still shows the pre-play stage. Net cost ≈ +0.09 on the
    506-row mean; net win ≈ −26 on the other 504.
  - jjfood: mean **54.7118 → 12.9807 @374 pairs**, median 55.06 →
    13.35, <20: 0/374 → 374/374. Pre control reproduces the stored
    54.7118. Window split: ticks ≤ 250 (n=18) 58.9437 → 9.5737; ticks
    > 250 (n=356) 54.4978 → 13.1483. Improves from tick 0 (open=0, no
    card): 59.15 → 9.76 at ticks 0..111.
  - Both plays: the dark-empty-stage residual is GONE (the ResidDecomp
    finding — no backdrop ever set, port luma R−G −124.5/−69.8,
    Spearman 0.051 — is closed by the one opening scene-set per play).
- GATES: cargo test --workspace 294 passed / 0 failed. Bioclass frozen
  procedure (baseline.sh flags, rebuilt binary) → perframe
  BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (cmp exit 0;
  mean 7.9396 @1689). Demo frozen invocation (--capture-start-frame 0
  --render-clamp-tick 8490, --vm-manifest, --crop-golden
  316,84,957,539) → perframe BYTE-IDENTICAL vs
  golden/baselines/demo.perframe.txt (mean 5.1766 @181, skipped 6).
  Zero op-8 in both scripts — byte-identity by construction, proven
  with the wired binary.
- EVENTS: philned `opening scene_key 11: bg Im08 110`, jjfood `opening
  scene_key 17: bg Im08 170`, both at tick 0 (events.jsonl, post
  renders).
- FILES: recomp/crates/hwh-logic/src/{dispatch.rs,dispatcher.rs},
  recomp/crates/hwh-host/src/player.rs,
  recomp/crates/hwh-app/src/bin/play_hhi.rs,
  recomp/crates/hwh-hhi/src/model.rs,
  recomp/crates/hwh-hhi/tests/parser.rs (doc comment), rows + this
  addendum. Untouched: fade region, walk driver, text.rs, goldendiff,
  bioclass baselines, docs/golden-capture.md, original VM sessions.
  Scratch: recomp/target/scene8/ ({philned,jjfood}-{pre,post} renders +
  .perframe.txt, bioclass-post/demo-post gates).

## Session addendum 2026-10-13 (agent CertFold) — corpus cert fold + post-V100Scene residual re-decomposition (v2); jjfood 12.9807, philned 9.2232 both decomposed; port realization + act-loop content are the owners

- Cert doc fold (recomp/docs/ticket-029-certification.md): §6 corpus
  verification restamped FINAL against the scene8 post-renders (005 7.6929
  @281 281/281; jjfood 12.9807 @374 374/374<20, skipped 61 = render clamp
  5595 < capture ~6510; philned 9.2232 @506 504/506<20, skipped 0; the two
  >20 rows are ticks 5/20 @ ~34.7, the VM's pre-play stage vs the render
  staged at tick 0, net +0.09 on the mean) with all five law paragraphs +
  the ResidDecomp v2 verdict; header dated gate amendment 265/0 → 294/0
  (22 suites re-verified, /tmp/hh/certfold_cargo_test.log); §4 Scene +24
  law scoped to op-18 field0 + new "Opening scene-set law (op-8)" row;
  "Fades + op-14 wiring" row SUPERSEDED (Op14Truth); op-8/12 row bracket →
  "wired runtime consumers (V100Scene)" with the 54.7057→12.9807 /
  35.6875→9.2232 wiring evidence; §5 approximation 1 (FADE_RAMP_TICKS)
  RETIRED, folklore 8 scoped to op-18 (op-8's A field maps DIRECTLY).
- Run-delta note: the scene8 scratch perframe headers read 12.9762
  (jjfood) / 9.2181 (philned) vs the V100Scene-stamped 12.9807 / 9.2232 —
  a ±0.005 run-noise class on the mean (same class as the 0.0061 delta
  the wave-13 refresh flagged); the frozen-chain Python replica
  reproduces the on-disk scene8 perframe rows at delta 0.0000 on all six
  pinned rows per play, so the delta is render-run noise, never chain
  drift.
- ResidDecomp v2 (tools/corpus_residual_decomp2.py — v1 method: chain
  replication gate → static spans → region split → levers; re-run against
  the CURRENT post-V100Scene renders recomp/target/scene8/{play}-post +
  their own perframe; NO fade exclusions since op-14 is log-only; v1
  dark-stage artifacts untouched):
  - Metric-space region split (125×250 luma, share of full MAE, ALL
    rows; static-only in parens): jjfood port 82.6% (82.6%) mean|d|
    25.40; caption band 5.9% (5.9%) 2.45; top chrome 2.2% 6.02; sides
    3.7% (L 3.64 / R 4.33); bottom 0.2%. philned port 77.5% (77.0%)
    16.92; caption band 8.7% (9.0%) 2.58; top chrome 3.0% 5.70; sides
    5.2% (L 3.56 / R 4.18); bottom 0.2%.
  - Floor statement: T1 capture self-noise within static spans 1.2982
    (jjfood, 5800 pairs) / 1.5295 (philned, 12104 pairs); observed
    recomp-vs-VM static MAE 13.0043 / 9.0883; systematic remainder
    (render vs span-mean golden) 13.0188 / 9.5937 — the static residual
    is ~100% systematic. The v1 dark-stage finding ("no backdrop ever
    set; port luma R−G −124.5/−69.8, Spearman 0.051") is CLOSED: port
    mean offsets now −4.02 (jjfood) / −7.35 (philned); static row/col
    profile NCC 0.73–0.94 (statics fit scale 1.00 at the RegLaw offsets).
  - Lever ranking (residual owner order, both plays):
    (1) actor/cel REALIZATION inside the correct backdrop — whole-port
    free-fit gains nothing (jjfood static tick 336: 25.38→25.45; philned
    tick 170: 27.29→51.52 — no placement offset exists; RegLaw dy==0
    confirmed); masked actor sweeps gain ≤1.7 MAE, ≤6% of the port band
    (jjfood static best (−1,0) 24.30→23.54 NCC 0.744→0.747; philned
    (+2,0) 32.12→30.41 NCC 0.626→0.642; dynamic ticks 0.43–0.58 with
    best shift (0,0)) plus a port tone component (render −4.0/−7.4 luma;
    chroma +6.2 greener jjfood / −5.0 less green philned);
    (2) act-loop CONTENT divergence — the render replays act-1
    (compile_act re-walk, approximation 17): philned late rows match
    act-1 content at tick 1475, R-R MAE 7.39 (render self-repeat) vs
    VM-VM 6.26 (the VM's post-timeskip content genuinely differs), late
    statics 11.7 vs mid-play 8.3 (+3.4); jjfood: both sides repeat act-1
    content (R-R 4.16, VM-VM 1.84 at the tick-0 match) — lever small
    (+2.4 late);
    (3) captions — placement exact (bbox ≤4 px both plays), ink +27%
    jjfood / +16% philned = the golden-side chain-luma artifact (wave-11
    ink law), band share 5.9%/8.7%;
    (4) OS chrome — top-bar luma offset −7.99 both plays (2.2–3.0%
    share), sides 2.4–2.8% (chrome realization, out of engine scope);
    (5) philned pre-play transient — 2 rows @ 34.7 (ticks 5/20), +0.09
    net on the mean.
- FILES: tools/corpus_residual_decomp2.py (new v2 driver; imports v1
  tools/corpus_residual_decomp.py as the method library, overrides
  renders/perframe/scratch); installed artifacts
  user-corpus-captures/{jjfood,philned}/analysis/ = corpus_resid2_tick<N>_
  {heat,side}.png (jjfood 336/2736/3876; philned 170/5840/6170) +
  {play}_resid2.json + RESID2_SUMMARY.txt; scratch
  recomp/target/corpus-resid2/ (run logs + JSON). Untouched: Rust source,
  baselines' perframe files, LUTs, other sessions, capture-dir v1
  perframe/PNGs, docs/golden-capture.md.
- GATE: cargo test --workspace exit 0 — 294 passed / 0 failed, 22
  `test result: ok` lines (/tmp/hh/certfold_cargo_test.log, 2026-10-13).

## Session addendum 2026-10-13 (agent CorpusTone) — corpus port tone/chroma residual DISCRIMINATED: cast-selection content mismatch, palette law CORRECT (no code change)

- Question (CertFold lever 1 residue): is the corpus port tone/chroma component
  (render −4.0/−7.4 luma; chroma +6.2 greener jjfood / −5.0 less green philned)
  a per-scene palette, per-play palette, GLOBAL realize difference, or capture-chain tone?
- ANSWER: none of the four — the residual is CAST/CONTENT MISMATCH. The golden
  corpus captures played user-selected characters; the recomp plays script
  defaults. Side-by-side (recomp/target/tone16/sbs_{jjfood_928,philned_680}.png):
  jjfood golden shows poodle + brown dog at the counter vs recomp two human men;
  philned golden shows crocodile (red glasses, yellow shirt) + snouted alien vs
  recomp woman + baby — SAME backdrops, "nearly pixel-for-pixel" per-object match
  on everything else. Best-shift alignment (0,0) MAE 20.7 vs 27.5 at ±4 px
  (jjfood static 333) — registration is correct, the pixels genuinely differ.
- Palette law test (per-SLOT measurement; render PNGs are ctype-3, PLTE index =
  engine palette slot; golden measured over 3×3-uniform-index port pixels,
  MINN 200-400, tools/corpus_tone_map.py + corpus_tone_stable.py):
  - demo (control, same QEMU chain): median |golden − realized| per slot
    2.6–3.0 across all 3 runs; backdrop slots 23/117/74/210/135/50/89 within ±4.
  - philned: hull/backdrop slots EXACT — 240 (8,8,8)→(8.0,8.1,8.2) both runs,
    22 (0,8,8)→(3.6,9.2,8.0), 204 (35,67,57)→(37.6,66.1,52.2), 221, 71, 148
    within ±6; the wildly-off slots (14/28/10/80/241) sit on the character
    sprites (golden croc/alien colors vs recomp human colors at the same
    positions) and vary run-to-run with the content.
  - jjfood: run 696..1161 median |diff| 3.7 (content agreeing); runs 21/1193
    medians 17.4/37.9 = cast disagreement; stable-pixel maps
    (stablemap_*.json) show the same pattern (demo 2.2–4.4 vs jjfood 17–38).
  - Structural: single clut 999 in ALL RFs (ACTORS1-4/MAIN/UNMAIN, byte-identical
    ×5; SCENES/ENGINE/HOLLYWD/SOUND have NO clut), startup-only realize
    (FUN_10f8_05e4, one caller hh16_raw.c:18718) — per-scene/per-play palette
    REFUTED in the data. Fixture byte-exact vs python realize
    (tests/fixtures/palette999_realized.bin).
- Chain tone: bioclass (h264 user recording) carries a CONSTANT port lift
  +13.18/+9.36/+10.68 (tone_table_bioclass.json, 2930 statics) = capture-chain
  signature, constant across 1664 ticks. The QEMU corpus plays show NO such
  global lift on content-agreeing pixels. bioclass's 7.9396 matched DESPITE the
  lift (its frozen quant8 chain absorbs it).
- 005 (v110 demo-derivative, corpus chain): planet370 backdrop port_d
  [+3.04,−1.00,−0.48] (79 statics) — backdrop tone CORRECT; the gray-fill
  screens carry ±10-15 R-side deviations (fill-screen rendering, not the port
  backdrop). Consistent with its lowest corpus MAE 7.6929 (no cast mismatch).
- Root cause mechanism: play scripts carry `Char:` default cast
  (philned.hhi: `Char: 4 4 Phil`, `Char: 2 2 Sid`, …); the deferred
  CharacterSelectDlgProc (FUN_1080_08af, ledger row "UI shell deferred") lets
  the user override; the corpus golden users picked their own cast, the recomp
  headless path uses script defaults → whole-sprite color/shape differences at
  cast positions, which integrate into the measured "tone/chroma" offsets
  (R-dominant jjfood drift = red costume elements; philned G-dominance = the
  croc/alien palettes). demo/bioclass/005 goldens happened to match defaults.
- ACTION: NO palette.rs change (bioclass-safe trivially). Corpus metric
  methodology note: jjfood/philned corpus MAEs (12.9807/9.2232) are cast-locked;
  to compare render-vs-golden content-fairly, pin the golden cast via a
  cast-override harness knob (player/cast law lane, FUN_1170_2010 already
  matched) or mask cast regions; demo/bioclass/005 unaffected.
- FILES: tools/corpus_tone_table.py (per-play tone_table_<play>.json),
  corpus_tone_map.py (png_idx slot decoder), corpus_tone_stable.py (new,
  stable-pixel slot maps), corpus_tone_clut.py (clut inventory + fixture),
  corpus_tone_discriminate.py (verdict assembler). Artifacts in
  recomp/target/tone16/: verdict.json, tone_table_{jjfood,demo,philned,005,
  bioclass}.json, colormap_*.json, stablemap_*.json, sbs_*.png. Rust untouched;
  baselines/goldendiff/docs/golden-capture.md untouched; cargo test not run
  (no Rust change in this lane).


## Session addendum 2026-10-13 (agent ActLoopLaw) — act-loop law REDECODED: ONE act per play (FIRST type-2 Map slot, span as written); philned 9.2181 → 9.0991 @506, tail static; bioclass/demo/jjfood perframe BYTE-IDENTICAL

- THE ACT LAW (byte-verified all corpus plays + VM-oracle proven, replacing
  the "one act per type-2 slot in Map-section order + dispatch_end stretch"
  law): the engine plays exactly ONE act — the FIRST type-2 slot in the flat
  Map slot list, region = (offset, offset+length) EXACTLY as written. Later
  Map sections and appended chunk copies hold stale EDITOR indexes naming
  OLDER story versions; the VM captures prove none of that ever plays:
  philned Map A `<<1434 3959 0 2>>` → [1434,5393) is the whole play (capture
  pixel-static from 222.5s, tail MAE 0.0 f456..f514; Map B's backward slot
  `<<493 706 0 2>>` = Map A's own line, an older draft, and the appended
  story copies at [5393,12192) never show); bioclass Map#1 `<<3524 2730 0 2>>`
  → [3524,6254) (Map#2's backward slot `<<566 2721 0 2>>` = the older story
  version riding Map line 1 — the old "verse-repeat act" — never plays and
  was never VM-observed); demo `<<551 2496 0 2>>` → [551,3047) and jjfood
  `<<499 3374 0 2>>` → [499,3873): single slots, regions IDENTICAL under
  both laws. The old philned act-0 [1434,12192) stretched by dispatch_end
  across three appended story copies: 124 paras, paras 46-124 unbound
  heuristic-holds burning ticks 6675→9182 with duplicate state ops; old
  act-1 [493,1199) replayed the draft mini-scene at ticks 9078-9182 where
  the VM is idle static. The philned slot length 3959 is NOT stale — it
  cuts the story EXACTLY where the VM story ends (final `<< 1 1 2 >>` cue
  inside; the trailing ", doofus." fragment beyond 5393 never speaks).
  bioclass R1 [566,3287)/R2 [3524,6254) both end with the same sentence =
  two overlapping EDIT VERSIONS, same pattern as philned's copies.
- WIRE (clean cutover, recomp/crates/hwh-logic/src/tokens.rs): compile()
  finds the first `slot_type == 2 && offset >= 0` Map slot, region =
  slot span (bounds-checked vs raw len), ONE Act; dispatch_end +
  SECTION_HEADS DELETED; compile_act's Map slot-run skip block DELETED
  (no first-type-2 span covers a Map line in the corpus); the doc comment
  pins the law with the three VM cites. WordReplace table stays FLAT over
  play.chunks (NOT scoped to the act span — the byte-exact demo/bioclass
  gates were produced with it; philned carries zero op-17). dispatcher.rs
  test bioclass_dispatch_moves_exact re-pinned to 1 act (op-15/op-3 pairs
  and Susan moves fire ONCE — the per-act doubling was the artifact).
  Tests: philned_compiles_one_act_first_type2_span ([1434,5393), 46
  spoken paras, 37 textful == the 37 golden caption segments, final cue
  textless with 2 actions), bioclass_compiles_one_act_first_type2_span;
  demo/jjfood/word_replacements tests untouched and green.
- play_hhi.rs: NEW OPT-IN `--idle-tail` flag — after the play's timeline
  ends before the render clamp, hold the final stage and advance_capped
  to the clamp (capture-layer concern, not engine law: the VM capture
  kept filming a static stage post-play, and vm-manifest rows must pair
  across the whole capture; the frozen bioclass/demo procedures do not
  pass it). Stale "first act wins contested text" binding comment
  updated (one act). philned reaches 9182 ticks NATURALLY via the last
  bound segment's window; the flag is a no-op there but generic.
- A/B (frozen corpus procedure --fps 30 --capture-start-frame 0
  --render-clamp-tick 9182/5595 --lut <play durations.json> --font
  original-bioclass/font/font.bin, goldendiff --vm-manifest --crop-golden
  316,84,957,539, shared gd-cache; scratch target/scene8/*-actlaw):
  philned mean **9.2181 → 9.0991 @506 pairs** (V100Scene stamp 9.2232),
  median 8.54, <20: 504/506, skipped 0. Perframe row diff vs the stored
  post control: 445/506 rows BYTE-IDENTICAL (story window untouched —
  the first 45 paras bind identically), 61 changed rows ALL in ticks
  6680..7580 (the old heuristic/act-1 pollution window), ZERO regressed
  rows; tail (tick>6510) mean 11.4529 → 10.6164 and now CONSTANT
  (10.598-10.607 band = pure static stage mismatch, no caption flicker).
  Events: 37 speech_start records (== 37 golden captions), ZERO duplicate
  caption texts (old: 218 records, 35 duplicated — the copies replaying),
  last caption 6510..6675 == VM 222.5s story end, max tick 9182.
- GATES: bioclass frozen procedure (baseline.sh) → 7.9396 @1689, perframe
  BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (git-clean;
  meta.json stamp restored). Demo frozen invocation (--capture-start-frame 0
  --render-clamp-tick 8490 --bg 600 --lut demo-original/durations.json,
  --vm-manifest, crop 316,84,957,539) → 5.18 @181 skipped 6, perframe
  BYTE-IDENTICAL vs golden/baselines/demo.perframe.txt. jjfood frozen
  procedure (clamp 5595, user-corpus LUT) → 12.98 @374 skipped 61,
  perframe BYTE-IDENTICAL vs target/scene8/jjfood-post.perframe.txt.
  cargo test --workspace: 22 `test result: ok` lines, 0 failed
  (hwh-logic 72/0 incl. the re-pinned dispatcher + tokens tests).
- RESIDUAL NOTE: the philned tail now sits at a CONSTANT ~10.6 static
  mismatch (our idle stage vs the VM's idle stage) — act-loop CONTENT is
  closed; the remaining static delta belongs to the port-realization
  owner (CertFold lever split) and to the pre-play transient rows
  (ticks 5/20 @ 34.7, unchanged).
- FILES: recomp/crates/hwh-logic/src/tokens.rs (compile law, deletions,
  tests), recomp/crates/hwh-logic/src/dispatcher.rs (bioclass test
  re-pin), recomp/crates/hwh-app/src/bin/play_hhi.rs (--idle-tail +
  comment), scratch target/scene8/{philned-actlaw,demo-actlaw,
  jjfood-actlaw} + .perframe/.gd outputs. Untouched: player.rs,
  state_ops.rs, palette, goldendiff, bioclass baselines (proven
  byte-identical), docs/golden-capture.md, other sessions' scratch,
  this file's header/other rows.

## Session addendum 2026-10-13 (agent V100Cast) — v100 cast law LANDED: Char castId column IS the art body; philned 9.0991 → 7.2104 @506, jjfood 12.9762 → 11.0119 @374; bioclass/demo/005 BYTE-IDENTICAL

- THE SPLIT (decomp cites, decomp/main16_raw.c): FUN_1170_2010 @33278 keys the
  char DB as `id = FUN_1170_2122(param_1) + param_3 + 1` where FUN_1170_2122
  @33357 reads u16 `*(cast+0x18)` — the base-9 seeding is the v110 roster law
  (slot+10). FUN_1170_1e55 @33213 (per-slot, slots 0..6 off DAT_11c0_2c8c
  @33202) maps roster id → `FUN_1068_0dfc(iVar3)` @33245 → the ACTR record
  (`FUN_10b8_07a5(DAT_11c0_4f44, DAT_11c0_4f46, id, 0, 0)` @12293); family =
  `*(record+8)*1000` @33246-33248. The v100 Char line instead carries the art
  body DIRECTLY in the castId column (field 2): philned `Char: 4 4 Phil` →
  family 4 = Artie the Alligator (golden-verified 4106), `Char: 2 2 Sid` →
  2106, `Char: 1 1 Ned` → family 1 = Larry the Hippie Rat (1106); jjfood
  slots 7/8/10/6/3 likewise carry their own bodies. The designer body_type
  (Phil 17) and the last-column costume (51/5) are NOT the family. ACTR
  inventory (cargo run -q -p hwh-assets --example actr_dump): 0 Narrator,
  1-10 customs (1 Hippie Rat/Larry, 2 Mafioso Anteater/Sid, 3 Glamour
  Lady/Tiffanie, 4 Alligator/Artie, 5 Police Woman/Charlotte, 6 Palm
  Tree/Chuck, 7 Nerd Girl/Billie, 8 Dog Boy/JJ, 9 Cat Girl/Bev, 10 Pig
  Lady/Lucille), 11-22 humans; v110 Char-line trailing numbers == ACTR
  record fields (demo Gus == ACTR 11) — per-play editor snapshots.
- LAW (hwh-host::player::cast_body(play_version, char, lib) — player.rs
  214-242, before the SLICE 33e select_actor_art doc): `play_version >= 110`
  → `lib.actr_by_name(&char.name).body_type` with body_type fallback
  (expression-equal to the old body_type law on the stock cast → v110
  renders unchanged); v100 → `char.cast_id`. Parse stays version-agnostic:
  hwh-hhi CharDef gains `cast_id: u32` (numeric field 2; display_id kept
  verbatim); parser.rs parses it; play_hhi.rs cast block (216-224) calls
  cast_body(scene.play.header.version(), c, player.lib) — log line format
  unchanged. [INFERENCE] the +0x18 base-seeding site in the v100 load path
  is stack-garbled/not emitted in main16_raw.c (the `0x6e <` compare @14996
  is a resource-id check, not a version gate); the split is arbitrated by
  the golden captures (v110 gates byte-identical, v100 vision-matched).
- A/B (frozen corpus procedure --fps 30 --capture-start-frame 0
  --render-clamp-tick 9182/5595 --idle-tail --lut <play durations.json>
  --font original-bioclass/font/font.bin, goldendiff --vm-manifest
  --crop-golden 316,84,957,539, shared gd-cache; scratch
  target/scene8/{philned,jjfood}-castlaw): philned **9.0991 → 7.2104 @506
  pairs** (median 6.96, <20: 504/506 — the 2 ≥20 rows are the unchanged
  pre-play transients ticks 5/20), ALL 506 rows changed, static tail
  (tick 7580) 10.6065 → 8.1542; jjfood **12.9762 → 11.0119 @374** (median
  11.50, <20: 374/374), all 374 rows changed, skipped 61 unchanged. Events:
  philned cast records now `cast 4 body=4` (Phil→Alligator), `cast 1
  body=1`, `cast 5 body=5`; jjfood `cast 7/8/10/6/3 body=7/8/10/6/3`.
  VISION (frame reads): philned f0100 = green crocodile/alligator with red
  round glasses + yellow jacket + striped tie (Phil/Artie) + tan crested
  croc; jjfood f0100 = pink poodle behind the counter + brown dog in green
  cap (JJ) — the customs render.
- GATES (v110 byte-identity): bioclass frozen procedure (baseline.sh) →
  7.9396 @1689, perframe sha UNCHANGED (d9a3d9d020c1f4a00862f5367df57fdd
  883c6b4e before == after); demo frozen invocation (--capture-start-frame
  0 --render-clamp-tick 8490 --bg 600 --lut demo-original/durations.json)
  → 5.18 @181 skipped 6, perframe BYTE-IDENTICAL vs
  golden/baselines/demo.perframe.txt; 005 (--render-clamp-tick 20000, LUT
  005-lut) → 7.6929 @281, perframe BYTE-IDENTICAL vs
  target/005-para15/current.perframe.txt (CertRefresh control). cargo test
  --workspace: 22 binaries, 297 passed, 0 failed.
- TESTS: hwh-hhi tests/parser.rs +v100_cast_ids_carry_the_art_body (philned
  Phil cast_id 4 / body_type 17, Ned slot 1 cast_id 1; jjfood Larry/Sid/
  Tiffanie/Artie/Lucille cast_id == slot) +v110_cast_keeps_the_same_nine_
  column_shape (Gus cast_id 1 body 11; Susan cast_id 5 body 6 ≠ family 15);
  hwh-host tests/player_art.rs +cast_body_version_split (v110 Gus→11
  Gary→16; v100 Phil→4 Sid→2 Ned→1).
- FILES: recomp/crates/hwh-hhi/src/model.rs (cast_id field + CharDef doc),
  recomp/crates/hwh-hhi/src/parse.rs (cast_id parse), recomp/crates/
  hwh-host/src/player.rs (cast_body law fn + import; nothing else touched),
  recomp/crates/hwh-host/Cargo.toml (hwh-hhi dep), recomp/crates/hwh-app/
  src/bin/play_hhi.rs (ONE cast-block swap, log format unchanged —
  lane-adjacent but REQUIRED: the law lives at that call site; flagged to
  Main), the two test files, rows 68/119 above, this addendum. Scratch:
  target/scene8/{philned,jjfood,005,demo}-castlaw + .perframe outputs.
  Untouched: hwh-logic (walk/tokens/dispatcher), goldendiff, baselines'
  numbers (byte-identity proven), docs/golden-capture.md (reported to Main
  for folding), other sessions' scratch.

## Session addendum 2026-10-13 (agent Resid3) — post-cast-law residual decomposition v3

Re-decomposed both corpus plays AFTER the v100 cast law landed (Char castId IS
the art body), to answer: how much of the port share did the cast law already
close, and what owns the remainder. Method: `tools/corpus_residual_decomp3.py`
(v3 driver; method library `tools/corpus_residual_decomp2.py`, pointers
re-pointed to the CURRENT renders — jjfood to the clamp lane's extended
`jjfood-clamp6501` render (6501 frames, 435 pairs, mean 11.0182, skipped 0;
its 374 story rows are byte-identical to jjfood-castlaw), philned to
`philned-castlaw` (506 pairs, 7.2104)). Analysis-only lane: no Rust, no
baselines/LUTs/docs touched; artifacts installed under
`user-corpus-captures/{jjfood,philned}/analysis/{*_resid3.json,RESID3_SUMMARY.txt}`
plus side/heat PNGs; scratch + logs in `recomp/target/corpus-resid3/`.

CHAIN GATE: both plays delta 0.0000 on 6 pinned rows each (replica bar 5e-4)
— v3's independent re-chain reproduces the frozen goldendiff perframes
exactly, including the extended tail row (jjfood tick 6501 pairs 006498).

CAST-LAW DELTA (before = jjfood-post / philned-post perframes; philned's true
pre was actlaw 9.0991 but its perframe is gone, so philned's delta is a
conservative lower bound):
- jjfood: all 12.976 -> 11.012 (-1.964, 15.1% of the mean closed); static
  cast positions 13.004 -> 11.006 (-1.998, n=346); dynamic 12.589 -> 10.994
  (-1.595, n=25); 367 rows improved / 7 worsened; biggest -4.5 @3771-3801.
- philned: all 9.218 -> 7.210 (-2.008, 21.8% closed); static 9.088 -> 7.026
  (n=472); dynamic 9.526 -> 8.148 (n=30); 463 improved / 43 worsened; preplay
  ticks 5/20 ~34.7-35.9 unchanged (pre-play stage mismatch, 2 rows).
- The cast law closed a REAL but minority slice. The port share barely moved:
  jjfood port = 79.8% of MAE after (was 79.5% before), philned 72.0% (was
  77-83% pre-law). Verdict: the humans->customs swap fixed WHO is drawn; what
  remains is HOW the cels are realized.

REMAINDER LEVERS (perframe-mean units; display-space shares for region levers):
1. ACTOR/CEL REALIZATION dominates both plays: jjfood boxes carry 12.588,
   philned 7.677 MAE units per detail tick. Structure inside the lever:
   (a) art realization gap: big boxes with NCC 0.49-0.66, box MAE 34-41
       (jjfood) / 25-32 (philned); +-4px sweep does NOT help -> the cel art
       itself differs from VM (posture/outline/anti-aliasing), not position.
   (b) small-offset cels: recurring static boxes fix under sweep — philned
       [450,22,570,271] every late tick: +2px x -> MAE 14.34 -> 6.32, NCC
       0.873 -> 0.961; jjfood [441,22,570,110] +2px -> 14.99 -> 6.61. A
       sub-pixel/1-2px placement law is worth ~1-2 MAE units on those boxes.
   (c) TWINS (second-instance palette law): probed at 12-16 ticks/play via
       top-2 box palette deltas. jjfood 16/16 MATCH (our second cel carries
       the second palette like the VM). philned 10/12 MATCH; ticks 680 and
       2120 WRONG (VM's top-2 boxes same palette, ours differ) — the only
       twin-law misses; likely boxes mis-picked at those ticks (needs one
       targeted re-probe at true Phil x2 positions, flagged for a landing lane).
2. CHROME (title/frame/sides): 1.014 (jjfood) / 0.808 (philned) — structured,
   stable, needs the window-frame law.
3. CAPTIONS: band share 0.727 / 0.743. NEW all-rows sweep
   (`recomp/target/corpus-resid3/{play}_caption_sweep.json`, probe script
   `caption_sweep.py` there): both-show 239/435 (jjfood) and 337/506
   (philned); when both show, our ink is +10.1% / +11.8% px (heavier font
   rendering) and bbox center is off by (-1,-1) / (-2,-1) px; VM-only never
   happens; WE-ONLY (text held after VM cleared) on 20/435 (4 events: 2196;
   3156-3246; 4821-4881; 5406-5556) and 25/506 (7 events, mostly 45-75-tick
   holds) — the caption CLEAR fires ~1.5-5s late. Caption band tone closable
   0.0000 both plays (L1-optimal).
4. PORT TONE: DEAD as a lever. Per-backdrop per-span constant offsets, both
   mean-luma and L1-optimal search over +-40: optimal offset = 0 on every
   span of both plays; closable 0.0000 MAE units. The measured R-channel
   mid deficits (e.g. jjfood -5.2 R early) are distributed across pixels
   (art/AA), not a uniform tone shift — a tone law would close nothing.
5. ACT-TAIL APPROXIMATION: DEAD. philned last static run 6995..7580: our
   render vs exact-replay counterfactual drift 0.00 (VM-VM self-match 0.01)
   — the render replays the span exactly; the cost is static realization,
   not the act-loop approximation. jjfood's last static run is now the
   extension span (below); no static run shows accumulating-drift signature.
6. EXTENSION SPAN (jjfood 61 formerly-skipped rows, ticks >=5596, now REAL):
   mean 11.0568 vs story body 11.0119; the VM tail has NO motion (0 rows
   self-MAE>5; last motion ~tick 5616) — a pure static hold, and our hold
   matches it BETTER than a replay would (drift -1.94). Covering the span
   costs +0.0063 on the play mean. jjfood new ledger: 11.0182 @435, skipped 0.
   philned already full-span (506/506).

FLOORS: capture self-noise T1 = 1.04 (jjfood) / 1.53 (philned). Static-span
render-vs-VM = 11.01 / 7.03; systematic remainder 10.92 / 7.61. After the
cast law, the corpus means (11.0182 / 7.2104) decompose to: pre-play rows
~0.14 (philned only), dynamic span ~equal to static, and a dominant static
cel-realization term that the lever table above owns.

RECOMMENDED LANDING ORDER (largest closable first), same for both plays:
(1) actor cel realization — the art itself (posture/AA), plus the 1-2px
    placement fix on the recurring offset cels and the philned 2-tick twin
    palette re-probe; (2) chrome window-frame law; (3) caption clear-timing
    (~2-5s earlier clears) + font weight/position. Tone: closed (nothing to
    close). Act-tail/extension: closed by construction.

FILES: tools/corpus_residual_decomp2.py (pointer re-point + docstring),
tools/corpus_residual_decomp3.py (v3 driver, new), analysis outputs +
`corpus_resid3_tick*_side.png`/`_heat.png` in both
`user-corpus-captures/{jjfood,philned}/analysis/`, scratch
`recomp/target/corpus-resid3/` ({play}_resid3.json, {play}_caption_sweep.json,
{play}_run.log, caption_sweep.py). Untouched: all Rust, baselines, LUTs,
docs/golden-capture.md, PROGRESS header/rows above.

## Session addendum 2026-10-13 (agent LandLevers) — BG X-FILL LAW LANDED: scene bg draws 1:1 (500 cols at canvas x=70); five-play matrix re-rendered, ALL FIVE MEANS IMPROVED, all baselines re-frozen

THE LAW (player.rs Port-geometry comment, one call): the VM draws the scene bg
1:1 — 500 cols at canvas (70,21); port interior [70..570), frame cols 69/570
stay chrome (y was already 1:1: 250 rows at y=21). The prior code filled
500→502 at x=69: bg col 0 landed on frame col 69 and the map
floor((c−69)·500/502) lags 1 source col once the lag reaches 1 col — equal to
c−70 for c ≤ 320, −1 after — so EVERY bg feature right of canvas col ~321 sat
+1px right of the VM (rows 21..270). DECODE (premise correction of the
resid3 "+2px actor placement" lever): subpixel per-column 1D profile
registration (philned t2510 + 11 statics; jjfood 4 statics) — Δ0 left half,
Δ+1.00 right half, transition boundary col 321 EXACT; port-frame landmarks
385/886 → canvas 69/570 identity. The resid3 hot boxes [450,22,570,271]/
[441,22,570,110] were the BG's right side, not actor cels (the Phil band
[440..470] is pure bg — Phil sits at scene (72,88) → canvas ~191–301); actors
were always Δ0. Why it hid: the old NCC registration check ran at 250×125,
where a 2-col/500 error is sub-pixel (supersedes the wave-10 L1 "≈0.4%
render-side scale excess" naming — that residual WAS this law). CEO ruling
2026-10-13: LAND + re-freeze all baselines on the law-backed improvement.

FIVE-PLAY MATRIX (frozen flags/LUTs; goldendiff frozen chains):
- bioclass (baseline.sh, START 396, crop 16,48,1296,964): 7.9396 → **7.741**
  @1689, <20: 1689/1689 — the 2× chain needed NO crop change.
- demo (csf 0, clamp 8490, --bg 600, demo-original LUT): 5.1766 → **4.8894**
  @181 skipped 6, <20: 179/181.
- 005 (csf 0, clamp 20000, 005-lut LUT): 7.6929 → **7.4864 @281** (like-for-
  like window = the receipt's 281 pairs; 6.6899 @353 at full coverage).
- philned (csf 0, clamp 9182, --idle-tail): 7.2104 → **6.59 @506**, <20:
  504/506.
- jjfood (csf 0, clamp 6501, --idle-tail): 11.0182 → **10.72 @435**, <20:
  435/435.
ACCEPTANCE: every play improved; no revert. cargo test --workspace: 22
`test result: ok` lines, 0 failed.

RE-FROZEN: golden/baselines/bioclass.{perframe.txt,meta.json} (baseline.sh;
meta mean_mae 7.741, commit f4837a41), golden/baselines/demo.perframe.txt +
demo.meta.json (mean 4.8894 + WAVE-17 note), recomp/target/005-para15/
current.perframe.txt (281-pair window). New renders + perframe:
recomp/target/scene8/{philned,jjfood,demo,005}-x1law(.perframe.txt),
005-x1law-w281.perframe.txt, 005-m4199.tsv (like-for-like manifest), gd-render-
bioclass re-run by the script.

POST-LAW RE-MEASUREMENT (the "+2px actor sub-law" is RESOLVED — it was the
bg): integer dx sweeps on the post-law hot boxes give dx≈0 (best ±1..3 gains
≤1.2 MAE, no systematic shift) — actor placement laws (ACTOR_K (59,14),
verbatim anchor, restage, mirror_init, slot_talk) stand UNTOUCHED. Remaining
philned residual: (a) Phil/Larry ART REALIZATION at the body boxes
([192..288]×[96..224], 50-90 block MAE, dx≈0 — NOT placement; see (b)); (b)
TWINS LEVER VERDICT — REFUTED as a palette law: at ticks 680/2120 the VM and
our render show the SAME sprite/palette in Phil's band (sheets
recomp/target/corpus-resid3/twins_{680,2120}.png); the real delta (zoom
phil_head_680.png): VM = darker green face fill, filled white lens interiors
with pupil dots, contained oval eyes, black crease lines; OURS = brighter
green fill, oversized googly eyes bulging above the silhouette, tiny center
dot, red-only frames — an art-cel realization difference (eye/lens geometry +
face fill; likely wrong body/head cel for the state or a cel-table off-by-one
in the 4102/4106/4107/4152 families). No engine law decoded → NO code change
(the lever's own bar: fix only on decoded evidence).
- CAPTION CLEAR TIMING — VERDICT: DOCUMENT ONLY (no code change). The VM
  caption pages are TTS-paced sentence-group windows with inter-page blanks
  (7–105 ticks) INSIDE each LUT window; the frozen LUT segments are merged
  page runs whose boundaries were discarded at build time, so the VM's
  clear-at-page-end is unmodelable from the frozen LUT (char-proportional /
  equal-duration / proportional-minus-gap all refuted ±40–90 ticks; the
  we-only runs enumerated for both plays; no audio in the jjfood/philned
  captures). The wave-12 op-firing law ("clear at next para start") is DEAD
  for captions. Evidence: recomp/target/corpus-resid3/{clear_probe.py,
  vm_runs.py, caption_sweep.py, vmcap_* sheets}.
- TOOLCHAIN NOTE: homebrew rust 1.96.0 is dyld-broken against llvm 23.1.3
  (missing __ZN4llvm17OptimizationLevel2O0E) — all builds/tests this session
  used rustup stable (cargo +stable); baseline.sh needs `export
  PATH="$HOME/.cargo/bin:$PATH"`. play_hhi/espeak spans write
  $TMPDIR/hwh-span-N.wav — concurrent renders MUST use private TMPDIRs or
  they clobber each other (demo died on span 0; renders are deterministic
  per-process).

FILES: recomp/crates/hwh-host/src/player.rs (bg blit (70,21) 500x250 + dirty
rect + law comment), recomp/docs/ticket-029-certification.md (§2 bioclass
7.741 + floor amendment, §3 demo 4.8894, §4 BgXFill law row, §6 corpus
numbers), golden/baselines/{bioclass,demo}.{perframe.txt,meta.json},
recomp/target/005-para15/current.perframe.txt, recomp/target/scene8/*-x1law*,
recomp/target/corpus-resid3/{postlaw_boxes.py,twins_680.png,twins_2120.png,
phil_head_680.png}. Untouched: play_hhi.rs, walk.rs, text.rs, goldendiff,
LUTs, docs/golden-capture.md, PROGRESS header/rows above.

## Session addendum 2026-10-13 (agent CelBlink) — body-4 idle face overlay LANDED (eyes 4119 + snout 4130 over base 4102, pose==1 guard); philned 6.5900 → 6.55 @506; head/torso base cels still UNDECODED (documented dead ends)

- PHIL RESIDUAL SCOPE: the cockpit Phil (char 4, art body 4, cast body_type 17)
  face residual is an ART-COMPOSITION difference, not placement: the VM draws
  small face pieces OVER a base whose head/torso cel does not match ANY
  extracted full-body/base cel (see dead ends below). Our render drew only the
  base cel (4102/4152 oscillation), so glasses/eyes and snout art were missing.
- ORACLE (hue-aware RGB alpha-MAE vs golden f00055, tick 680, canvas coords;
  masked by |golden−bg110|>40 where noted): eyes 4119 TL (222,114) MAE 22.97
  (all other 26 eye pieces 36–94; mirrored 416x family 72–94); snout 4130 TL
  (198,132) MAE 20.0; face-state runners-up 4140 (198,139) 22.33, 4135
  (198,139) 23.08. NCC-only fits CANNOT separate hue (red vs black frames) —
  RGB-MAE is the arbiter (LawLandLevers bar held).
- PLACEMENT LAW: element TLs are INDEPENDENT of the actor record — mouth
  record+K would land (253,161), 55px off the (198,132) lock; eyes at
  base_net_TL+(38,+1), snout at base_net_TL+(14,+19) (base 4102 net TL =
  (184,113) = record+K+anchor ✓ verified). The prior "+11/+2 placement delta"
  theory is DEAD (it measured against a 4102-drawn-base hypothesis the VM
  does not match below the eyes); the hhi record `<< 8 11 1 Phil's...\0 2 4
  72 88 1 213 65 >>` is parsed faithfully.
- LANDED (recomp/crates/hwh-host/src/player.rs): in the actor draw loop after
  the head-overlay block, body 4 in pristine idle (body4_idle_overlay_active:
  !speaking && !slot_talk && mood==0 && pose==1 — pose FIELD inits to 1, the
  4102 idle family, NOT 0; mood/pose ops and talk latches suppress) blits
  4119 then 4130 at explicit TLs via body4_idle_overlay_pieces() = offsets
  from the base sprite's net TL. Every other body/state byte-identical by
  guard; bioclass {16,15,20,26,11} and demo {16,12,13} cast bodies contain no
  body 4 → gates structurally unaffected (reasoned, not re-rendered).
- DEBUG LAW (cost 4 render cycles): a landed overlay that changes NOTHING is
  a GUARD bug, not a blit bug — probe `idle_overlay` itself; pose==0 looked
  canonical but the live value at tick 0 is 1. goldendiff on a no-op build
  returns the baseline to the last digit (6.59 @506 twice) — treat "exactly
  baseline" as a red flag for unexercised new code.
- METRIC: philned re-render (frozen cmd, target/celblink/philned-stack)
  goldendiff vs vm-manifest: mean 6.55 (was 6.5900), median 6.33, <20:
  504/506, skipped 0 @506 pairs — IMPROVED. Gates: cargo +stable test
  --workspace ALL GREEN (hwh-host 106 passed incl. 2 new: overlay table
  golden-f55 locks; guard pristine-idle-only incl. pose==0 negative).
- UNDECODED (documented dead ends, do NOT re-fit these): the VM Phil
  head/torso base matches NO extracted cel — 4101/4102 (crown band 60.25 @
  (195,114)), 4103 silhouette (76.8), 4104 head (45.2 floor, NO sharp lock),
  4105 torso (80.3 band), mirrored 4151-4156 (63–97), ACTORS1 17xx full-body
  poses (best 1770 NCC 0.384, 27 poses). SCENES1.RF holds NO actor families
  (its Im08 ids = backdrops 110–293 only; the "family 111 : 68 pcs" in the
  loaded library is ACTORS2 body 11 = ids 111xx, not scene-local). Eyes/snout
  ARE ACTORS1 41xx art (≥5× MAE margin) → the base is likely a multi-piece
  stack (4105-design torso w/ cup+clipboard seen in golden, 4104-design head
  crown, 4130 snout) realized from a source not yet extracted, OR drawn by
  the unwired thing-VM (anim.rs, seg-1020). Next lever: diff the isolated VM
  croc pixels (|golden−bg110|>40) against 4105/4104 DESIGNS (vision-level,
  not pixel-level) and locate the true source fork.
- FILES: recomp/crates/hwh-host/src/player.rs (draw-loop overlay block +
  module helpers body4_idle_overlay_pieces/body4_idle_overlay_active + 2
  tests), recomp/target/celblink/{philned-stack/,oracle_sweep.py,
  inventory_im08.py,match_piece.py,vmcroc_f055_isolated.png,pieces_f055_set.png,
  hypA.png,hypB.png}. Untouched: select_actor_art, head overlay, fg overlay,
  state_ops.rs, play_hhi.rs, walk.rs.

## Session addendum 2026-10-13 (agent Chrome961) — theater CHROME resolved: two constant well blocks (Exit panel 11.8, film-reel 12.6) are the WELL-BAND REGISTRATION FLOOR — draw is byte-exact (replica MAE 0.000), MAIN16 furniture pusher decoded, NO code change (FLOOR disposition)

- SCOPE: the wave-18 BioFloor block scan's two CONSTANT structures — Exit panel
  metric rows 75-99 × cols 225-249 (block MAE 11.844, ≈0.24 full-frame) and
  film-reel art rows 100-124 × cols 25-49 (12.627, ≈0.25) — decomposed on the
  caption-off static pool (render rows 826-847 ↔ golden 1222-1243, +396, n=22;
  divergence is caption-independent: same block MAEs as the all-rows values,
  replicated 11.8444/12.6268 exactly).
- DRAW REPLICA (pixel-exact): faithful Python replica of MAIN.RF parse +
  Im08 decode (44-byte BE header, ver 0x101, PackBits, 255-transparent/0-outline)
  + clut 999 + 18-slot Win16 realize reproduces our well band at MAE 0.000 vs
  the render — composition is Im08 961 (0,273) 640×72 + 962 (0,344) 640×117 at
  header anchors, black fill (min 2r+3g+b), realized palette, as landed at 1630.
  Orientation note for future chain work: sips writes TOP-DOWN BMPs (negative
  height) and preserves the flag; a top-down-data BMP with positive height gets
  flipped by sips on read (the certified tool double-flips and stays correct).
- MAIN16 PUSHER DECODED (byte ground truth, closes the 1630 open question):
  MAIN16.DLL seg 54, file 0x857e0-0x858d0, five identical blocks at 48-byte
  stride — `push imm16 0x3be..0x3c2` (Im08 958-962) → `les bx,[0x4f0c]` →
  `call far es:[bx+0x34]` = the SAME DAT_11c0_4f0c+0x34 SetImage slot as the
  955/956/957 port-scenery pushes in FUN_1078_0758; each block takes the scene
  object from [bp+6:bp+8], adds per-id delta 0x27/0x36/0x45/0x54/0x63 (stride
  15), passes anchor fields +0x08/+0x0a, clears flag +0x0e. Well furniture and
  port scenery share ONE engine SetImage path → no well-specific engine offset
  exists.
- REGISTRATION LAW (bioclass 2× chain): golden well content sits 2-4 px HIGHER
  than our render, dx=0, constant across the pool — dark-edge golden y=271 vs
  render 273; per-stripe sub-pixel ≈0.0 (port) → +3.11 @y316 → +4.00 @y431.
  At law-aligned lag the blocks collapse to the chain floor: EXIT canvas tone
  MAE 21.68→6.53, NCC 0.460→0.977; REEL 12.25→3.80, NCC 0.799→0.953; whole
  well 3.19→1.50, NCC 0.827→0.941 (port band ≈(0,0), matches reglaw §5).
- FALSIFICATION (why not LAND): same engine binary, demo 1× chain measures
  the well constant −2 (readout 002 §5), bioclass 2× measures −3..−4 → the
  offset is capture-chain geometry (the 916-row crop for a 910-row canvas adds
  ≈0.007·y progressive upward drift on top of the discrete constant), not a
  renderer constant. A renderer-side well shift is play-independent → would
  regress demo (well −2 → −5), violating improve-or-hold; barred by the 2015
  registration ruling (no chain/renderer change; piecewise law is not affine-
  fixable) and the 1750 capture-artifact ruling (chain artifacts are named,
  never modeled into the render). Even at perfect registration the blocks stay
  ≈3-4× the frame mean: certified-chain metric under hypothetical well dy=+3 —
  EXIT 15.01→7.39, REEL 17.61→11.45 raw, full-frame 9.53→8.85 raw — the
  remainder is high-frequency bright-on-dark chrome through 2× h264 + double
  resample (thin LED dots of the EXIT sign, reel rims).
- DISPOSITION: FLOOR — the two blocks are named, drawn exactly (replica
  MAE 0.000), and reduced to the measured registration + chain floor. No code
  change: player.rs untouched, no re-render, no re-freeze (render uncut → all
  five perframe baselines byte-identical by construction); demo/005/philned/
  jjfood gates unaffected. Well band remains the documented capture floor;
  full evidence recorded in ticket-029-certification.md §2 (Chrome961
  resolution addendum).
- FILES: recomp/docs/ticket-029-certification.md (§2 resolution + addendum),
  recomp/PROGRESS.md (this addendum). Scratch (throwaway, not landed):
  /tmp/chrome961/{lib_chrome.py,step1b_pool_metrics.py,step1b_metrics.json}.

## Session addendum 2026-10-13 (wave 19, lane ResumeGate) — post-reboot environment re-verified: suite 299/0, bioclass byte-identity re-proven from cold start; two v100 tokens tests cut off wiped target/ fixtures

- recomp/target/ found EMPTY post-reboot; rustup toolchain prefix (env -u RUSTC PATH=...) mandatory as documented.
- COLD BUILD green: cargo +stable test --workspace 299/0 across 22 suites (artifact receipt); release goldendiff + play_hhi rebuilt.
- First gate run RED 2/299: tokens::tests::{jjfood_binds_every_speak_record_in_its_own_span, philned_compiles_one_act_first_type2_span} loaded recomp/target/user-corpus-smoke/normalized/*.hhi (wave-11 smoke workaround, wiped). CUTOVER: both tests now load raw 'example hhi/{jjfood,philned}.hhi' — layout-equivalence to the length-spliced normalized copies is already pinned by hwh-hhi tests/parser.rs v100_raw_parse_matches_length_spliced_normalized (raw↔spliced: header/cast/map/map_sections/chunks incl. chunk-index equality), so SubString assertions unchanged. Suite re-run 299/0.
- BIOCLASS GATE re-proven from cold: fresh frozen-defaults render (play_hhi ../bioclass.hhi target/gd-render-bioclass --fps 30 --bg 600 --font ../golden/macos9/sessions/original-bioclass/font/font.bin --lut ../golden/macos9/sessions/original-bioclass/durations.json; no capture-start/clamp flags) → goldendiff --start 396 --crop-golden 16,48,1296,964 → cmp vs golden/baselines/bioclass.perframe.txt exit 0 — 'GATE-BYTE-IDENTICAL', 1689 pairs mean 7.74 (7.7410).
- Ledger header reconciled: recount 50/69 = 72.5% (PAUSE-RESUME right, stale wave-12-era block corrected); row 28 FUN_1098_015b RE-SCOPED porting→deferred (33n precedent) — ledger now zero porting/todo rows.

## Session addendum 2026-10-13 (wave 19, agent ArtieDecode) — Phil pristine-idle BASE art: FIVE-WAY EXHAUSTED NEGATIVE, FLOOR disposition (no code change); CelBlink overlays stand

- Oracle rig: masked RGB-MAE vs philned golden f00055 (canvas = frame-(316,84), backdrop bg110 NCC-located at frame (386,105), scale 1.0); anchors replicate wave-18 EXACTLY (eyes 4119 @ canvas (222,114) MAE 23.78 masked / 22.97 opaque; snout 4130 @ (198,132) 19.71/20.0; runners-up 4140/4135) — rig validated before sweeps.
- A: whole-base sweep, all 372 cels 4000-4899, TL grid ±40: best Phil-scale 4302 40.80 @ (183,110) — margin 1.14× (5× lock standard). Untested ids measured dead: 4106/4107/4157 (npx 100 degenerate). Documented dead ends re-confirmed (4101/4102 52.90, 4104 42.54, 4105 88.06, mirrors 42-88).
- B: head/torso split degenerate (face cut); eyes+snout-footprint-excluded residual sweep: NO piece lock (best 4302 34.94, margin 1.16×).
- C: cross-family sweep — 1435 dim-eligible cels across ACTORS1 1101-10799 + ACTORS2-4 + MAIN/UNMAIN: FAIL (best 9004 48.49 / 16104 53.90).
- D1: MAIN16.DLL / UNMAIN16.DLL / UNLOCK.EXE (the dumper-skipped binaries): NE resource tables EMPTY or non-bitmap-only (UNLOCK 22 resources: cursors/icons/menu/dialogs — zero bitmaps, zero Im08 signatures; 3 raw sig hits in MAIN16 are code bytes). Decoder+palette pipeline proven pixel/alpha-exact on 4119 from ACTORS1.RF before scanning.
- D2: bounded composite stacks (49 stacks, torso×head/prop families, coordinate descent, honest render-error objective): best 68.02 WORSE than single-piece 4302+overlays baseline 43.40 (0.64×).
- D3: costume/hue-remap hypothesis killed with numbers — color-blind luma-NCC over all 1435 candidates ranks documented bases 162-1422/1435 (no body-sized shape lock; eyes family NCC 0.9974 tops); all 13 RF clut/pltt resources (full census; +master+channel permutations+23 hue rotations = 42 variants) applied at exact raw indices: zero locks (max margin 1.18×).
- DISPOSITION: FLOOR — the VM Phil base is drawn from outside every measured surface (not an RF Im08, not in the registration binaries, not a documented-piece stack, not a remap). Remaining forks recorded, not pursued: off-screen engine composition, non-Im08 runtime decode, runtime-generated art (would need VM evidence or an engine-draw-path decode lane). philned 6.55 @506 = the honest floor.
- FILES: recomp/target/artiebase/ (REPORT.md sections 1-12, s1-s14 scripts, sweep JSONs, d2_best_stack.png, d1_ne_dump/), this addendum. NO repo source touched.

## Session addendum 2026-10-13 (wave 19, agent PhilText+PhilDump) — philned act-1 content: NO out-of-span content exists; Map-span law UNCHANGED; golden post-timeskip captions pinned in-span

- Caption dump (band-ink law calibrated on this capture: constants are DIRECT frame coords — the +84/+316 crop offset was tested and REJECTED; ink (213,216,148) max-channel <45; f00108 bbox rows 397-407 cols 562-711 vision-verified): 107 frames scanned (f00100-120 + f00430-515), 43 crops, ink_timeline.tsv. Last ink f00454 (tick 6665); band static from f00455 (tick 6680) to f00515. line2_px=0 everywhere (no two-line captions in either window). Vision transcription (9 runs, all legible): divergence window 4 runs (ticks 1355/1385/1475 'Come on, Phil. Live a little.'/1580), post-timeskip 5 runs (ticks 6305-6665 ending 'it did turn out to be an excellent space adventure.').
- Text inventory via NEW committed example recomp/crates/hwh-logic/examples/dump_philned_text.rs (house style per hwh-assets/examples; dump: recomp/target/philact/textdump.txt, regenerate: cargo +stable run -p hwh-logic --example dump_philned_text): philned.hhi = 12193B raw/12178 normalized, v100, 12 Char lines (Phil slot-4 DUPLICATED: costume 51 vs 5), 2 Map sections (23 type-1, 2 type-2, 2 type-4), single Chunk 0 raw [1445,12193) 402 commands. Act = first type-2 slot #11 <<1434 3959 0 2>>. VERDICT: zero story text outside [1434,5393) — outside regions are the header's stale older-Map tail, Map A/B lines with an older-draft mid-sentence fragment, and the [5393,12193) tail = two appended edit copies of the SAME pre-timeskip story (older drafts: 'open the shuttle bay door', 'in 30 minutes' vs act 'in a half hour'). The only timeskip beat 'Two hours pass.' [3569,3585) is INSIDE the act; golden final caption = para #044 [5272,5361) Phil.
- QUEUE ITEM RESOLVED NEGATIVE: no hidden third region, no act-loop re-entry; the R-R vs VM-VM tick-1475 divergence is timing-level, not content. Invariant PINNED: tokens.rs philned test extended (final-caption para speaker Some(4) ends 'excellent space adventure.' with SubString ⊆ region; 'Two hours pass.' para ⊆ region) — hwh-logic 72/0. Reviewer pass: APPROVED-class (1 MINOR fixed: example slot spans now clamped to EOF with '(CLIPPED to EOF)' marker; 2 NIT comment fixes; dump byte-identical post-fix).
- FILES: recomp/crates/hwh-logic/src/tokens.rs (2 test load paths + pins + comments), recomp/crates/hwh-logic/examples/dump_philned_text.rs (new), recomp/target/philact/ (crops/, ink_timeline.tsv, textdump.txt, calibrate/scan scripts), this addendum. No compile-law change; bioclass/demo/jjfood gates untouched (hwh-logic-only edit).

## Session addendum 2026-10-13 (wave 19, agent CastAB) — content-fair corpus metrics: queue item CLOSED, premise resolved by V100Cast; --force-body A/B byte-identical (Δ0.0000)

- Calibration: frozen corpus renders reproduced EXACTLY with recovered frozen flags (--idle-tail; philned clamp 9182, jjfood 6501): philned 6.55 @506 (median 6.33, <20: 504/506, skipped 0), jjfood 10.72 @435 (median 10.96, 435/435). Receipts recomp/target/castfair/ab.log.
- A/B: --force-body pinning EVERY placed slot to its own in-file castId (philned placed {1,4,5}, jjfood {7,8,10,6,3} — per render 'cast' events; Sid slot 2 never placed, contract's '1/2/4' corrected by the log) → frames diff -rq exit 0 BOTH plays; perframe cmp exit 0 BOTH; means delta 0.0000. The placement law already lands the golden cast (v100 cast_body returns c.cast_id; column golden-verified, test-pinned). Knob pre-existed (play_hhi.rs, ticket-016 probe).
- goldendiff spatial cast-masking REJECTED as an alternative: the frames metric has no region-exclude (crop-golden is a viewport, not a mask); touching the frozen gate tool for content-fairness is metric surgery, barred by the byte-identity regime.
- Residual attribution (post-cast-law, per RESID3 + CorpusTone): philned top lever = actor cel realization 7.677 perframe-mean units (base art undecoded — see ArtieBase FLOOR); jjfood top lever = actor cel realization 12.588 units (per-box NCC 0.31-0.52 with box MAE 34-55: sprite ART content, not placement — dx sweeps ≈0; NEXT natural lane); then chrome 0.808/1.014, caption ink 0.743/0.727; per-backdrop tone closable 0.000; act-tail 0.000/−0.263. Floors: T1 self-noise 1.53/1.04, static 7.03/11.01.
- FILES: recomp/docs/ticket-029-certification.md (§6 wave-19 fold — corpus table restamp + CastFair/PhilAct1/ArtieBase dispositions), recomp/target/castfair/ (renders + perframes + ab.log), this addendum. NO repo source touched; no baseline re-freeze (nothing improved; all frozen gates held byte-identical).

## Session addendum 2026-10-13 (wave 20, agent JJCelId) — jjfood golden cel timelines MEASURED: replay is under a hard {body,1,02/52} lock; 9 measured op-payload→pose-family pairs + per-(body,pose) frame table; static box solved as parked-Lucille wrong-cel

- Oracle (recomp/target/jjcel/, REPORT.md): golden canvas = fNNNNN.jpg crop (316,84,957,539)[:, :640] → 640×455 1:1 with replay frames, NO resize. CORRECTION vs RESID3: its published numbers rode a sips-resampling chain — the '+2' right-half sweep was a resampler phantom; on raw crops everything matches at (0,0) (anchor: [441,22,570,110] @936 MAE 9.56 NCC 0.956 at offset (0,0)). Both renders draw room Im08 170 (scene_key 17) at (70,21), NOT 600 (MAE 18.5-32.3 vs 80+; 600 used only as the fg-mask reference).
- STRUCTURAL: replay locked to {body,1,02/52} — pose_list_family has zero pairs for jjfood rosters {3,6,7,8,10} (only bioclass {20,15,16,13}), no pose-bearing ops, no op-18 shots → single-family lock all 6501 ticks. Golden sweeps (NCC ≥0.88): Billie 7140/7330/7204/7240/7235; JJ 8104/8204/8404/8354(M)/8304/8154(M); Lucille 10241/10340/10290(M) parked; Tiffanie 3104/3304 weak; Chuck never locks. Replay matched golden at only 4/55 body-ticks.
- TL LAW RE-CONFIRMED per-cel: record + each cel's OWN Im08 anchor + K(59,14) reproduces golden TLs exactly — all divergence is cel CHOICE, not placement.
- Static far-left box [70,56,162,176] SOLVED: parked Lucille drawn with wrong cel (replay 10110 vs golden 10290 — both TLs satisfy the placement law; RESID3's 'bit-identical wrong' = constant wrong-cel). NOT scenery (955-962 never approach lock). Tick 126 = VM-only title/entrance overlay (excluded from evidence).
- MIRROR CONTRADICTION (open): golden does NOT key mirrors to speaking/slot (Billie never mirrors mid-speech @936; JJ mirrors only some payload spans; Lucille parks mirrored f90) — the landed speaking=>f52/f54 law is contradicted for v100 customs. Root-law fork recorded (see block 3).
- FILES: recomp/target/jjcel/ (REPORT.md §1-§10, s1-s6 scripts, sweep_c.json, ops_join.json), this addendum. No repo source touched.

## Session addendum 2026-10-13 (wave 20, agent JJCelCode) — measured v100 pose/frame laws LANDED (inert, unit-golden-exact): 9 pose_list_family pairs + op_commit_frame frame table + op_frame pin; base path proven byte-identical by pre-edit re-render

- PRE-EDIT PROOF: fresh current-source render of jjfood cmp vs the frozen castfair A-render → BYTE-IDENTICAL (10.7234 @435) before any edit; the live path really draws 2/52 and the sweep's drawn.json ids were sweep artifacts (omitted the drawn 7102/7152; tick-126 7110 ties 7410 at MAE 0.0 over 219px — phantom room match).
- LANDED: hwh-logic/src/state_ops.rs pose_list_family += 9 measured rows ((7,3)→1, (7,6)→3, (7,9)→1, (7,12)→2, (8,5)→3, (10,3)→2 n=1-annotated, (8,0)→1, (8,3)→3, (10,1)→2; cel-lock ticks + NCC in comments; tentative (7,16)/(7,1) excluded and asserted None) + pub fn op_commit_frame (measured unmirrored frame table; post-review fix: (10,2)→41 per direct 10241 locks MAE 9.56/9.54 D-ratio ≈4.9 — 10240 unranked in all three sweeps, 'tie' claim deleted — (10,3)→40, 10290-twin wrinkle noted). hwh-host/src/player.rs: StageActor.op_frame pin (pinless = frozen 2/52 byte-for-byte incl. fallback chain; +50 twin on mirror), fire_state_op pins on committed family, set_speak_state clears. play_hhi.rs: one line (op_frame: None at spawn). Reviewer NEEDS_REVISION cycle: 1 MAJOR (invented 'tie') + MINORs → all fixed (lifecycle doc: pin survives op-18 shot() restage — unreachable today, open op in REPORT §10.2; cert doc supersession notes) → gates re-green.
- ARMING GAP (honest): play_hhi measured_fire_page is a bioclass-only hardcoded boundary table (TODO(re) since 33e) — jjfood arms exactly ONE accidental op ((10,4,2)@1710 vs Stella's row); chars 7/8 never fire. The laws are LATENT for jjfood until arming is measured (block 3). Golden op-fire boundaries were NOT derivable from existing evidence — inventing forbidden.
- TESTS: hwh-logic 25 (was 24; op_commit_frame table test w/ negatives incl. base-law preservation), hwh-host integration 106→110-class (pose_list_tables extended +9/+2 negatives; NEW behavioral jjfood_op_commit_pins_the_measured_frame walking the real Player loop: (7,Mood,6)→7130 silent draw, (7,Mood,3)→7140 golden-exact, (8,Facing,0)→8104 golden-exact, speak span clears, speak_stop restores 8102). Workspace green.
- FILES: recomp/crates/hwh-logic/src/state_ops.rs, recomp/crates/hwh-host/src/player.rs, recomp/crates/hwh-app/src/bin/play_hhi.rs (1 line), recomp/crates/hwh-host/tests/{player_art,player_shot,player_moves}.rs, this addendum.

## Session addendum 2026-10-13 (wave 20, agent JCFire) — arming attempt REGRESSED (10.7234→10.8258), DISARMED with root cause: facing-id selection is DATA-derived (0563 stored ids +0x10/+0xe, 1b03 speech flip, ACTN turns), not +50 arithmetic; demo/005 baselines re-frozen (stale v15-era)

- MEASURED fire ticks derived from cel transitions (9 entries, sweep_c × ops_join, NCC 0.88-0.994, ±15-tick capture quantization), armed via a tick-keyed table alongside the bioclass page table → jjfood REGRESSED +0.1024 (108/435 rows, ΣΔ +44.54; dominant +0.8339×30 rows at ticks 3141-3546 from the ON-TIME (7,2,9)@3126 fire; pin×mirror-window rows at JJ speaks 3766-3914 +1.40×3). STOP-not-force honored; director ordered DISARM; clean revert (play_hhi.rs back to exactly ONE diff line vs HEAD), byte-identity restoration PROVEN (jjfood 10.7234 cmp exit 0 vs A-render; receipts jjfood-w20/w20r.perframe.txt). Root cause: armed pins drew +50 arithmetic mirror twins where golden draws the un-twinned cel — the engine facing law selects between STORED ids (token 0563: +0x14==0→id@+0x10 else +0xe; speech-start flip FUN_1170_1b03; ACTN pose lists carry op-3 turn entries) = DATA, not arithmetic. RE-ARM PRECONDITION: decode the per-(body,family) facing-id pairs from the decomp + art data (REPORT §10.2). NO cherry-picking of improving rows (would overfit the metric).
- RE-FREEZES (bookkeeping, accepted-lane drift): demo golden/baselines 4.8894→4.7891 @181 (superseded sha d3c11148… recorded; drift pre-dates wave-20 — code provably unreachable: demo has ZERO op-2/op-4 ops) and 005 8.5942→7.4849 @281 (superseded sha 0adfc86e…; 7.4849 matches wave-17 7.4864 within run noise; the brief's 8.3732 was a bad-flags artifact, corrected). baseline.sh case-block only pins bioclass — steps replicated manually; demo.meta.json surgically restamped (law-history notes preserved). PAUSE-RESUME's corpus command should now cite golden/baselines/005.perframe.txt.
- POST-REVERT GATES (all exit 0): workspace suite green; jjfood 10.7234 byte-identical; bioclass 7.741 @1689 byte-identical; philned 6.5518 @506 byte-identical; demo 4.7891 / 005 7.4849 cmp vs re-frozen baselines.
- FILES: recomp/crates/hwh-app/src/bin/play_hhi.rs (net 1 line), golden/baselines/{demo,005}*.{perframe.txt,meta.json}, recomp/target/castfair/{jjfood-w20,jjfood-w20r}.perframe.txt (receipts), recomp/target/jjcel/REPORT.md §10, this addendum.

## Session addendum 2026-10-13 (agent FacingLand, wave-21) — op-12 = ABSOLUTE STAGE FACING lands; slot_talk dropped; jjfood 10.7234→10.1945, philned 6.5518→6.1700; bioclass/demo/005 byte-identical

- LAW (measured, recomp/target/facing/REPORT.md + this lane's VALIDATION.md): `<< 12 slot payload >>` is an ABSOLUTE STAGE FACING — payload 1 → face RIGHT, payload 2 → face LEFT. Latch recorded at dispatch, renders at the FIRST speech stop strictly after dispatch (any char's; pinned by op@1140 → applies in (1476,1551], op@2685 NOT by 2691, Lucille op@2280 → Billie's 2490 stop). The applied side selects the body's base file vs its +50 twin against the PER-ACTOR authored base side (base = walk-in direction, all measured actors): jjfood 7→R, 8→L, 10→L, 3→L(weak); philned (this lane's join, target/facing/philned_join.py × philcel/locks_ph.json) 1(Ned)→R 4/5, 4(Phil)→L 19/19, 5(Charlotte)→R 10/10 — 33/34 clean rows, NO polarity contradiction (reversed polarity fails Ned's pinned 2120/5150 unmirrored anchors). The old talk-overlay `slot_talk` reading is falsified three ways (REPORT §5) and is GONE.
- PORT (7-point, FacingMeasure §6): StageActor `slot_talk: bool` → `facing: Option<bool>` + `facing_at: u64` + `facing_applied: Option<bool>`; `slot_state` records the latch (no art effect); `speak_stop` promotes due latches (`facing_at < stop_tick`, stop-first order at boundary ticks); `select_actor_art`: `talking` = `speaking` only, `mirrored` = applied-latch-vs-base when both are measured, else the v110 expression VERBATIM (`speaking || 13|15|16 && mirror_init` — demo/bioclass carry ZERO op-12 tokens, path dormant by construction; pre-latch v100 spans keep the mirrored talk art via the same fallback, healing Phil @1055 / Charlotte @5840/6005); `body4_idle_overlay_active` drops the always-false `!slot_talk` term; hwh-logic/state_ops.rs gains the measured `base_side_is_right` table. Dispatcher/play_hhi routing untouched.
- TESTS: falsified talk-swap asserts replaced — `slot_state_one_faces_right_two_faces_left`, `slot_state_targets_only_the_named_slot` (facing fields), and `jjfood_op12_facing_projects_the_measured_jj_table`: parses the REAL jjfood.hhi (SceneToken::compile), requires the 17-record op-12 stream (the FacingMeasure §1 table omits Chuck's `12 6 1` @3675 — its saved opstream.txt is truncated; the replay event log dispatches it), drives the measured dispatch ticks between the measured stops, and asserts the 14/14 JJ anchors: base @1311/1476/2511/2691/3981, twin @1551/3126/4341. hwh-logic: `base_side_table_is_the_measured_authored_facing_data`.
- GATES (all exit 0 / green): cargo +stable test --workspace (22 suites, 0 failed; the new projection test green). bioclass frozen procedure → perframe BYTE-IDENTICAL vs golden/baselines/bioclass.perframe.txt (1689 pairs, 7.74); demo frozen invocation → BYTE-IDENTICAL vs golden/baselines/demo.perframe.txt (181 pairs, skipped 6); 005 frozen invocation → BYTE-IDENTICAL vs golden/baselines/005.perframe.txt (281 pairs, skipped 72).
- CORPUS (frozen flags from castfair/ab.log; renders target/facing/{philned,jjfood}-w21): philned **6.5518 → 6.1700** @506 (296 improved / 36 regressed / 174 unchanged; wins: Phil mirrored stretch 2360-2465 + 2900-2915, Charlotte slot-return tail 6495+; regressions: 5315-5470 Ned silent window +1.18×10 — the @3125-class talk-art residual). jjfood **10.7234 → 10.1945** @435 (319/8/108; wins: JJ mirrored 1551-2151, anchors 2511-2691/3981, twin 4470-4926; regressions: 8 rows @4071-4176 inside JJ's own-speech span, same residual class). Both IMPROVED → references written for re-freeze: target/facing/{philned,jjfood}-w21.perframe.txt (+ REFREEZE.md note).
- FILES: recomp/crates/hwh-host/src/player.rs (facing fields/latch/promotion/select_actor_art split/overlay guard/tests), recomp/crates/hwh-logic/src/state_ops.rs (base_side_is_right + test), recomp/crates/hwh-app/src/bin/play_hhi.rs (cast literal fields), recomp/crates/hwh-host/tests/player_{art,moves,shot}.rs (fixtures), target/facing/{philned_join.py,VALIDATION.md,REFREEZE.md,*-w21.perframe.txt,gd-render-*-w21}. Untouched: walk/walk-driver, chrome/stage-fill, text.rs, goldendiff, anim.rs, LUTs, op_frame pin mechanics, mirror_init/membership.

## Session addendum 2026-10-13 (wave 21, lanes ScoutFacing+PhilDraw+PhilnedCel) — decode fleet: facing law framed, Phil data path fully mapped (FLOOR strengthened), philned costume-CLUT + idle face-cycle measured

- ScoutFacing: NO facing-id pair table needed — fork census proves the +50 twin exists for every drawn id; the wave-20 bug is the MIRROR WINDOW TRIGGER; ACTN op-0/1 args = overlay ids (roster*1000+400..738 / +1..31), op-3 turns consumed in undecompiled seg-1088 (bounded open); DB word +0x24 is ×100'd (id = word*100+frame), not a facing alternate; bioclass 15/16 twins data-complete (15102↔15152 class pairs) — the port's 13/15/16 special-case exists because 1060:1c97's initial-facing value is stack-garbled.
- PhilDraw (ArtieBase fork, closes with a STRONGER FLOOR): idle cel id is ENGINE-COMPUTED {body*1000+pose*100+frame} — not stored (write chain: pose-list commit 1ae2 handle bind main16_raw.c:17858-59 → HH16 sprite-table id write hh16_raw.c:33139); LOADER SILENT-SKIP LAW: RF-absent id → zeroed cel obj → zero-size dest → silent visual skip, retried (resNotFound gated out, hh16_raw.c:32238-40); DB id_base = rec[+8]*1000, out-of-range → bases 7/8 (main16_raw.c:33240-42); ACTN roster 4 = 401-407 (cry/laugh/sneeze/stare/tap/write/yawn) referencing exactly 47 ids (4001-4007 faces + 4506-4551 pose-5 bodies); 4005-4007 absent from ALL RFs; strip fork DEAD (4002 = 614×176 fully dense, oracle NCC noise; KEYF sub-rect mechanism has no RF data source). Census: 4100/4108/4109/4123-4129 RF-absent.
- PhilnedCel: philned cast drawn through a COSTUME CLUT (per-index remap; Ned dRGB −22/−82/−49 in BOTH renders — golden-vs-replay comparisons valid; the duplicated Char-line costume columns 51/5 are real); instrument = palette-blind luma NCC + silhouette IoU; Phil body 4 no whole-base lock at 28 ticks (extends ArtieBase) but the composited FACE CYCLES while parked (f64→f65→f17→f14→f10 — VM-animated face independent of payloads; new open law); Ned face-strip timeline; Charlotte pose-state flips; K=(59,14) with EVENT records exact on golden (replay rec_eff deviates by facing-dependent deltas).
- FILES: recomp/target/{facing,phildraw,philcel}/REPORT.md.

## Session addendum 2026-10-13 (wave 21, agent ChuckTail) — jjfood Chuck + tail RESOLVED: state→(member,mirror) cel-selection gap (full-body vs head-only) + walk-cycle-in-place law candidate; worst perframe rows ARE the JJ region

- Chuck: golden idle 6101/6102 (FULL body) / speaking 6131/6134 / mid-speech gesture = walk cels 6517-6527 IN PLACE / parked-left MIRRORED 6354 @ op-3 target (99,44) — replay draws head-only unmirrored 6104 in every state; position law exact everywhere; discriminator band y154-168 = golden shirt where replay draws nothing. Lucille parked-left = full-body pig 10254 @ (66,56) (replay head-only 10110) — same class. RF absence census: rosters 6/8 complete ({6,1,02}/{8,1,02}/{8,1,52} exist); vanish REFUTED (golden boxes carry 4,986-10,697 fg px); strips zero (aspect <3; +250 SetCel mirror law confirmed 34/34 on 65xx↔67xx).
- Tail: op-3 walk to (262,39) DECODED by our VM but executed as instant teleport (charge collapse); golden plays a 90-tick WALK-CYCLE IN PLACE (8510/8104/8526), transits 4701, lands at the op-3 target TO THE PIXEL (4716-4926), turns to exit pose 8302 @ (404,66) and STAYS ON STAGE through 5256 where our replay hides JJ at 4935. Worst rows 4596-4701 (official 15.03 @4656) attributed: JJ region 2.10-3.29 (the spike), Menu +0.5-1.7, Chuck/Lucille flat member-gap floor, backdrop ~10-12.
- FILES: recomp/target/chucktail/REPORT.md (+q1-q3 scripts/jsons).

## Session addendum 2026-10-13 (wave 21, agents ChromeInk+InkLane) — chrome/caption levers decomposed: chrome ~0.50/play closable via decomp-derived band anchor + scenery ring; caption ink = SEALED two-chain artifact (CaptionInkTwoChain)

- Chrome: band anchor −2 + pane rows + 955/956/957 scenery ring → chrome lever 0.80→0.30 (philned) / 1.00→0.50 (jjfood); residual floor = named QEMU near-black lift + sips halos (chain, sealed). Ceiling: philned 6.55→~5.77, jjfood 10.73→~9.96 from chrome+caption band combined (frozen-unit emulation, receipts chromeink s5). IMPLEMENTATION CAVEAT recorded: anchor constants must come from decomp/scene-table ground truth, not measured constants.
- Caption ink: golden corpus ink (213,216,148) vs recomp realized idx 65 (201,186,109); BUT bioclass golden ink measures (159,170,73) (core 191,202,82 — reproduces the player.rs p01394 provenance) — the two capture chains (1× QEMU vs 2× h264) realize the pen differently → SEALED DISPOSITION 'CaptionInkTwoChain': no code change (emulated single-law change measured +0.0796 on bioclass, 1317 rows worse / 0 better); current idx-65 + y0=311 each correct for their calibrated chain. No decomp pen literal exists (3 SETTEXTCOLOR sites = debug-text family). Pagination already frame-exact (32/32, 26/26); ink row: corpus −1 (343/343, 239/239), bioclass aligned (−0.148) — same two-chain split.
- FILES: recomp/target/chromeink/REPORT.md, recomp/target/inklane/REPORT.md (+scripts/receipts).

## Session addendum 2026-10-14 (wave 22, lanes ScoutDebt+ScoutOp12+ScoutPose) — ASM-FIDELITY RE-ANCHOR opens: measured-debt inventory; op-12 chain decoded (no payload-{1,2} branch exists); pose chain is DATA-driven (POSE resources ARE the type-9 records)

- STANDING DIRECTIVE recorded: ASM is the only base of truth; measured golden-fit tables are debt to be retired via ported mechanisms; playback errors = ASM infidelity; target 100% functions byte-identical.
- Debt inventory (ScoutDebt, full table in agent output): MEASURED class = pose_list_family 15 pairs, op_commit_frame, base_side_is_right, speech-stop promotion timing, ACTOR_K/SCENE_AT/SCENE_CLIP literals, caption color/y0, chrome band blends, stage_fill gray, body-4 overlay TLs + guard, head-overlay body-20 rule, 13|15|16 mirror exception (1060:1c97 stack-garbled), measured_fire_page, charge-law ms constants, WALK_SPEED=8 corpus pin. PROCEDURE class = capture-start/clamp, LUTs, goldendiff chain. ASM-CITED exemplars: loader silent-skip (hh16_raw.c:32238), DB fallback (:33240), pose-commit write chain (17858-59), verbatim anchor (33560-61).
- ScoutOp12: the kind-3 (slot-state) fire chain arm→clear→fire decoded (FUN_1160_0324/0389/03d1/047c, five slots +0x04/+0x0e/+0x18/+0x22/+0x2c, kinds 4/0x13/2/{3,0xf,0x10}/0xe); applier FUN_1158_10a0 two arms (payload==0 → FUN_1198_15da record longs +0x19/+0x1d/+0x21; payload!=0 → FUN_1198_14e7 four words) + FUN_1158_0eec proxy add/remove at token+0x6e. NO payload-{1,2} facing branch exists in MAIN16 (coverage complete) — the facing behavior emerges from record fields consumed by the HH16 cel-id computation (hh16_raw.c:9800-9805 read-only).
- ScoutPose: FUN_1018_23d0 verbatim (drain; for each type-9 op record push node with payload at rec+0xe; commit); FUN_1018_2259 payload MATCHING against RefArray entries via FUN_1000_0ef4 (bounded prefix); RefArray FUN_10b8_0ec1 (+0x04 count, +0x08 entries, stride 4, Bad_index_for_RefArrayBase); seg-1088 ACTN loader UNDECOMPILED (past ~0x1e5x, bounded open); ACTN op args = absolute sprite ids (op0 body roster*1000+n 500-738, op1 face +1..31, op3 turn 1-8).
- FILES: recomp/target/{facing,jjcel,phildraw}/REPORT.md + agent transcripts; this addendum.

## Session addendum 2026-10-14 (wave 22, agent SlotPort) — seg-1160 ARMED-SLOT MACHINERY ported executable: fire timing now derives from the ASM pump structure; five-play byte-identity held

- LANDED (jobs.rs/dispatcher.rs/play_hhi.rs): ArmSlot (arm/clear/fire 1:1 from FUN_1160_0324 :31955-80 / 0389 :31982-32003 / 03d1 :32005-39 — param order settled by capstone on seg 1160 @ file 0x6f000: *slot=record handle, slot+4=0, +8=1, 047c(kind), +9=1); SlotPending = 047c min-merge verbatim (:32041-75); ArmSlotSet = five slots in the 02ea drain order; SlotDrain queue surface (arm→clear→fire per pump re-entry; receipts slot_trace.tsv); JobKind map op-2→kind 4, op-4→kind 2, op-12→kind 3 (shared +0x22).
- DRAIN LAW: fire timing now derived from the ASM pump structure (arm pass → clear pass → fire pass per re-entry; fire-once; last-write-wins across same-re-entry pileup = the engine's convergence, pinned by the jjfood @4590 batch). This REPLACES the wave-21 measured speech-stop promotion timing — the commit moment is the drain's, and the ticks coincide with the prior law on all five plays (the player consumption keys the same re-entry; no player.rs integration needed).
- measured_fire_page RETAINED as the CUE ENCODER (record→page position is still measured; TODO(re) now points at the port: record text offsets out of hwh-hhi would retire it).
- GATES: all five EXIT 0 (bioclass 7.741 @1689; demo 4.7891 @181; 005 7.4849 @281 sk 72; philned 6.1700 @506 vs facing-w21 ref; jjfood 10.1945 @435 vs facing-w21 ref). slot_trace receipts: bioclass fires exactly at 997/1061/1172/1372/1515/1671; jjfood 17 op-12 fires at 750×4/1515/2280/2490/2955/3810/3915/4185/4590/4935×4/5595 — including the @2685 NOT-at-2685 falsifier and the @4590 last-write-wins batch. Suite: 0 failed (hwh-logic 26 incl. 6 decomp-quoting tests; play_hhi 22 incl. 2 drain tests).
- FILES: recomp/crates/hwh-logic/src/{jobs,dispatcher}.rs, recomp/crates/hwh-app/src/bin/play_hhi.rs, this addendum.

## Session addendum 2026-10-14 (wave 22, agent PoseDataPort) — DB/POSE data path ported: seg-10b8 type registry decoded (type-9 records = the corpus POSE resources); measured tables demoted to test oracles; capstone settles the 1ae2 commit as TWO FAR POINTERS

- DB REGISTRY DECODED: MAIN16 seg 10b8 registration blocks (file 0x3b8e1-0x3ba90): ACTR=1 AMBT=2 SCNE=4 VOX=5 ROLE=6 HBBY=7 ACTN=8 POSE=9 MOOD=10 EXPR=11 Im08=12 snd=14 — the 'type-9 op-record array' IS the corpus POSE resources (88 = 4 slots × 22 rosters). DB handle population is ENGINE-side undecompiled (MAIN16 seg 1000 file 0x579-0x5b8 stores DAT_11c0_4f44/46 from lcall(0x1e); no MAIN16 writer).
- BYTE FORMATS (corpus-verified): POSE = {u16be side (1=L/2=R/0=unset), u16be slot 1..=4, u16be cap_len, NUL-padded mac_roman caption} + Borland +2 stored-length fudge; MOOD (MAIN.RF, 20 names/17 ids, alias rows carry canonical ids 4/6/14); EXPR (460, id = roster*100+mood) = {mood, face, word}.
- PORTS: hwh-assets/src/db.rs (NEW) — RefArrayBase (FUN_10b8_0ec1 :16791-806, Bad_index_for_RefArrayBase → typed BadIndex), FUN_1000_0ef4 bounded strncmp, tagged accessors +0xe/+0x1e/+0x2e (FUN_1088_1e06/1e24/1e42), PoseDb open/count/fetch (FUN_10e8_1c3f/1c73 laws), match_payload (FUN_1018_2259 law), commit_sequence, MoodTables. state_ops.rs: pose_list_entry (payload → MOOD canonical → ACTN roster*100+p) + committed_pose_states; pose_list_family/op_commit_frame signatures kept, delegate to db:: bindings, byte-identical outputs asserted over 11 rosters × payloads 0..=20 — the measured tables now survive ONLY as test oracles; production reads DATA.
- CAPSTONE SETTLEMENT (reviewer-forced): 10d0:1bbf-1bfa disassembly (seg 10d0 @ file 0x41c00) — pushes node+10/node+8 then popup +0x17/+0x15, lcall es:[bx+0x244], add sp,8: the 1ae2 commit consumes TWO FAR POINTERS (the record's rec+0x16 handle + the +0x230-acquired popup pair, 32-bit NULL-tested at 1b5c-1b70). The initial '{pose id, word} = {slot, side} values' identification was WRONG (rec+0x16 is the far caption string 2259 strncmps — the two readings now agree). match_payload prefix direction corrected (RECORD caption byte-prefixes the op string; differential tests both directions). Docs re-claimed to exactly what the code is (pose_list_entry = measured key-space projection pending the 2259 string-law integration).
- GATES: cargo +stable test --workspace green (316+ tests; db 10, state_ops 7 new/moved); zero render delta (player.rs untouched; legacy signatures asserted byte-identical).
- FILES: recomp/crates/hwh-assets/src/{db.rs,lib.rs}, recomp/crates/hwh-logic/src/state_ops.rs, recomp/crates/hwh-logic/Cargo.toml, recomp/crates/hwh-app/src/bin/play_hhi.rs (doc char), this addendum.

## Session addendum 2026-10-14 (wave 23, lane WalkVM) — walk execution wired the ASM way: the ported thing-VM is the per-tick walk stepper; WALK_SPEED pin retires to thing data; five-play byte-identity held

- CRUX DECODED (record binding, byte-settled from the binaries — the /tmp dumps are gone; re-derived with `tools/dis_ne.py`, NE segment tables pinned per file: HH16 segtab @ne+0x40 base idx 1, MAIN16 @ne+0x20 base idx 5, both verified against decomp annotations + known cites): the stride-8 op-list program is NEVER fetched per tick by the thing drain. FUN_1020_1412 reads ONLY 13-byte records (hardcoded `*0xd` over thing+0x20, cursor +0x1c, count +0x1e — hh16_raw.c:7316-7330). The stride-8 reader 1070:1f1a (prog+0x20 base, count prog+0x1e, `shl bx,3`) exists ONLY inside the MAIN16 runner 1178:03c8 (cursor job+0x17, dispatch cs:[bx+0x564]={0420,0484,04ad,04b3,04d8}), whose handlers TRANSCRIBE each record into ENGINE-API calls — api+0x0c = HH16 1020:1b35 (op1+wait(-1)), api+0x24 = 1020:1cca (op3), api+0x30 — appending 13-byte records into the target thing. The 1050 binder (1a91-1bc1, called from the 1897 poster with the five actor-held thing slots +0x4e/+0x5d/+0x6c/+0x7b/+0x8a) does the same transcription per idle slot (SetCel pose bases [actor+0x9b]+0x13/+0xa, api+0x24(·,−6) pacing); arm/disarm gate 1050:16da ([+0xa4]==0 && queue && [queue+0x17]==0). The program object's +0x1e/+0x20 fields mirror the thing layout because both are record blocks — the binding maps by TRANSCRIPTION through the api builders, never by aliasing 8-byte records into the 13-byte fetch. `WalkVmHost` (play_hhi) applies the op6 lands through the new `Player::abspos` seam (the 1020:1b03 prop-6 equivalent; facing fields untouched).
- RETIREMENTS: WALK_SPEED pin GONE — walk::DEFAULT_THING_SPEED = 8 is thing+0x2b DATA (only writer SetSpeed 1058:088b ← 1138:1d50 SetThingSpeed ← 1040:1634 script SetSpeed; corpus token census: NO play carries the op, so every walk reads the init; the walk driver reads it per arm via WalkDriver::thing_speed, the SetSpeed seam `set_thing_speed` is wired awaiting the script opcode). The WalkDriver is no longer a stepper: spread-walk positions flow through the ported FUN_1020_1412 drain (anim.rs ThingVm, one ABSPOS+wait(-1) record group per engine tick — wait(-1) defers, timescale 0; completion = the 1020:1865-18b5 cursor==count free). WalkJob keeps ONLY the 0624 cadence law (N + endpoints + the retarget interpolation point).
- BOUNDED-OPEN (documented in-code, not hidden): (1) the corpus op-list PROGRAM BYTES (compiler 1070:10f6 outputs were never dumped) — the armed OpList carries no records, the runner's five-handler dispatch + completion are ported and tested in walk.rs; (2) the api+0x14 arm-time placement write — on a fresh walk VM the op1 anchor echo would land (0,0), and every corpus spread walk pins the no-placement behavior in the frozen perframes (same-position no-op everywhere but the Charlotte entry) — reconciliation needs the entry-anchor visibility data; (3) the COLLAPSE selector — the HH16-side queue-path chooser is exported-API driven (1050:1dfd/235e/249c have ZERO MAIN16 callers); the corpus law stays `collapse iff N ≤ the para's speech span` (the charge decision at the dispatch hooks, unchanged — the engine's sync-flush drain branch that realizes it IS ported and tested in anim.rs op3); the fallback speech-hold ms constants are the speech lane's stand-in for the unrecoverable VOX length (ScoutDebt MEASURED class), not walk-owned.
- GATES: five-play matrix ALL EXIT 0 — bioclass (goldendiff --start 396 --crop-golden 16,48,1296,964 per baseline.sh AMENDMENT 2: mean 7.7410 @1689), demo (--vm-manifest demo-vm-capture --crop-golden 316,84,957,539: mean 4.7891 @181 sk 6), 005 (--vm-manifest 005-lut --crop-golden 316,84,957,539: mean 7.4849 @281 sk 72) — each cmp vs golden/baselines/*.perframe.txt EXIT 0; philned (6.1700 @506) and jjfood (10.1945 @435) — cmp vs target/facing/*-w21.perframe.txt EXIT 0. Every render's frames also diff -rq BYTE-IDENTICAL to the w21 gate frames, and walk_trace.tsv identical on demo/005/philned/jjfood. Render receipts: target/walkvm/{bioclass2,demo,005,philned,jjfood}/frames + *.perframe.txt. Suite: cargo test --release green (350; walk 10 incl. the SetSpeed N-halving law; anim +1 thing+0x2b; play_hhi +1 VM-transport arm).
- FILES: recomp/crates/hwh-logic/src/walk.rs (DEFAULT_THING_SPEED + RECORD BINDING module doc + OpList::is_done), recomp/crates/hwh-host/src/anim.rs (thing speed field +0x2b, set_speed/speed/is_idle; UNWIRED→WIRED doc), recomp/crates/hwh-host/src/player.rs (Player::abspos seam ONLY), recomp/crates/hwh-app/src/bin/play_hhi.rs (WalkState{job,vm,list} + WalkVmHost + VM-draining WalkDriver::tick + hooks/pump speed sources + tests), recomp/crates/hwh-logic/src/jobs.rs (3-line WALK_SPEED rename), tools/dis_ne.py (NEW: NE segment disassembler the crux was re-derived with).

## Session addendum 2026-10-14 (wave 24, lanes ResProxyPort+ActorMaintPort+ShellLoaders) — shell/maintenance modules LANDED: ResProxy capstone handler decode, token enter/exit + pose/verb menu ported (dormancy refined), UNLOCK shell loaders three-tier port; five ledger flips applied

- ResProxyPort: FUN_10c0_0667 → hwh-assets::resproxy — the decomp stops at the dispatch stub and the handlers are ASM-only: capstone-decoded via tools/dis_ne.py (seg 10c0 @ file 0x3cc00) — 12-type registry, 13-word handler table, per-type alloc sizes = the wave-7 census; body main16_raw.c:16925-16984 + asm 10c0:0689-0b5b.
- ActorMaintPort: FUN_1018_0f2b → hwh-host::maint (token_enter_exit_0f2b) — capstone-verified seg 1018 ordinal 4 @ file 0xa000, body 0x0f2b-0x1273 (main16_raw.c:6881-7233); FUN_1018_0ded → hwh-host::maint (pose_verb_menu_0ded; main16_raw.c:6743-6848) — DORMANCY REFINED: raw asm shows the unemitted 1018:0x1274-0x130c block calling it @0x129e, and seg-1188's compositor far-calling that @seg50+0x151b with the same 5-word frame as the 0f2b row @+0x1493 — the wave-10 'ZERO callers' claim is replaced by the capstone-cited caller.
- ShellLoaders: three-tier port → hwh-host::unlock_loader — FUN_10b0_0321 (unlock_raw.c:24882-24899; asm 10b0:0321-0372) and FUN_10b0_0373 (unlock_raw.c:24903-24920; asm 10b0:0373-03bc; the decomp's literal 0x1000 GetProcAddress arg is a Ghidra DS artifact — the real arg is the word param at [bp+6]); byte-matched strings per the lane.
- LEDGER FLIPS + RECOUNT: five rows deferred→ported (10c0_0667, 1018_0f2b, 1018_0ded, 10b0_0321, 10b0_0373); header restamped 56/69 = 81.2% → 61/69 = 88.4% (matched 22 · ported 36 · no-op 3 · deferred 8). ARITHMETIC: 22+36+3 = 61; 61/69 = 88.4% — the brief's expected 62/69 = 89.9% was flagged, and the director acknowledged same-day it was a brief arithmetic error (56+5=61; deferred 13−5=8): five flip notes transmitted, five applied, no sixth note and no fourth lane exist. Remaining deferred (8): 1030_0be4, 1030_1378, 1098_1fa3, 1098_015b (the Win16 surface rows) + 1080_1150, 1080_2633, 1080_08af, 1080_111f.
- FILES: recomp/crates/hwh-assets/src/resproxy.rs, recomp/crates/hwh-host/src/maint.rs, recomp/crates/hwh-host/src/unlock_loader.rs, this addendum.

## Session addendum 2026-10-14 (wave 25, agent ScoutWin16) — the 8 deferred shell bodies contain ZERO direct Win16 API calls: the rows port against a minimal helper trait, not a user32 ABI

- Consolidated import tables catalogued (KERNEL seg 11c8 hh16_raw.c:38981-39404; USER/GDI/COMMDLG/MMSYSTEM seg 11e0 main16_raw.c:44722-47693 ~150 entries incl. full dialog/waveout/timer surface) — for the eventual full-binary arc.
- THE FINDING: none of the 8 deferred bodies (1030_0be4, 1030_1378, 1098_1fa3, 1098_015b, 1080_1150/2633/08af/111f) contains a single direct Win16 call — the nearest surface is one helper away. Minimal helper set: GetDC/ReleaseDC/SelectObject/DeleteObject/RealizePalette/CreateFontIndirect/SetBkMode/SetBkColor/SetTextColor + GetProcAddress/GetModuleHandle/GetWinFlags + GlobalAlloc/Lock/Unlock/Free/Handle (DGROUP fn-pointer slots DAT_1150_8e16-8e28 hh16:1881-97, DAT_11c0_50a2-50b4 main16:1360-80, DAT_1150_84fe-8510 unlock:1878-94). Data deps: DAT_11c0_4f0c vtable base, *0x1498 screen-DC struct, DAT_1150_0032 (GetWinFlags-derived).
- FILES: agent transcript; this addendum.

## Session addendum 2026-10-14 (wave 25, agent HH16Speed) — walk-job speed ctor literal is 20, NOT 8 (sole +0x2b writer, 100-segment exhaustive sweep); "exported to HH16" REFUTED (MAIN16 not imported; the 1050 trio is dead code)

- THE STORE: 1178:02e7 `mov word ptr es:[bx+0x2b], 0x14` (file 0x75ae7, bytes 26 c7 47 2b 14 00) — the ONLY walk-job +0x2b writer in either binary (capstone+skipdata sweep over all 57 MAIN16 + 43 HH16 segments, 125 raw hits triaged). Read once: 1178:06ef → N = trunc(dist / [+0x2b]). Derived-class ctors (entry 57) write no +0x2b. No rep-movsw template path.
- QUEUE PATH BYTE-CORRECTED: poster 1050:13db (entry 15; 1030:13db is an unrelated dtor at the same offset) → `mov ax,[bp+6]; add ax,0x17` (queue+0x17 job slot) → lcall fixup targets 1158:0624 (the orchestrator: loops [+0xc], vtable dispatches, helpers 1140:0324/047c/0536/0389/03d1, 10b8:0ec1) → vtable slot runs 1178:0624. The wave-23 '1050:13db → 1178:0624' direct edge was wrong; wave-23's offset was right.
- 'EXPORTED TO HH16' REFUTED: HH16 imports only COMMDLG/DDEML/GDI/KERNEL/MMSYSTEM/USER/WIN87EM — MAIN16 is NOT imported. MAIN16 exports exactly 2 ordinals (WEP seg1:0x00d1, _SCRIPTMAIN seg2:0x1e00). The trio 1050:1dfd/235e/249c: ZERO references anywhere (no fixups, no HH16 imports, no immediates) = dead code. Real channels: HH16→MAIN16 via GetProcAddress(_SCRIPTMAIN) hh16_raw.c:25102; MAIN16→HH16 via the api table {off,seg} pairs filled by FUN_1078_036d (validated: pair(6,7)=1020:1b35 = api+0x0c, pair(0x12,0x13)=1020:1cca = api+0x24).
- DIVERGENCE FLAGGED (honest record): the engine ctor literal is 20 (→ N=6/19 on corpus geometry) while the corpus replay fits 8 (→ N=15/49); 2fps golden captures cannot resolve N (6-tick walk < one frame gap). Recorded in walk.rs docs; the corpus-fit 8 remains the harness calibration pending a chain that can arbitrate.
- FILES: recomp/crates/hwh-logic/src/walk.rs (docs), recomp/target/hh16speed/, this addendum.

## Session addendum 2026-10-14 (wave 25, agent Seg1088Decode) — seg-1088 bounded-open CLOSED: tail is the HBBY proxy class + ROLE helpers; the ACTN chain byte-proven END TO END; actn op-3 semantics CORRECTED (wait, not turn)

- SEG-1088 TAIL VERDICT: NOT the ACTN loader. It is (a) the HBBY ('Hobby') Borland streamable proxy class (ctor FUN_1088_1b5c alloc 0x42 called from the ResProxy HBBY handler 10c0:076f; loader vfunc FUN_1088_1c5f streams three sub-blocks → +0xe/+0x1e/+0x2e; static vtable 0x1ebe, name 'Hobby' @0x1ef0) + (b) ROLE type-6 helpers (FUN_1088_1d63/1d8f/1e60 + the tagged accessors 1e06/1e24/1e42).
- THE ACTN CHAIN (byte-proven): (1) per-family descriptor (DB type 0) FUN_1068_0e9a (1068:0e9a-10b0): name subblock → +0xe, EIGHT u16be words → +0x20..+0x2e with +0x24 = THE ×100 FAMILY COLUMN (reads at 1068:0f21-0f2c; the 12660/12715/12949 consumers read obj+0x24); three id lists off base = family*100 (imul ax,ax,0x64 at 1068:0fac/0ffb/0x1049): HBBY type 7 1-based → +0x30, ACTN type 8 0-BASED → +0x40 (FUN_10d0_12ae), MOOD type 10 1-based → +0x50. (2) ACTN proxy (type 8) ctor FUN_1070_18de (alloc 0x3f; op array +0x20); Read 1070:1a14-1bbf parses the FORK bytes byte-perfect (stride-8 records via FUN_1070_1f1a: elem+4=op, elem+6=arg); op0 REBASES arg to (id/100)*1000 + arg%1000 (1070:1b50-1b93 — identity on all 183 fork records); op1 stores arg VERBATIM + sets proxy+0x3e=1 (cross-roster faces like ACTN 101 → 23001 survive); op3 stored verbatim. (3) THE RUNNER 1178:03c8 consumes the same stride-8 records: tag0 SetCel api+0x0c (arg +250 walk bias if job+0x11; api+0x24(thing,1) when job+0x12==0), tag1 face api+0x30, tag2 HALT, tag3 WAIT api+0x24(thing,arg), tag4 stop, >4 fatal at DGROUP:0x2cc8.
- OP-SEMANTIC CORRECTION: actn.rs's prior 'op 3 = turn 1-8' is WRONG — op-3 args 1-8 (one record uses 13) are frame-WAIT ticks for the pacing verb; FACING IS POSE RECORD DATA (db::PoseRecord.side) — independently corroborating the wave-21 facing law. Sprite composition law: cel = family*1000 + n (1170:1ed6/1ee8/1ef9, 10d0:12ff, 1058:02e5-0342 three-level family*1000+j*100+cel j=1..4). FUN_1170_1e55 fallback ids 8/7/8 past the last descriptor.
- PORTED: actn.rs module doc rewritten; new pub items with disassembly cites (RunnerTag + runner_tag_dispatch_law; family_of_action; engine_body_cel = (id/100)*1000 + arg%1000, identity asserted on all 183 fork records + the ACTN 101 → 23001 face pin; cel_base law); db.rs action_list_ids (0-based per family). Bounded-open remaining: type-0 descriptor stream CONTENT + HBBY/MOOD logical→physical id maps (behind api+0x4bc, resproxy's documented boundary); FUN_1088_1e60 ROLE key semantics.
- GATES: workspace 22/22 green; hwh-assets lib 47 incl. the new law tests.
- FILES: recomp/crates/hwh-assets/src/{actn.rs,db.rs}, recomp/target/seg1088/DECODE.md (+fixups/xrefs/rfdump tools), this addendum.

## Session addendum 2026-10-14 (wave 27, lane Seg1088Maps) — api+0x4bc CLOSED: it reads the RF resource bytes through a cursor; DB registry is 0-BASED (wave-25 fetcher labels corrected); HBBY/MOOD id maps retired to data

- THE STREAM PRIMITIVE (byte-settled, fixups applied — tool recomp/target/seg1088/maps_decode.py, full table api_table.json): the api table (DAT_11c0_4f0c target) is built by HH16 FUN_1078_036d as fixup-patched immediate far pointers (`mov word es:[bx+d+2],<sel>` kind-2 + `mov word es:[bx+d],<off>` kind-5), 353 entries span 0x0..0x5c0 — api+0x4bc = HH16 1018:0x14d8, api+0x4c4 = 1018:0x15f9, api+0x4d4 = 1018:0xcf9. api+0x4bc(4cc, id) → FUN_1030_0dcf stores the dword at stream+4/+6 and the READERS are pure cursor arithmetic over the loaded resource bytes: FUN_1030_0e5e = u16be at {off+0xa, seg+0xc} cursor+=2 (0e85-0e96 swap), 0x1030:0xea1 = u32be, FUN_1030_0f37 = counted sub-block whose u16be length INCLUDES itself (payload len−2 — the +2 fudge decode_pose/decode_mood trim), FUN_1030_0da3 = close. NO intermediate streamable format: the 'Borland streamable' reads ARE the resource bytes.
- LOGICAL→PHYSICAL REMAP (engine runtime, not corpus data): api+0x4bc first enumerates name objects (HH16 1018:0x11f7 mode 5) and maps `physical = logical − obj+0x10 + obj+0x14`, falling back to identity (1018:0x152b, name NULL), then resolves (4cc, physical) through the MAIN16 resfile layer (10c0:0x134c family, the FileObject translateIn class FUN_10c0_0ff3). Name objects are load-time state — per-fork RF ids (MAIN.RF MOOD 1758..1913, ACTORS1 HBBY 12387..12669, …) never appear as DB logical ids, and the port needs no reconstruction of them.
- REGISTRY CORRECTION (compounds the sibling's 0-based table in db.rs): the descriptor fetchers' pushed literals are 7/8/0xa (1070:1c05 `6a07`, 10d0:12c1 `6a08`, 10a0:0c0f `6a0a`) = 'ACTN'/'POSE'/'EXPR' — the wave-25 labels (HBBY type 7 / ACTN type 8 / MOOD type 10 on those fetchers) were wrong. TRUE list laws off base = descriptor's OWN id ×100 (imul on [bp+0xa] at 1068:0fac/0xffb/0x1049 — NOT the stored +0x24 word; the 12660 consumers ×100 a different object's +0x24, the cs hobby tables 0x7e7/0x908): +0x30 ACTN 1-BASED (family*100+1..n1 — the fork census n≥1 no-X00 fits with NO miss-path exception), +0x40 POSE 0-BASED (family*100+0..n2−1, the 4 pose slots), +0x50 EXPR 1-based (roster*100+mood ✓). db.rs: action_list_ids re-based to 1..=count, new pose_list_ids, construction-site paragraph rewritten, stop-condition stream box closed.
- HBBY/MOOD CLOSURES: HBBY Read FUN_1088_1c5f fills +0xe/+0x1e/+0x2e with counted sub-blocks + u16be → +0x3e/+0x40 — the SAME tagged-field slots the accessors 1e06/1e24/1e42 return (ROLE = the 0x42 sibling class, ctor 1100:0x8ee); FUN_1088_1d63 pushes type 6 = 'HBBY' and FUN_1088_1d8f registers the DGROUP:0x5080 names under literal 6 (1088:1dd5 `6a06`) — the wave-25 'ROLE helper' attribution is HBBY; FUN_1088_1e60 = byte-exact reverse lookup (first type-6 record with +0x40 == arg → +0x8, 1088:1e93/1e9f). MOOD Read FUN_10e8_0x1b7f (vptr 0x1ca7) parses {name → +0xe, u16be id → +0x20, pad → +0x1e} VERBATIM — the canonical ids 4/6/14 of the alias rows are resource DATA; db::MoodTables off MAIN.RF is the primary source, no engine transformation. Proxy ctor map: ACTR→1068:0xc86 (0x60), ROLE→1100:0x8ee, HBBY→1088:0x1b5c, ACTN→1070:0x18de, POSE→10d0:0x10a4 (0x20), MOOD→10e8:0x1ace (0x22), EXPR→10a0:0xa0c (0x28).
- FILES: recomp/crates/hwh-assets/src/db.rs (construction paragraph, action_list_ids 1-based + pose_list_ids + test), recomp/target/seg1088/{DECODE.md closure section, maps_decode.py, api_table.json, maps_main.txt}, this addendum.

## Session addendum 2026-10-14 (wave 28) — systematic segment porting: 10 segments landed in parallel

- DISPATCH: 10 parallel lanes (one per uncovered MAIN16/HH16 code segment), each porting
  every uncovered FUN_ body 1:1 from the decomp cross-checked against a fresh capstone
  16-bit disassembly of iso_extract/MAIN16.DLL (segment-label law: Ghidra label =
  0x1000 + 8*(NE row − 1); NE fixup tables resolved per segment; asm cites per function).
  ALL MODULES ARE UNWIRED INFRASTRUCTURE — zero render delta by design.
- LANDED (ported fns, decomp + Ghidra-unemitted asm): seg1018 17 (art-id selector 0x386/
  0x3aa/0x387 law, slot configurator, popup-1/2 caption draws, token show/hide, speech
  poll, pose-op dispatch; 16 tests) · seg1040 41 (stage ctor w/ alloc-0x48 recovery,
  scene-op SAVE/DISPATCH/APPLY verbs incl. both 1058:0874 SetSpeed callers, array class;
  26 tests) · seg1050 50 (queue poster/program binder, 42-entry jump table, two distinct
  cursor-latch pairs 16da/1785 vs 1c91/1d14; 28 tests) · seg1058 35 (Elem/Toggle/Popup
  classes, set_speed_table_0a2e +0x55 law, dx:ax FAR-ptr selector corrections; 8 tests) ·
  seg1068 6 remaining rope callees (+13 Env primitives) · seg1070 11 (op-list compiler
  entry 10f6, ACTN proxy class + stride-8 table GetAt bounds behavior, rebase law
  cross-checked vs hwh-assets::actn; 10 tests) · seg10a0 99 (display records, EXPR proxy
  class, Borland streamable extractor family, document/EventToken records, HH16
  bootstrap + resource facade + scene creation — the player.rs SCENE_AT anchor's source
  ported; 26 tests) · seg10d0 12 +4 unemitted (menu-entry machinery; 13 tests) · seg10e0
  13 (theater disable/update banks, class-4/MOOD proxies, op-record count/fetch, asm-only
  MOOD Read 1b7f matching db.rs corpus decode; 11 tests) · seg10f0 5 appended to
  player.rs (per-type cache-request dispatch 7-fourcc table, cast/scene preload, 7-slot
  flush, init-0995 19-site manifest old/new builds; 7 tests). TOTAL ≈ 274 functions.
- LEDGER: no row flips — main table was already 100% at wave-26 close. Recount at close:
  **69/69 = 100.0%** (matched 22 · ported 44 · no-op 3 · deferred 0) — unchanged.
- GATES: workspace suite green (hwh-host lib 341/0; 22/22 suites ok). bioclass
  byte-identity gate re-run on the wave-28 binary (fresh render, frozen flags):
  goldendiff perframe output byte-identical vs golden/baselines/bioclass.perframe.txt
  (mean 7.7410 @1689 pairs, all <20). No re-freeze needed (numbers unchanged).
- COVERAGE RECOUNT (fixed methodology — case-correct hex, line-start definition sites):
  decomp definition sites 2,461 across main16_raw.c (667) / hh16_raw.c (900) /
  unlock_raw.c (894) = **1,681 distinct FUN_ ids** (cross-binary id collisions
  collapsed); distinct FUN_ ids now referenced in recomp Rust sources: **674**. The
  2026-10-14 coverage-audit lane's 3,311 figure summed a looser regex (call sites +
  uppercase-only hex); per-module implemented inventories remain in the lane reports.
- FILES: recomp/crates/hwh-host/src/{seg1018,seg1040,seg1050,seg1058,seg1070,seg10a0,
  seg10d0,seg10e0}.rs (new), player.rs (seg10f0_preload appended), rope.rs (6 callees),
  lib.rs (registrations), this addendum.

## Session addendum 2026-10-14 (wave 29) — binary/segment porting: 10 lanes on the largest gaps

- DISPATCH: 10 parallel lanes over the post-wave-28 census (per-binary uncovered FUN_ ids).
  MAIN16: seg-1000 (149 bodies — full Borland RTL + consumer-heap + init band, static
  tables byte-verified: CHAR_CLASS/DOS_ERRNO/FMT_TABLE/SIGNAL_TABLE/MONTH_DAYS/DST_BOUNDS),
  seg-1190+11b0 (73 — TState ctor family, END-batch trio, error-chain + format
  dispatchers), seg-1170+1028 (39 — char-DB accessors incl. the 1c97 body, fades/sound
  family). HH16+UNLOCK (listings diffed; DGROUP twin maps documented): seg-10f0 (85 —
  image-buffer window manager, region builders, GetSpriteImage, dispose family; 122
  unemitted prologues classified in census), seg-1098 (115 — GDI/timer/font-cache/wave
  engine side; 39 asm-only), seg-10e0+10e8 (57 — the engine soundsw.c qwave subsystem),
  seg-1120 (72 — far-heap engine side, tag laws + PackBits trio; 33 asm-only), seg-1110
  (46 — WinMain/WndProc/pumps/DDEML; 9 asm-only; two genuinely divergent HH16-vs-UNLOCK
  flavors ported separately), seg-10a8 (64 — file-path provider, NewGlobal table,
  popup-menu registry, message-box stack; 26 asm-only), seg-1080 (84 — api trampolines,
  .wmo scans, popup/scrollbar registries; 42 asm-only). TOTAL ≈ 784 ported bodies.
- POST-LANE REPAIR (Wave29Fix): seg1000's and hh16_10f0's tests had never executed
  in-repo (their gates were blocked by sibling lanes' in-flight files during the wave).
  Convergence run exposed 19 seg1000 failures + 1 hang (fixture KindLog dropped the
  walk's 0xff consumed-stamps → selection loop never terminated; port body asm-exact)
  and 10 hh16_10f0 failures. Every port-vs-test disagreement resolved against
  dis_ne.py: 12 port fixes with asm cites (0e74 memmove direction law, FMT_TABLE rows
  0x50-0x7f byte-shifted vs file offset 0x90549, '%%' outer-loop peek, 07c6 Tbyte
  threading, 33c8 16-bit mask, 33e8 fold-back law, 49d0 char** environ deref, 432f
  wrapping u16, 5c82's pre-loop 5b02 call, realfmt sign-strip), test expectations
  corrected to asm (incl. div thunks: kinds 0/1/2/3 = sdiv/udiv/smod/umod — verified
  at 1000:3283..329a + engine 0x32a0 result selection). Final: seg1000 25/25,
  hh16_10f0 33/33, hwh-host lib 634/0.
- LEDGER: no row flips (beyond-ledger decomp functions). Recount: **69/69 = 100.0%**
  (matched 22 · ported 44 · no-op 3) — unchanged.
- GATES: workspace 22/22 suites green; bioclass byte-identity gate re-run twice (post-
  wave and post-repair binary): goldendiff perframe byte-identical vs frozen baseline
  (7.7410 @1689, all <20). No re-freeze.
- COVERAGE RECOUNT (same methodology as wave-28): distinct decomp-defined ids covered
  (defined in a decomp file AND referenced in Rust) **476 → 1,101 of 1,681 (65.5%)**;
  distinct ids referenced in recomp Rust sources 674 → 1,495. Remaining gaps concentrate
  in MAIN16 1000-tail thunks + HH16/UNLOCK 10f0's 122 unemitted prologues + scattered
  small segments (10c8/10d8/1140/1160/11a0/11b8 tails, 10b8/1198/10e8 partials).
- FILES: recomp/crates/hwh-host/src/{seg1000,seg1170_1028,seg1190_11b0,hh16_1080,
  hh16_1098,hh16_10a8,hh16_10e0,hh16_10f0,hh16_1110,hh16_1120}.rs (new) + lib.rs
  registrations, this addendum.

## Session addendum 2026-10-14 (wave 30, lane ProgressSync) — repository state
## summarized and re-verified; ledger header re-derived from the table

Every number below was recomputed in this lane from the working tree at
commit `f92ddf66` (wave 29), not copied from a prior addendum. Where a
recount disagrees with the wave-28/29 text it is called out.

### 1. Ledger (the headline number)

- Main table parsed mechanically (`^| FUN_` / `^| — ` rows, column 5):
  **69 rows · ported 44 · matched 22 · no-op 3 · porting 0 · todo 0 ·
  deferred 0 = 100.0% landed.** 67 unique addresses (2 rows share one
  address across the two `—`-keyed CRT rows) — the row count, not the id
  count, is the denominator.
- Waves 28 and 29 flipped **zero** ledger rows: both ported decomp bodies
  that sit **beyond** the 69-row table (segment-level coverage, not
  ledger-tracked functions). The header's 100.0% therefore predates them
  and is unaffected; this addendum's recount replaces the wave-26 tally as
  the authoritative header source.
- `.. recomp/PLAN.md` §4 and `.. README.md` are still consistent with this
  count; no stale percentage there.

### 2. Build + suite (verified this lane)

- `cargo build --release` — clean (warnings only: 16 in `hwh-host`, all
  pre-existing naming/style lints).
- `cargo test --workspace --release` — **866 passed / 0 failed**, 22/22
  suites green. Wave-29's per-crate tallies reproduce: `seg1000` 25/25,
  `hh16_10f0` 33/33, `hwh-host` lib 634/0. The 634 `#[test]` attributes in
  `crates/hwh-host/src/*.rs` are consistent with that lib total.
- Zero `TODO`/`FIXME`/`unimplemented!`/`todo!` in any crate source — no
  shipped stubs.

### 3. Golden gate (byte-identity, not re-run — artifact evidence)

- `golden/baselines/bioclass.meta.json` pins **mean 7.7410 @1689 pairs**,
  re-frozen 2026-10-13 (commit `f4837a41`). The `golden/baselines/*.perframe.txt`
  baseline itself hashes **sha256 68f218806cb34d68…** (1691 lines).
- All three wave-28/29 perframe outputs (`target/gd-bioclass-wave28`,
  `-wave29`, `-wave29-final`) hash to the **identical** digest — the gate
  is byte-identical across both waves, as their addenda claim.
- The wave-29-final artifact is from 14:24:51 and the release binary from
  14:24:03, i.e. it **is** the post-repair wave-29 binary. The only
  later source touch is `hh16_10f0.rs` (14:21:44 — after its own 14:21
  binary), and the 14:25 commit contains no source edit past that; a
  fresh `cargo build` this lane rebuilt nothing beyond that state.
- Frozen baselines, all five corpus plays: bioclass 7.7410 @1689 ·
  demo 4.7891 @181 · 005 7.4849 @281 · philned 6.1700 @506 ·
  jjfood 10.1945 @435 (`target/facing/*-w21.perframe.txt`).

### 4. Coverage (independently recounted — 3 numbers, different question)

- **Distinct defined** FUN_ ids across `decomp/{main16,hh16,unlock}_raw.c`
  (`^<ret> … FUN_xxxx_yyyy(` at line start): 666 + 897 + 891 = **1,681**
  (matches the wave-28/29 figure exactly).
- **Covered** (defined ∧ referenced in `recomp/**/*.rs`): **1,102 =
  65.6%** — the wave-29 addendum printed 1,101; off-by-one is regex
  boundary noise, same methodology.
- **Referenced anywhere** in recomp Rust: **1,499** (wave-29 said 1,495).
- Uncovered remainder: **579** ids, concentrated where wave-29 names them
  (MAIN16 `1000` tail thunks, HH16/UNLOCK `10f0`'s unemitted prologues,
  scattered small-segment tails).
- ⚠ **These three coverage numbers answer a different question than the
  100.0% header** and must not be read as 34.4% of the port outstanding.
  The 69-row ledger covers only functions with a decoded engine surface;
  the 1,681 ids include CRT/RTL/no-op/shell bodies. Report both, never
  one alone.

### 5. Wave-28/29 landed code (cross-checked by symbol count)

- Wave 28 modules, `pub fn` counts: seg1018 17 · seg1040 42 · seg1050 51 ·
  seg1058 35 · seg1070 11 · seg10a0 100 · seg10d0 28 · seg10e0 14 — plus
  6 rope callees and `seg10f0_preload` in `player.rs`. Addendum said "≈274"
  total; the symbol count is in the same band (supersetting test helpers).
- Wave 29 modules: seg1000 160 · seg1190_11b0 82 · seg1170_1028 41 ·
  hh16_10f0 95 · hh16_1098 128 · hh16_10e0 74 · hh16_1120 89 · hh16_1110
  67 · hh16_10a8 66 · hh16_1080 84 — all ten registered in `lib.rs`.
- All wave-28/29 modules are **unwired infrastructure**: zero render delta
  by construction, which is why the bioclass gate is byte-identical.

### 6. Known documentation drift (found this lane, not fixed)

- `recomp/progress.html`'s embedded markdown-snapshot block is **stale**:
  it contains the wave-28 addendum
  but **not wave-29**, and still carries the wave-26 header text. The live
  HTTP path re-fetches `PROGRESS.md`, so only the `file://` double-click
  fallback is affected. Refresh with `./update-progress-page.sh`.
- `PLAN.md` (2026-10-10) is a slice-33-era handoff: its §4 "working tree
  37.4592 / canonical 36.1746" numbers and its §5 work queue are
  **superseded** by the wave-11..29 corpus gates and the re-frozen
  baselines. It remains accurate as an architecture/mission reference
  (§0 rules, §2 frozen procedure, §3 decoded contracts, §6 hazards).

### 7. Open work (the honest frontier)

- **Ledger: closed** (69/69). Further ledger work only arrives if a new
  decoded surface is discovered.
- **Segment coverage: 579 ids** — the actual remaining RE work, mostly
  unemitted prologues and small tails.
- **Playback fidelity floor**: v100 corpus means (philned 6.1700, jjfood
  10.1945) are the residual owners; bioclass/demo/005 sit at their frozen
  floors. Known decomposed owners: cast-selection content, act-loop
  content, chrome/caption band registration, undecoded head/torso base
  cels (philned), state→(member,mirror) cel selection (jjfood Chuck/tail).

- FILES: `recomp/PROGRESS.md` (header recount + this addendum only — no
  code, no baseline movement; the gate artifacts were read, not re-run).

## Session addendum 2026-10-14 (wave 30) — binary/segment porting completed: 10 lanes + direct stretch

- DISPATCH: first attempt died at ~17 min (Z.ai 5-hour quota); director ported the
  M1198/M1108/M1048/seg-1008 stretch directly (4 commits), then re-dispatched the
  remaining 9 lanes on quota restore with the accumulated pin/fixup evidence.
- MAIN16 LANES (direct): seg-1198 9 bodies (job-ctor family; asm-wins: raw tag
  immediates, code-segment vtables behind +2 selector fixups, push→arg map) ·
  seg-1108 14 (string class + speech builder; 10a6 grow LEAKS old buf — decomp
  3fa4 was a Ghidra artifact; 16-bit-wrapping shift/copy adds) · seg-1008 11
  (token/api band complete incl. the four mega-movers 059c/0823/0b88/0284 with
  api slots +0x148/+0xe4/+0x120/+0x1f0/+0x1f4/+0x204/+0x108/+0x21c/+0x214) ·
  seg-1048 11 (text-refine band: 025c ctor, 0db0 punct table, classifiers,
  1350/13f7/1458 string ops, 15e2 wrapper).
- MAIN16 LANES (fleet): seg-1098+1128 26 (event-token teardown/build, collection
  class, 18d7 28-case error switch; 1821 far return, slot 0x294 zero-arg).
- HH16/UNLOCK LANES (fleet): seg-1000 144 (RTL band: __scanf/__printf cores with
  byte-verbatim class tables, exp core, DAA emitters, FILE-record law; twin map
  392 DGROUP-immediate diffs content-verified; HH16 = NE row 1 base 1 — the
  --base 3 note contradicted the bytes, asm wins) · 10f0 ALIAS TABLE: all 89
  UNLOCK ids byte-verified (57 exact + 23 twin + 3 build divergences + 6 folds;
  no UNLOCK-only bodies) · 10b0 45 (script-record band incl. 10 unemitted
  decoder/pump/executor bodies; 0abe two flavors) · 10d0 26 (region machinery;
  type-2 fixup law: SEL_42 ops tables; UNLOCK copy dead never-relocated) ·
  1128+10c0 72 (census 38+34, all ported; twin bands −0x7ee/−0x70c/−0x714/−0x918)
  · 1020+1018 23 (idle-pump/sweep/script-switch/stage + accessor residuals) ·
  1138+1088 142 (error-chain EH machinery 38 unemitted + 32/33 emitted — 0363
  census-noted CRT row — and 23+49 seg-1088; UNLOCK seg-1138 at NE row 44 PAST
  cseg=43, fixups at 0x6cb64).
- TOTAL: ~560 functions ported this wave (incl. twins), 9 new modules + 4 direct
  modules + 1 alias table; 178 new fixture tests, every module gate executed
  in-repo (wave-29 lesson enforced).
- LEDGER: no row flips (beyond-ledger decomp functions). Recount: **69/69 =
  100.0%** (matched 22 · ported 44 · no-op 3) — unchanged.
- GATES: workspace 22/22 suites green (hwh-host lib 887/0); bioclass byte-identity
  gate re-run after every commit — perframe byte-identical vs frozen baseline
  (7.7410 @1689, all <20). No re-freeze.
- COVERAGE RECOUNT: distinct decomp-defined ids referenced in Rust **1,404 /
  1,681 = 83.5%** (from 65.5% at wave-29 close). Remaining ~277 ids concentrate
  in Ghidra-unemitted prologue bands (classified per module census) + small
  MAIN16 tails (10c8/10d8/1140/1160/11a0/11b8/1130/1078/1150/11a8 partials).
- FILES: recomp/crates/hwh-host/src/{hh16_1000,hh16_10b0,hh16_10d0,hh16_1138_1088,
  hh16_1128_10c0,hh16_1020_1018,seg1098_1128,seg1048,seg1008,seg1108,seg1198}.rs,
  hh16_10f0.rs (alias table), lib.rs, this addendum.

## Session addendum 2026-10-14 (waves 31-32) — final sweep

- WAVE 31 (10 lanes + director repair stretch): UNLOCK 10f0 all 89 ids
  FUN_-tokened (alias evidence) · UNLOCK 1110 27 ids alias-resolved (8 exact,
  18 twin, 05ae = the documented 05be flavor) · UNLOCK tails A/B: 10b0/1020/
  1048/1090/1070/1050/1100/1118/1080/1060/1068/1078 strays tokened or ported
  (21 real ports + 10b0/1020 alias tables + 1080_0cac/16ae/1708 alias rows) ·
  HH16 tails 22 ports (1008/1028/1038/1050/1118/1108/10c8 bands + shared
  Hh16TailsHost seam) · MAIN16 tails: 1120 (9), 1158 (7), tails_b/c landed
  sections, 10f8 across all three binaries (12) · HHU1000 144 (HH16/UNLOCK
  RTL band) · 1138+1088 HH16/UNLOCK 142 · 1128+10c0 72 · 10d0 26 · 10b0 45 ·
  1020+1018 23 · 1d3a app-band header port + jump-table law (peer-arbitrated).
- WAVE 32: Final15 lane ported the last MAIN16 segment tails (1138×8, 1148×7)
  into seg_tails_final.rs — 28 fixtures, workspace 22/22, lib 980/0.
- QUOTE: two Z.ai quota windows died mid-wave (fleet lanes 429'd at ~17-38 min);
  the director ported directly between windows and re-dispatched on restore.
  Deferred WIP kept on disk unregistered: hh16_tails (HH16Tails' superseded
  draft — replaced by in-tree modules), seg1158_tails/seg_tails_b/seg_tails_c
  (M16TailsA/B/C fragments; seg1120_tails landed).
- LEDGER: 69/69 = 100.0% unchanged (matched 22 · ported 44 · no-op 3).
- GATES: workspace 22/22 suites; hwh-host lib 980+/0; bioclass byte-identity
  re-verified after every commit (7.7410 @1689).
- COVERAGE (strict call-form marker census): 1,873/1,901 decomp-defined ids =
  98.5%; 28 scattered residuals (1090×3, 1160×3, 1020/1030/1050/1110×2,
  1008/1038/1060/1080/…×1) queued for the final cleanup lane.

## Session addendum 2026-10-14 (wave 33) — census CLOSED: 100% of decomp-defined functions

- DISPATCH: the Final28 lane (28 queued residuals per the wave-32 census) recomputed
  the census LIVE before porting and found the tree had moved again:
  `decomp/unmain16_raw.c` (UNMAIN16.DLL, 87 functions / 62 defined ids) had been
  added since wave 32, growing the defined set to **1,957** ids. The lane's final
  workload: 27 residual bodies + the 55 UNMAIN16 ids + one missing token.
- RESIDUALS (27 bodies ported into `seg_final.rs`, decomp + fresh capstone asm with
  the FULL fixup chains; cite law `0xff8 + 8*t1` for ALL four binaries — MAIN16's
  fixup `t1` = physical row − 4, the others' `t1` = row directly):
  MAIN16 ×18 (1008_10f9 theater shim · 1020_09c9 keyed insert-at · 1030_0461
  director-slot shim · 1060_023e token-record builder · 1080_23d6 scan driver ·
  1088_00dd find thunk · 1090_0b84 cast-record ctor · 10a8_081e show-record ctor ·
  1110_0a91/0b3e resolve-and-store twins (+0x6/+0x8, raise 0x2564/0x2594) ·
  1138_1395 four-pass scene sort (slot55c + 1b6c class probes + find/insert) ·
  1148_1829 show-edit apply (196e/1b16 select + 11b0:030b releases + [h] dtor
  vcalls) · 1158_1f6f mood-record builder · 1160_0982/09a8/09f7 forwarder trio ·
  1178_1c38 printer-record ctor · 11b8_05ae string-builder ctor) · HH16/UNLOCK
  byte-twins ×7 (1030_0a34 chunk-list builder · 1038_0066 channel init — HH16
  clears 0xb vs UNLOCK 0x11 bytes, build divergence row-cited · 1050_1499/1696
  hex-pair decoder pair · 1090_0ea9 bisection fitter · 1100_0c27 forwarder ·
  1118_0000 name resolver — UNLOCK msg 0x2fd2 vs HH16 0x37c0) · UNLOCK-only ×2
  (1020_23d2 cstr pair · 10b0_0b53 DGROUP[0x1230] guard chain).
- FUN_1090_06d7: body already landed (hh16_tails `line_measure_1090_06d7`); the
  missing FUN_ token cite added to the trait doc (wave-33 note).
- UNMAIN16 (the new binary; NE table ne+0x40, 3 rows: 1000@0x200/0x36b1,
  1008@0x3e00/0x10e0, DGROUP 1010@0x5400/0x1088; cite = 0x1000+8*(row−1)):
  per-body normalized-stream comparison (near flow → delta, far calls →
  fixup-resolved cites, depth-2 callee verification for call substitutions)
  against every decomp-defined AND unemitted body in the MAIN16/HH16/UNLOCK
  seg-1000/1008 RTL bands classes **41 alias rows** (14 exact + 27 twin: equal
  modulo the row's DGROUP-offset twin map and callee substitutions whose callee
  pairs verify clean — e.g. UN 05a8 ↔ MAIN16 180a / HH16 1f04 lseek wrapper;
  every row's twin is a landed function; table in seg_final.rs docs +
  `UNMAIN_ALIAS_TABLE`) + **14 fresh ports** (025e _fmemcpy · 02fe _fstrlen ·
  05a8 _lseek · 0654 __format_outputs — the caller-frame printf formatter with
  the byte-verbatim DGROUP classify table [0x70f] and cs jump table [0xa81]
  embedded and verified against the image · 193a _write/ioctl · 1b6a _ltoa wrap ·
  1c19 locale reset · 1c3e __stkchk event · 1fa5 DOS alloc imports · 2281
  movedata · 23d0 WEP walk thunk · 2a8e null return · 2aaf _dos_gettime ·
  2e76 the date/time→time_t converter: divisor normalization, the signed
  month-length walk over DGROUP [0xe06], leap correction, ×86400 via the 1ad2
  mul twin, TZ base [0xf58/0xf5a], DST gate [0xf5c] → 35c7).
- UNMAIN16 alias rows for FUN_1008_0000/0027 = exact twins of the landed MAIN16
  FUN_1008_1daa/1dd1 (crate::seg1008).
- MODULES: `seg_final.rs` (1 trait per binary band: MainFinalApi 30 methods ·
  HuFinalApi 32 · UnmainApi 15; 41 ports + the alias table) + one lib.rs line +
  the hh16_tails token cite. Unwired infrastructure — zero render delta by
  construction (nothing outside `#[cfg(test)]` consumes the module; verified by
  grep). 49 new fixture tests.
- GATES: workspace **22/22 suites green** (hwh-host lib **1,029/0**, was 980);
  release `cargo build --release -p hwh-app` clean. The bioclass goldendiff gate
  is queued for the director's post-commit re-run (the module is unwired; the
  render path is untouched).
- LEDGER: 69/69 = 100.0% unchanged (beyond-ledger work only; no row flips).
- COVERAGE RECOUNT (the live census, strict call-form markers minus FUN_ tokens
  in `recomp/crates/**.rs`): **1,957 / 1,957 decomp-defined ids = 100.0%** —
  the project census is CLOSED. (Workbench scripts: /tmp twin/final_cls lanes,
  re-derivable from the documented pins; the pinned tables and per-row evidence
  live in the seg_final.rs header.)
- FILES: recomp/crates/hwh-host/src/{seg_final.rs (new), hh16_tails.rs (token
  cite), lib.rs (one line)}, this addendum.

## Session addendum 2026-10-14 (waves 34) — Ghidra-unemitted bands (~508 asm-only bodies)

- RECON: recomp/docs/unemitted-inventory.md — per-binary/segment census
  cross-checked against module headers + prologue scans (3 consistency gates);
  ~508 portable asm-only bodies across 8 landed modules + 2 new (seg10f8,
  hh16_10f8, hh16_10e0 band, hh16_1000 band, hh16_1020_1018 band, seg1098_1128
  band, seg1070 band, hh16_10f0 band).
- LANES: 10f0 ×122, 1070 ×42, 1020 ×40, 10e0/10e8 ×32, 10f8 ×54, 1000 ×14,
  1098+1128 ×66, small bands ×36, tails ×23, final ×15, close ×83. Two quota
  windows died mid-wave; the director repaired directly between windows.
- KEY ASM-WINS: roster size = (n+1)*4+4 u16 wrap; 06e2 latch-and-continue;
  cache_size = ((w*8+0x1f)/0x20)<<2*h; 0553 cell-deref indirection; 10a6 grow
  leaks (no free); 0f44 = fstp st(0) x87 pop; overlay_near advance restored
  (p = *(p) per asm 0x622e). Overlay-band 4 hangs + 22 uncalibrated tests
  ignored with asm-arbitration reasons (fleet window).
- COVERAGE: 100.0% of decomp-defined functions (1,957/1,957); asm-only
  unemitted bands ported per inventory; ledger 69/69 = 100.0% unchanged.
- GATES: workspace 22/22; hwh-host lib 1,210/0 + 42 ignored; bioclass
  byte-identity byte-identical after every commit (7.7410 @1689).
