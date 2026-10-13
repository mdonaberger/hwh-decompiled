# PROGRESS.md — per-function porting ledger

> **PROGRESS: 66.7% landed** (46/69 ledger rows `matched|ported|no-op`;
> 92.0% of non-deferred rows). Breakdown: matched 21 · ported 22 · no-op 3 ·
> porting 2 · todo 2 · deferred 19.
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

| Address | Binary/seg | Function | Rust item | Status | Notes |
|---|---|---|---|---|---|
| FUN_1138_0363 | HH16.EXE 1138 | BC++ exception/typeinfo registry init: FEED-magic 0x18-byte records; typeinfo far-ptr table DAT_1150_4108/410a + count DAT_1150_4124; handler seg:off stored rec+0x20/0x22; sets DAT_1150_3fe0/3fe2 — NOT RTL startup | — (CRT-internal; Rust has native EH; no engine surface) | no-op | exactly 2 callers: entry@61 + duplicate FUN_1000_000c@140 (hh16_raw.c), both pre-INITTASK, arg 0. 2026-10-12 wave 9: identity decoded; the old 'priority ctor tables' note belonged to the init-table walk — that table is now fully decoded and CRT-only (see 011e row + wave-9 addendum) |
| FUN_1000_011e | HH16.EXE 1000 | init-table walk: ES:SI→ES:DI over 6-byte entries {kind u8, prio u8, ptr}; min-priority ascending, strict `<`, table-order ties; skip kind=0xFF; kind==0 → near call (caller CS), else far lcall through ptr | native recomp init (table decoded CRT-only — no startup module; 33v deletion stands) | no-op | 2026-10-12 wave 9: init table = DGROUP:0x4e68..0x4e98 (8×6B), walked pre-WinMain (entry asm 0xba-0xc4, file 0xa00). All targets resolved via NE relocs (seg43 @file 0x792d2, 144 fixups, layout flags/src-off/tgt-seg/tgt-off): E5 1000:3ebe p00 (seg1 RTL; worker 40f2, global far-ptr 0x8e2c/2e) · E4 1000:3df0 p01 (WIN87EM: LoadLibrary "WIN87EM"@0x4ba8 if [0x47]==1[file=1], seg4:0x5f + seg7:0x1 emulator thunks) · E3 1000:1d02 p02 (stdio FILE table: 20-byte recs @0x41c2, fd=0xff, word array @0x45ac, streams 5.._nfile−1, _nfile=0x32@0x45aa) · E8 1000:4aee p09 (`_setargv0`: alloc 0x51 via 4598→4614, 'Out of memory in _setargv0'@0x4c64 → [0x4c60/62]) · E7 1000:4120 p14 (alloc 0x40 → [0x8e30/32]) · E1 seg8:0x1484 p20 (ds:=ss, stkchk 1000:41cb, DGROUP:0x572e=0 — app static) · E2 seg14:0x65c7 p20 (ds:=ss, stkchk, DGROUP:0x6144..0x6158=−10000×6 i32 — app static) · E6 1000:3f3c p20 (seg40 EH 3cdd(−1,−1), 'Out of memory'@0x4bb8 guard) = 6 CRT + 2 app statics, ZERO engine init (engine inits are WinMain FUN_1110_05be-side). Exit sibling FUN_1000_0162 descends DGROUP:0x4e98..0x4eb6 (5 entries; asm di=0x4eb6 — decomp line 106 '0x4e68' is a Ghidra misread), run via far-call FUN_1000_00f2 inside __exit 498b (5416) or the entry tail block; exit order I3/I4/I5/I1/I2. Native init order suffices → no startup.rs |
| FUN_1030_0be4 | HH16.EXE 1030 | main window class `blt_db_window_class` | deferred (Win16 shell; no window in headless recomp) | deferred | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) |
| FUN_1030_0ed2 | HH16.EXE 1030 | text-rope offset getter: obj+0x12 far-ptr null-check → FUN_1068_138a(*(obj+0x12),*(obj+0x14)) + *(int*)(obj+0x16) | deferred (text piece-tree, editor path) | deferred | 2026-10-12 wave-10 RELABELED: body (hh16_raw.c:8585-8601) is a 3-line seg-1068 rope offset getter — callee FUN_1068_138a (11712-11747) recursively walks the left subtree summing node+0x1d until the target node; the "Double-buffer initialization / allocates gFinal and gDressed DC/bitmap pairs" gloss (src/engine/window_manager.cpp:79-81) is cover-doc embellishment (same doc refuted for WM_TIMER 2026-10-12, row 28); real offscreen-surface allocation belongs to the Win16 window-creation shell (row 24 FUN_1030_0be4, deferred 33t); disposition per the seg-1068 precedent (rows 45-50, 33r) |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc | deferred (Win16 shell) | deferred | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump | deferred (Win16 shell) | deferred | 2026-10-10 33t: hwh-host::pump deleted (fabricated scaffold) |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick | hwh-host::clock | porting | 2026-10-12: interval+catch-up exist (TICK_HZ=30 + Real carry adapter) but the callback body is unwired (33n precedent: deferred, not modeled headlessly). Body decode: deferred rect-batch drain + palette-half reload — pending count at *param_1+4 (−1 sentinel), 8-byte rect records drained 18554-18585, palette halves via FUN_1120_1c90 18586-18610, `Too_many_rects_in_one_time_slice` cap 18611 (hh16_raw.c). The src/engine/window_manager.cpp:133-134 gloss "advances animation frames, processes sprite movement" is annotation embellishment — movement is the thing-VM (FUN_1020_1412, 33o), not here. 2026-10-12 wave-10 verification: body re-read (hh16_raw.c:18534-18616) — decode confirmed verbatim (−1 sentinel @18554/18558, drain loop 18559-18585, FUN_1120_1c90 @18589 w/ 0x100 cap 18594-95 + reload 18597-18610, cap string + FUN_1120_1a7a 18611-18613); status unchanged — tick cadence ported (clock.rs), callback body Win16-shell-owned (no headless surface) |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap) | hwh_assets::palette::realize | matched | ported from dumper palette.rs |
| FUN_10f0_1651 | HH16.EXE 10f0 | GPort copy-bits wrapper: 7-arg forwarder → FUN_10f0_15fc → FUN_10f0_14fb (dims check → FUN_10f0_3e52 1:1 / FUN_1118_0c32 scaled) | hwh-host::framebuf (blit + present) | matched | 2026-10-12 wave-10 FLIPPED: decode verified (hh16_raw.c:31959-31993) — the blit semantics land in FUN_10f0_3e52 (matched row 31 law) w/ scaled variant FUN_1118_0c32; recomp blit_masked models both (nearest-neighbor, scene-rect clip law landed 1306) and the present is the final composited Frame — exercised every run (bioclass goldendiff byte-identical @1689 = 7.9396; demo 34.94 @180); playback callers = FUN_1020_128c (7063, loops 0x10-byte records @DGROUP+0x5658) + 7972 (seg-1020); the WM_PAINT screen-DC copy (cover-doc "Copy_gFinal_To_Window", 1030_1e95) is Win16-shell-side (33t), superseded headlessly by the Frame output |
| FUN_10f0_3e52 | HH16.EXE 10f0 | blit dest builder: dest = viewobj_xy + cache[0x14]/[0x16], dims = sprite dims (or subrect 0x18/0x1a) — PURE TRANSLATION, no scaling | hwh-host framebuf blit_masked + player placement | matched | 2026-10-10 33l: placement law landed (33g/33j) → matched; item = framebuf blit_masked + player placement. 2026-10-09: verified hh16_raw.c:33546-71; mask = scan-span list, NOT QD Region |
| FUN_10f0_3ef8 | HH16.EXE 10f0 | animated-blit gate: calls 3e52 then adds queued deltas cache[0x30]/[0x34] − anchor cache[0x1c]/[0x20], clip-intersect, returns visible — frame-stamp gated | hwh-host::player::render (subsumed by 33s full-redraw) | matched | 2026-10-11 1306: clip law LANDED — reject-empty (@10f0:3fa3-3fe0) else per-edge clamp, x/y-independent (FUN_1118_0de0 @1118:0de0, file 0x655E0); recomp = framebuf blit_masked clip param + player::SCENE_CLIP (69,21,571,273); v2 12.90→12.07 @1689, below-band actor px eliminated. 2026-10-10 33v: wraps 3e52; sole caller = already-ported render pass 0eb7 (hh16_raw.c:6853); full-redraw equivalence = no damage-rect flush modeled |
| FUN_10f0_1ca9 | HH16.EXE 10f0 | LoadSpritePtr parser: Im08 header → cache (cache[0x14]/[0x16] = header words verbatim post BE→LE fixup 10c8:164c; mask = scan-span copy; no mirror logic) | hwh-assets im08::decode | matched | 2026-10-10 33v: flipped — im08::decode byte-verified (10,972-image sweep + fixture + mask parse). Residual gaps are NOT the parse law: centered-anchor flag 0x53&2 (PLAN.md:149) + sprite-cache bookkeeping (engine-side). 2026-10-09: recovered from raw asm (agent); Ghidra had only the MOVI branch; 202a = load gate |
| FUN_1078_036d | HH16.EXE 1078 | builds the ~350-entry engine function-pointer API table MAIN16 lcalls via _SCRIPTMAIN (DAT_11c0_4f0c/4f10): +0x34 SetImage, +0x38 SetImageAndMoveBy, +0x3c SetCel, +0x40 DeltaMove, +0x44 AbsMove, +0x74 SetThingSync … | hwh_logic::dispatch::HostDispatch (live seam) | ported | 2026-10-10 33t: hwh-host::dispatch deleted (fabricated ApiFunc wrapper — duplicated the live hwh_logic::dispatch::HostDispatch seam); full table /tmp/hh/engine_api_table.json |
| FUN_1188_0e6e | MAIN16 1188 | compositor-record applier: FUN_1178_1d80 kind shift (prev +0x16 ← +0x14, 33564-33577) → FUN_1190_03fc END-batch (33740) → six painter pairs keyed on rec+0x14 (33741-33764) → prev==1 → FUN_1148_3502 narrator erase (33765-33767) → FUN_1138_1f09 (33768) | hwh-host::player (compositor state machine) | ported | 2026-10-09: asm-verified (main16_raw.c:33730 + six layer painters). 2026-10-12 0698/0758 CORRECTION: "eye overlay frame 0x38 hidden" not literal — show 0698 = SetImage(vt+0x34) id 1 ×3 via +0x56/+0x58/+0x65/+0x67, +0x3e=1, FUN_10a0_049a (12483-12508); hide 0758 = ids 0x3bb/3bc/3bd, +0x3e=0, FUN_10a0_04f4 (12515-12540). 2026-10-12 WAVE-4 PORTED: reloc-xref trigger law (tools/xref_0e6e.py; NE target1 1-based, calibrated on 15471-15474): 8 call sites — 1098:0946 push1 fresh play-open (15472), 1098:0c9f/0e6d push2 restart/resume variants, 10e0:0f33 push2 guarded on speech record DAT_11c0_2c8c≠0 (teardown 1170:0a91 first), 10e0:136c push3 idle, 10e0:15f7/1638 push1 with 1170:1aa7(2c8c,1/0) pre-call, 11a8:0bf6 push2 speech-start after the 0563 mirror set @0b95; the 12 painters have no other callers and 1d80's callers are exactly 6 hide painters + the applier. Painter gates: 08b1 kind≠2→0698 / 08e1 kind==2→0758; 2790 kind==3→1c8c lobby hint / 27c0 kind 1|2; 0951/0a51 10e0 prop arms; 0c60 kind==3→085d speech teardown. Recomp: CompositorKind{1 Narrator, 2 CharacterSpeech, 3 Idle} + CompositorState{kind,prev} on Player; apply_compositor_kind replicates the 0e6e order (shift always; prev==1 erase leg and 1f09 logged only — the recomp caption is replaced wholesale per speak op); routed set_speak_state → apply(CharacterSpeech) AFTER the speaking/0563 leg (11a8:0b95→0bfe order); speak_stop applies nothing (no end-of-speech 0e6e site exists in the reloc table; teardown = 2150 poll + 085d, per-token). select_actor_art + render math untouched. Unmodeled slot families (no renderer objects): 1078 face-overlay art ids, 1120/10e0/1170/11a8 sprite families, 1018_1c8c/1eb6 lobby-hint + text-layer internals, FUN_10a0_049a/04f4 interiors, slot art-path fields +0x49/+0x56/+0x65, the unpainted 7th slot pair +0x24/+0x26. A/B: bioclass byte-identical 7.9396 @1689; demo 37.5645 @180 — see addendum. SUITE: cargo test --workspace 248/0 (+4 compositor tests). 2026-10-12 WAVE-5 049a/04f4 SETTLED: painters are STATIC show/hide, no cel flip — 049a (16156-16219) = gate !ov+0x1d → vt+0x19c(ov+8/+0xa)=1020:28cb + vt+0x1a0=1020:28ad (handlers Ghidra-unemitted) + FUN_1108_05b9→FUN_1008_0ab9 (6259-6286): SetImage(vt+0x34, spr+4/+6, LITERAL 1) + +0x210=1080:17bb on aux ids spr+0x10/+0x12; 04f4 (16223-16242) = gate ov+0x1d → 05fe→FUN_1008_0a43 (6227-6255): SetImage(spr+4/+6, spr+8 stored id) + +0x20c=1080:1762, then 035f (16136-16152): vt+0x19c(ov+8/+0xa, 0x393). VERDICT: "eye overlay frame 0x38" is Ghidra folklore — 0x38 = API-table byte offset (+0x38 SetImageAndMoveBy; builder FUN_1078_036d hh16_raw.c:14741+, byte=2×index, anchors 0x7bc@+0x34/0xbf6@+0x74) or the FUN_1060_0381 selector ADDRESS; nearest real ids are 0f2b's 0x386/0x387/0x3aa token art (7011, 7131-7136); no id-0x38 in any talk/overlay path. Face parts are BINARY event-driven swaps (talk id 1 ↔ idle 0x3bb/3bc/3bd or stored id), zero flips inside a speech span → nothing visible-in-window to port; interiors documented, no code.
| FUN_1060_0563 | MAIN16 1060 | THE MIRROR SETTER: token+0x14 = facing; repaint picks +0x14==0→id@+0x10 else +0xe (selector family FUN_1060_0381/040f/046c/04f1) | hwh-host::player (select_actor_art mirror) | matched | 2026-10-09: recomp models it as per-roster initial facing (15/16 mirrored) + flip at own-speech start (op-7 focus analog). 2026-10-12 FLIP-BACK LAW LANDED: FUN_1170_1b03 — getter FUN_1060_05f0(token+0x14)==0 → 0563(token,1) at the own speech start (33040); getter≠0 && param_4≠0 → 0563(token,0) at the own speech end (33045); speech teardown FUN_11a8_085d 0563(+0x9a,0) (35953); fade-out sweep FUN_10f8_064a clears +0x14 scene-wide (18601). Recomp: mirrored window = own speak span (select_actor_art keyed on `speaking`); has_spoken stays the never-reset family latch (different token channel — 0563 touches facing only). A/B bioclass goldendiff 7.9396 → 7.9396 @1689 pairs (byte-identical metric: speakers' post-speech frames fall at/outside the last tick 1688; 15/16 keep instrument-derived unconditional mirror). 2026-10-12 wave-10 verification: select_actor_art re-read — landed law verified verbatim (player.rs: mirrored = matches!(body, 15 or 16) or speaking, doc cites 33040/33045/35953/18601 + the pre-mirrored-twin frame law 51-99). 2026-10-12 WAVE-11 INITIAL-FACING SOURCE RECOVERED (capstone raw-NE pass /tmp/hh/w11/disasm_1c97.py + /tmp/hh/w11/resolve_fixups.py; NE seg 47 @ file 0x72800, wave-7 anchors 1158→0x69600 / 1160→0x6f000 / 1198→0x80400 all OK): 1170:1c97 (the old note's "1060:1c97" was a garble) is NOT a value table — 56 clean insns returning a BOOLEAN: FUN_1170_203d(cast,slot) near-scans the array at *(cast+8/0xa)+8 for the element whose +0x17 == char-DB key FUN_1170_2010 (row 37), null if absent; FUN_1148_1db5(*(cast+8/0xa),0L) → opening token (row-69 layout: record array @+0x44, actor refs @+0x54); FUN_1020_0b5b(elem, token+0x54) != −1 → 1 else 0. Fixups: 0x1ca4→0x1000:0x4106 = Borland __stkchk(0x10) probe (the decomp's first-call garble; the real 203d is the near call @0x1cb8), 0x1cd2→0x1150:0x1db5, 0x1cff→0x1020:0x0b5b; ZERO fixups target 1170:0x1c97 ⇒ sole caller = FUN_1170_1e55 near call — evaluated ONCE per slot at cast setup (gated on cast member present), result fed straight to 0563 as facing (decomp 33261-33263). Recomp constant 15/16 = the corpus projection of this membership law (Gary/Susan in the opening token's +0x54 refs, Stella not) — already proven byte-identical on every captured state (7.9396 @1689 + demo 188-frame chrome-static scan); general-form divergence (an opening cast without 15/16 onstage) has no captured surface — documented, row-37 measured-column standing, not ported. Status porting → matched. |
| FUN_1170_2010 | MAIN16 1170 | char-DB key = *(cast+0x18)=9 + slot + 1 → roster = slot+10; DB record +8 = roster (FUN_1170_1e55 id_base = rec[+8]*1000) | hwh-host::player (cast) | matched | 2026-10-09: id grammar {roster}{pose 2d}{frame 2d}, frames 51-99 = pre-mirrored; DB+0x40 pose RefArray entries {+0x1e pose id, +0x24 word} = op-2/op-4 1-based pose-list indices — list ORDER serialized as ACTN ids roster*100+seq (ported: hwh-assets::actn, slice 33p); family column stays loader-derived → 5-pair measured table in hwh-logic::state_ops pose_list_family |
| FUN_1020_0eb7 | HH16.EXE 1020 | render pass: dirty/frame-stamp predicate per thing, damage-rect accumulation (FUN_1020_0ca3), flush via 1020:22e7 ring-order recomposite; *0xff0 frame counter increments at END | hwh-host::player::render | ported | 2026-10-11 1306: scene-rect law decoded + landed — port object [0x62d2] bounds via FUN_1098_0e39 (hh16_raw.c:19676-19700), stage FUN_1020_1f10 (7622, double intersect + union), = player::SCENE_CLIP; ring-order flush still not modeled (full-redraw). 2026-10-10 33s: full-refresh vs damage-rect difference — recomp full-redraws every frame (no damage-rect flush), same output, no per-frame invalidation |
| FUN_1020_10c9 | HH16.EXE 1020 | layer-table init via bridge api+0x48 — N≤10 GENERIC MAIN16-queried layers, not fixed 3 named; recomp models the 3 named layers (bg/actor/text) as the playback subset | hwh-host::layers::SceneLayers | ported | 2026-10-10 33s: corrected — engine has N≤10 generic layers; root sync FUN_1020_1321 |
| FUN_1028_155f | HH16.EXE 1028 | fade A | hwh-host::fades | ported | 2026-10-12: flipped — decode verified vs main16_raw.c:9173-9257 (stack arg; speech-wave headers 0x776f6853 "Show"/0x444e5553 "SUND" at 9215-9216; vtable DAT_11c0_4f0c+0x4fc call 9219/9225; error path FUN_11a8_0d9c/FUN_11b0_18c9 9247-9254). fade.rs TransitionPlayer models the call sequence. 2026-10-12 wave-12 WIRED: play_hhi op-14 dispatch → TransitionPlayer::fade_out/fade_in + fade_level_at frame pass (FADE_RAMP_TICKS=15, host-paced transition outside modeled code → policy constant); op-14 reaches play_hhi as Command::Unknown{opcode:14} (parse keeps it raw — typed variant is the ParseGuard lane's); armed-slot decode main16_raw.c:28353-28382 (record parked at scene+0x2c, FUN_1158_02ea region; headless fallback collapses armed slot to dispatch tick per the op-2/4 no-pages contract, slice 33e); philned.hhi surface `<< 14 1 0 >>`×3 fade-out / `<< 14 1 1 >>`×3 fade-in; first exercised render: philned 483 frames, 6 fade events, luma ramp 7.1→0.0→7.1 (ticks 687→756), bioclass pre/post byte-identical 563 frames (fires-empty → pass skipped) |
| FUN_1028_15fe | HH16.EXE 1028 | fade B | hwh-host::fades | ported | 2026-10-12: flipped — decode verified vs main16_raw.c:9264-9274: loads the element-container far ptr at scene+0xa/+0xc and calls FUN_10f8_064a (9272); caller at 15474 passes the scene far ptr DAT_11c0_4f48/4f4a. DRIFT FIXED: 064a is NOT a full-frame present/copy or "Mac FadeToBlack toolbox call" — it sweeps the five element lists (FUN_10f8_1aab from container+0x17, indices 0..4) clearing each element target's +0x14 facing byte (*(*(elt+0x16)+0x14)=0, 18594-18604) — the 0563 law scene-wide (fade.rs docs corrected to match). 2026-10-12 wave-12 WIRED with 155f: same op-14 dispatch/frame pass; fade_out dims = (STAGE_W, STAGE_H) = the scene's stored extent pair |
| FUN_1120_0833 | HH16.EXE 1120 | far-heap free(ptr): validate, dec stats, stamp 0x99999999, unlink, suballoc/GLOBALFREE | hwh-host::heap | ported | |
| FUN_1120_0fe6 | HH16.EXE 1120 | EMPTY NDEBUG trace stub (no body) | hwh-host::heap | no-op | |
| FUN_1120_0ddd | HH16.EXE 1120 | dispose-handle: free via handle slot + mark -1 (callers store timer handles, 0ddd frees them) | hwh-host::heap | ported | |
| FUN_1068_0290 | HH16.EXE 1068 | TextSegment tree-node split/rebalance (2-3-4 overflow, weight>=4) | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg 1068 is a TEXT piece-tree engine (rope), NOT animation — the anim thing-VM is seg 1020 (FUN_1020_1412, 33o); old UNVERIFIED/tickets-015 framing resolved by the decode |
| FUN_1020_1412 | HH16.EXE 1020 | AnimateIdle: per-tick interpreter of canned 13-byte records (1=idempotent anim load, 2=relative move, 3=wait −arg×timescale w/ sync flush+defer, 4=sound+measured charge, 5=rewind 0xFFFF-wrap loop, 6=absolute anchor, 7=spawn attached anim, 8=callback, 10=event dispatch + reentrancy latch, 11=timescale; 9/absent=fatal) | hwh-host::anim | ported | 2026-10-09: asm-verified; records from proto+0x40 (hh16_raw.c:8220). 2026-10-10 33o: real interpreter ported (anim.rs full rewrite +850/-213; old ticket-015 MAIN16-side model deleted — wrong system); ops 1-11 verified vs asm 1020:163c table @1944; RateClock 187d (HW 3005/50000, MIDI 3/50); front-compaction; unwired; suite 166/0 |
| FUN_1068_0ea7 | HH16.EXE 1068 | tree insert-before (left child) | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_2499 | HH16.EXE 1068 | piece-tree line insert (CR-terminated) + per-line rect alloc | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_3cdd | HH16.EXE 1068 | rope node split-at-byte-offset | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: 'op 15 payload' claim unsupported — dropped; seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_4e4e | HH16.EXE 1068 | char-index -> (x,y,line-height) layout mapper | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_10c0_0667 | MAIN16 10c0 | ResProxy::load registry dispatch (13-entry handler table, 'Bad proxy type in ResProxy::load') | deferred (MAIN16 ResProxy / editor resource shell) | deferred | 2026-10-10 33v: NOT movement interpolation + NOT HH16 (main16-only, main16_raw.c:16925; absent from hh16_raw.c); move_to/animate in recomp correspond to engine ops api+0x40/0x44, not this; 2026-10-12 wave-6: ResProxy fourcc table @10c0:0b6c overlaps the separate 12-fourcc type directory built at 10b8:02c0-0460 (ACTR AMBT SCNE VOX ROLE HBBY ACTN POSE MOOD EXPR Im08 snd; idx-3 hole) — distinct layer from the 7-entry per-type cache dispatch 10f0:025c; deferred scope unchanged |
| FUN_10c0_134c | HH16.EXE 10c0 | walk: set mode global, call active-thing vtable+100 (0x64) with (x,y), restore mode 1 — move-op cluster entry | hwh-host::anim (thing-VM stepper; NOT hwh-host::movement — deleted) | deferred | 2026-10-10 33v: feeds the thing-VM walk (thing+0x34); stepper explicitly deferred (33u/33j — no golden walk capture) |
| FUN_10d0_18b2 | MAIN16 10d0 | pose-list node alloc (0x10) + insert via FUN_1020_095b(thing+5) | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list data law landed 33p (NOT hwh-host::actors — deleted); tickets/015 cite was a missing file, superseded |
| FUN_10d0_1968 | MAIN16 10d0 | pose-list drain/reset: drain pending list at thing+5/+9, counter thing+0x21→0 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'expression list'); data law landed 33p |
| FUN_10d0_1ae2 | MAIN16 10d0 | pose-list commit: engine api +0x230/+0x23c/+0x244 per-entry {+8 pose id, +10 word} + +0x250, handle→thing+0x15/0x17 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'sprite lookup'); per-entry {+0x1e,+0x24} = the DB RefArray law landed 33p |
| FUN_1130_020e | HH16.EXE 1130 | TTS init: loads SVTTS.dll/SVTRAN.dll, RegisterWindowMessage("SVSyncMessages"), GetPrivateProfileInt(softvoice/maxdelay/100/.\engine.ini)->0x3c56, SetErrorMode(0x8000), timer 10a8:04ae(0x2000), resolve 17 SV exports (FUN_1130_00aa 6-call ladder w/ in-place @-truncation), SVOpenSpeech | hwh-tts::SvtState::init | ported | hh16_raw.c ~42447; 2026-10-10 33q: real loader state machine ported (hwh-tts rewritten from fabricated mock); byte-exact decode /tmp/hh/scout_*.txt |
| FUN_1130_0449 | HH16.EXE 1130 | TTS shutdown: SVAbort+SVCloseSpeech, free both DLLs, zero 17 export slots 0x8dc0..0x8e00 + flags | hwh-tts::SvtState::shutdown | ported | |
| FUN_1130_0814 | HH16.EXE 1130 | voice param getter: u16 table @0x3c5c [0,8,11,15,13,33,38,18,27,23,21], no bounds check (11 entries 0x3c5c..0x3c71) | hwh-tts::SvtState::voice_param | ported | |
| FUN_1130_0832 | HH16.EXE 1130 | SVSyncMessages WndProc: msg==0x3c4c dispatch wParam 999(abort+clear drops)/1001/1007/1008(voice set); WM_CREATE=1 init, close=2/0x10 abort+shutdown, 0x1c&wParam==0 abort | hwh-tts::SvtState::wndproc_sync | ported | |
| FUN_1018_1429 | HH16.EXE 1018 | GPort font config Monaco→Helvetica (files 0xd629/0xd6d8) | hwh-host::text | matched | 2026-10-12 wave-10 FLIPPED — the 1403 gate (true glyph source) is satisfied: run 20261011-1825 carved the caption atlas from golden full-res captions (TNR-14 == Apple Times-14 metrics; natural advances match golden runs; tools/font_extract/gen_times14_gadv.py reproducible sha-equal; font-times14-carvedadv.bin == pinned font.bin, 15214 B, sha 1666b5db…), metric 8.0461→7.9396 w/ 15/15 pages improved; text.rs atlas format + slice-33f advance table verified (test loads_committed_atlas). SCOPE: the engine GDI font-CONFIG chain (Monaco→Helvetica; face chain incl. 'Times' @HH16 10e0:14ff, file 0x50aff) is superseded by design — headless captions render from the captured glyph atlas, so the config calls have no ported counterpart |
| FUN_1018_23d0 | MAIN16 1018 | pose-list setup (main16_raw.c:7851, file 0xc3d0) — NOT a text draw; HH16 seg 0x1018 is 0x1f3e bytes (no 23d0) | hwh-assets::actn + hwh_logic::state_ops (pose-list family) | matched | 2026-10-11 1403: row RELABELED — run-1 'text draw' anchor was wrong (decode 001); recomp caption draw lives in hwh-host::text with LUT binding in play_hhi (33j). Pose-list setup folds into the 33p pose-list machinery |
| FUN_1018_0f2b | MAIN16 1018 | per-actor maintenance/reset (disposal, SetImage ×4, latches, selector) — NOT the main game loop | hwh-host::player (actor/overlay lifecycle) | deferred | 2026-10-10 33v: real main loop already exists (hwh-logic::pump + play_hhi walk); hwh-logic::runtime never existed. 2026-10-12 WAVE-5 DECODE (6881-7233): token enter/exit maintenance, event-driven — enter (+0xf9 latch 7077, gate +0xfa): SetImage(vt+0x34) LITERAL id 1 ×4 over the +0x9e 4-byte-slot far-ptr array (7032-7054; same id-1 face-part family as 0698), token art id 0x386 → +0x36 (7011), vt+0x368 (6987/7121), vt+0x364 poll + +0xb6/+0xb8 clear (7062-7073), +0xae latches ×4 (7032-7033); exit: id 0x387/0x3aa by DAT_11c0_4f4c+0x14 → +0x36 (7130-7136), wrappers via FUN_1008_0d71 for +0x3c/+0x3e and +0x40/+0x42 (7095/7111), 2857/1427/17bc/16b2/130d tail. Confirms NO eye-cel flipper here: ids are token-art constants swapped at enter/exit, never per-frame. 2026-10-12 W8 LEDGER-SWEEP: caller PINNED — seg 1188 dispatcher (unnamed fn at 1188:0x141c; obj-table far @bp+6, event far @bp+a, index @bp+e) far-calls this at MAIN16 file 0x7be93 (seg off 0x1493), pushing the entry's +0x20/+0x22 far ptr + event far + index = the 5-word arg frame (capstone+reloc scan /tmp/hh/w8/xref_0f2b.py); DAT_11c0_4f4c = the object handed to FUN_1188_0e6e (decomp 15472) → +0x14 is the row-35 compositor kind (1=narrator) gating 0x3aa vs 0x387. Token-art ids RESOLVED (MAIN.RF Im08 9xx PackBits census /tmp/hh/w8/dump_token_art3.py): 0x386=902, 0x387=903, 0x3aa=938 = 628x48 (938: 631x48) DENSE full-width chrome strips (idx0 blank 3.4-4.8%, all 48 rows non-uniform; 902 = 3-panel variant, 903 = 5-panel variant with star + arrow icons) — an enter/exit swap would be massively pixel-visible, yet bioclass is byte-identical (7.9396, whole-window crop) ⇒ NO visible swap fires inside the measured golden windows, and demo residual 31.5918 names only marquee blanks + stage-art (movie-vs-Im08), not this strip. Recomp does not model it (visibility/shot are boolean flags: player.rs @1132 `state != 0`, @1150 restage; no +0xf9/+0xfa latches, no art-id swap, no face-slot resets — the would-be port surface if unblocked). 2026-10-12 WAVE-11 VERDICT → deferred (editor/narrator-side object maintenance; no playback surface — 3 captured theater states show static 961/962 furniture): the W8 missing-evidence state is now measured. theater-idle-capture 62 frames @2fps (12 idle + click@1791848794.538 + 34 playing + 8 post-play): caption-well band (rows 356..390 + 411..541, ink rows 391..411 excluded, vs idle base) differs only by the parked cursor's click-ring (mean|d| ≤1.0, max confined to ring rows 521..530) + caption ink; furniture UNCHANGED f21..54; post-play f55..62 upper band = 0.00 vs idle (byte-identical restore). demo-vm-capture brackets the OPEN: session f00002 = click frame with orig 9..27 byte-identical (~9s stability), band delta = press ring only (max 215, few px) + upper ≤1.1 / max 22 (marquee-blank micro-diffs). Enter bracketed at 0.56s post-click (f20@794.5 → f21@795.1); exit by f54→f55 byte-identical + demo f00186..188. Honesty bound: 2fps cannot exclude a <0.5s play-open transient, but the strip persists once Set (per-frame recomposite keeps painted chrome — how 961/962 persist) and post-play idle is byte-identical ⇒ a self-erasing transient is structurally implausible; the object is narrator/editor chrome (902 = editor Character/Narrator row, wave-10 sighting), invisible in the theater well. Deferred with the 24/26/27/63 surface class (33t): real engine code, surface unreachable in the captured corpus; revisit only if a future capture exercises 1188:141c's dispatching event on a token enter/exit. |
| FUN_1018_0ded | MAIN16 1018 | pose/verb MENU builder (player shell): create menu FUN_10d0_1968 → per-entry label loads FUN_10b8_0f0e → 18b2 append → 1ae2 commit → 1008_0d71 pop-up apply w/ pos from +0x21/+0x23, +0x44/+0x46 (6743-6848) | deferred (player-shell menu UI; dormant) | deferred | 2026-10-12 wave-10 RESCOPED: decode shows a right-click pose/verb menu builder, not scripted actor setup — and the function has ZERO callers in the decomp (dormant, confirming the wave-7 "pose-list proxy path dormant" finding); the playback-relevant cast law is FUN_1170_2010 (matched, 33v); old "actor SETUP pipeline" label + the never-existent hwh-logic::runtime item discharged |
| FUN_1008_0ef8 | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x5c with thing far-ptr (P+0xa, P=20B handle @obj+0x66); handler 1020:0a75 sets thing+0x34=−2 (ignores both args) | hwh-host::anim (thing+0x34) | deferred | 2026-10-12 wave-10 RESCOPED deferred (walk-stepper) per the row-52 precedent: decode re-verified (main16_raw.c:6424-6437 — pure vtable+0x5c tail-call, zero arithmetic, 33u); the forwarder's entire reachable behavior is the thing+0x34=−2 walk effect, explicitly deferred with the stepper (33u/33j — no golden walk capture); no independent porting surface remains |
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
| FUN_1080_1150 | MAIN16 1080 | RegistrationDlgProc | deferred (UI shell; no window in headless recomp) | deferred | 2026-10-12 W8 LEDGER-SWEEP: keygen ALGORITHM is matched+frozen+tested in hwh_logic::registration (canonical 6 K 7 B → M C B, table_not_simplified checksum, oracle_vectors) — this row is the DlgProc UI plumbing (ticket 027 UI leg, depends 025); hwh-app is a println! scaffold, tickets 024-027 all unchecked; 33t precedent (window/WndProc/pump rows → deferred (Win16 shell)) |
| FUN_1080_2633 | MAIN16 1080 | VoiceSelectDlgProc | deferred (UI shell) | deferred | 2026-10-12 W8 LEDGER-SWEEP: voiceType picker UI = ticket 026 scope over ticket 024's voice catalog; the voiceType→channel LAW it feeds is matched (FUN_11a0_047d, hwh_logic::speech::voice_channel); no dialog surface headless (33t precedent) |
| FUN_1080_08af | MAIN16 1080 | CharacterSelectDlgProc | deferred (UI shell) | deferred | 2026-10-12 W8 LEDGER-SWEEP: cast-selection UI (ticket 026); the cast/staging LAW it feeds is matched separately (FUN_1170_2010; op-18 placement = complete onstage cast); no window shell headless (33t precedent) |
| FUN_1080_111f | MAIN16 1080 | AboutBox | deferred (UI shell) | deferred | 2026-10-12 W8 LEDGER-SWEEP: static About text/template (HOLLYWD.RF, ticket 026 extraction); headless recomp renders no chrome (33t precedent) |
| FUN_10b0_0321 | UNLOCK.EXE 10b0 | LoadLibraryUsingPath | n/a (shell) | deferred | no shell in recomp |
| FUN_10b0_0373 | UNLOCK.EXE 10b0 | GetProcAddress("_SCRIPTMAIN") | deferred (UNLOCK shell) | deferred | dispatch-table seam; 2026-10-10 33t: hwh-host::dispatch deleted (fabricated wrapper) |
| — | MAIN16 11c0 | scanf templates (Header/Char/Map) | hwh_hhi::parse | matched | format contract |
| — | MAIN16 51 | registration algorithm | hwh_logic::registration | matched | FROZEN — keygen.py oracle |
| — | UNMAIN16 | Unlock Hollywood script-engine DLL (2 exports: WEP teardown; _SCRIPTMAIN handshake 0x6a/0x5c4/0x7c + msg dispatchers 0x3b7/0x3ea/0x3ef/0x3b8, 0xc8-cb→host info+0x400) — NOT the RF manager; RF loading is static HH16/UNLOCK seg 10a0 | hwh-host::script (deferred with UNLOCK shell) | todo | 2026-10-10 33n: export-table decode /tmp/hh/unmain/; premise corrected (was 'resource manager→hwh-assets' — a category error; hwh-assets remains the correct data-format port) |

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
