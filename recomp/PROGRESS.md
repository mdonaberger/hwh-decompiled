# PROGRESS.md — per-function porting ledger

> **PROGRESS: 46.4% landed** (32/69 ledger rows `matched|ported|no-op`;
> 56.1% of non-deferred rows). Breakdown: matched 13 · ported 18 · no-op 1 ·
> porting 8 · todo 17 · deferred 12.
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
| FUN_1138_0363 | HH16.EXE 1138 | Borland RTL startup | — | todo | init order matters (priority ctor tables) |
| FUN_1000_011e | HH16.EXE 1000 | `#pragma startup` ctor table walk | — (no startup module; native recomp init order, unported) | todo | ascending init; 2026-10-10 33v: hwh-host::startup never existed |
| FUN_1030_0be4 | HH16.EXE 1030 | main window class `blt_db_window_class` | deferred (Win16 shell; no window in headless recomp) | deferred | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) |
| FUN_1030_0ed2 | HH16.EXE 1030 | double-buffer init (gFinal + gDressed) | hwh-host::framebuf | porting | |
| FUN_1030_1378 | HH16.EXE 1030 | WndProc | deferred (Win16 shell) | deferred | 2026-10-10 33t: hwh-host::window deleted (fabricated scaffold) |
| FUN_1098_1fa3 | HH16.EXE 1098 | message pump | deferred (Win16 shell) | deferred | 2026-10-10 33t: hwh-host::pump deleted (fabricated scaffold) |
| FUN_1098_015b | HH16.EXE 1098 | WM_TIMER ~30fps animation tick | hwh-host::clock | todo | |
| FUN_10f0_02b6 | HH16.EXE 10f0 | palette realization (reserved-color swap) | hwh_assets::palette::realize | matched | ported from dumper palette.rs |
| FUN_10f0_1651 | HH16.EXE 10f0 | BitBlt gFinal→screen | hwh-host::framebuf | porting | |
| FUN_10f0_3e52 | HH16.EXE 10f0 | blit dest builder: dest = viewobj_xy + cache[0x14]/[0x16], dims = sprite dims (or subrect 0x18/0x1a) — PURE TRANSLATION, no scaling | hwh-host framebuf blit_masked + player placement | matched | 2026-10-10 33l: placement law landed (33g/33j) → matched; item = framebuf blit_masked + player placement. 2026-10-09: verified hh16_raw.c:33546-71; mask = scan-span list, NOT QD Region |
| FUN_10f0_3ef8 | HH16.EXE 10f0 | animated-blit gate: calls 3e52 then adds queued deltas cache[0x30]/[0x34] − anchor cache[0x1c]/[0x20], clip-intersect, returns visible — frame-stamp gated | hwh-host::player::render (subsumed by 33s full-redraw) | matched | 2026-10-11 1306: clip law LANDED — reject-empty (@10f0:3fa3-3fe0) else per-edge clamp, x/y-independent (FUN_1118_0de0 @1118:0de0, file 0x655E0); recomp = framebuf blit_masked clip param + player::SCENE_CLIP (69,21,571,273); v2 12.90→12.07 @1689, below-band actor px eliminated. 2026-10-10 33v: wraps 3e52; sole caller = already-ported render pass 0eb7 (hh16_raw.c:6853); full-redraw equivalence = no damage-rect flush modeled |
| FUN_10f0_1ca9 | HH16.EXE 10f0 | LoadSpritePtr parser: Im08 header → cache (cache[0x14]/[0x16] = header words verbatim post BE→LE fixup 10c8:164c; mask = scan-span copy; no mirror logic) | hwh-assets im08::decode | matched | 2026-10-10 33v: flipped — im08::decode byte-verified (10,972-image sweep + fixture + mask parse). Residual gaps are NOT the parse law: centered-anchor flag 0x53&2 (PLAN.md:149) + sprite-cache bookkeeping (engine-side). 2026-10-09: recovered from raw asm (agent); Ghidra had only the MOVI branch; 202a = load gate |
| FUN_1078_036d | HH16.EXE 1078 | builds the ~350-entry engine function-pointer API table MAIN16 lcalls via _SCRIPTMAIN (DAT_11c0_4f0c/4f10): +0x34 SetImage, +0x38 SetImageAndMoveBy, +0x3c SetCel, +0x40 DeltaMove, +0x44 AbsMove, +0x74 SetThingSync … | hwh_logic::dispatch::HostDispatch (live seam) | ported | 2026-10-10 33t: hwh-host::dispatch deleted (fabricated ApiFunc wrapper — duplicated the live hwh_logic::dispatch::HostDispatch seam); full table /tmp/hh/engine_api_table.json |
| FUN_1188_0e6e | MAIN16 1188 | compositor-record applier: kinds 1=narrator, 2=character talk, 3=idle (record +0x14 kind; FUN_1078_0698/0758 = talk overlay show/hide: eye overlay frame 0x38 hidden, mouth overlay shown, token+0x3e = talking) | hwh-host::player (talk) | todo | 2026-10-09: asm-verified (main16_raw.c:33730 + six layer painters) |
| FUN_1060_0563 | MAIN16 1060 | THE MIRROR SETTER: token+0x14 = facing; repaint picks +0x14==0→id@+0x10 else +0xe (selector family FUN_1060_0381/040f/046c/04f1) | hwh-host::player (select_actor_art mirror) | porting | 2026-10-09: recomp models it as per-roster initial facing (15/16 mirrored) + flip at own-speech start (op-7 focus analog) |
| FUN_1170_2010 | MAIN16 1170 | char-DB key = *(cast+0x18)=9 + slot + 1 → roster = slot+10; DB record +8 = roster (FUN_1170_1e55 id_base = rec[+8]*1000) | hwh-host::player (cast) | matched | 2026-10-09: id grammar {roster}{pose 2d}{frame 2d}, frames 51-99 = pre-mirrored; DB+0x40 pose RefArray entries {+0x1e pose id, +0x24 word} = op-2/op-4 1-based pose-list indices — list ORDER serialized as ACTN ids roster*100+seq (ported: hwh-assets::actn, slice 33p); family column stays loader-derived → 5-pair measured table in hwh-logic::state_ops pose_list_family |
| FUN_1020_0eb7 | HH16.EXE 1020 | render pass: dirty/frame-stamp predicate per thing, damage-rect accumulation (FUN_1020_0ca3), flush via 1020:22e7 ring-order recomposite; *0xff0 frame counter increments at END | hwh-host::player::render | ported | 2026-10-11 1306: scene-rect law decoded + landed — port object [0x62d2] bounds via FUN_1098_0e39 (hh16_raw.c:19676-19700), stage FUN_1020_1f10 (7622, double intersect + union), = player::SCENE_CLIP; ring-order flush still not modeled (full-redraw). 2026-10-10 33s: full-refresh vs damage-rect difference — recomp full-redraws every frame (no damage-rect flush), same output, no per-frame invalidation |
| FUN_1020_10c9 | HH16.EXE 1020 | layer-table init via bridge api+0x48 — N≤10 GENERIC MAIN16-queried layers, not fixed 3 named; recomp models the 3 named layers (bg/actor/text) as the playback subset | hwh-host::layers::SceneLayers | ported | 2026-10-10 33s: corrected — engine has N≤10 generic layers; root sync FUN_1020_1321 |
| FUN_1028_155f | HH16.EXE 1028 | fade A | hwh-host::fades | todo | |
| FUN_1028_15fe | HH16.EXE 1028 | fade B | hwh-host::fades | todo | |
| FUN_1120_0833 | HH16.EXE 1120 | far-heap free(ptr): validate, dec stats, stamp 0x99999999, unlink, suballoc/GLOBALFREE | hwh-host::heap | ported | |
| FUN_1120_0fe6 | HH16.EXE 1120 | EMPTY NDEBUG trace stub (no body) | hwh-host::heap | no-op | |
| FUN_1120_0ddd | HH16.EXE 1120 | dispose-handle: free via handle slot + mark -1 (callers store timer handles, 0ddd frees them) | hwh-host::heap | ported | |
| FUN_1068_0290 | HH16.EXE 1068 | TextSegment tree-node split/rebalance (2-3-4 overflow, weight>=4) | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg 1068 is a TEXT piece-tree engine (rope), NOT animation — the anim thing-VM is seg 1020 (FUN_1020_1412, 33o); old UNVERIFIED/tickets-015 framing resolved by the decode |
| FUN_1020_1412 | HH16.EXE 1020 | AnimateIdle: per-tick interpreter of canned 13-byte records (1=idempotent anim load, 2=relative move, 3=wait −arg×timescale w/ sync flush+defer, 4=sound+measured charge, 5=rewind 0xFFFF-wrap loop, 6=absolute anchor, 7=spawn attached anim, 8=callback, 10=event dispatch + reentrancy latch, 11=timescale; 9/absent=fatal) | hwh-host::anim | ported | 2026-10-09: asm-verified; records from proto+0x40 (hh16_raw.c:8220). 2026-10-10 33o: real interpreter ported (anim.rs full rewrite +850/-213; old ticket-015 MAIN16-side model deleted — wrong system); ops 1-11 verified vs asm 1020:163c table @1944; RateClock 187d (HW 3005/50000, MIDI 3/50); front-compaction; unwired; suite 166/0 |
| FUN_1068_0ea7 | HH16.EXE 1068 | tree insert-before (left child) | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_2499 | HH16.EXE 1068 | piece-tree line insert (CR-terminated) + per-line rect alloc | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_3cdd | HH16.EXE 1068 | rope node split-at-byte-offset | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: 'op 15 payload' claim unsupported — dropped; seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_1068_4e4e | HH16.EXE 1068 | char-index -> (x,y,line-height) layout mapper | deferred (text piece-tree, editor path) | deferred | 2026-10-10 33r: seg-1068 text rope (see FUN_1068_0290 row) |
| FUN_10c0_0667 | MAIN16 10c0 | ResProxy::load registry dispatch (13-entry handler table, 'Bad proxy type in ResProxy::load') | deferred (MAIN16 ResProxy / editor resource shell) | deferred | 2026-10-10 33v: NOT movement interpolation + NOT HH16 (main16-only, main16_raw.c:16925; absent from hh16_raw.c); move_to/animate in recomp correspond to engine ops api+0x40/0x44, not this |
| FUN_10c0_134c | HH16.EXE 10c0 | walk: set mode global, call active-thing vtable+100 (0x64) with (x,y), restore mode 1 — move-op cluster entry | hwh-host::anim (thing-VM stepper; NOT hwh-host::movement — deleted) | deferred | 2026-10-10 33v: feeds the thing-VM walk (thing+0x34); stepper explicitly deferred (33u/33j — no golden walk capture) |
| FUN_10d0_18b2 | MAIN16 10d0 | pose-list node alloc (0x10) + insert via FUN_1020_095b(thing+5) | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list data law landed 33p (NOT hwh-host::actors — deleted); tickets/015 cite was a missing file, superseded |
| FUN_10d0_1968 | MAIN16 10d0 | pose-list drain/reset: drain pending list at thing+5/+9, counter thing+0x21→0 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'expression list'); data law landed 33p |
| FUN_10d0_1ae2 | MAIN16 10d0 | pose-list commit: engine api +0x230/+0x23c/+0x244 per-entry {+8 pose id, +10 word} + +0x250, handle→thing+0x15/0x17 | hwh-assets::actn + hwh_logic::state_ops::pose_list_family | matched | 2026-10-10 33v: pose-list machinery (NOT 'sprite lookup'); per-entry {+0x1e,+0x24} = the DB RefArray law landed 33p |
| FUN_1130_020e | HH16.EXE 1130 | TTS init: loads SVTTS.dll/SVTRAN.dll, RegisterWindowMessage("SVSyncMessages"), GetPrivateProfileInt(softvoice/maxdelay/100/.\engine.ini)->0x3c56, SetErrorMode(0x8000), timer 10a8:04ae(0x2000), resolve 17 SV exports (FUN_1130_00aa 6-call ladder w/ in-place @-truncation), SVOpenSpeech | hwh-tts::SvtState::init | ported | hh16_raw.c ~42447; 2026-10-10 33q: real loader state machine ported (hwh-tts rewritten from fabricated mock); byte-exact decode /tmp/hh/scout_*.txt |
| FUN_1130_0449 | HH16.EXE 1130 | TTS shutdown: SVAbort+SVCloseSpeech, free both DLLs, zero 17 export slots 0x8dc0..0x8e00 + flags | hwh-tts::SvtState::shutdown | ported | |
| FUN_1130_0814 | HH16.EXE 1130 | voice param getter: u16 table @0x3c5c [0,8,11,15,13,33,38,18,27,23,21], no bounds check (11 entries 0x3c5c..0x3c71) | hwh-tts::SvtState::voice_param | ported | |
| FUN_1130_0832 | HH16.EXE 1130 | SVSyncMessages WndProc: msg==0x3c4c dispatch wParam 999(abort+clear drops)/1001/1007/1008(voice set); WM_CREATE=1 init, close=2/0x10 abort+shutdown, 0x1c&wParam==0 abort | hwh-tts::SvtState::wndproc_sync | ported | |
| FUN_1018_1429 | HH16.EXE 1018 | GPort font config Monaco→Helvetica (files 0xd629/0xd6d8) | hwh-host::text | porting | superseded by glyph atlas capture; 2026-10-10 33l: glyph atlas landed (33f-2) → porting. 2026-10-11 1403: decode adds — golden caption FACE is a light serif (Times-like, confirmed at full res); face chain incl. 'Times' at HH16 10e0:14ff (file 0x50aff); atlas face mismatch ≈0.5-0.6 MAE upside, gated on true glyph source (seg 1bf0 capture / goldencap) |
| FUN_1018_23d0 | MAIN16 1018 | pose-list setup (main16_raw.c:7851, file 0xc3d0) — NOT a text draw; HH16 seg 0x1018 is 0x1f3e bytes (no 23d0) | hwh-assets::actn + hwh_logic::state_ops (pose-list family) | matched | 2026-10-11 1403: row RELABELED — run-1 'text draw' anchor was wrong (decode 001); recomp caption draw lives in hwh-host::text with LUT binding in play_hhi (33j). Pose-list setup folds into the 33p pose-list machinery |
| FUN_1018_0f2b | MAIN16 1018 | per-actor maintenance/reset (disposal, SetImage ×4, latches, selector) — NOT the main game loop | hwh-host::player (actor/overlay lifecycle) | todo | 2026-10-10 33v: real main loop already exists (hwh-logic::pump + play_hhi walk); hwh-logic::runtime never existed |
| FUN_1018_0ded | MAIN16 1018 | actor SETUP pipeline: drain 1968 → rebuild list via 10b8_0f0e → 18b2 append → 1ae2 commit → 1008_0d71 apply | hwh-host::player (actor setup/cast) | porting | 2026-10-10 33v: cast law matched (FUN_1170_2010); voice + expression-init legs unmodeled; hwh-logic::runtime never existed |
| FUN_1008_0ef8 | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x5c with thing far-ptr (P+0xa, P=20B handle @obj+0x66); handler 1020:0a75 sets thing+0x34=−2 (ignores both args) | hwh-host::anim (thing+0x34) | porting | 2026-10-10 33u: NOT a sound op + NOT 'exact math' — zero arithmetic, pure field write; caller FUN_1148_3b9d; thing+0x34 effect NOT modeled (lands with the deferred walk-stepper port, 33j) |
| FUN_1008_100d | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x74; handler 1020:0bf6 sets thing+0x32=word (SetThingSync; run-enable gate) | hwh-host::anim (thing+0x32) | ported | 2026-10-10 33u: NOT a sound op + NOT 'exact math' — zero arithmetic; caller FUN_1148_3d8d treats nonzero AL as done |
| FUN_1008_103c | MAIN16 1008 | thin api-dispatch forwarder: trace + lcall DAT_11c0_4f10+0x78; handler 1020:1dec PURE GETTER — returns *(u16*)*(far*)(thing+0x14) (cel descriptor first word); dword arg never read | hwh-host::anim (thing+0x14) | ported | 2026-10-10 33u: NOT a sound op + NOT 'exact math' — zero arithmetic; sole relevant caller FUN_1148_3d8d discards the return |
| FUN_1148_02f8 | MAIN16 1148 | SceneToken ctor (~880 lines) | hwh_logic::tokens | matched | |
| FUN_1148_196e | MAIN16 1148 | event creation | hwh_logic::tokens | porting | 2026-10-08: calls EventToken ctor w/ char pos +0x28/+0x2a (decomp:24701-15) |
| FUN_1148_1b16 | MAIN16 1148 | EventToken ctor | hwh_logic::shot | porting | 2026-10-10 33l: item corrected to hwh_logic::shot (byte-exact op-18 serializer landed; see 33l addendum). 2026-10-09: op-18 layout BYTE-EXACT via serializer @MAIN16 file 0x5561d: `<< %2d %2d %2d` (18, sceneId, count) + per record slot `%2d` + (x,y,pose,mood,z) `%3d %3d %2d %2d %2d`; record array @token+0x44, actor refs @+0x54 (slot @+0x15) |
| FUN_1148_24cb | MAIN16 1148 | EDITOR command recorder (NOT the playback processor — mislabel) | hwh_logic::dispatch | todo | 2026-10-09: validates then FUN_1148_1829 record funnel; assertion strings = editor texts |
| FUN_1148_27d6 | MAIN16 1148 | editor recorder (movement intent) | hwh_logic::dispatch | todo | |
| FUN_1148_2b64 | MAIN16 1148 | editor recorder (animation intent, opcode 4) | hwh_logic::dispatch | todo | |
| FUN_1148_2dee | MAIN16 1148 | editor recorder for opcode 19 (`%2hd%2hd%2hd%s` header) | hwh_logic::dispatch | todo | 2026-10-09: playback applier still unlocated (vtable dispatch) |
| FUN_1148_33a6 | MAIN16 1148 | get-instruction | hwh_logic::dispatch | todo | "Bad_instruction_type_in_ActionSe" |
| FUN_1158_02ea | MAIN16 1158 | tick body: flush job list vt[1] → token select (0x12 = single-tick atomic sentinel; count>1&&dur>0&&dur≠0x12 → indefinite −1) → envelope vt[1] → classify token+4 (0x12 narrator, 7 speech) → per-actor kind→armed-slot loop (4→+0x04, 0x13→+0x0e, 2→+0x18, {3,0xf,0x10}→+0x22, 0xe→+0x2c via 1160:0324) → finish jobs 1158_10a0 → drain scene+0x6e executor 1198:1662 | hwh-host::player (queue + PendingStateOp ports of the routing) | ported | 2026-10-10 33h: FULL 10-step decode (disasm, /tmp/hh/w016); the routing table is this loop — matches the armed-slot semantics already implemented in player.rs; per-tick stepper NOT here (engine-side, see 2daa row) |
| FUN_1158_1c24 | MAIN16 1158 | speech-span backward delimiter chopper (75-char lookback) | hwh_logic::speech (chop/find_boundary), wired via hwh_host::speech | ported | 2026-10-10 33l: NOT PrepareToSpeakText — tiers CR → sentence .?!" → clause ,;: → space; refine = punct 1048_0db0 + whitespace 1048_0e98; asm /tmp/hh/w016/1158_1c24_1e01.txt. 2026-10-11 run 20261011-0036: caller corrected — chop loop FUN_1158_3c10 (31507+) driven by FUN_1158_39be (PrepareToSpeakText: WordReplace 1048_15e2 at 31327, chop call 31346, per-span 0eec posts 31394-31435); 1c24 = the per-tier backward scan only; wired into playback (play_hhi start_speech) |
| FUN_1158_1e01 | MAIN16 1158 | start speaking | hwh_logic::speech::CueQueue + hwh_host::speech::SpeechEngine::start_speech | ported | 2026-10-10 33l: posts a 27-byte START cue request (vtable 0x9af; +0x10 channel long = voice-map result; +0x14 done byte; +0x19 voiceType) onto thing+0x6e via 1158:0eec → 1020:090e (insert-at-FRONT when queue non-empty); no text param, no format string — the `<< %hd %s %s >>` attribution was a Ghidra stack artifact (string lives in segs 1018/1040/1080). 2026-10-11 run 20261011-0036: modeled as Utterance (START_RECORD_BYTES=27; channel = voice_channel of the WORD-truncated voiceType per 11a0:0492 `cmp bx,9`), one cue per chopped span (39be 31394-31435); wired into play_hhi with the dispatcher's WordReplace-processed text |
| FUN_1158_1eba | MAIN16 1158 | stop speech | hwh_logic::speech + hwh_host::speech::SpeechEngine::stop_speech | ported | 2026-10-10 33l: posts a 33-byte STOP request (ctor 1198:0772, +0x1d payload) onto the same thing+0x6e queue; dropped 'Trouble_with_StopSpeech' note — no such literal in MAIN16 (folklore). 2026-10-11 run 20261011-0036: modeled as STOP_RECORD_BYTES=33 with payload = the active span id, plus the seg-1130 abort latch (SvtState::abort — one SVAbort per open session, FUN_1130_0079 sync_enabled); wired into play_hhi at LUT hold end |
| FUN_1158_24f1 | MAIN16 1158 | play loader AND scene+0x6e job-list apply pass (3 passes gated on scene+0x72; per-kind done-mask +0x8c) | hwh-host::speech::apply_passes (+ play loader = slices 22-23) | ported | 2026-10-09: 'text buffer' label superseded (loader = slices 22-23; apply pass asm-verified 29506+). 2026-10-11 run 20261011-0036: 3 sequential passes — Rust `apply_passes` is the model-shaped reading; in the decomp, the +0xbb gate and done-poll(+0x7f) gate only guard the apply body, not RemoveAt. Mask test = the job's kind word verbatim (29646: kind 0 sets/tests no bit; 29822-23: kind 1 ↔ bit 0; 29998-99: kind 2 ↔ bit 1), +0xbb class gate (29648/29824/30000), done-poll FUN_1198_03bf + +0x7f gate (29667-69/29844-46/30019-21), RemoveAt + kind-word OR (29764+29751-52 / 29941+29928-29 / 30115+30105-06); mask zeroed at batch end by FUN_1158_2f79 (30363) |
| FUN_1158_2daa | MAIN16 1158 | playback pump: flag chain +0x93→0b96 / +0x92 (gated +0x84&1)→1190:03fc→02ea / +0x94→0bc9 / +0x91→0c11; else drain scene+0x38 container while count +0x3c≠0 (1020_0aa1 RemoveAt — +0x3c is a container COUNT, not a walk step counter) | hwh-host::player step loop | ported | 2026-10-10 33h: scheduler fully decoded; the per-tick WALK STEPPER is NOT in MAIN16 — movement is deferred to the walk-job subclass overriding pure slots vt[15]/vt[16] (thunks 1190:1821/1849), engine-side (HH16.EXE; candidate loop hh16_raw.c:7280-7330). Next: 1058 wrapper layer decode |
| FUN_11a0_047d | MAIN16 11a0 | voiceType→channel mapping | hwh_logic::speech::voice_channel | matched | 2026-10-10 33v: already ported + tested (speech.rs voice_channel, table 11a0:04d4): 1,2,3→3; 4,5→0; 6,7→2; 8,9→3; 10→2; out-of-range = caller-DX passthrough (the pre-33l note was right except dflt; the 33l "correction" read the jump table in address order — fixed) |
| FUN_1080_1150 | MAIN16 1080 | RegistrationDlgProc | hwh-app | todo | keygen UI — algorithm frozen |
| FUN_1080_2633 | MAIN16 1080 | VoiceSelectDlgProc | hwh-app | todo | |
| FUN_1080_08af | MAIN16 1080 | CharacterSelectDlgProc | hwh-app | todo | |
| FUN_1080_111f | MAIN16 1080 | AboutBox | hwh-app | todo | |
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
| mirror = FUN_1060_0563 facing | hwh-host select_actor_art | porting | 15/16 initial mirrored; flip at own-speech start (op-7 focus analog) |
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
- METRIC: v2 **12.0744 → 12.0279** @1689 (median 12.01, max 13.3689
  unchanged); seg-3 window 12.256→12.058; non-event/Event-B bands
  byte-stable. Suite 222/0. events.jsonl: exactly one justified line
  (Susan speak_pages 3→4). audio.wav/meta.toml identical. Baseline
  re-frozen at 12.0279.
- OPEN (Δ3 split residual, judge accept-as-open): split lands 1305 vs
  golden 1308 (±3 quantization edge); true pacer = the speech audio stream
  (per-phrase char rates 10.2-18.4 c/s — no text law). Parked: only exact
  fix is golden-derived sub-page LUT (freeze break, ≲0.003 MAE).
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
