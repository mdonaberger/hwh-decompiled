# PROGRESS — port/ per-function ledger

Convention from root `PLAN.md:49`: one row per ported function, with the
decomp FUN id (per-binary: `FUN_10f0_*`/`10f8_*`/`1098_*`/`10e0_*` = HH16.EXE;
`FUN_10c0_0667` = MAIN16.DLL) and the law carrier it was ported from.
`ported` = landed this phase and gated (see the gate column notes).

| FUN_<seg>_<off> | decomp/src path | law carrier | port item | status |
|---|---|---|---|---|
| — (UNMAIN16, unannotated; `util/resource_manager.cpp` = 0 B) | — | hollywood-asset-dumper/src/rsrc.rs:20-104 | `hwh-assets::rf::parse_resource_map` | ported (oracle-locked) |
| — (same layer) | — | hollywood-asset-dumper/src/rsrc.rs:105-112 | `hwh-assets::rf::read_resource_data` | ported (oracle-locked) |
| — (same layer) | — | hollywood-asset-dumper/src/rsrc.rs:114-143 | `hwh-assets::clut::get_clut` | ported (oracle-locked) |
| FUN_10f8_05e4 / 048c / 0371 (HH16; NOT annotated in decomp/src — readout 003 NOT-grounded #2) | — (seg 10f8 glossed elsewhere) | hollywood-asset-dumper/src/palette.rs:34-99 + README.md:84-90 | `hwh-assets::palette::{reserved_targets, manhattan, realize}` | ported (PLTE oracle green) |
| — | — | hollywood-asset-dumper/src/palette.rs:101-107 | `hwh-assets::palette::grayscale_fallback` | ported |
| — | — | hollywood-asset-dumper/src/packbits.rs:7-38 | `hwh-assets::packbits::decompress` | ported (oracle-locked) |
| FUN_10f0_2a0f / 2a32 | decomp/src/engine/sprite_renderer.cpp:54-63 | hollywood-asset-dumper/src/im08.rs:1-88 | `hwh-assets::im08::decode` (44-B header, rowBytes pad strip, 0→255 remap) | ported (6 PNG fixtures byte-identical) |
| — (decode side; playback tick = FUN_10e0_0cc1, P2) | decomp/src/sound/ = EMPTY | hollywood-asset-dumper/src/snd.rs:9-87 | `hwh-assets::snd::{decode, parse_sound_header}` | ported (3 WAV fixtures byte-identical) |
| — | — | hollywood-asset-dumper/src/wav.rs:16-51 | `hwh-assets::wav::write` | ported (oracle-locked) |
| — | — | hollywood-asset-dumper/src/text.rs:10-56 | `hwh-assets::text::{write_text, decode_str_array, decode_pascal_string}` | ported (sweep 2910/2910) |
| — | — | hollywood-asset-dumper/src/mac_roman.rs:7-30 | `hwh-assets::mac_roman::decode` | ported (sweep-locked) |
| — | — | hollywood-asset-dumper/src/png.rs:16-161 | `hwh-assets::png::{write_indexed, write_chunk, crc32, deflate_stored, adler32}` | ported (10,972/10,972 sweep) |
| — (port-authored strict decoder of the same dialect) | — | — (oracle = extracted/ corpus) | `hwh-assets::png::{read_indexed, inflate_stored}` (+`IndexedPng`) | ported (round-trip + rejection tests green) |
| FUN_10c0_0667 (consumption seam, MAIN16) | decomp/src/engine/scene_composition.cpp:261-266; decomp/src/sprite/actor_manager.cpp:905-915 | hollywood-asset-dumper/src/main.rs:91-201 | `hwh-assets::Assets::{open, rf, im08, snd}` + `hwh-assets-verify` naming law (`sanitize_filename`) | ported (sweep rc 0) |
| FUN_1098_015b | decomp/src/engine/window_manager.cpp:163-171 | — (behavior: WM_TIMER ~30 fps) | `hwh-app` bin hwh-scene 30 Hz pump thread → `request_redraw` | ported (window pumps; ControlFlow::Wait) |
| FUN_10f0_3e52 / 3ef8 (blit family) | decomp/src/engine/sprite_renderer.cpp:14-15, 99-103 | — (P0 static composite analogue) | `hwh-scene::blit` + composite self-check | ported (P0 SELF-CHECK PASS) |
| `s_Header___hd__ld__ld__hd__hd__hd___11c0_127c` (seg 11c0, MAIN16) | — (seg-11c0 format band not carried in decomp/src; cited at decomp/src/text/script_editor.cpp:111) | HHI_FORMAT.md:43-66 | `hwh-hhi::header::{Header, Header::parse}` (raw padding capture) | ported (round-trip 7/7) |
| `s__s__s__02d__02d__02d__02d__02d__02d__02d__4d_11c0_4e3f` (seg 11c0, MAIN16) | — (same band) | HHI_FORMAT.md:71-99, 223-231 | `hwh-hhi::character::{Character, decode_name}` (`\s`/`\0` law) | ported (round-trip 7/7) |
| FUN_1148_1b16 (EventToken `<< %hd … >>` scan, MAIN16) | decomp/src/text/script_editor.cpp (recorder band) | HHI_FORMAT.md:102-126, 259 | `hwh-hhi::chunk::{Chunk, Segment, Command, scan}` | ported (corpus census 916 cmds) |
| `s__02d__02d__04d__2d__02d__02d__02_11c0_4c0e` (seg 11c0, MAIN16) | — (same band) | HHI_FORMAT.md:184-221 | `hwh-hhi::map::{MapSection, MapSlot}` (strict group + raw tail) | ported (round-trip 7/7) |
| serializer table @ MAIN16.DLL 0x5561d + FUN_1148_1829/22ee/2b64/2dee + FUN_1158_1e01 | — | HHI_FORMAT.md:128-182, 247-269 | `hwh-hhi::opcodes` (citation table only; no semantics) | ported (ops 2/9/17 [VERIFY]-opaque; corpus 8/12/14 opaque) |
| — (port-authored parse driver) | — | HHI_FORMAT.md:17 (round-trip law); ticket 005 §Scope | `hwh-hhi::{Play, Section, HhiError, cursor::Cursor}` + bin `hwh-hhi-verify` | ported (7/7 green; truncation invariant) |
| FUN_1098_015b (WM_TIMER cadence) | decomp/src/engine/window_manager.cpp:163-171 | — (behavior: ~30 fps integer tick) | `hwh-host::pump::{Pump, TICKS_PER_SECOND=30, PUMP_PERIOD_MS=33, Pump::at}` | ported (u16 wrap pinned by test) |
| FUN_1098_015b (body: deferred rect-batch drain + palette-half reload) | decomp/src/engine/window_manager.cpp:163-171 | hh16_raw.c:18534-18616 (guarded band), 18554-18585 (8-byte rects) | `hwh-host::host::{HeadlessHost::tick_once, RectBatch::drain}`; palette mutability: `hwh-host::framebuffer::Palette::set_entry` | ported |
| — (rect-batch cap law string) | decomp/src/engine/window_manager.cpp:56 (string ref) | hh16_raw.c:18534-18616 | `hwh-host::host::{TOO_MANY_RECTS, RECT_BATCH_CAP=100, RectCapError}` | ported (101st refused with exact string) |
| FUN_10f0_3e52 / 3ef8 (blit family) | decomp/src/engine/sprite_renderer.cpp:14-15, 79-97 (bodies hh16_raw.c:33543/33576) | — | `hwh-host::blit::{blit_indices, blit_cel}` (skip-255, hard clip, no loop allocation, any-part-visible) | ported |
| op 18/3/15 serializer shapes (MAIN16.DLL 0x5561d + seg-11c0 scanf band) | — (playback applier LOCATED @ MAIN16 `1178:03c8` — readout 009 §7) | HHI_FORMAT.md §4 | `hwh-host::placement::{Placement, Shot, decode_shot, shot_of, absolute_move_of, delta_move_of}` | ported (demo/bioclass/005 anchor records pinned) |
| — (stage geometry + stage→window offset) | — (readout 003 §2.7 NOT-grounded #6; offset now pinned-as-decomposition) | golden/baselines/bioclass.meta.json:7 + demo crop; f00002.jpg frame measurement (readout 006); readout 009 §1 (≡ engine law `point+anchor`, plane origin (59,14) + backdrop anchor (11,7)) | `hwh-host::framebuffer::{STAGE_W=640, STAGE_H=455}`, `hwh-host::placement::{STAGE_ORIGIN_X=70, STAGE_ORIGIN_Y=21}` | ported (STAGE_ORIGIN pinned-as-decomposition — readout 009 §1, see placement.rs header; the 640×455 window rect itself stays [VERIFY]) |
| — (scene→backdrop cel law) | — (row×10 pinned; +24 site not isolated) | frame-locked on demo shots 14→380 / 11→350 / 12→360 / 20→440 (readout 006); engine `row×10` @ MAIN16 `1178:0fff` (readout 009 §2) | `hwh-host::placement::scene_backdrop_cel` = (scene+24)×10 | ported (row×10 pinned — readout 009 §2; the +24 stays [VERIFY] demo-scoped; frame-verified, 4 data points) |
| — (compositor: backdrop + z-ordered actors) | — (composition of the FUN_10f0 family per the op-18 z field) | HHI_FORMAT.md:144 (z-order field); sprite_renderer.cpp blit law | `hwh-host::compositor::{compose, ActorLayer, backdrop_rect}` | ported (z overlap + tie law pinned by test) |
| — (headless host + frame sink, the FUN_1098 present seam analogue) | — (present band [VERIFY], window_manager.cpp census) | readout 003 §1.2 (one engine, two hosts) | `hwh-host::host::{HeadlessHost, FrameSink, HeadlessHost::write_frame_png}` + bin `hwh-host-check` | ported (P1 HOST SELF-CHECK PASS) |
| playback applier, op 18 (applier LOCATED @ MAIN16 `1178:03c8` ActionSequence::runStage, jump table `1178:0x564` — readout 009 §7; decode = serializer-verified shape, MAIN16.DLL 0x5561d) | — | HHI_FORMAT.md §4 + readout 006 frame laws | `hwh-logic::state::EngineState::restage` (+ `scene_backdrop_cel` special-case: scene 68 = no backdrop) | ported (restage/short-form tests green; applier located @ MAIN16 `1178:03c8` ActionSequence::runStage, jump table `1178:0x564` — readout 009 §7) |
| playback applier, ops 3/15 (applier LOCATED — readout 009 §7) | — | HHI_FORMAT.md §4 (raw signed stage pixels; op-15 mode = display text) | `hwh-logic::dispatch::apply` ops 3/15 (+16-bit wrapping move arithmetic, PLAN.md:285) | ported (applier located @ MAIN16 `1178:03c8`, jump table `1178:0x564` — readout 009 §7) |
| playback applier, ops 1/2/4/13/16/19 (applier LOCATED — readout 009 §7; appliers PoseSet FUN_1110_0a91 / MoodSet FUN_1110_0b3e / Orient FUN_1110_09e4 annotated in decomp/src/util/module_utility.cpp:1687-1702) | decomp/src/util/module_utility.cpp:1674-1702 | HHI_FORMAT.md §4 (+ op-16 para-tail timing [VERIFY]: FUN_1158_2daa +0x92, main16_raw.c:30228-30242 — v0 applies at dispatch, flagged) | `hwh-logic::dispatch::apply` ops 1/2/4/13/16/19 | ported ([VERIFY] flags in headers; applier located @ MAIN16 `1178:03c8`, jump table `1178:0x564` — readout 009 §7) |
| playback applier, ops 5/7/9/17 events (applier LOCATED — readout 009 §7) | — | HHI_FORMAT.md §4 (op-9/17 [VERIFY] doc grade) | `hwh-logic::timeline::{TimelineEvent, EventLog}` (no audio, no caption render — P2/P3) | ported (corpus event census 14/19/2/2 on demo; applier located @ MAIN16 `1178:03c8`, jump table `1178:0x564` — readout 009 §7) |
| ops 8/12/14 disposition (semantics opaque, applier located — readout 009 §7; corpus-observed ids) | — | ticket 005 opaque-retention law + scanner census | `hwh-logic::timeline::TimelineEvent::Opaque` passthrough | ported (corpus census pinned: 8×4, 12×88, 14×6 of 916; applier located @ MAIN16 `1178:03c8` — readout 009 §7) |
| tick/timeline arithmetic (drain law; WM_TIMER FUN_1098_015b cadence) | — | golden/macos9/sessions/demo-original/durations.json notes ("tick = 30 x seconds"; school-trio drain 3135→3180→3240) + WAV length × 30 (sound 1122 = 1.504 s → 45) | `hwh-logic::timeline::Timeline` (PARA_STEP=197 v0-uniform [VERIFY], DRAIN_TITLE_DELAY=45, TITLE_HOLD=60 [VERIFY], u16 wrap) | ported [VERIFY] (school-trio replay + wrap tests green) |
| character→cel law, design = 10 + slot ([VERIFY] demo-scoped — engine id formula pinned, `+10` site not isolated) | — | frame correlation (readout 006): slot 6 Gary → ACTORS3 design 16 (cel 16402 frame-exact on f00002/f00080/f00098); slot 2 Lilly → ACTORS2 design 12 (art family + color census); engine id law `charId×1000 + variant×100 + pose(+50 talking)` @ MAIN16 `1050:1e3b` / `1058:02e1` (readout 009 §4) | `hwh-logic::cel_resolution::{design_of_slot, actors_stem, scene_stem, MEASURED_CELS}` (misses recorded, never invented) | ported [VERIFY] (first-shot row pinned; +10 stays a demo-cast regularity — readout 009 §4; other rows = honest misses) |
| actor placement law: cel top-left = authored stage + STAGE_ORIGIN + (anchor − pin(11,7)) (pin RESOLVED corpus-universal — readout 009 §5) | — | frame correlation (readout 006; 3 points, step-1 exact: (57,42)→(245,77); (64,40)→(252,75)) + Im08 header anchor (hwh-assets::im08); (11,7) = the SCENES backdrop Im08 anchor convention, every 500×250 backdrop — blit verbatim @ HH16 `10f0:3e52`, header fill @ `10f0:1e8a` | `hwh-logic::cel_resolution::{PIN_X, PIN_Y, ResolvedCel}` | ported (pin corpus-universal — readout 009 §5) |
| scaled actor draw (ScaledDraw FUN_1118_0691 — scene 11 draws actors scaled; scale source PINNED = runtime drag state @ MAIN16 `1120:0c34`, no corpus law — readout 009 §6) | decomp/src/util/module_utility.cpp:1717-1721 | proportional frame evidence (readout 006: Lilly head/shoulder 0.58 in-frame vs 0.37 in-cel; no 1:1 template match); scale = accumulated drag deltas at stage-subview +0xc/+0xe (`1120:0c7f`), sole caller of the `1118:0691` relay | — (recorded as resolver misses + law header; compose stays 1:1 in v0) | NOT ported (P2; scale source is runtime UI state, not portable from corpus — readout 009 §6) |
| — (theater-view chrome: five MAIN.RF Im08 strips, ids 958–962; constructor `FUN_11a8_0260` — loads at `11a8:03fb..04bb` in creation order) | — (seg 11a8 = segno 54, disassembled in readout 000 §3) | readout 000 §2/§3/§5 (Im08 anchor = placement; port dest = anchor − (0,2) under the uniform registration raw = (316+x, 82+y)) | `hwh-host::compositor::{CHROME_CEL_IDS, CHROME_DESTS, CHROME_STEM, TheaterChrome}` + the chrome stage of `compose` | ported (frame-locked: line runs land crop row 20 / row 271 / col 69 / col 570; chrome-covered MAE 2.51 vs f00180 — readout 000 §2; gated by the `--first-shot-check` line assertion) |
| — (per-scene foreground dressing: SCENES row×10+1; engine site `1178:1009..1023`, `[this+0x2c] = row×10+1` under the overlay flag) | — | readout 000 §2/§3/§4.4 (port keys on cel-exists; dest = (59,14) + raw anchor; drawn IN FRONT of actors — frame-pinned [VERIFY] per readout 000 §4.4) | `hwh-logic::cel_resolution::scene_dressing` + `hwh-logic::state::EngineState::dressing_cel` + the dressing stage of `compose` | ported (dressing 381/351/361/441 offsets frame-locked — couch-front occlusion 46.64→8.15 MAE f00002; school 54.5→15.5 f00150) |
| — (canvas fill: realized slot 241 = (8,0,3), the strips' own near-black; no GDI fill anywhere) | — | readout 000 §4.1 (scene-68 stage = the bare fill: f00112 stage-area MAE 0.46) | `hwh-host::compositor::{CANVAS_FILL, compose}` (fill stage; supersedes `recompose`'s `clear(0)`) | ported (scene-68 whole-crop composite MAE 0.97 — readout 000 §2) |
| — (headless playback driver: the walk: chunk order → stamps → dispatch → pump → frames) | — | readout 003 §1.2 seam; HHI_FORMAT.md "How the engine loads a play" step 6 | `hwh-logic::dispatch::{walk_play, WalkStats}` + bin `hwh-play` (`--first-shot-check`, `--frames`) | ported (P1 DISPATCH SELF-CHECK PASS; demo 69/69 commands) |
| — (SVTTS/SVTRAN export surface: 30 svtts ordinals + 5 svtran ordinals) | decomp/src/auth/unlock_launcher.cpp:531-557 (SpeechInit/SpeechProcResolve summaries; ticket 019 surface map) | **binary truth**: repo-root svtts.dll + svtran.dll NE entry/non-resident name tables (svtts file 0x195, svtran 0x20d; entries via `scripts/ne_disasm.py`; arg sizes = first `retf imm` per function extent, capstone 16-bit) + HH16.EXE resolver strings @file 0x740de | `hwh-tts::surface::{SVTTS_EXPORTS, SVTRAN_EXPORTS, GAME_RESOLVE_ORDER, game_export}` | ported (17/17 game names bound to ordinals; PLAN's "+5 unnamed" = SIX, all named: SVAbort/Pause/Resume/SetF0Range/SetAVBias/SetF0Style; SVTextToPhon@24 = SVTRAN ord 2; version delta — decorated game names vs undecorated root exports, arg bytes 16/2/10/4 vs @20/@4/@12/@8 — carried, not hidden) |
| — (the voice/profile model: 20 personalities) | — | **binary truth**: svtts.dll personality records @file 0x16380 (20 × 0x48 B), names @0x17b1a, SVGetErrorText strings @0x17bd4, version stamp @0x17ebc ("Theatrix Interactive / October 21, 1995", Creative Labs evaluation build) | `hwh-tts::voice::{PERSONALITIES, Personality, ERROR_TEXTS, VERSION_*}` | ported (20×35 param words golden-diffed against the binary, 0 mismatches; word semantics [VERIFY] and marked) |
| — (engine protocol spec + cache-key law + tick law) | — (the port's seam: PLAN.md §Architecture subprocess doctrine; hwh-app voice.rs is the one-shot form) | hwh-tts/src/protocol.rs module docs (the session form, normative); duration law = snd.rs frames_to_ticks | `hwh-tts::{protocol::{Request, Response, cache_key, validate_wav, response_is_consistent}, duration::frames_to_ticks}` + bin `svtts-proto` (serve / --self-check / --exports) | ported (22/22 tests green incl. SHA-256 NIST vectors + 700-word personality diff; `--self-check` rc 0; live serve smoke: 1 request → 71 ticks + 104 414 B canonical WAV) |
| — (SV synthesis submodule: presets + SVSet* model + engine skeleton) | svtts/src/common/{sv_engine_params.hpp,sv_settings.hpp,sv_voices.hpp,sv_synth.cpp} (MIT wrapper probing constants) + svtts.dll seg1:0xcdf4/0xc580 (SVSETPERSONALITY 0..0x13, 0x48-stride copier) | **L6 law**: evidence/L6-sv-tables.md §A (Win16 presets, THE target) + §B (1998 Win32 reference_1998) + MIT ids 1–15, domains (rate 20..500 nat 150, pitch 10..2000, f0range 0..500, vowel 20..100..300, breath −60..+20, roughness 0..500), personality-first reset (sv_synth.cpp:107-112) | `hwh-tts::sv::{presets::{PersonalityPreset, PRESETS_WIN16, reference_1998}, param::{ParamId, EngineParams, scalers, domains}, engine::{SvEngine, PhonemeSource, FrameSource, SynthAudio, VoiceSpec, VoiceEngine}}` | ported (byte-fidelity vs L5's 700-word binary dump 0 mismatches; round-trip + §A/§B spot gates; 48/48 `cargo test -p hwh-tts`; engine = `test_only_duration=<ms>` sentinel silence at 11025 Hz + honest errors on real text — NO fake audio law; extractor `extract_phonemes.py` → org evidence L7-sv-phoneme-tables.txt, rule text 45/45 identical SVENG32↔svtts.dll seg4) |
| — (SCNE scene-descriptor resource + the row↔art decade law) | — (annotation absent; loader located @ MAIN16 `10f0:04c1`) | **binary truth**: port/docs/INTRO-LANE.md §4 (52-record corpus sweep; the +2 block law + the len2-in-block1 overlap quirk; scene 9 "nowhere"; the op-18 → row+24 mapping name-corroborated: bioclass 36 → "classroom") | `hwh-assets::scene::{SceneRecord, decode}` + tests/scene.rs | ported (52/52 exact consumption; ambience/flag census; per-row Im08-decade cross-check; jungle 30 override pinned) |
| playback applier, ops 8/12/14 semantics (parser arms + record readers, relocation-resolved) | — | **binary truth**: MAIN16 seg-8 dispatch `1038:080d`/table `0xf7c`; op-12 reader `1090:1219` (talk-state toggle: `if +0x48==2 →1 else →2`), records 0x4a B @class 0x124f→`1090:0c06`; op-14 0x49 B @class 0x1a2e→`1180:132a`; corpus: op-12 rides speech boundaries (88), op-14 philned ×6 | `hwh-logic::timeline::TimelineEvent::Opaque` (docs carry the law; no dispatch — redundant with the pose+50 arm) + HHI_FORMAT.md §4 opaque table + serializer-band vocabulary | ported (binary-pinned; census test provenance upgraded) |
| — (the activity data tables: ROLE/HBBY/MOOD/VOX) | — (annotation absent; the fourcc chain cites them — rf.rs) | **binary truth**: MAIN.RF corpus (ROLE 27, HBBY 29, MOOD 20, VOX 26; the chained-block law = SCNE's +2/overlap family; ROLE/HBBY = singular+plural+gerund + related-id; VOX = display name + sv_PERS_* + 6 SVSet* params + Macintalk fallback tail) | `hwh-assets::tables::{roles, hobbies, moods, voices}` + tests/tables.rs | ported (102/102 exact; VOX corrects the voiceType law: vt indexes VOX 0..=25 — vt 7 "husky male"/LARGEMALE rate 150, vt 5 "whispering", vt 11 "booming"; the editor picker rewire is the follow-up) |
| — (STR# word banks + spot/spt# hotspots + the Char ROLE law) | — | **binary truth**: MAIN.RF corpus (STR# 1108/1108 = u16be count + pascal strings; spot = self-len + 4×i16be stage rects, MAIN 0..9, SCENES carry none — the f6=256 grid reading corrected; Char word6 = ROLE id: Larry 11 "slacker" golden-pinned, Tiffanie 15 "whiz kid") | `hwh-assets::tables::{str_lists, spots, spot_lists}` + `hwh-hhi::Character::role` (renamed from costume; wire unchanged) + resolve_design cascade fix + gates in tables.rs/voice_vox.rs | ported (531/0/29; HHI_FORMAT §2 field 8 corrected) |

Count: 53 rows (sndF + the facing0/default-role laws new in round 43 — see round 43's entry; the sndF row rides the round-42 table row's family). Suite gates: `cargo test -p hwh-assets --release` 6/6 green;
sweep `images 10972/10972  sounds 915/915  text 2910/2910` mismatches 0;
`P0 SELF-CHECK PASS`; screenshot `/tmp/p0-scene.png`;
`cargo test -p hwh-hhi --release` 22/22 green (6 suites);
`hwh-hhi-verify` → `hhi round-trip 7/7` (demo, bioclass, 005, hippie,
Brndead, philned, jjfood — byte-exact, lengths + all bytes asserted);
`cargo test -p hwh-host --release` 27/27 green (5 suites: blit 5,
compositor 5, placement 7, pool 6, pump 4);
`hwh-host-check` → `P1 HOST SELF-CHECK PASS` (demo.hhi first op-18
`<< 18 14  1  6  57  42  1  3  7 >>` composed at the placement law coords:
backdrop region vs oracle 140_140.png (actor rect excluded), actor rect vs
oracle 1101_1101.png (skip-255), PLTE == realized palette; screenshot
`/tmp/p1-host-frame.png`).
`cargo test -p hwh-logic --release` 20/20 green (4 suites: corpus 4,
dispatch 9, pool 1, timeline 6); workspace total 75/75
(assets 6 + hwh-hhi 22 + hwh-host 27 + hwh-logic 20);
`hwh-play demo.hhi --first-shot-check` → `P1 DISPATCH SELF-CHECK PASS`
(oracle-anchored first shot: scene 14 backdrop cel 380 at (70,21) + Gary
ACTORS3#16402 at window (245,77) — backdrop region vs 380_380.png with the
actor rect + measured title box excluded, actor rect vs 16402_16402.png
skip-255, PLTE == realized palette; demo walk 69/69 commands, ticks
0..1754 monotonic, final scene 20, 11 shot-boundary frames).
Ticket 010 (P2 opener): `port/tools/goldendiff` workspace member (12 own
tests) — golden luma via sips→BMP→BT.601 with an mtime-keyed cache under
`target/goldendiff-cache`; demo window re-derived 316,84,957,539 from the
golden frames themselves (stage-area cross-correlation, f00002+f00003);
G2.1 `--pairing asof` → `pairs 44 / mean 164.2991 / skipped 143` vs the
frozen `181 / 3.4342` line (miss = expected P2+ gap sources: theater-UI
region ~239 MAE white-vs-black, title box 23.5 vs 14.8, realization
~14.6; v0 timeline span ends at tick 1754 = 44 eligible manifest ticks);
`--pairing same` (ticket-spec) → `pairs 1 / mean 143.3077` (v0 PARA_STEP
242-step boundaries never coincide with golden event ticks). Workspace
`cargo test --release` 87/87 green (75 prior + 12 goldendiff).
Ticket 001 (theater-UI law): workspace `cargo build --release` rc 0
zero warnings; `cargo test --workspace --release` 96/96 green (87 prior +
9 new: host compositor 3 — synthetic chrome law dests + frame lines,
dressing-over-actors + skip-255 hole, chrome corpus load geometry;
logic theater 6 — chrome geometry, dressing row×10+1 offsets
381/351/361/441, restage dressing carry + scene-68 None, scene-68
uniform fill, scene-14 dressing-in-front, extractor-identical 381
decode). `hwh-play demo.hhi --first-shot-check` →
`P1 DISPATCH SELF-CHECK PASS` rc 0 with the extended gate: backdrop
region vs 380 (actor + title + dressing-rect (70,187)-(509,271)
excluded), actor rect vs 16402 skip-255 (dressing overlap + off-stage-
interior chrome territory excluded, readout 000 §4.4/§4.5), the four
chrome frame-line runs (row 20 / row 271 / col 69 / col 570) at ≥ 95 %
realized slot 108, PLTE == realized. G2.1 re-measure (crop 316,84,957,539):
as-of `pairs 44 / mean 25.9938 / skipped 143` (was 164.2991; target ≤ 40),
same `pairs 1 / mean 3.5801` (was 143.3077); tick-0 row 3.5801 (≤ 25).
Per-band split (evidence/001/band_split.py, goldendiff-identical luma +
pairing): top 0.215 / L 0.151 / stage 58.690 / R 0.203 / well 3.033 /
bottom 1.193 — the chrome strips sit at the JPEG floor; the residual is
stage-interior content (v0-timeline scene skew rows 77-90 MAE on 26/44
pairs, unresolved actor rows + title ink on aligned rows ~7) and the
well's caption ink (op-5, next ticket). Regression: all 9 backdroped
shot PNGs byte-identical to the pre-change render outside the law
dressing rects; scene-68 stage went uniform slot-0 white → uniform
fill-241 (8,0,3) — the intended law change (readout 000 §4.1).

Org 20261031-1627 ticket 005 (the timeline law): v0's uniform pacing
(`PARA_STEP_TICKS` 197, +45-on-op-18) DELETED — falsified on both terms
by readout 004; replaced by the para-window replay law
(`hwh-logic::paras` — 19 measured windows = durations.json × 30, the
absent-SVTTS doctrine carried openly with its provenance header +
[VERIFY] markers; op-7 stamps at window.start by text identity through
the segment-level walk, R1'; stage ops at window.END, R2'; op-9 after a
para-draining op-18 at +45 = sound 1122, R3'; title hold 60 unchanged,
R3; op-16 at the para's speech completion = window.end, R4' — the walk
ends at 4830). P11 caption window trimmed 2880 → 2865 (durations
"clear f00097@2865"). The op-9 title now renders BEHIND the actors
(CEO z ruling; golden f00002 occlusion): compose stage 3 vs caption
stage 7; the first-shot gate asserts mask pixels as slot 53 OR
actor-occluded ink (339 px occluded at tick 0). Workspace
`cargo test --workspace --release` 122/122 green (114 prior + 8 net
new: paras 4, timeline 8 rewritten to the readout-004 §6 stamp table,
captions P11/occlusion updates). `hwh-play demo.hhi --first-shot-check`
rc 0 — tick-0 stamps unchanged (op18-14#1 and op9-T1 both 0). Walk:
69 commands, events 38 (sound 14 / speak 19 / title 2), ticks 0..4830
monotonic, final scene 20; snapshots land exactly on the law column
0/0/1035/1470/2025/2445/2715/2865/3135/3180/3240 — the school trio
reached and passed. G2.1 re-measure (evidence/005/g21_remeasure.py,
same band + as-of basis): **pairs 112 (was 44), 0 wrong-scene rows
(was 30), full 3.993 (was 25.994; projected ~4.2 band 4.0–4.5 —
landed 0.007 under the band's floor), stage 7.298 (was 58.690;
projected ~7.8), well 3.417 (was 3.033; projected 3.2–3.4)**;
per-scene stage MAE: 14→6.124 (39 rows), 11→7.543 (45), 12→9.148
(26 rows, inside the declared 8–13 error bar; point guess was 10),
68→0.639 (2). Chrome anchors unchanged (0.217/0.150/0.199/1.193).

Org 20261101-1852 lane L5 (the SVTTS surface, `hwh-tts`): the Win16
SoftVoice engine contract reconstructed from the REAL root binaries —
svtts.dll's 30 entry-table ordinals with 27 SV* names from its
non-resident name table (WEP/___EXPORTEDSTUB/NARRATORWNDPROC resident;
"SoftVoice TTS evaluation system for use by CREATIVE LABS"; version
stamp "Theatrix Interactive / October 21, 1995"), svtran.dll's 5
(SVTEXTTOPHON=2 + dictionary load/unload), and HH16.EXE's 17 decorated
resolver strings (seg 1150 @0x740de) bound 1:1 to ordinals with
argument sizes from per-function `retf imm` disassembly. Reconciliations
landed: PLAN's "+5 unnamed" exports were SIX and are all named
(SVAbort@4 = the shutdown slot 0x8dc8, SVPause@4, SVResume@4,
SVSetF0Range@8, SVSetAVBias@8, SVSetF0Style@8 — the last missed by the
16-count too); SVTextToPhon@24 is SVTRAN's, resolving the "multiple
module/function name combinations" note; the root 1994 builds are a
DIFFERENT SDK generation (undecorated names, arg bytes 16/2/10/4 vs the
game's @20/@4/@12/@8 — Win16 GetProcAddress does not strip `@nn`, so a
faithful DLL clone must export decorated names; protocol engines don't
care). The 20-personality table (72 B records @0x16380) is carried
verbatim and test-diffed against the binary (0 mismatches over 700
words); word semantics stay [VERIFY]. Protocol v1 codified
(`voice=`/`vt=`/`text=` lines → `duration_ticks=` + `wav_len=` + WAV;
sha256(text|voice) cache keys; tick law floor(frames×30/rate)) —
22/22 tests, `svtts-proto --self-check` rc 0, live serve smoke green.

B2 (org 20261102-1300, svtran parity): the 16-bit translator table set
landed as `hwh-tts::sv::svtran` — the LTS database as svtran.dll segs
2..30 (`svtran_lts_db.txt`, 255,543 B; pool table DGROUP 0x10 fixed by
seg31's 30-record relocation table, W-pool offset 5, SEC1 head via the
DS 0x2a6 pointer), byte/char class table (DGROUP 0x643; high bytes class
0), vowel table (DGROUP 0x80, byte-identical to SVENG32's), the 91-word
fold switch (seg1:0x1c2c), both 15-row test-char dispatches (0x2254/
0x292e; '#'=='+' digit, '%' inflection, '&' H-after-CS, '.' consonant;
default = literal consume at 0x2211), SVTextToPhon option bytes
0x40/0x77/0x00, and the compiled rule slots (48×14 B @ svtts.dll seg4
+0x10f2 — deltas: extra leading row class 0xecff, D-flap row w0 0xffff vs
0x52ff, trailing text ': < == ~WORDBREAK // SP'). Cutover:
`SoftVoicePhonemizer` now scans the svtran db (`Lts::svtran()`; SVENG32
stays via `Lts::default()`). Parity gates pinned test-first: entry sets
10,699/11,462 byte-identical (763/517 differ globally; 243/14 truly
absent per pool + 502 stress-5→4 spelling edits — evidence TSV), HH
corpus 791/117 (flagship: [CA]=KAELIXFOH4RNYAH vs SIY5EY3), fixtures
10/10 byte-identical under the svtran db, superscan-vs-strict-model
846/62. Readout: .omc/org/20261102-1300/readouts/B2-task-svtran-parity.md.

A2 (org 20261102-1424, actn frame cycling): the L4-static op-1 handler
UNFROZEN — `ActiveAction` carries the decoded script (the runner's
one-pass SetCel/Wait queue: cel = Some(id) holding 6 ticks via api+0x0c
`1020:1b35`, wait = None holding n×6 via api+0x24 `1020:1cca`, snds and
runner-only ops never enter; `total_ticks` the END law's Δ) and the
CYCLING DRAW LAW (`state::action_frame_cel`, pure) draws the k-th
SetCel in dispatch.rs's recompose — k = (tick−fire)/6 for pure-cel
scripts, waits extend holds (`1178:0501-0519` one-pass; the frame-op
table `1178:0564`). ACTION_CEL_STRIDE encoded word deleted, every
consumer migrated. ACTN 1405 'get angry and scream' pinned verbatim
from the RF (13 cels 14562..14572,14563 + waits 1,1,1,1,4 + snd 14006 =
126 ticks; the 68/69 tail IS the golden f50-53 A-B shake); the corpus
invariant every script's first timed frame is a cel (183/183). The
END/RESTORE law byte-intact; its last draw-side gap closed (the
post-loop drain now sweeps expire_due_actions pre-recompose). Evidence
(.omc/org/20261102-1424/evidence/A2/): the 005 tick table (fire 190 →
per-cel windows → END 316 → restore) + 14 boundary PNGs, the fresh
voiced 005 video (005-cycling.mp4, 119.37 s, --cast 005 + A1's cache —
the action cycles under its para's caption; the scene cut at f578
restage-masks the tail, the LUT clock carries the full span), demo
zero-delta BYTE-PROVEN (4831-frame full-span render diff rc 0, combined
sha a1662326…, first-shot self-check PASS). Gates: hwh-host 37/0,
hwh-assets 27/0, hwh-logic 111/0; clippy 0 on both crates. The opened
seam ticketed A3: the "secret weapon" para (and siblings) has no 005-lut
row → 17-tick floor compresses its caption/op-1 window against the real
audio. Readout: .omc/org/20261102-1424/readouts/A2-actn-frame-cycling.md.

Org 20261104-0926 ticket 000 (RustVoiceTTS, `rustvoicetts`): the official
SVTTS playground GUI landed as a new crate — one 700-line main.rs over
`hwh_tts::sv::SvEngine` (existing API only, zero engine changes). All
seven ticket items: the text box + Speak/Stop (cpal playback on a worker
thread, the hwh-app conversion law f32→i16→`resample_lin`→f32, one
utterance at a time), the 20-Win16 personality combo, the Hollywood High
cast row (demo.hhi voiceTypes verbatim: Narrator vt 2→Large Male, Gary 7→
Crisp Male, Lilly 11→Colossus, Matt 5→Mellow Female, Dr X 18→Tipsy —
dumped from demo.hhi's per-character voice blocks through hwh-hhi), the
rate/pitch percent sliders through the MIT param model
(`rate_to_engine`/`pitch_to_engine` against the selected row's own w2/w0
naturals, provenance-printed: "rate slider 50 % → SVSetRate 155 (natural
155, domain 20..500)"), a waveform + 64-bin Hann-DFT spectrum strip
(one manual-egui painter, computed once per render), Save WAV (the
hwh-play-audio PCM16 writer copied verbatim), and the provenance status
line ("SoftVoice clone — event-parity vs the 1997 engine · personality
<name> (vt <n>) …"). Gates: `cargo build -p rustvoicetts --release`
green; `--nogui` rc 0 (11025 Hz mono, 36,231 samples, 3.29 s →
/tmp/rustvoicetts-smoke.wav); GUI smoke captured
(/tmp/rustvoicetts-smoke.png — window verified, all seven controls on
screen); clippy 0; workspace full suite green at wrap. GUI smoke note:
the first full-screen capture caught the user's fullscreen Firefox; the
valid capture raises the window first (System Events frontmost), then
screencaptures.

## 2026-11-05 serial timing laws (scout-fseriallaws + scout-gusdiff §d)

Three serial-executor laws landed in hwh-logic (readout
.omc/org/20261104-2119/readouts/serial.md): (1) the op-9 title overlay is
bounded by its LINE — R3 stamp+60 with inline text after, otherwise the
line's own completion bound at close_line, persist sentinel only where no
later content line exists (005's THE END; the demo's "THE END" was the
scout's conflation — the demo has two titles total); (2) the ACTN job
blocks the NEXT line's voice open (Timeline::set_line_action_block +
EngineState::live_action_block — bioclass laugh @2628 holds Susan's reply
2661→2700; the arming line's own voice is not blocked), and every live
action's fire+total joins the walk surface so the END/RESTORE lands at its
true tick on any surface; (3) every op-3 walks the MAIN16 stepper
`1178:0624` — N = trunc(dist/8) via integer isqrt (state::stepper_ticks;
WALK_TICKS=45 deleted as the fitted window constant) — the op-15 pair from
its absolute start, a lone op-3 from the drawn position, chained op-3s
re-arm from the live step; Susan's corpus move (326,30)→(247,9) = N=10.
Plus scout-gusdiff §d: op-2/op-19 recompose when they actually clear a live
action (the same-tick armed-then-cleared stale frame never reaches the
video write; bioclass 1157/2072/3920/4387). Gates: workspace suite 475/0
(clippy 0), demo first-shot PASS, demo walklog byte-identical to the
golden TSV, demo render delta vs the pre-landing render = exactly 44
frames [3615,3658] — Matt's glide tail, the stepper's intended demo delta;
the 3240 title clear is byte-identical (both readings coincide there).

## 2026-11-05 the layered actor composite + the projector button (scout-mouth-chrome)

Two laws landed (readout .omc/org/20261104-2119/readouts/face-and-buttons.md):
(1) THE FACE LAYER — `actor_face_id`/`actor_face_cel` (base+4, own anchor −
pin) and the recompose push order body → face → eye → mouth at one z (the
MAIN16 seg-1050 five-record composite); the mouth arm draws si ∈ 0..4 for
EVERY staged actor — the si0 closed-lips cel at rest and at speech end (the
1050:086b reset law; the old "si 0 draws nothing" skip is deleted — the D
never delegates to the body bake again, the face piece erases it). Census:
all 704 {X}02..05 cells (22 designs × 4 variants × both arms) present and
decodable. (2) THE PROJECTOR BUTTON — MAIN.RF Im08 932 (pause) opaque at
(113,400) after the chrome strips (consts 931/932 named with the 11a8:03c0
citation; 931 = [VERIFY] idle, no port pause UI). Gates: workspace 477/0/29,
clippy 0, demo --first-shot-check PASS; full-span demo byte-proof 4831/4831
frames changed, 5,219,679 px, 0 law-rect containment violations (button
4,724,718 / face 494,961 / mouth ⊆ face), walk-log byte-identical; A/B
PNGs archived under readouts/face-and-buttons-ab/ (demo P2 open tick 960
viseme-on-clean-skin, bioclass t≈44 single mouth, button vs golden p01370).

## 2026-11-05 round-5 visual fixes (owner rulings, demo-sv.mp4 review)

Three owner rulings landed (readout .omc/org/20261104-2119/readouts/
round5-visual.md): (1) THE BUTTON — `PROJECTOR_BUTTON_DEST` (113,400) →
(113,420) ("about 20 pixels lower"; the ruling supersedes the golden ±2 px
fit of scout-mouth-chrome §B.3); (2) THE TITLE SIZE — the Comic Sans title
atlas regenerated at PIL size 36 (cap 24, ~80 % of the 45 px cap 30), the
block CENTERED in the golden 134..163 band (cap top 137, baseline ink 160;
the centered choice keeps the optical center the owner approved — only the
size moved); "Friends Forever?" law extents 192..444 × 137..160, ink 2604
px (was 161..475 × 134..163, 3897 px); (3) THE TITLE DRAW ORDER — the op-9
ink draws TOPMOST, the very last compose stage (stage 7, after the caption
stage 6) — this REVERSES the behind-actors CEO z ruling (readout 003
§Evidence #7); nothing may occlude the title, actors/dressing/chrome pass
under it. Gates re-pinned, none weakened: host text.rs title1/title2/census
to the 36 px law; host compositor.rs `title_draws_topmost_over_actors`
(was `title_draws_behind_actors`); logic captions.rs occlusion pass flipped
to strict slot-53 equality; hwh-play first-shot 4b excludes title ink from
the actor oracle loop and 4c asserts rows 137..160, cols 192..444, every
mask px visible slot 53 (was rows 134..163, cols 161..475, occlusion
allowed). Plus the read-only 005 inventory (cast/paras/op census/durations
binding) in the same readout. Gates: workspace 477/0/29, clippy 0, demo
--first-shot-check PASS (title ink 2604 px @ cols 192..444 rows 137..160,
fully visible); A/B PNGs under readouts/round5-visual-ab/.

## 2026-11-06 overnight editor build — HHI construction layer (`hwh-hhi::writer`)

The build side of the .hhi law landed (readout
.omc/org/20261104-2119/readouts/editor-hhi-writer.md): `writer.rs` —
`HeaderBuilder` (canonical `[0x00]+[0xF1;93]+CRLF` padding),
`CharBuilder` (`\s`/`\0` escape law, reserved=0, CRLF), `CommandSpec` per
opcode with the serializer width laws (op-18 `<< %2d %2d %2d` +
`%2d %3d %3d %2d %2d %2d` per staged record; op-8 opener per the
decode_opener/scanf-loop grammar `<< %2d %2d %2d %s\0 %2d(count)` +
`%2d %3d %3d` per (slot x y) record — all four corpus openers count=2,
byte-exact; plain single-space for the rest), `ChunkBuilder`,
`MapBuilder` (tight groups + ` \x00` tail), `PlayWriter` assembly with
`to_play()` = output → `Play::parse`, and from_parsed import adapters for
the editor model. Escape law corrected during the build: backslash is
UNREPRESENTABLE (parse `unescape` keeps `\X` verbatim) — rejected, never
invented. Field-order facts exported as self-tested consts
(`HEADER_FIELDS`/`CHAR_FIELDS`/`MAP_SLOT_FIELDS`/`OP8_ARG_FIELDS`/
`OP8_RECORD_WIDTHS`/map
types/sentinel/tail). Proofs: canonical rebuild reproduces ALL 7 fixtures
byte-exact from parsed values (`from_play(&parse(x)).output() == x`),
construct→parse→serialize identity on 4 synthesized document shapes
(minimal, philned/jjfood op-8 shape, demo op-18 shape, multi-chunk), 19
pinned command byte forms, all poison patterns rejected. Gates: hwh-hhi
33/0 (11 new), workspace 488/0/29 excluding the sibling lanes' two
in-flight crates (hwh-editor-gui not compiling: EditorGui mid-flight;
hwh-editor 1 self-fail: EditorModel's hand-rolled op-18 spacing, notified
with the CommandSpec swap), clippy 0, demo --first-shot-check PASS. No
commit (CEO wakes to commit). Ownership: writer.rs + its tests + the one
`pub mod writer;` line in lib.rs — parser and other crates untouched.

## 2026-11-06 overnight editor build — the document model (`hwh-editor`, Lane 2)

The EDITOR document model landed (readout
.omc/org/20261104-2119/readouts/editor-model.md; API also posted live to
EditorGuiLane): `PlayDoc { title, scene_row, cast, script, version }` +
`CastMember` + `Para { speaker_slot, text, kind }` over the playback stack's
laws. Import (`from_play`) = the walk's own line-unit split → Speak /
Direction / Title classification (demo head line = Direction carrying the
op-9 title "Friends Forever?"; op-17 surfaces spliced at stream positions;
op-8 openers = ROW space, op-18 shots = scene space; the staged cast tracks
the stream's op-3/op-4/op-2 mutations — Matt's walk-in lands at his op-3
target). Export (`to_play`) = byte-exact replay of everything the doc does
not own: ROUND-TRIP from_play → to_play → parse → serialize == the original
bytes on all 5 shipped plays (length + all bytes asserted); blank docs
build through Lane 1's writer (HeaderBuilder/CharBuilder/CommandSpec — the
post-green swap; fresh headers pin total_length = chunk offset + 7 + body,
exact on demo/005/jjfood, bioclass/philned pinned as the stale-field
exceptions). Edits are law-carried: set_text/set_title reject the poison
bytes (`\`, LF, NUL, `<<`, line-start keywords) and escape through the
writer's law; the writer is the ONLY serializer (Lane 1's fixed-7 op-8 pin
falsified by decode_opener → title_shot_records landed variadic; my local
fallback arms deleted — shape violations surface as Err, never degraded
bytes); move_member rewrites the LAST post-restage op-3 (the replay's
position authority — the drag-override law; rewriting the restage record
alone is a no-op whenever later op-3s exist); UI-created Speak/Title lines
seed their op-7/op-9 (`Para::new`); title cards ride their line as op-9
riders (the corpus completion-binding law — never a standalone split).
`render_stage` = EngineState restage + hwh-host compose, the recompose REST
path (face/eye/rest-mouth, dressing, chrome — no walk, no mouth arm); PNG
evidence readouts/editor-model-demo-stage.png (demo scene 14, Gary at the
placement-law spot). Voice picker = `voice::vox_name(vt)` over
hwh-tts::voice::PERSONALITIES (demo cast: Narrator 2 Large Male, Gary 7
Crisp Male, Lilly 11 Colossus, Matt 5 Mellow Female, Dr X 18 Tipsy).
OWNER DIRECTIVE carried in the readout §7: the UI is scaffolding; the
model API stays rendering-agnostic — the pixel-exact program is a
view-layer swap consuming the same StageFrame bytes. Gates: hwh-editor
13/0 tests, clippy 0; workspace re-run green (0 failed) incl. Lane 1's
writer suite; demo --first-shot-check PASS.

Org 20261104-2119 lane EditorGui (`hwh-editor-gui`): the editor
APPLICATION landed as a new eframe/egui crate (the rustvoicetts pattern;
deps = hwh-hhi/hwh-editor/hwh-assets/hwh-host/hwh-logic/hwh-tts + eframe
0.37 only). Four modules over the contract, all model access through a
15-line `model.rs` re-export of Lane 2's `hwh-editor` (the pre-API stub —
hand-rolled .hhi emitter, CharFields side table — deleted at the swap):
`stage.rs` (click targets via the cel law `actor_body_id` → Im08 anchor −
(11,7) pin → `stage_to_window`, cel_resolution.rs law 3; 22 ACTR stance
thumbnails cropped to their opaque bbox, palette-realized); `preview.rs`
(the ▶ Preview: `walk_play_opt` over `try_to_play`, tick-0 snapshot
surface, walked frame + stats lifted from the progress callback; the real
SoundClock timeline when the root resolves); `app.rs` (the script pane —
speaker ComboBox first-record-per-slot, kind badge cycling
Speak→Direction→Title, text via `Para::set_text` with poison-law Errs
surfaced inline, ↑/↓/✕, + rows; Title via `set_title`; scene-row picker
via `set_scene_row` with live `stage_backdrop_cel()`; the stage canvas —
`render_stage` → one texture refreshed on the dirty flag, click =
topmost hit under compose's ascending-z stable law, drag =
`move_member`, live selection outline; the inspector column —
pose/mood/facing/x/y steppers through `set_member_stance`/`move_member`,
the VOX voice picker vt 1..=26 over `vox_name`, the cast picker — click
stages a design at center; File New/Open/Save; `--open FILE` GUI flag).
All checked exports (`try_serialize`/`try_to_play`) — no panic paths.
Layout = the 1996 arrangement as the FUNCTIONAL scaffold (script editor
pane, stage view, cast list; egui 0.37's `Panel::right` collapsed under
the canvas in this environment, so the inspector/cast-picker ride the
central panel as a pinned column — irrelevant under the pixel-exact
pass). OWNER DIRECTIVE in the readout NEXT section: golden captures
studied (theater1/2.png — the original Character palette at the window's
right; script_editor.cpp:33-37 — the File menu item set); the eventual
pixel-exact editor chrome is a rendering-layer swap over the hwh-host
framebuffer (immediate-mode over StageFrame bytes; owner allows new
libraries for the OS 9 / Win16 widget paradigms); every model edit path
already routes through the contract. Evidence: --nogui rc 0 (PASS
new-play 305 bytes emit→parse→assert→re-emit byte-identical; PASS
open-modify-save hippie 11 chars/71 commands → /tmp/editor-smoke-out.hhi
re-parses with the edit; PASS render-feed 640×455 inked); GUI smoke
/tmp/hwh-editor-final5.png (script pane + stage view + cast picker
thumbnails) and /tmp/hwh-editor-final.png (▶ Preview: "walked first
frame @ tick 0 · 71 commands · ticks 0..282 · 0 cast misses" over the
composited frame). Gates: `cargo build --release -p hwh-editor-gui` green
0 warnings; `cargo test --workspace --release` 501/0/29; clippy
--workspace 0; demo --first-shot-check PASS; no commits (CEO commits on
wake). Readout: .omc/org/20261104-2119/readouts/EditorGui.md.

## 2026-11-06 round 8 — the LIVE script pane + thumbnail law (resume after crash)

The crash-recovery round: the goldendiff crop poison arm was subtracting
`c.x1 - c.x0` on u32 INSIDE its own Err formatter — debug overflow-checks
panicked before the clear error (deterministic at HEAD; the prior 510/0
claim never exercised it). One-line `abs_diff` fix (53769164) + the
overnight lanes' PROGRESS sections committed (6f380328; the two root
rustvoicetts A/B wavs pruned — scratch copies, the canonical set lives in
the readouts; the stray `write xd:/dummy` file removed).

THE LANE (the recap's named next step): the chrome's script pane and
pickers went LIVE. (1) THE SCROLL LAW — `EditorState.script_scroll`
(line-granular): draw skips to the offset and stops at the pane bottom
(the pane IS the canvas's last rows — nothing can draw past it);
`script_fit` counts the lines the draw law shows (the LAST line's
trailing pitch not owed: 6 single-row lines fit the 137-row area, the
7th doesn't — one wrap law `wrap_rows` shared by draw and measure, the
old duplicated String loop deleted); `script_thumb_rect` travels the
17-row thumb over the trough rows above the arrows (travel 88;
scroll=0 pins the static SCRIPT_THUMB, total<=fit pins top);
`ScrollUp/ScrollDown/ScrollTrough(y)` hits (k=0 UP — the golden's own
bottom arrow order), trough pages toward the click. The GUI windows the
WHOLE doc (`chrome_lines` take(6) deleted) and clamps scroll at draw.
(2) THE THUMBNAIL LAW — the pickers re-resolve when their SUBJECT
moves, never frozen: scene thumbs keyed on the row decade, the char
picker is the PALETTE law (editor-01: ACTR 11..17 face+eye+mouth
portrait composites via `portrait_of`, NOT the doc cast's stance cels
— the old code drew the wrong art), pose wells keyed on the SELECTED
member's design, and the profile portrait comes from a per-design
composite cache. (3) LIVE METADATA — the strip mini text and the
profile dialog carry the member's OWN ACTR hobby word (HBBY id 1..29 →
the HOBBIES table; hippie's Larry → "Drinking espresso") and the VOX
voice name (Larry → The Fly); the ROLE stays the golden's slacker
[VERIFY — the w12 role word is unpinned, the asm ticket; never
invented].

A/B set regenerated (7 surfaces; NEW `editor-12.ab.png` — the script
pane one page down, the thumb proportional, hippie's Larry/Tiffanie
window). Evidence: fit 6 lines pin, thumb static-top/max-bottom
monotone pins, scroll hit routes, render-band scroll + clip pin (4 new
tests). Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 9 — the owner's six-point A/B feedback (icons, dialogs, dithering)

The A/B feedback round, evidence-first: every nudge was measured
against the owner's own goldens by aligning each 1346x1006 capture to
the 640x455 canvas (scale exactly 2.00, origin per capture) and
patch-matching elements. (1) THE PICKER ICONS are now the LAYERED HEAD
law — `hwh-logic::CelResolver::portrait_icon(design, mood)`: body +
face + eye + rest-mouth composited at the window-offset law (the same
stack recompose draws), cropped to the head band (eye row + 38 — the
face cel's HEIGHT is a false chin: design 14's face piece is a
97x234 full-actor sheet), tight-bbox'd: ONE discrete icon per design
with eyes and mouth baked in (the owner's "discrete icons you already
have" — the ACTR RFs carry no pre-rendered icon set; the census and a
fresh fourcc dump both say Im08+tables only). The picker's expr mood
is 1 (the EXPR table is 1-indexed — mood 0 is the no-expression state,
which left design 14 eyeless). The ACTIVE target of the play editor
gets the owner's 5px #00FF00 silhouette outline OUTSIDE the icon's
black outline (`draw_silhouette_outline`: fitted-mask dilation;
`EditorState.active_char`). (2) THE DITHER LAW: palette-quantized
downscales now go through `dither_slot` (4x4 Bayer between the two
nearest realized entries — the QuickDraw CopyBits look) instead of
nearest-slot, which snapped averages back to hard edges: the pose
wells' thumbs (the owner's anti-alias ruling) and every
`draw_scaled_fit` surface. (3) THE DIALOGS: pure-white backing under
the whole art rect (dialog_backdrop — the skipped-255 field can no
longer show the stage through), the baked light headings erased and
redrawn BOLD BLACK (SFX (62,31), Titles (78,45)); SFX dest UP 3 (measured
-2, applied as ruled), Titles LEFT 4 / UP 2, Profile DOWN 112 (the
owner's 225 read on their 2x capture — at +112 the art spans
204..380 over the editor strip with every button on-canvas; +225 at
1x would push OK to y 449+ and off). (4) NOT APPLIED, with evidence:
the sidebar buttons and the mood dropdown measured EXACT against BOTH
setup goldens (8-button patch consensus (0,+/-1); the mood box edges
290..307/169.. both sides) — the asked -7/+3 would move the chrome OFF
the goldens; the name cell's real delta is STYLE (the golden's is a
gray field, mine a white box) — restyled or moved on the owner's word.

The hippie stage's doubled nose (editor-12): root-caused to the ART,
not the port — Tiffanie (design 3) poses 0 and 1 both pair body 31x2
(whose baked head carries a long bare snout) with face 31x4 (whose
nose is a rounded bulb at the snout BASE); the ids derive from one law
so the original engine pairs the same cels; Larry (design 1) composes
clean under the identical stack. No hippie golden captures her
unoccluded — flagged for the owner to check against the running
original. Gates: workspace 514/0/29, clippy 0; the A/B set regenerated
(8 surfaces — NEW editor-13: the loaded setup picker with the green
active outline).

## 2026-11-06 round 10 — the overruled nudges land, the ring moves to the stage

The owner overruled the golden measurements; their calls executed as
ruled: all seven sidebar buttons UP 7px (the ovals + the round cluster;
hit map rides the consts), the Character name dropdown +5px right.
The Titles dialog: dest to the GOLDEN-MEASURED (9,8) — its top edge
sits beneath the 0..7 stage bevel — and the heading chips REMOVED
(black bold text straight on the art's own striped field, both
dialogs).

THE RING MOVED TO THE PLAY SPACE (the owner's item-5 correction): the
5px #00FF00 active-target outline now paints around the SELECTED
ACTOR'S SILHOUETTE ON THE STAGE (`hwh-logic::actor_outline_mask`: the
full layered composite of the staged pose/ARM family +
`hwh-host::editor_ui::paint_stage_ring`: dilated mask minus mask, the
actor's own pixels untouched). The picker-icon outline is GONE
(`active_char` deleted) — the picker keeps only the golden's red tile
frame. Two ring-placement laws discovered en route: the compositor
translates layers by STAGE_ORIGIN (70,21) — the ring must map
stage→window too — and the stage draws the MOOD-RE-SELECTED pose
(`mood_pose_of`), not the doc's raw pose; the first cut ringed empty
space 70px left of the actor.

THE PROFILE BUST (item 4): `portrait_bust` — the same layered
composite cropped to the UPPER HALF (60% band: head + torso to the
belt), per the golden's head+vest framing.

Tiffanie's doubled nose (item 2, repeated): re-verified at pixel level
— the stage composes her ARMED family (facing 1 ≠ mat 0 → body 3152 +
face 3154) and the armed stack STILL carries a rounded red blob at the
snout base under the hat brim; the unarmed family (3102/3104) doubles
worse. Larry's identical-law stack is clean. The engine's instruction-
pinned law (MAIN16 1050) pairs these cels — requested an unoccluded
screenshot of the original's hippie editor from the owner to settle
whether the original masks the face piece for her design.

Gates: workspace 514/0/29, clippy 0; A/B regenerated (8 surfaces).

## 2026-11-06 round 11 — the RF's own finished art (the owner's extracted PNGs)

The owner's extracted PNG tree settled the icon question: the RFs carry
FINISHED art at cel bands the composite law never mapped — the picker
portraits at `design*1000 + 0/+1` (80x48, the slot's own 1:1 art; two
frames per character), the pose thumbnails at `base + 103 + variant`
(the POSE table's x digit; ~50x49 finished stances), and the setting
thumbnails at `row*10 + 2` (94x48). `hwh-logic` gained
`portrait_cel`/`pose_thumb`/`scene_thumb` (direct cel fetches — never
recomposited); the picker, the pose wells (now whole-image area-fit,
no head-crop), and the scene slots all draw the RF's own art.

THE 0-LAW HOLE the finished scene thumbs exposed: the scaled drawers
realized source index 0 through the chrome palette's slot 0 — the UI
WHITE — inverting every black field (the "second scene should be
black": cel 362's black ceiling rendered white). The sprite law
(src 0 = drawn black) now applies in `draw_scaled_fit` and
`blit_scaled_area` (nearest-black translate before the average); all
six setting slots measure in the identical-art MSE band against the
golden (1584..2438; slot 2 was 12990).

The doubled dialog headings (the owner's screenshots 6/7): the text
IS embedded in the art — my drawn bold headings removed everywhere
(the baked embossed headings stand alone; the heading-pen consts
deleted). The Character Profile panel moved to dest (12,136): the art
spans 136..312 — over the stage bottom + strip, clear of the play
text pane (the owner's "above the play text editor portion"); every
button on-canvas above the pane. The top-right buttons measured
PERFECT by the owner (the −7 overrule stands).

Gates: workspace 514/0/29, clippy 0; A/B regenerated (8 surfaces).

## 2026-11-06 round 12 — the pose band decoded, the bezel law, the profile covering

THE POSE BAND (the owner's "find the existing ones"): a full-tree cel
census found the mini-figure family — `base + variant*50 + 56` (+57
the second frame): one 50x49 finished thumb per POSE variant, pairs
repeating every 50 (+106/+156/+206/+256...; design 11 also carries
+8/+9 action frames in the later bands). The round-11 `+103+variant`
mapping had grabbed the +104/+105 head/torso PARTIALS for two of the
four wells — the picker now shows four distinct finished mini figures
(the selected member's own poses, vision-verified).

THE BEZEL LAW + the −4x: Titles (5,8), SFX (11,12) — and the popups
now render BEHIND the interface's edge chrome: after the dialog draws,
the stage bevels (950/951) and the sidebar (952) re-blit over it
wherever the art crosses the frame.

THE PROFILE (the round-11 misread corrected): "above the play text
editor" was z-order, not position — the panel is back at dest (12,204)
with every form element (portrait/fields/labels/buttons) riding the
art: spans 204..380, COVERING the text pane's top band, all buttons
on-canvas.

THE FONTS (the owner's question, evidence gathered): the decomp's font
configuration names MONACO → HELVETTA fallback (scene_composition.cpp
53/349-360, ledger row 237) and Times (module_utility "Times" string);
the session's own atlas set agrees — helv12/helv13 (UI sans, several
weights/sizes), times14 (the script serif + the carved specimen),
comicsans-10px (the strip mini face), Monaco-class font.tsv metrics.
A modern-vector swap (bundle Helvetica-class/Times/Comic Sans TTFs +
a rasterizer replacing the fixed .bin atlases) is scoped as its own
lane — the glyph QA (advance tables, the pinned text positions across
every surface) is the cost, not the font files.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 13 — the pane's real chrome (the owner's bezel ruling)

The script pane's frame was flat black rects where the original prints
a BEVELED frame. Measured against the golden editor-03 capture and
rebuilt: the white text area x 7..616 rows 318..452 (the 1px gray
bevel column at x 6), the 2-row bottom band (light + gray, 453/454),
the scrollbar trough at x 617..634 rows 318..421 with the measured
edge law (gray 213 | dark 47 | shadow 94 | interior 228 — a bevel,
not a black frame; dedicated `trough` slot 228), and the RF's OWN
17x17 arrow buttons (cels 991/994, sprite law so the index-0 glyph
reads BLACK) stacked at rows 421..455 below the trough. The frame
cels 955/956/957 stay census-loaded but are NOT blitted: their art
realizes through the playback palette as teal garbage (the Mac
editor's UI palette state is not in the corpus) — the procedural
measured law is the honest substitute, [INFERENCE] like the noise
tile. Hit map + thumb travel (84px) follow the new geometry; the
arrows' visual now matches the golden (vision-verified side-by-side:
trough, arrows, bottom band all match; the thumb's exact tone is the
one remaining nuance).

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 13b — the strip's bottom bevel (the owner's "bottom left" flag)

The real bezel defect in the setup surface: the character strip's
BOTTOM band — the 903 cel's own bottom rows realize BLACK through the
playback palette and the 2 gap rows showed the noise tile, where the
original prints the strip LIGHT through row 311 and a single mid-dark
bevel row at 312 into the picker's dark title. Measured overdraw:
rows 308..311 x 6..634 menu_bg, row 312 full-width gray_shadow. The
band MSE against the golden drops 4100..4200 → 156..1038 (both setup
goldens; the picker's own rows were already in the identical-art
band). The char-row "black bottoms" probed en route were the icons'
own dark art and the arrow-button well — both golden-true.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 13c — the constant chrome baked from the master (bit-identical)

The owner's ruling unlocked the endgame: the chrome is CONSTANT ("always
the same no matter what screen"), so the honest route to bit-identical
is baking the constant regions from the golden master itself. Lane (1):
`chrome_bands.rs` — script rows 308..317 and setup rows 308..313,
LANCZOS 2x->1x from the aligned masters, quantized to nearest realized
slots (reconstruction MSE 20-34 = +-3/channel), drawn verbatim. The
bands now measure MSE 29-34 against the master — quantization noise
only. En route: the bevel-remap infrastructure landed (per-index
golden-measured targets for the chrome cels' bevel families — the
wells' bottoms are LIGHT BLUE (119,221,245), the pane frames the white
families 248/253/222) and the pane frame cels 955/956/957 now blit
through it; the clut 999 (2056 bytes = exactly a 256-entry Mac clut)
is identified but undecoded — the full UI palette would replace the
remap wholesale if its layout cracks (next lane candidate).

Remaining measured gaps vs the master (region MSE): the strip's well
rows 305-309 (the pose-thumb frames' bottoms — content), the stage
bevel 3929, the sidebar 2927 — candidates for the same bake treatment
if the owner wants the whole frame bit-identical.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 13d — true white

The editor's whites realized through the 245 slot (WHITE_RGB targeted
(248,248,248), nearest realized = 245,245,245 — reads gray next to the
master's whites): WHITE_RGB is true (255,255,255) now — the pane, the
dropdown boxes, every white surface. The Character/mood dropdown boxes
also nudged up 2px (the golden master's box tops sit at row 288).
Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 13e — the white bleed off the pane (the owner's flag)

The pane frame cels (955/956/957) realized their FIELDS as white —
bleeding over the teal noise bezel at x 0..5 and the bottom band rows
(the owner: "the white is bleeding onto the bezel"). The cels' blits
are out; the master's law draws instead: the noise bezel owns x 0..5
(and right of the trough), one gray bevel column at x 6, white from
x 7..616, and the 2-row light bottom band at 453/454 (x 6..616 only).
Verified against the master: the left column reads teal-family at
rows 318/380/451, the bleed is gone.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 13f — the bezel edges baked (the "blacked out" flag)

Removing the white-bleeding frame cels exposed the noise tile's DARK
realization on the bezel columns — the owner read it as "blacked out"
(the master's bezel is a LIGHT teal). Per the constant-chrome law, the
bezels are now baked from the master too (chrome_bands.rs): the left
edge x 0..10 full height (the stage-left bevel + the pane-side column),
the right edge x 634..639 rows 255..454, and the stage-strip gap rows
254..261 (recon MSE 54..100). The left column measures MSE 432..705
against the master (was ~4400 with the dark noise). The noise tile
stays beneath as the fallback for any unbaked gap.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 14 — the flip frames + the profile pushed low

THE POSE FLIP LAW (the owner's ruling): each of the four pose thumbs
has a mirrored twin — the +57 cel in each variant band — and the strip
swaps to it when the character faces the other direction
(`pose_thumb(design, pose, flipped)` keyed on the member's facing;
always four unique poses, flip-selected). THE PROFILE pushed down
150px per the ruling: dest (12,354) — the art covers the text
editor's bottom half, the Name/Role/Hobby/Voice fields and
Speak/Cancel on-canvas, the OK row clipping past the bottom edge by
the geometry of the push.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15 — the red band is ART (+57), the flip is a mirror

THE POSE STRIP'S REAL LAW (the owner's rounds 14-15, corrected): the
four wells draw the `+56` cels; the FLIP is the MIRRORED IMAGE of the
same cel (drawn when the member faces the other direction) — not a
twin cel; and the +57 twin carries the RED SELECTION BAND baked in
the art: exactly ONE well (the selected pose) shows it. The drawn red
frame is gone; `pose_thumb_sel(design, pose, flipped, selected)`
mirrors in place and picks +56/+57. Verified: one well 339 red px,
the other three ~40 (incidental art accents).

THE PROFILE: 150 was too much — up 50 (net +100 from the round-12
position): dest (12,304), art 304..480, every field and button
on-canvas over the text editor.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15b — the profile art's true law

Cel 13's interior is TRANSPARENT (the extractor's black), not index-0:
the engine fills the content area itself — the white backing is the
interior, the art's gray frame + the (Narrator) slot around it. The
profile now blits the art through the SPRITE law (0→black for the
frame's ink) over the white backing with NO box fill — the gray frame
renders, the fields sit in the white content area, all elements and
the background move together. (The "nothing changed" flag on the
round-15 renders: verified both changes ARE live — exactly one pose
thumb carries the red band (339 red-art px on the selected well, ~40
incidental elsewhere), and the profile sits at dest 304 with its gray
frame and every control inside.)

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15c — the portrait into the art's own slot

The separation's root: the portrait const (44,346) never matched the
art's own (Narrator) slot — cel 13's index-80 white panel at cel
(35,100..168) = canvas (47,404) at dest 304. The portrait now draws
THERE (covering the placeholder and its text; the slot's lower rows
clip past the canvas with the art). The fields/button column were
already interior-aligned (cel rows 41..146 = canvas 345..450). The
pane reads as one surface: heading band, (Narrator) slot with the
live portrait, fields beside it, buttons right.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15d — the profile pinned to the capture

The original's position measured properly from the owner's round-9
profile capture (bottom-anchored): dest (12,255) — header 255..283,
interior 283..431. The portrait rect corrected to the art's FULL slot
panel (cel (35,38) 158x130 — the earlier row-census caught only its
lower half): canvas (47,295) 158x128, covering the (Narrator)
placeholder and its text, ending INSIDE the art's bottom edge (422 <
431). The fields (296..385) and buttons (310/349/387) ride the
interior; the dialog reads as one surface with every element within.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15e — the background meets the elements

The art's lower rows realize transparent, so its gray frame visually
stopped ~row 380 while the form elements run to ~422 — the owner:
"bring the background down to meet it." The frame CONTINUATION: the
art's last fully-rendered row stamps downward to the canvas edge
(the original's frame clips past the window bottom in the owner's
capture) — both frame columns (x 12 and x 615..626) now wrap every
element.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15f — the profile panel, drawn clean

The frame-stamp hack backfired (a content row repeated = stripes) —
out. The cel-13 art goes with it: its realization through the
playback palette is unfixable row-by-row (transparent lower half,
ink polarity swapped). The panel is PROCEDURAL now, drawn to the
original's look: the gray header band with the bold title, a beveled
border (light/shadow), one white interior holding the portrait slot,
the four fields, and the button column — vision-verified as one
coherent panel with no seams.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 15g — the art restored, pushed down, nothing else

The procedural panel is out (the owner: "an entirely new box with no
background"). The profile is the ORIGINAL cel-13 dialog backdrop
again — the exact draw path that rendered the gray metallic dialog
before the round-15 experiments — at the pushed-down dest (12,255):
header, frame, portrait slot, fields, buttons, all the art's own
look, just lower.

Gates: workspace 514/0/29, clippy 0; A/B regenerated.

## 2026-11-06 round 16 — the intro sequence (the owner's "intro videos")

The intro is IN-ENGINE, no video files exist on the ISO (HOLLYWD.RF =
the Mac app's own resource fork: ALRT/DITL/WIND/ICN; UNMAIN.RF = the
unlock app's 10 cels). The "intro video" = MAIN.RF's cel 9 (the
640x463 splash: "HOLLYWOOD HIGH — IT'S YOUR LIFE. WRITE IT. DIRECT
IT. PRODUCE IT.") + cels 20..75 (56 uniform 402x368 frames — a
CREDITS ROLL: adjacent-frame MSE 2.5k..3.4k with the text block
changing per frame, one scene cut at 21→22). The port's audio
library decoded clean through the EXISTING hwh_assets::snd — all
568 `snd ` resources across SOUND1..5 (73 MB) at 22254 Hz. LANDED:
`hwh-app --example intro` renders the sequence (splash 2.4s dwell +
the roll at 6fps [VERIFY — the src2 timing law is not greppable in
the census-annotated reconstruction]) to 584 PNG frames +
readouts/wavs/intro/intro.mp4 (58s); `--example intro_audio`
renders the three longest snd resources (SOUND3/1013 22.4s, /1011
21.4s, /1016 18.9s — intro-music candidates) as WAVs beside it for
the owner's ear. Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 17 — the unlock app's law (BLTd decoded)

UNMAIN.RF's BLTd resources are DIALOG RECORDS, now decoded
hand-verified: record = u16 size + 40 structural bytes + label; rect
u16x4 at [26..34] (top,left,bottom,right — Mac DITL convention),
label length u16 at [36..38], label inline. The corpus: BLTd 951 =
the main unlock dialog — the full marketing text ("call us at
1-800-918-TRIX weekdays 9-5 Pacific, please have your credit card
ready"), the "Your Secret Code:"/"Your Key:" fields, the OK button,
and "I'll check it out later"; BLTd 1000..1008 = the SCREEN LIST —
each record pairs a cel id ("128","129","131"...) with an OK rect at
a different y (a scrolling sequence of screens, one cel per screen).
First assembly rendered (readouts/unlock-screen.png): banner + info
cels + wrapped dialog text + the OK button — placement is rough
(first pass, no golden for this surface), but every string and rect
now comes from the app's own resources. The Hot# hotspot lists (u16
id + rect pairs) decoded shape; the BLTd parser + unlock/unsheet
examples landed in hwh-app. Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 18 — the chrome bake finish (sidebar + stage-top bevel)

The last two chrome regions baked from the master into
chrome_bands.rs, blitted as a POST-PANEL overlay (after the stage
panel, the sidebar, and the dialog bezel redraw) so the master's
pixels win wherever the playback-palette realization diverges:
- SIDEBAR_TOP rows 0..257 x510..639 (recon MSE 44) — the constant
  panel field both modes share.
- SCRIPT_RIGHT rows 258..454 x510..616 (MSE 19) — script mode only:
  the golden's pane runs OVER the sidebar column; the scrollbar
  column (x617..) stays live so the thumb keeps moving.
- TOP_BEVEL rows 0..7 full width (MSE 76).
Net: editor-03/04/05 sidebar + top bevel now measure 44/76 vs the
master (was ~2927/3929) — quantization-band identical. The setup
surfaces keep the owner-ruled −7px button offset (irreducible by
ruling). Two paste-fidelity probes in the chrome test retired —
their pixels now legitimately sit under the baked overlay.
Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 19 — the unlock handshake & prefs.ini law (documented)

The src2/ISO deep-read of the unlock lane, landed as
port/docs/UNLOCK-HANDSHAKE.md (every claim byte-cited):
- prefs.ini is the CD's entry point: HH16 refuses to start without
  it; keys Name/Error (WM005BE.CPP DGROUP 0x35B5/0x35BA), Main
  Activity / WINR / Min Memory (SCN0035.CPP anchors); the file is
  installer-written (not on the ISO).
- The MOVI band parser (HEAD→WAVE→KEYF→BMAP→STOP state machine,
  "Error in MOVIStart…" strings in BOTH HH16 @0x72004 and UNLOCK
  @0x6f8f0) — but a full-ISO scan finds ZERO MOVI payloads: no MOVI
  data ships on this CD. The intro is the MAIN.RF cel sequence;
  MOVI serves media that arrives another way [INFERENCE].
- BLTd 951's own text states what unlocking buys: importing the
  ORIGINAL Hollywood's actors/scenes into Hollywood High. The key
  validation math sits in UNLOCK's non-twin segments (twin-map
  below-95% ords 2,4,5,6,16,17,21,23,24,29,31,35,39,43) — not yet
  reconstructed.
- HOLLYWD.RF's Flag resource = "Show Menu Bar" (Mac chrome), NOT an
  unlock marker.
Scratch example movicensus.rs removed; one dead test probe retired.
Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 20 — the font law (byte-cited) + bin census

port/docs/FONT-LAW.md landed. The executables' own tables:
- HH16.EXE ConfigureGPortModule @0x718f6: Mac faces {Monaco, Geneva,
  Chicago, Helvetica, New York, Times} + Win substitutes {MS Sans
  Serif, Courier New, Arial, MS Serif}.
- MAIN16.DLL: Times × 9 sites + MarkerFeltThin-Plain @0x8f64c (the
  handwriting face, adjacent to a Times site — a face pair).
- UNLOCK.EXE: Arial + COMBOBOX (the Win unlock dialog's key field).
- "Comic Sans" appears in NO shipped binary — the bin's name is the
  capture analyst's; the rounded 10px face's engine-side name is
  [VERIFY].
Bin census (fontsheet example, sheet at readouts/fontsheet.png):
font.bin is byte-identical to font-times14-carvedadv (the port's
frozen atlas IS Times-14); five distinct faces across seven full-
coverage carves (times14 / comicsans-10px / helv12-bold ×4 sizes /
helv13-s090) + three partials. GlyphAtlas::decode now also accepts
the older tail-less advance format (7 of 11 bins had no advances).
fonts/comic-sans-10px.otf documented as the traced outline fallback.
Gates: workspace 514/0/29, clippy 0.

## 2026-11-06 round 21 — the font corpus embedded (Face map)

hwh-assets::faces: the ten session bins embedded in-crate behind a
Face enum (Times / Mini / HelvBold×4 sizes / Helv / SystemWide /
System / EditorPartial), each face an atlas() away — LazyLock corpus,
decode validated once. The GUI no longer reads golden/ at runtime
(app.rs's font_sans/serif/mini are &'static atlases from the enum):
the port now runs without the capture tree. Corpus coverage pinned by
a new test (95×7, 94/74/25 partials; the Times carve equals the
frozen font.bin). Full-frame A/B unchanged post-cutover (6343,
bit-stable). Gates: workspace 515/0/29, clippy 0.

## 2026-11-06 round 22 — the menu bar yields to the chrome bake

The SIDEBAR_TOP bake (rows 0..257 x510..639, carved from the
editor-03 master) stomped the Mac menu bar's full-width band on
menu-open surfaces: when state.menu is up with with_menu_bar, the
bake now starts below MENU_BAR_H (20). editor-03/04/05 unchanged
(44/76); editor-09 has no current master (its mood-popup rulings
came from earlier captures — today's screenshot set shows no popup),
so the live emulator remains its judge. Also verified: no golden in
the current series matches the mood-menu surface (popup-body scan
across all 11 screenshots).
Gates: workspace 515/0/29, clippy 0.

## 2026-11-06 round 23 — the caption face identified (MarkerFeltThin)

The caption strips (capline_00-17, the observed page texts) prove
the original draws play captions in the felt-pen face — MAIN16.DLL's
MarkerFeltThin-Plain — not the owner-ruled Comic Sans the port
currently draws. A/B evidence rendered (readouts/caption-face-ab.png:
three pages, original above, port below). A first DP carve of 39
chars was REJECTED (boundary drift: 'S' carved as a 46px word
fragment) — the felt-pen strokes fragment at the ink threshold and
letters touch; documented in FONT-LAW.md §5 with the reliable path
(template bootstrap + cross-instance consensus). caption_ab example
landed (renders any page text under the current caption law).
Gates: workspace 515/0/29, clippy 0.

## 2026-11-06 round 24 — the MarkerFelt carve LANDED (Face::MarkerFelt)

All 18 capline strips transcribed and paired (they are the BIOCLASS
captions, not the demo pages: "Today was the day that Susan had
been dreading all year." → "are you ready to cut up Mr. Froggie?";
10/11 are left-clipped "...articipate." repeats). Carve v1: DP
alignment with width priors + median-instance consensus + AA-aware
2:1 downsample from strip INTENSITY (the binary-mask path fragments
the felt-pen strokes — 34 column-runs for "Saturday."), per-strip
baselines from x-height chars. 38 glyphs embedded
(fonts/font-markerfelt-capline.bin, 4,288 B) behind Face::MarkerFelt
+ coverage test. Legibility verified ("Today was the day" renders
readably; 'o'/'a' narrow, 'h' blobby [VERIFY]). The three-way A/B
(original strip | comic | markerfelt) regenerated for the owner
ruling: readouts/caption-face-ab.png. Gates: 515/0/29, clippy 0.

## 2026-11-06 round 25 — the MarkerFelt refine pass (quantified)

Every glyph scored by ink density (solid merges > 0.55) and expected
enclosed counters; five offenders re-picked under hole+density
constraints: 'S' 0.61-solid → 0.38 w/ counters, 'a' 0.57-no-hole →
0.38 w/ counters, 'p' → counter restored; 'b' (tiny counter at 1x)
and '!' (1-px stem) remain [VERIFY — strip-resolution limited]. Bin
v2 re-emitted (4,303 B, 38 glyphs), the three-way A/B regenerated.
Gates: 515/0/29, clippy 0.

## 2026-11-06 round 26 — the MOVI band machine located (UNLOCK.EXE disasm)

Direct NE parse of UNLOCK.EXE (43 segments, imports COMMDLG/DDEML/
GDI/KERNEL/MMSYSTEM/USER/WIN87EM). The MOVI band parser is SEG 24:
tag compares as 32-bit immediates ('HEAD' +0x1629, 'KEYF' +0x2d3,
'BMAP' ×4, 'STOP' +0xaa, + the [0x69b0] HEAD-shadow pair). The
KEYF/BMAP handler disassembled: BMAP increments a frame counter;
per-band 32-bit tick elapsed tracked with a max-duration cell at
[0x69e0] — the movie pacing law, evidence-grade. Seg 39 = a WNDPROC
dispatcher (WM_CREATE/DESTROY/CLOSE/ACTIVATE + two push-999 sites).
The unlock key math is NOT yet found (hides behind 278 relocation-
patched far calls in seg 5 alone) — resolving relocation chains is
the derisked next step. Documented in UNLOCK-HANDSHAKE.md §5.
Gates: 515/0/29, clippy 0 (unchanged code).

## 2026-11-06 round 27 — the unlock screen-object system decoded

NE relocation law cracked (record [stype][flags][srcoff][tseg][d2]
[toff] after each segment's code; srcoff = the far operand). With
every far call resolved: seg 39's WNDPROC dispatches PRIVATE
COMMANDS 999..1008 (jump table +0x973) — init + the nine screens;
seg 17 = the screen-object system: NINE 7-byte objects (vtbl ptr +
sel + 3 flags) at DGROUP 0x596e = BLTd 1000..1008, vtable-dispatched
(activate/deactivate/show/hide + 13 slots); custom scroller classes
named at the tail. THE KEY FIELD LAW: key+code capped at 8 chars
(truncates the key, NUL-terminated). The content registry: up to 20
items × 6 bytes at DGROUP 0x5850. Documented UNLOCK-HANDSHAKE.md §6.
Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 28 — the spoken unlock + the .wmo law

DGROUP strings decode two engine laws: (1) UNLOCK.EXE dynamically
loads SVTTS.dll + SVTRAN.dll and resolves 17 SV* entry points by
name (SVOpenSpeech…SVSetF0Style, DGROUP 0x34f0..0x35de; the
[0x84a8..] table = the GetProcAddress handles) with .engine.ini
keys 'softvoice'/'maxdelay' — the unlock dialogs are VOICED, on the
same SVTTS stack the port reimplements (rustvoicetts cross-
validated). (2) The extension picker (seg17+0x815): type 1 → .dll,
type 2 → .rf, else → .wmo — THE MOVI MOVIES ARE *.wmo FILES (absent
from this CD, consistent with the full-ISO scan). The screen-object
table proven BSS: runtime-filled via registerScreen (seg17+0x112c);
per-screen class addresses are the next chain. §7 of the handshake
doc. Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 29 — the screen classes located (seg 16)

Seg 16 = the screen-class layer: 349 PAIRED fixups (stype-2 offset +
stype-5 segment) building far method pointers into seg 17 at
runtime — the vtables registerScreen installs; 39 method targets
mapped (incl. the 0x1210 factory). Inbound call graph into seg 17
mapped across 13 segments (seg16×39, seg23×13, seg34×11, WNDPROC
seg39×3). The key-validation method is one annotated hop away (match
seg 16's vtable build order against the BLTd 1000..1008 list).
Handshake doc §8. Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 30 — the seg-5 dispatch table + the ANIM band

Seg 16's pointer block (+0x394..+0x61e, 7-byte stride = the screen-
record shape) resolves into SEG 5 (the most UNLOCK-unique code) and
seg 31 — the UI dispatch table. Seg 5 opens as the list manager
(14-byte records, max 100) and at +0x6a4 builds 'ANIM' band records
— a SIXTH band type beyond MOVI's HEAD/WAVE/KEYF/BMAP/STOP. The
key-validation targets enumerated (the seg-5 addresses in the seg-16
table); next pass matches construction order to screen ids and
reads the OK handler. Handshake doc §9. Gates: 515/0/29, clippy 0.

## 2026-11-06 round 31 — the loader-patched method table + activation path

Seg16+0x36d = the class constructor: sixteen 4-byte method slots
init FFFF:0000, then stype-2/5 fixup pairs patch the mov-immediates
themselves — the classes are runtime-built with LOADER-INJECTED
methods (why no static vtable exists). Seg5 sampled: +0x62a = ANIM-
band ctor (0x44-B object, tag at +8, list head [0x4d30]); +0x21e2 =
activation dispatcher (singletons [0x8d0]/[0x4d3a], handlers
+0xb71/+0x7bc, active flag +0x2d). The OK/key handler is downstream
of 0xb71/0x7bc — next focused pass. Handshake doc §10.
Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 32 — the complete import map (API surface)

Relocation flags law completed: bit0 = IMPORT (data1 = module, tail
= ordinal; 0 = by-name). Full import census across all 43 segments
(readouts/unlock-import-map.txt): KERNEL 15-21 allocator / 95-96
globals / 47-50 file+module / 132 = GetPrivateProfileString (the
prefs.ini read confirmed at API level); MMSYSTEM 244 by-name sites;
the DIALOG LAYER resolves positionally — seg 34 (USER!111 field
getter x50, EndDialog x12, 135/136 the int/text getters) and seg 38
(USER!179 x14 = DrawText-class, 157/232 text metrics). The key
check lives in seg 34's OK handler — cleanly scoped as the final
read of the lane. Handshake doc §11.
Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 33 — the unlock lane CLOSED (the keygen law)

The key-validation arithmetic found already reversed and VM-verified
in-repo (keygen/): UNLOCK.EXE is only the DDE LAUNCHER — the dialog
+ math live in MAIN16.DLL segment 51 (handler 0x0E8C). The law:
alphabet '2BCD3FGH4JKLMN5PQRST67W8YZ', decode challenge (first char
= least significant) to u32, hash n%20 → (mult*n)/div & 0xFFFF (x86
signed semantics, 20-entry table at data 0x3674), encode 3-char key.
Verified end-to-end (C K G 3 → G F G D → unlocked). Handshake doc
§12; the lane is complete end-to-end.
Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 34 — the intro-timing reframe

HH16.EXE's import census (same tooling as the unlock lane): NO
USER!9 SetTimer by ordinal; USER by-ordinals are the dialog/draw
set; KERNEL carries the allocator cluster + file + profile APIs.
Combined with prefs.ini's "Main Activity" (the opening ACTIVITY the
engine loads), the intro's pacing is likely ACTIVITY-driven — the
splash + credits roll drawn through the .hhi play pipeline,
audio-paced by the SVTTS narration law — NOT a fixed timer. The
6fps mp4 stands [VERIFY]; the decisive test is a timed VM capture
of the startup, or reading the opening-activity load path in
MAIN16. CAVEAT: the by-name import class (flags=7 records, 506 in
HH16) is not yet decoded — SetTimer could still hide there; the
no-timer claim covers the by-ordinal surface only. Also: NO .hhi
in any corpus carries credits text (only the baked cels do), and
the CD ships no .hhi at all — the opening activity, if scripted,
arrived via the installer. Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 35 — the flags-7 class solved: FPU fixups

The 506 "by-name import" records were never imports: their source
offsets land ON x87 INSTRUCTIONS (9B/DD/D9/DB float opcodes) — they
are the NE FPU-emulation fixups the loader uses to patch or
emulate float code on FPU-less machines (why WIN87EM is in the
module table). With every record class now decoded (0/1 = internal
& import-by-ordinal, 4 = additive pointer pairs, 7 = FPU), HH16's
import surface is COMPLETE and SetTimer is genuinely absent — the
no-timer claim is solid. The intro pacing is therefore engine-
clock-driven (the known 30/sec tick law); the mp4's 6fps = 5 ticks/
frame [VERIFY: the exact N awaits a timed capture or the MAIN16
roll-loop read].
Gates: 515/0/29, clippy 0 (docs-only).

## 2026-11-06 round 36 — the caption-duration law VALIDATED against reality

The user recording's timed captions (user-recording-1108/
durations.json, a 240fps capture of a live play) validate the port's
SVTTS duration law end-to-end: "Hello!" synthesizes to EXACTLY the
observed 1.10s (33 ticks); "Why hello there." within one capture
frame (1.47 vs 1.50). The longer visible spans (Mama mia! +0.30s;
the boogie-board line +2.10s) are script HOLDS after speech ends —
so the caption law reads: caption STARTS and speech core = TTS
ticks; visibility extends by script timing. That evidence-backs the
audio-driven half of captions.rs's [VERIFY] paging note. Locked by
a new gate test (caption_duration_matches_the_user_recording) and
the capdur example (regenerates the comparison). Also this round:
confirmed no VM capture ever caught the intro (both sessions start
at the play window) and no bake regression on scrolled surfaces
(text wraps before x509; the bake zone is content-free white).
Gates: 516/0/29, clippy 0.

## 2026-11-07 round 37 — the intro lane: activities are script DLLs, the scene-record law landed

The MAIN16 roll-loop read (round 35's named decisive test) ran as a full
NE disassembly lane; the roll's pacing constant did NOT surface (exhaustive
scans: 20/56/75 immediate pairs, id-run tables, fourcc push sites in both
binaries — the band is code-unreferenced), but the architecture around it
cracked open and landed (port/docs/INTRO-LANE.md, every claim byte-cited):

1. ACTIVITIES ARE SCRIPT DLLs. HH16 @0x71d54..0x721cc: PlayScript /
   LoadScript / `_SCRIPTMAIN` / GetScriptMainProc / CheckScriptApi /
   "Main Activity" — prefs.ini `Main Activity=main` loads MAIN16.DLL AS
   THE OPENING ACTIVITY; UNMAIN16.DLL exports `_SCRIPTMAIN` too (ord 2 →
   seg2:56; UNLOCK's own activity). The ABI handshake (MAIN16
   seg2:1e00): apiVersion 0x6a, engineApiSize 0x5c4, scriptApiSize 0x7c,
   the engine api pointer lands at DGROUP 0x4f0c (the vtable every engine
   call rides). The intro is the activity's own startup code.
2. MAIN.RF = the activity's resfile; its lone SCNE 9 = "nowhere"
   (grid 34×28, zero geometry) — THE SPLASH CEL 9 IS SCENE 9's BACKDROP.
   The credits cels 20..75 = MAIN.RF's Im08 row-decades 2..7, inside the
   Narrator's design-0 band; no ACTN walks them (corpus ACTN = designs
   1..10 only), and the boot's preloaded high snd bands (10999..15999,
   19000/1, 22999/23000, MAIN16 seg31 @0xbb5..0xe8a) are absent from
   every shipped SOUND RF — the roll's driver never shipped on this CD.
3. THE SCENE-RECORD LAW (`hwh-assets::scene` + tests/scene.rs, 52/52
   exact): head 8×u16BE + two +2-law string blocks (len2 lives INSIDE
   block1's tail — the overlap quirk, same law family as the ACTN verbs)
   + a 3-word raw tail. Census: field6=256 ⟺ has-spots (0 for the four
   special SCENES3 rows 63..66: eye of the storm / comic strip / time
   tunnel / silent movie, ambience 0), ambience 1511..1562 elsewhere.
   THE +24 LAW IS NOW NAME-CORROBORATED: bioclass op-18 36 → row 60
   "classroom" (a biology class!), demo 14 → "living room", 11 →
   "bathroom", 12 → "arcade", 20 → "school locker"; rows 67+ absent by
   construction (the 67/68 specials). One override pinned: SCENES1
   resource 15 "jungle" declares scene_number 30 (data, not an address —
   nothing exists at 30; art stays 150..153 under the loader's same-si
   law, MAIN16 `10f0:04c1`).
4. The .hhi op-record builder dispatch located (MAIN16 seg8: 19-entry
   jump table @0xf7c; per-op token-record sizes 70..104 B, ops 6/8/10/11
   sharing a generic arm) — the parse-side twin of the ACTN runner the
   port already carries.

The roll pacing stays [VERIFY] with the tension now explicit: the ACTN
cel-hold law (6 ticks → 5 fps) vs the owner's mp4 reading (6 fps → 5
ticks); intro.rs's header carries the narrowed evidence state.
Gates: workspace 522/0/29 (516 prior + 6 SCNE), clippy 0, demo
--first-shot-check PASS.

## 2026-11-07 round 38 — the font rulings, the intro pacing pin

The owner's two rulings, landed with one correction en route:

1. THE INTRO PACING (INTRO-LANE.md §7): "trust the 6 fps reading" —
   the credits roll advances every 5 ticks under the 30 Hz law
   (56 cels × 5 = 280 ticks; whole intro 352 ticks incl. the [VERIFY]
   2.4 s splash). `hwh-app --example intro` now renders one frame per
   tick at a 30 fps mux (was 10 fps with invented dwell); its --out
   arg parsing fixed (nth(1) grabbed the flag itself).

2. THE FONT LAW (FONT-LAW.md §5 v3): the owner supplied
   `fonts/Marker Felt.ttf` and corrected the round-24 strip inference —
   the CAPTION/TEXT font is NOT MarkerFelt but "something with serifs,
   related to Times" (= the frozen font.bin, extracted from the
   original's own session, under the natural tnr14_adv pen — the
   standing law, now owner-confirmed). MarkerFeltThin-Plain @0x8f64c is
   the TEXT OVERLAY feature's font. LANDED for the overlay face: the
   real-font atlas `font-markerfelt-capline.bin` regenerated (95
   glyphs, 10,114 B, sha256 bc36325d…; gen_markerfelt_atlas.py — size
   14 strip-measured: the capline_00 sentence advances 313.1 px vs the
   strip's 314 px ink width; hmtx advances; baseline band row 12),
   retiring the round-24 38-glyph carve. An intermediate MarkerFelt-
   as-caption cutover was fully REVERTED on the owner's correction
   (draw_caption/paging/resolve paths and every test pin restored —
   the serif law was already right); the glyph_atlas module header's
   stale "comic is the loaded caption face" wave-2 note corrected.
   En-route discovery kept on record: the round-24 carve's garbled A/B
   render was the carve's advance-less bin under the TNR pen, not a
   draw-law bug. Overlay atlas proof:
   readouts/caption-markerfelt-v3-vs-original.png (same letterforms,
   ink 324 vs 328 px on a 313 px line); caption_ab example reframed as
   the overlay-face evidence.

Gates: workspace 522/0/29 (unchanged counts; pins restored), clippy 0,
demo --first-shot-check PASS.

Addendum (same session, after the owner's follow-up): the caption face
is now LANDED as Times New Roman 14 (FONT-LAW.md §5 v4) — the owner's
"probably something like Garamond or Times", corroborated by the
session's own extracted glyph masks (two-story serif 'a') and a serif
width-fit (TNR-14 1.8% vs Georgia 3.8%). ROOT-CAUSE FIND: the frozen
font.bin's GLYPH bits are a casual single-story face despite the
times14 filename (the pen was always right; the glyph plane was
wrong) — the embedded font-times14.bin replaces it in the loader
(font.bin stays untouched). En-route corrections this session: the
MarkerFelt-as-caption reading was wrong twice over (MarkerFeltThin is
the TEXT OVERLAY face; the round-24 strips-are-felt-pen inference was
an AA-bloom misread — the strips are the two-story serif). Evidence:
readouts/caption-face-ab.png (three pairs, family/width/x-height
match; the original reads slightly heavier [VERIFY]), plus the new
caption-serif renders replacing the comic/marker-only readouts the
owner flagged. Gates: workspace 522/0/29, clippy 0 (incl. examples),
demo --first-shot-check PASS.

Owner confirmation (same session): "that's the exact font!" — Times
New Roman 14 is THE caption face, owner-verified; the heavier-stroke
[VERIFY] was the capture's AA bloom, retired. The caption font law is
CLOSED. Gates: unchanged (docs-only).

## 2026-11-07 round 39 — ops 12/14 pinned: the talk-state toggle

The last opaque ops cracked via the round-37 tooling (NE per-segment
relocation tables, the unlock lane's record law applied to MAIN16):

1. THE PARSER (round 37's find, now fully resolved): MAIN16 seg 8's
   19-entry dispatch (1038:080d, table 0xf7c) — per-op record sizes
   70..104 B, ops 6/8/10/11 sharing a generic arm. Resolving the arms'
   relocation-fixed far calls pins each op's field readers.
2. OP 12 = THE PER-SLOT TALK-STATE TOGGLE. Reader 1090:1219 is
   literally `if (rec+0x48)==2 → 1 else → 2` — a flip per occurrence;
   the serializer writes the NEW state (args (slot, 1|2)). The records:
   0x4a B, class vtable @seg19 zone 0x124f → 1090:0c06. Corpus
   behavior corroborates: every instance rides the SPEECH boundaries of
   the speaking slot — state 1 immediately after `<< 7 slot >>`, state 2
   at para close (philned 60, jjfood 17, Brndead 7, hippie 4 = the
   pinned 88). The port dispatches NOTHING on it, correctly: the
   talking-pose cel arm (pose+50 ⇔ field37≠field35, golden-validated)
   derives the same state from the para window — redundant laws.
3. OP 14 = an action-band flag record (0x49 B, class @seg49 zone
   0x1a2e → 1180:132a — the segment after the ActionSequence band);
   args (1, 0|1), philned-only ×6. Consumer not derived; retained
   verbatim.
4. The serializer band mapped (MAIN16 seg 57 @0x8c400..0x8f000): the
   editor recorders' direction-word vocabulary beside their formats —
   enter/exit left/right, become visible/invisible, 'pause' (the
   ParaToken 2-arg), ' moves' (4-arg = op 3), ' looks ' (3-arg = op 2),
   'enters from offstage L/R' (5-arg = op 18), MX:/SFX: channels.
   Landed in HHI_FORMAT.md §4 (the opaque table replaces the
   "not covered" note).

Landed as docs + provenance (timeline.rs Opaque law, corpus census
comment, HHI_FORMAT §4, ledger row 50) — no dispatch change (nothing
was falsified; the passthrough was already corpus-correct).
Gates: workspace 522/0/29, clippy 0, demo --first-shot-check PASS.

## 2026-11-07 round 40 — the activity data tables: ROLE/HBBY/MOOD/VOX

The last undecoded MAIN.RF fourccs, cracked with the round-37 string-block
law (the +2/overlap chain family, now THREE independent carriers: SCNE,
ACTN verbs, and these tables):

1. THE GRAMMAR: ROLE/HBBY = THREE chained blocks (singular, plural,
   GERUND — the idea generator's word forms, exactly the
   RoleVerbing/HobbyVerbing string-table names found in round 39's
   serializer band) + a u16 related-id tail (ROLE 6 parent→12 class
   bully, 26 teacher→21 prom queen; HBBY 2→12, 6→24, 12→25, 13→4,
   28→23 — the idea generator's pairings). MOOD = one block + a
   zero tail. All 76 records consume exactly.
2. VOX (26 rows, ids 0..25) = THE VOICE-TYPE TABLE, and it CORRECTS a
   port law: a `Char:` voiceType indexes VOX, not the svtts
   personality table — each row carries the display name, the
   `sv_PERS_*` constant, 6 SVSet* param words (w1 = rate %: 100
   natural, 150 large-male, 65 fast-talking), and the Macintalk
   fallback-voice list (Junior/Ralph/Boris, 'mtk3'/'mtk2'). The demo
   cast reads: Narrator vt 2 "mellow female", Gary vt 7 "husky male"
   (LARGEMALE, rate 150 — the editor picker's "Crisp Male" label was
   the personality-index misread), Matt vt 5 "whispering", Lilly vt 11
   "booming" (GIANTMALE), Dr X vt 18 "melodic 2" (CHOIRBOY).
3. Round 8's metadata pins now data-carried: Larry's hobby gerund
   "drinking espresso" = HBBY 7; the golden's "slacker" = ROLE 11.
   (The ROLE shown in the editor is NOT an ACTR field — w11 ∈ {1,2}
   is not an id; its source stays open.)

Landed: `hwh-assets::tables` + 4 gates (102/102 exact). Follow-up
ticketed: rewire `hwh-editor::voice::vox_name` (and the rustvoicetts
cast row) to the VOX table.
Gates: workspace 526/0/29 (522 + 4), clippy 0, demo --first-shot-check
PASS.

## 2026-11-07 round 41 — the VOX rewire: voiceType law closed end-to-end

Round 40's follow-up, landed with one real correction en route:

1. THE BASE LAW (corpus-pinned): a `Char:` voiceType is 1-BASED over
   the VOX table — vt spans 1..=26 across every play, demo's Baby
   carries vt 26, and no play uses 0. Round 40's comment had misread
   Gary's vt 7 as 0-based ("husky male" is GUS's row, vt 8); under the
   law: Narrator 2 "female 2", Gary 7 "mellow male", Lilly 11
   "quivering", Matt 5 "male", Gus 8 "husky male", Baby 26 "weird 4"
   (Munchkin — a semantic bullseye).
2. THE L5 TABLE CORRECTED: hwh_tts::voice::VOX_PERSONALITY's
   param-inference had vt 15/16 swapped — the sv_PERS_* constants
   decoded straight from the VOX records are the primary truth
   (vt 15 "nerdy male" = sv_PERS_MILKTOAST = row 17, vt 16 "alien" =
   sv_PERS_MARTIAN = row 10). Rows fixed; 26/26 now constant-pinned by
   the new bridge gate (hwh-editor/tests/voice_vox.rs — the only crate
   seeing both tables under the dep policy).
3. CONSUMERS REWIRED: hwh-editor::voice is now the VOX law
   (vox_name(vt, table), 1-based; the old personality-index
   vox_name/vox_names deleted); the editor GUI loads the table once in
   ensure_assets and the profile panel + editor_ab show the game's own
   display names; rustvoicetts's HH cast row selects through
   vox_personality (the personality ROW, never the vt — the old code
   drove playback through the wrong index) with corrected labels.

Gates: workspace 528/0/29 (526 + 2 bridge tests; vox_picker re-pinned
to the law), clippy 0 incl. examples, demo --first-shot-check PASS.

## 2026-11-07 round 42 — hotspots, STR# word banks, and THE ROLE LAW

Parallel round (agent lane partially broken: the text scouts lack model
config — their lanes run directly; the vision QA agent delivered):

1. THE ROLE LAW (the round-8 [VERIFY] closed): the `Char:` block's LAST
   word is the **ROLE id** (1..=27 over ROLE; 0 = none) — NOT "costume"
   (the old field name, HHI_FORMAT §2 corrected). Evidence: jjfood AND
   hippie Larry = 11 = "slacker" (the editor's golden-observed role),
   Tiffanie 15 "whiz kid", JJ 3 "class clown", Gus 9 "student",
   Lucille 2 "cheerleader". The ACTR row carries NO role (w11 ∈ {1,2}),
   and no per-character hobby exists in Char: — the editor's hobby
   display is the ACTR default (round 8's reading confirmed).
   hwh-hhi's field renamed costume → role (wire unchanged);
   resolve_design's identity cascade dropped the role-vs-ACTR-costume
   arms (wrong data — arms now (body,voice,poseGroup) → (body,voice) →
   name → body). Cross-ref gate: hwh-editor/tests/voice_vox.rs.
2. STR# CRACKED (the idea generator's word banks): classic Mac STR#
   (u16be count + pascal strings) — 1108/1108 lists in MAIN.RF parse
   exactly (969 content, 139 empty), ids 1010..5224. Landed
   `tables::str_lists` + census/semantic gates (SETTINGObject 4493,
   the plurals bank 5224).
3. HOTSPOTS decoded: `spot` = u16be self-length + 4×i16be stage-space
   rects (MAIN 0..9 tile the stage: left/right halves, top/bottom
   bands; degenerate placeholders); `spt#` = u8 count + BE ids (0 =
   all ten; 1 = {1,2,3,4,5,7}). FALSIFICATION: the SCENES RFs carry NO
   spot/spt# — round 40's "field6=256 ⟺ has spot RESOURCES" reading
   corrected to "has a hotspot GRID (engine-computed)" in scene.rs.
4. VISION QA (the readouts sweep): caption-face-ab PASS (family/widths
   align), caption-serif PASS, strip-word crops corroborate the
   Times-class serif, fontsheet PASS. One STALE CITATION fixed:
   caption-markerfelt-v3-vs-original.png re-doc'd as a FAMILY CONTRAST
   exhibit (the strip was never felt-pen) — FONT-LAW §5 v3 note
   corrected. unlock-screen's rough layout is the known round-17
   first-pass state, no regression.

Gates: workspace 531/0/29 (528 + hotspot/STR# gates), clippy 0 incl.
examples, demo --first-shot-check PASS.

## 2026-11-07 round 43 — sndF cracked, the w12 facing law, agent lanes

Parallel round (2 agents delivered: IntroQA vision + W11Hunt task; the
sndF/BLTd lanes run directly):

1. SNDF CRACKED — the last undecoded MAIN.RF fourcc family (14 records,
   ids 0..13, the SFX picker's own data): family block (+2 law, tail =
   the CHAINED u16be count) + per entry a +2-law name block whose TAIL
   2 BYTES are the CHAINED u16be snd id — everything chains (the hexdump
   law; eyeball parsing failed three times on this one). 14/14 exact;
   the last Animals entry is a ("", 0) terminator. THE BAND FINDING: the
   Setting Sounds family (id 11: arcade, bathroom, …) carries the
   AMBIENCE band 1511..1566 — the same ids the SCNE records' ambience
   field uses — and that band NEVER SHIPPED in SOUND1..5 (corpus
   101..1465), consistent with round 37's absent high bands. Landed
   `tables::snd_families` + gates.
2. THE W12 LAW (W11Hunt agent, asm-grounded): ACTR word 11 = the DB
   initializer of actor-token field35 — the plain-vs-+50-mirror band
   selector (`ActorTokenInit` copies DB+0x1e → tok; the sole consumer
   is the port's own `+50 ⇔ field37≠field35` cel law; ACTORS1 authored
   10/10 as the POSE-facing complement: POSE.facing + w12 = 3). It
   never surfaces in staged draws (staging writes field35 first —
   golden-proven: Gary stages unflipped despite w12=1). `Actr::facing0`
   landed.
3. THE DEFAULT-ROLE LAW (W11Hunt side-find): ACTR word 7 = the design's
   DEFAULT ROLE (demo.hhi's Char blocks copy it verbatim 12/12 — Gus 9
   student, Gary 7 rock star); `Actr::default_role` landed (renamed
   from the mislabeled costume()). The .hhi role stays the kid's
   AUTHORED choice (round 42 law unchanged; the story plays' roles
   diverge from the defaults). Role/gender/variant-family hypotheses for
   w12 refuted on the full corpus (report tables on file).
4. INTRO QA (vision agent): the round-38 render PASSES — splash clean,
   credits geometry stable across f72..f350, adjacent cels differ as
   expected; one doc nuance: the tagline lives on the FIRST CREDITS
   CARD, not the splash cel (intro.rs header note updated by evidence).
5. BLTd reconnaissance: MAIN.RF's 14 BLTd records are a 32-bit item-list
   format (NOT UNMAIN's 16-bit layout) — BLTd 204 carries the Character
   Profile dialog's own labels (Cancel/Name:/Role:/Hobby:/Voice:/Speak)
   and window rects. A fresh decode lane, ticketed.

Gates: workspace 532/0/29 (sndF gates new), clippy 0, demo
--first-shot-check PASS.

## 2026-11-07 round 44 — the BLTd header law landed (session-recovered)

The machine crashed mid-round; this round was reconstructed from the
session transcript + a fresh raw re-derivation (same conclusions):

1. THE HEADER LAW (corpus-locked 14/14, `bltd.rs`): u32be type tag = 20
   @+0; u16be item COUNT @+4 (130→2 … 204→12); u16be zero pad @+6;
   i16 dialog rect (top,left,bottom,right) @+8 — the two alerts place
   it explicitly (130: 93,62,197,450; 211: same but bottom 217), every
   editor dialog 200..211 carries (0,0,h,w) = auto-placed.
2. THE FIXED-HEAD LAW: item 0's label ALWAYS starts at +0x40 (u16be
   strlen at +0x3e, MacRoman bytes, NO NUL). Proof: count==1 records
   consume exactly (BLTd 200 = 66 B = 0x40 + 2 "21").
3. Corpus notes: BLTd 130 ≡ 211 (identical 122-B "Click OK please."
   alert, two authored heights); count exceeds the label census where
   unlabeled items exist (204: 12 items / 9 labels — the profile's edit
   fields); BLTd 208's title menu is ONE label with embedded 0x02..0x0a
   separators ("BTitle on screen\2 Seconds\4 …\10 Seconds" — the
   2/4/6/8/10-seconds duration menu).
4. QA closure: TheaterQA's "backdrop reads as a lab" flag is CORRECT
   behavior — hwh-scene intentionally paints cel 140 = SCENES row 14
   "mad scientist's lab"; the demo play's living room is row 38/cel 380
   under the +24 law (hwh-scene.rs header note, round 42).
5. RoleConv agent lane: died to an eval-kernel stall before delivery
   (no land); the round-43 role laws (w7 default role, w12 facing) were
   already asm-grounded via W11Hunt — no loss.

Gates: workspace 534/0/29 (BLTd inventory + rejection gates new),
clippy 0, demo --first-shot-check PASS.

## 2026-11-07 round 45 — the TEXT OVERLAY face law (the MarkerFelt draw path)

MAIN16.DLL mined for the MarkerFeltThin-Plain feature (OVERLAY-LANE.md,
new; module `hwh-logic::overlay` new; draw entry `hwh_host::draw_overlay`
new — the atlas's first consumer):

1. THE FONT FACTORY LAW: MAIN16 never calls GDI — every font is created
   through the engine API vtable `[0x4f0c]+0x138` (CreateFont(face FAR,
   template FAR), cdecl 8 arg bytes). The byte pattern `26 ff 9f 38 01`
   occurs EXACTLY 12 times; the census (11 literal-face sites + 1
   dynamic at 1108:09b6) completes FONT-LAW §1's string census code-side:
   nine "Times" sites, TWO "MarkerFeltThin-Plain" sites (1120:0432 via
   ds:0x26f8 → file 0x8e6f8; 1190:0657 via ds:0x364b → file 0x8f64b —
   FONT-LAW's 0x8f64c cite was off by one, 'M' at 0x8f64b).
2. THE TEMPLATE PAIR LAW: both felt sites build identical 17-word font
   templates (immediates: −1,−1,−1 @+6/+8/+0xa; SIZE 9 @+0x0e AT CALL
   TIME in every pinned build; style 0 @+0x18) and apply identical
   postludes (+0x0e=36, +0x12=45, +0x14=1, +0x18|=0x10); the Times twin
   (1190:0442-band) applies (14/0/0/0) — 14 = the TNR-14 point size the
   caption pen already carries. TEMPLATE_CALL_TIME + POSTLUDE_* test-
   locked; field semantics beyond call-time size [VERIFY].
3. THE CONSUMERS: site 11 = the registration dialog initializer
   @1190:05a0 (decomp StateDump, "the game's signature font"); site 7 =
   an UNDOCUMENted seg-37 object ctor @FUN_1120_0283 — same template
   copied to this+0x49, geometry mirrored to +0x9e..+0xa4, this stored
   to DGROUP [0x5084] (sole reader 1120:1dde → vtbl+0x14), then a
   23×0xa6-byte element run [VERIFY]. Honest negative: NEITHER consumer
   is statically referenced anywhere in the shipped DLL (no far/near
   call, no push-imm, no stored seg:off word — exhaustive scans); the
   NE relocation tables resisted three parse attempts (Borland fixup
   records misalign under the spec layouts tried) — resolving them is
   the next instrument for that [VERIFY].
4. THE PORT SURFACE: `hwh_logic::overlay` locks the face string/sites,
   the slot/ABI, the census, and the template pair law; `draw_overlay`
   binds engine face → `Face::MarkerFelt` (the owner-TTF atlas) and
   draws by the ATLAS-CARRIED hmtx pen (1/16 px, round-half-up, control
   bytes advance nothing; non-ASCII advances the 80/16 missing-glyph
   convention). Geometry + ink slot are CALLER-SUPPLIED — no .hhi op
   arms the overlay, the golden capline strips carry only serif caption
   ink (checked capline_00.png), so stage geometry/color stay unpinned
   [VERIFY]; nothing invented.
5. Atlas facts now load-bearing (measured off the bin, test-locked in
   hwh-host/tests/text.rs): "Today was" Σadv = 941/16 px (w=160/16 px —
   the widest advance in the face's table at 10 px), 'T' cap top band
   row 1, 'y' descender band row 14 (the 15-row band).

Gates: workspace 541/0/29 (7 new: 5 overlay-law gates in hwh-logic --lib,
2 overlay pen gates in hwh-host tests/text.rs), clippy 0, demo
--first-shot-check PASS.

## 2026-11-07 round 45b — the BLTd item grammar (MAIN.RF dialog templates, full decode)

(BLTd lane; shares round 45 with the overlay face law above.)

1. THE ITEM-STREAM LAW, pinned two ways. The app's own code: HH16.EXE's
   BLTd opener pushes the "BLTd" fourcc (file offset 0x60c4d), reads the
   u32 tag @+0 + count @+4 (rejecting count > 255, `cmp word [bx+4],
   0xff / jle` @0x60c80), and computes the item-stream start as
   `word@+2 + 4` = 20 + 4 = +0x18 (0x60caf); its item walker (the
   destructor, file offset 0x60b39) reads W = u16@item+0, advances
   next = item + W + 2, walks exactly count items, and disposes a far
   pointer taken from item+4 when that u32 is nonzero (0x60b73). The
   corpus agrees exactly: chaining +0x18 → W+2 lands on the record end
   for ALL 14 records, visiting exactly count items (67 total).
2. THE PER-ITEM LAW: item = [u16 W][W payload bytes] with W = 38 +
   label.len() + (label.len() & 1) — the even-block law (all 14
   odd-label items carry one 0x00 pad byte after the label). Payload:
   +0x00 zero, +0x02 u32 extra (dispose ptr, 0 corpus-wide), +0x06
   zero, +0x08 control id (author-assigned 1..10 with gaps — 204's
   edits get 4/5/6/7 while their caption statics stay 0), +0x0a zero,
   +0x0c size param (12 buttons / 22 statics / 17 the trailing value
   item; band 4..26) [VERIFY], +0x0e/+0x10/+0x12 zeros, +0x14 style
   word (Cancel 0x0804/0x0806, big statics 0x0400, edits 0x0402, 208's
   radio pair 0x0422/0x0442) [VERIFY], +0x16/+0x18 zeros, +0x1a rect
   (top,left,bottom,right; strict, 67/67 — four items overshoot their
   dialog: authored full-rect copies, NOT errors), +0x22 value (0
   everywhere but 205 "Voice" = 58) [VERIFY], +0x24 strlen, +0x26
   label. Round 44's "48-byte fixed head" was item 0 seen through this
   law (+0x3e/+0x40 = payload+0x24/+0x26 of block 0); the 8 zero bytes
   at +0x10..+0x17 are now law-checked reserved words.
3. CORPUS CORRECTION: 208's title menu label embeds LITERAL backslash +
   digit separators ("Title on screen\2 Seconds\4 …\10 Seconds", byte
   0x5c) — round 44's "0x02..0x0a control separators" note misread the
   hexdump ASCII column. The full per-item census (id/size/style/value/
   rect/label × 67) is test-locked; census tables are GENERATED from
   the raw bytes, not transcribed (hand rows mismatched twice during
   derivation).
4. PORT SURFACE: `bltd::decode` (head + items, strict exact
   consumption), `bltd::BltdItem` (id/size/style/value/rect/label —
   zero fields law-checked, not stored), `decode_head` kept as the
   head-law seam. Rejection gates: W < 38, W != geometry, nonzero zero
   slot, nonzero extra ptr, nonzero reserved word, empty/inverted item
   rect, nonzero pad byte, truncated stream, trailing junk, count > 255.

Gates: workspace 544/0/29 (3 new BLTd gates: full-census decode,
minimal-record decode, item-law rejections), clippy 0, demo
--first-shot-check PASS.

## 2026-11-07 round 46 — the BLTd consumer found: kind dispatch, flags, the style negative

The builder was located by following the constructor @0x60ba4: it
stores the item-stream far ptr at obj+0x10, calls the BUILDER
@0x5f7bd, then the walker @0x60b39, then frees. Capstone findings:

1. `size` RETIRED → **KIND** (payload +0x0c): the builder dispatches
   `bx = [item+0xe] − 3; cmp 0x17; ja skip; jmp word cs:[bx*2+0x1f09]`
   (0x5fd0a-0x5fd1d) — a 24-entry jump table at file 0x60b09 (the
   bytes that looked like garbage before the walker). Kinds 3..26;
   4..11 hit the skip stub. Corpus kinds + handler class-style bases:
   12 → 0x54000000 (pushbutton: hot-key table ds:0x4a73 bit 1 or
   label[0]=='#'; default-arm path), 13 → 0x44000003, 14 → 0x44000004,
   17 → NO control (writes a 3-string tuple into the dialog
   sub-object), 18 → 0x44a00041, 22 → 0x44000080, 23 → 0x44800000,
   26 → inherits the dialog's 0x82000080.
2. NEW FIELD **flags** (payload +0x12 — was "zero"): the handlers read
   the dword at item+0x14 and bit-test its LOW word: bit 1 → |0x10000,
   bit 3 → default-arm |1, bit 4 → |2, bit 5 → |0x808, 0x0400 → |0x20.
   0 in all 67 items — this game's dialogs author none of them.
3. NEW FIELD **group** (payload +0x0a — was "zero"): compared to the
   previous item's (0x5ff29); a change ORs 0x20000 into the class
   style (radio-group law). 0 in all 67 items.
4. **`value` PINNED** (payload +0x22): read ONLY by the kind-26
   handler (0x5fe20, clamped ≥ 0) and pushed to the create call —
   205's "Voice" picker (kind 26) = 58 is a create parameter.
5. **THE `style` NEGATIVE** (payload +0x14, the 0x000c/0x0804 word):
   the runtime builder NEVER reads it. The only dword read is at
   item+0x14 whose low word is `flags`; this word rides the high half,
   never bit-tested or forwarded (exhaustive base-tracked scan of the
   loop body; no other code touches the stream before the resource is
   freed). It is authoring-side data — the dialog editor's style
   column. Documented as such, [VERIFY] retired honestly.
6. Chain law THIRD WITNESS: the builder loop head (0x5fc62-0x5fc73)
   reads `W = u16@item+0; next = item + W + 2` — constructor, builder,
   and corpus now all agree. Bonus: the constructor's stream math
   (data + word@data+2 + 4 = +0x18) proves the RF layer u16-swaps the
   record to native on load. Control rects land at (left+4, top+4)
   sized (right−left, bottom−top); the id passes verbatim to the
   create call.

Port: `BltdItem` gains `group`/`flags`, `size` → `kind` (decode now
enforces kind ∈ 3..=26); census gate extends to lock group == flags ==
0 across all 67 items. No external consumers of the old name.

Gates: workspace 544/0/29, clippy 0, demo --first-shot-check PASS.

## 2026-11-07 round 47 — the BLTd renderer: decode gets its consumer

The round-46 semantics made visual: `hwh_host::bltd_ui` renders the
MAIN.RF dialog templates on the 640×455 index plane — the first
consumer of `bltd::decode` outside tests.

1. THE PLACEMENT LAW, unit-gated over all 67 items: control rect =
   (left+4, top+4, right−left, bottom−top) from the item rect — the
   round-46 builder law (`place()` / `PlacedControl`). Dialog window
   rects: the two alerts carry absolute positions (honored at stage
   origin 0,0); the editor dialogs carry (0,0,h,w) SIZES and are
   centered by the caller (`dialog_rect`).
2. CHROME IS PORT-AUTHORED (the examples/unlock.rs precedent),
   stated as such in the module doc: Mac panel + push buttons
   (kind 12, centered label), wrapped statics (13/14/22, pitch-12
   wrap), sunken wells for edits/radios/pickers (18/23/26; kind 26
   draws its `value` as the well marker — 205 "Voice" = 58), kind 17
   draws NOTHING (the builder's no-control sub-object strings), kinds
   4..11 are the skip stub. Ink law: realized slot 0 = white, 255 =
   black (confirmed visually; the im08 outline remap's counterpart).
3. EVIDENCE: examples/bltd_dialogs.rs renders 130/131/204/208 to
   /tmp PNGs. Vision-verified on 204 (Character Profile): white
   panel, black frame, Name:/Role:/Hobby:/Voice: labels + the "name"
   caption, 4 edit wells, Speak/Cancel/OK — matching the census
   rows; 130 shows the wrapped "Click OK please." static + OK
   button at the authored (bottom-right) rect.
4. Gates: placement-law corpus gate (67/67 exact), kind/value flow
   gate (205 Voice = (26, 58); 204 = 11 drawn + 1 sub-object), and a
   draw smoke asserting every drawn control lands ink inside its
   placed rect.

Gates: workspace 547/0/29 (3 new bltd_ui gates), clippy 0, demo
--first-shot-check PASS.

## 2026-11-07 round 48 — THE THEATER: the Tier-3 assembly (clickable)

The port's pieces composed into one shell: `hwh-editor-gui` gained
🎬 Play movie — live playback of the open doc, video + audio synced.

1. THE PIPELINE (`hwh-editor-gui/src/theater.rs`, the evidence bins'
   own law, composed on a worker thread): SYNTH every para through
   the in-process SV clone in its own character's voice (the
   personality pass-through) → InjectedDuration rows (windows = the
   REAL synthesized durations — the product speaks every scripted
   line; unbound paras pace at sequential arrival) → WALK A (no
   snapshots; keeps the serialized audio_cues + stats.lines) →
   mix::render_with_speech → cpal → WALK B (surface 0..=last_tick,
   frames streamed over a bounded-90 channel).
2. SYNC LAW: one clock — the audio cursor. New `hwh_app::playback::
   play_tracked` (the non-blocking sibling of play_mixdown, lock-free
   atomic cursor) → tick = cursor × 30 / device_rate; the GUI holds
   the newest frame ≤ that tick (stall, never skip). No device: the
   wall clock at the master rate (status-noted silent lane).
3. GUI: Mode::Theater — 30 Hz repaint cadence, progress bar
   (tick/total · frame n/m · streaming/buffered), ⏹ Stop drops the
   stream (audio stops) and returns to edit. Synthesis progress
   shows live ("synthesizing speech k/n…").
4. THE SMOKE GATE (`--theater-smoke PLAY.hhi`): the pipeline drained
   headless (silent lane). hippie.hhi: PASS — 2719 frames cover
   ticks 0..=2716 + the 8-tick settle tail (a walk-drain law the
   gate now documents), 0 gaps, ink present. Known cost: live SV
   synthesis ≈ 8 s/para (demo 19 paras ≈ 2.5 min before playback
   starts; a cache lane is the natural next round — the bin's
   --tts-dir manifest format is the ready contract).

Gates: workspace 547/0/29, clippy 0, --nogui OK, demo
--first-shot-check PASS, --theater-smoke hippie PASS.

## 2026-11-07 round 49 — the src2 campaign, wave 1 (text/script, actor, chrome)

The mandate changes shape: src2 (the byte-identical BCC/TASM
reconstruction — all three products rebuild to the shipped MD5s) is
ground truth; subsystems port FROM IT, not from evidence archaeology.
`port/docs/SRC2-PORT.md` is the campaign ledger (inventory: 337
modules, 41,406 lines; waves).

Wave 1 ran four lanes; the flash quota killed them mid-flight, the
orchestrator integrated the salvage (5,624 lines ported, compile-green):

1. `hwh-logic::textlist` (1169 ln) — the text object (ord34, vt 0x1de3),
   Prop (ord36, JD05FE), the TextList list ops (ord34), and the TextPane
   clipboard band (NT/NU/NX: copy, paste with the −4 tally quirk,
   release-all, relink, reload). PaneHost = the Win-ABI seam.
2. `hwh-logic::script_exec` (372 ln) — ScriptArm/ScriptStep/ScriptCmdExec
   (0x1130: ST/SO/SB/SX) — the script executor's arm ladder.
3. `hwh-logic::actor` (2320 ln) — the actor composite: the far-heap model
   (FarPtr/Far/Heap/Obj), the sprite foundations (SC/SD/PV/FA/FB/FD
   0x46-class), the actor object (0xbd, every C field at offset, pair66
   +0x66 / script6a +0x6a included), LQ02D2 create/destroy with the
   gInstCount refund laws, HE1629 cell ops, KQ0BEB spawn/kill, KX1B5B
   scene scanner, LS0DB2 BuildCast/PurgeLists/RebuildAll, the LR0A6F
   access block. Sys = the import seam (~110 slots, every cite kept).
4. `hwh-host::chrome` (1753 ln) — band 0x10c0 MenuItem family + proxies,
   0x10e0 menu-base/stage, 0x1158 relay/big-gate/cell-trio, the 16-bit
   memory model (Heap16/DGROUP), Machine<H: ChromeHost>.
5. `hwh-logic` bin `roster-probe` — ACTR w12/POSE readout (lane D seed).

Not yet landed (lane D quota-dead): `hwh-logic::roster` (cast-list,
pose icons, flip — 0x10c8/0x10f8/HH16 0x1030). Coverage tables land
with the wave-2 rounds; test gates for the ported models next.

Gates: workspace 547/0/29, clippy 0, --nogui OK, demo
--first-shot-check PASS.

## 2026-11-07 round 50 — src2 wave 2 lane D: the cast roster

`hwh-logic::roster` (1520 ln, 36 pub fns) LANDED — the subsystem behind the
editor's per-character pose-icon filmstrip, the flip (mirror) button and the
animation-selection screen, ported function-for-function from src2, with 18
integration gates (`tests/roster.rs`: a mock `RosterSys` over the C ports +
four corpus gates over the real ACTORS RFs).

1. Band MAIN16 0x10c8 (the cast MEMBER, the 0x64 record): `EC1354` fn13
   `CastNew` (the two list adopts at +0x44/+0x54, the ds:0x1e40 space-skip
   fmt law, the 30-entry line clamp + SyncLen, the gInstCount +1 on every
   path), fn14 `CastFree` (the reverse-completion dtor), fn15 `CastDup` (the
   ctor-then-refund-0x15 quirk), fn16 `CastFieldSet` (append the scratch cell
   into the SOURCE's name, then into the record's own list base — the record
   IS-A text list); `ED1814` fn17 `CastTextLoad` (RecFmt(ds:0x1e42) pushes
   the LINE first, then the NAME, into the record's base at +0; the fetched
   objects are ObjDrop'd (the tally ladder) and deleted); `EG1CA2` fn25
   `CastImport` (the two 31-byte DGROUP templates 0x1e00/0x1e20 →
   ScanFields(ds:0x1e52) → adopt → re-fetch/re-adopt; nf != 3 → the ds:0x19d1
   pair); `EB0B10` fn09 `CacheLoad` (1219 B — the RecSeek window flags, the
   0xfa tag-run loop, the Rec34 17-word record build in the C's scrambled
   store order, the ThingRef/Scene arms with the in-arm −0xb/−7 refunds, the
   gCache put/drop/armed-delete/zeroing, the l2-then-l1 scope dtors).
2. Band 0x10f8 (the cast LIST = the roster object): `HH025C` fn03 `CastNew`
   (FarAlloc(0x37), CastClear19, **THE FIVE WELLS** via CastSubNew — n·16+4 =
   HAlloc1(0x54) + HInit1(0x10, 5, ds:0x215, ds:0x348) — then ListNew33(5),
   +0x23 = 0x80, +0x15 = 0), fn04 `CastFree` (the di<5 well walk → each
   well's slot-0 release, then the row list's, CastSubRelease's
   HFree1(6,0x10,0,0x1d,ds:0x235) tail, CastRelease19, the flag-bit-1
   FarFree), fn27/28/29 the sub-cell trio (the `idx<<4` stride, the
   `count > idx` assert polarity, the 0xc header); `HI03CC` fn05/06
   ScriptIdGet/Put (kind-4 ScriptSub access on the DGROUP 0x110c handle);
   `HO0978` fn14 `CastDump` (the ds:0x2220 head / per-row ds:0x2229 flush of
   (len, end = start+len, start, row) / ds:0x2252 tail — THE
   animation-selection screen's rows, ported as `picker_rows`).
3. Band HH16 0x1030 (the animation band, `DH0000`): the ord-7 list dtor (the
   per-node 3-slot clear + slot-5 release walk, the head zeroing), the
   967-byte animation/pose STATE compare (`animation_selected`: the
   bound-record gate, then the 17-word walk with the 0x3205 short compare —
   the animation picker's selection test) and the SIB-x9 no-op stub member.
4. THE DERIVED POSE-ICON LAWS (the filmstrip the GUI draws): the design's
   authored POSE ids ascending ARE the wells (the corpus census: FOUR on
   every one of the 22 designs, ids 0..3); the icon cel id =
   design·1000 + x·50 + 56 with the RED SELECTION BAND at +1 (x = pose + 1 on
   all 88 POSE rows — the mini figure is the 50-wide THUMB strip, 48/49 rows
   per design, verified on all 22 designs × 4 poses × both arms through the
   existing `CelResolver::pose_thumb_sel` seam); THE FLIP LAW: mirrored ⇔
   `facing != facing0` (ACTR word 11) — ACTORS1 (designs 1-10) author ONE
   facing per design and it is the facing0 complement (facing + facing0 = 3),
   so staging facing0 draws the authored art and staging the authored facing
   mirrors all four wells; ACTORS2-4 author facing 0 on poses 0-2 and facing
   2 on pose 3 (Lilly 14 / Baby 19 author 0 there), so Lilly's pose-3 well
   (facing 2 = facing0 2) is the one unmirrored icon — the owner's witness.
   `flip` re-stages the SAME cels: the mirror twin lives at +50.

Reconciles (no duplication): `hwh-assets::cast` owns the ACTR/POSE/EXPR wire
decode (this lane READS it — `CastDb` is the filmstrip's input);
`cel_resolution` owns pose/mood/variant cel resolution (the icon arm IS
`pose_thumb_sel(design, pose, flipped, selected)`); `actor.rs` owns
`CastRow`/LS0DB2 (the engine's cast list) — `roster::CastList` is the
EDITOR's roster object (the 0x37 record with the five wells), a distinct C
class; `textlist::TextList` is the +0x44/+0x54 list type and the record's own
base (the adopt/query/add-ch/len helpers live here, no second implementation).

Gaps noted (with cites in the coverage table): `ZH0048`/`ZI1124` (MAIN16
0x10c8) and `ZQ0048` (0x10f8) are the product-twin unit tables — the
Z-prefixed modules carry the same unit list for the twin products, so the
band is represented, not double-ported; `DH0000`'s remaining 12 members
(gid 0x1030 ordinals 1-6, 8-13 — the animation ctor/arm ladder) are queued
for the animation round.

[VERIFY] carried: RecFmt's ds:0x1e42 / ScanFields' ds:0x1e52 grammar strings
are DGROUP cells (the ports pin the ARG ORDER and the record targets, not the
grammar bytes); `RecIsEmpty` returns non-zero for a list that HAS characters
(the C's naming) so FL_EMPTY means "the line list is empty"; textlist's cap
field carries len+1, so a one-byte append into a full list lands on the
terminator slot (the C's length law stands, the byte rides the reserve slack).

Gates at handoff: hwh-logic lib 59/0 (roster's 8 unit gates inside), roster
18/0, workspace 603/0/29, clippy 0 warnings, demo --first-shot-check PASS.

## 2026-11-07 round 51 — wave 2: the script pane types, real pose icons, the flip works

The owner's verdict on the chrome canvas ("a lot of it works but it's
still so janky it's kind of like looking at a wireframe") pinned three
gaps; this round closes them in `hwh-editor-gui` (+ one missing setter
in `hwh-editor::doc`):

1. **The script pane accepts typing** (it was a dead display). Click a
   line → the cue binds a live egui TextEdit floating exactly over its
   wrapped block (`app.rs`): cursor, selection, typing; every change
   commits through `Para::set_text` and marks the doc dirty — the same
   edit-frame contract as every other edit path. The chrome's ops
   display (SCENE:/NAME:/SFX rows) stays in place: the zone starts at
   the wrap pen `rest` (the draw law's own `wrap_rows`/advance,
   re-derived in `atlas_width`/`pane_wrap_rows` with the editor_ui
   cites — the mapping must land where the chrome draws). The
   line-unit law holds: one Para is one line, LF is structural
   (`validate_display_text`), so the zone is multiline for WRAP; Enter
   is not a paragraph break. Focus is requested on click; on blur the
   buffer re-syncs from the para (another edit path may have won).
2. **The filmstrip shows real poses and tracks the current one.** The
   wells key the design's own POSE rows (`db.poses`, id ascending —
   cross-checked against `hwh-logic::roster::filmstrip`'s corpus law:
   ids 0..3 on all 22 designs, x = pose+1), resolve through
   `CelResolver::pose_thumb_sel`, and the member's CURRENT pose lights
   the +57 red-band cel (exactly one well — the strip's own art, never
   a drawn frame). The rebuild key is (design, facing, current pose):
   a well click or mood re-select moves the band; a flip re-resolves
   the mirrored thumbs. Clicking a well still stores the design's own
   pose id via `set_member_stance` (ids need not be 0..3).
3. **The Flip button mirrors the actor — and the flip now survives a
   save.** Flip is the mirror toggle the +50 arm law defines (state.rs:
   mirrored ⇔ facing ≠ mat_facing; an op-18-staged member materializes
   facing 0): 0 → 1 arms the mirrored cel family, any mirrored facing
   → 0 restores the front view (the old wiring could arm but never
   disarm). `set_member_stance` gained the missing op-4 setter
   (`doc.rs::write_facing_op`, move_member's authority law verbatim:
   rewrite the last op-4 for the slot at/after the restage line, else
   append one) — facing was doc-state only, so a save/re-open silently
   lost every flip. The stage repaint, the mirrored wells, and the
   pressed flip well all ride the dirty flag like a pose click.

The `--nogui` gate grew the three round-trips the ticket names, on a
doc staged through the format's own op-18 restage law (the fresh
build's op-8 opener is position-only): script-typing, the flip toggle
0↔1 both ways, and a pose click storing the design's own POSE id —
each through a full serialize/re-parse. Also fixed en route: two
pre-existing breaks in the uncommitted GUI tree (the moved `doc` at
`main.rs`'s render feed, the `Window::id_salt` API).

Gates at handoff: `--nogui` six PASS lines (incl. the three new
round-trips); first-shot `P1 DISPATCH SELF-CHECK PASS`; hwh-editor 16/0
and hwh-editor-gui tests green; clippy 0 warnings on this lane's
crates. The WORKSPACE gates are blocked by other lanes' in-flight
files, not this round's code: `hwh-host/tests/chrome_models.rs` does
not compile (E0432 `hwh_common` — ModelGates), and
`hwh-logic/tests/src2_models.rs` has 5 failing gates (ModelGates);
hwh-logic/src/roster.rs carries 1 clippy warning (Src2Roster2, known).
Everything else in the workspace passes: hwh-host 56/0 across its eight
green test files, hwh-logic lib 59/0 (+ roster 18/0).

## 2026-11-07 round 52 - the wave-1 models get their gates

Lane: test gates over the wave-1 src2 ports (ticket SRC2-GATES). Deliverables
are the two mock-host test files; no port code changed.

- `hwh-logic/tests/src2_models.rs` (24 gates) — recording mocks for
  `actor::Sys` (110 slots), `script_exec::ScriptHost`, `textlist::{PaneHost,
  PropHost, Ord33Host, TextApi}`. Each mock method pushes one canonical
  `name(args)` record (far pointers as `seg:off`, far strings as the C's
  NUL-terminated text, struct refs as their leading tag field) and hands out
  its own scripted FIFO value, so a gate can assert the CALL ORDER and the
  argument literals the C pushed, not just the return value.
- `hwh-host/tests/chrome_models.rs` (6 gates) — a recording `ChromeHost` whose
  `FarAlloc` hands out node handles over the machine's own `Heap`, so the C's
  ctor field write-backs (`dx:ax` into the allocated block) land in a heap the
  gates read.
- Both mocks are emitted mechanically from the trait signatures by a generator
  (/tmp/gen_mocks.py, deleted at handoff); the test files in the tree are the
  generated final form.

Laws the gates pin (all cited to src2 module + in-span offset in the test):
the actor ctor's compensating `gInstCount` ladder (1 − 1 − 0x19 − 8, net −33,
LQ02D2 0x0407/0x067a/0x0717/0x0745) and the destroy round-trip back to 0; the
`--gInstCount` BEFORE the null test (0x07e0 < 0x07e6); the three refund laws
(+0x66 @ 0x0867, +0x6a @ 0x092b, +0x2c @ 0x098f) as
`EhTally55 → vt[0](3) → field cleared`, in that order, with the four `vt_arr4`
releases between the pair and script refunds; flag&1 → FarFree (0x0a59).
`ActorSpawn`'s eleven-extern order (Find5 → OrdPut5(key) → Load12 → Get12 →
Count12 → Poly14 → Bond12 → the three far reads → OrdPut5(elem)) and the
0xa-byte `SpawnElem` record's word order; the duplicate-key DG_25C4 assert.
The MenuEntry trio (`EntryQuery → EntryInit10(found|default) →
EntryRelease(2)`, the +4 Tally a dead local) and SpriteJoin's dead middle
argument — the mock sees TextListInit seeded with `src+0x2c`, never the
FD_FMT_E2 format cell. TextListInit's +1-per-construction on the shared
tally; ClipPaste ARM A's ladder and the −4 quirk landing PAST the init, ARM B's
LF-strip/CR-keep with the buffer growth (Ord34End1 re-deriving len). PropFree's
`release33 −1` in the tally's low word against `add_tally +1` in its +0x02
word. The script band: the 0x798 ctor/release stamps, the arm ladder's
`api_400(ds:0x2949)` banner, the `gExpr = [[0x4f50]] → [0x6a]` handle
(0x4f50006a) threading `ScriptArmItem`/`ScriptCount`, `put4(0xc7, sym)` per
item then `set4(cursor)` (with the 0xffff wrap), the step ladder's double
`step_use` around `step_stage(ds:0x2956)`, `finish5(5)` and the unconditional
final dispose; cmd_exec's E4 gScriptIdx decrement + the bit-15 SIGNED jg, the
DONE arm's `api_2d4 / api_400(0x2944) / api_400(0x294e) / api_2bc(…, 0xffff,
0xffff, p+0x1a) / get5 / set3`, E5's ExpressionCompile routing the doneFlag,
and optimize's signed gate. Chrome: MenuItemBaseCtor's `News(0x14) →
MenuBaseInit18d → vt stamp → gInstCount +1`, MenuItemCtor's 0x1a2a stamp and
id/thing cells, MenuItemDtor's decrement-first/restamp/flag&1-free, DtorEx's
owned-cell refund through slot 0 with 3, and the ctor/dtor round trip netting
both the instance counter and the node registration.

Gates: `cargo test --workspace --release` **603 passed / 0 failed / 29 ignored**
(the wave-1 baseline 547 + these 30 + the roster/GUI lanes);
`cargo clippy --workspace --all-targets --release` **0 warnings**;
`cargo run -p hwh-logic --release --bin hwh-play --quiet -- demo.hhi
--first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**.

## 2026-11-08 round 53 — src2 wave 3: the engine core (band 0x10d0)

**Landed (`hwh-logic::core`, core.rs 2022 ln + `tests/core.rs` 42 gates).**
The crashed lane left core.rs (the MAIN16 seg-27 pose/verb menu family —
33 modules, 5128 ln) compiling with 11 errors and no gates; this round
finished it fn-for-fn against `src2/app/*.CPP`:

- the compile fixes, each cited to the C: the `MenuEntryNode::w8/w1e` raw
  word reads pass the `Raw` regions as real slices (`rdw` takes `&[u8]`;
  the base-region word@+8 / mid-region word@+0x1e reads — G27B06D8's
  layout law); the seven heap `put`s box their nodes (the `Obj`
  extension block's five band variants are Box-carrying — the 0x4a
  MenuEntry node, the 0x26/0x2b/0x20 pose nodes); the MCD1968 drain's
  pop hands the interior RefArrayBase through the port's typed slot —
  the `Option` arm models the C's node (the loop's count test already
  pins the node live, so the None arm is the C's dead-0:0 read);
- the coverage audit against the band inventory (`grep -l 'gid 0x10d0'
  src2/app/*.CPP` → 33 files): ALL 29 unique functions ported — the
  GA0048/GA04C4/GD0E90 Z-triples are byte-identical renders (one fn per
  cell, nine), MEI1380 is the census monolith of the MEI1380A/B split
  (one port, both cites), ColorIndex rides GC0CDA's include,
  CommitDispatch rides GF1DCB's, MenuOpen rides FS1C99's (the
  `push cs; call near` TU law); the four method tables (MenuEntry 32 ×
  far, PoseClass 7, ZUnit 6, Pose 14) ride as the stamp-view constants;
- `tests/core.rs`: a recording `CoreSys` mock (the src2_models
  convention — every extern pushes a canonical `name(args)` record and
  hands out its scripted FIFO) + 42 gates pinning the band's observable
  laws: the `ss:[0x10]` ladder on EVERY ctor/dtor arm (+1 all paths,
  −1-first, the alloc-fall-through bumps, the −4 new-arms, the Dup's
  NET −13, the Drain's movzx ADD, the DEAD [bp-0x16] `+4` across all
  twelve Z renders), the stamp pairs (tag/method-first, the kill-stamp
  re-writes), the list orders (the GA025C flag ladder 1,4,2,8, the
  Append-All count-re-read walk, the Drain pop-and-decrement, SetLabels
  in-order), the chained-expression forwardings (Z1's EntryQuery dx:ax
  → EntryInit10, Z2's TextListInit `this` → Z1's src, Z3's key-ctor +
  the &obj [bp-0x12] commoning, Build's w48-first read + newest-first
  unwind, Format's double-les + the ErrBox1/2 and ErrBox54/2 arms), the
  latch/commit machine (MenuMode's two independent ifs, PopupCommit's
  seven steps + the labels[2]/[3] gate, MenuOpen's DWORD bounds,
  FindSelect's near-call law, CommitDispatch's query-dec-and-cb,
  CommitForward's second-arg-only), the signed-div MenuId formula
  (3706 / the 0x8032 wrap arm), and the five-variant heap put/get
  shapes.
- the coverage table appended to `docs/SRC2-PORT.md` (Round 53 section,
  all 29 fns with the per-family law notes).
- lane repair (not my band, unblocked the workspace compile): the
  stalled roster lane's in-flight rename in `roster.rs` — `refresh_tail`
  had a duplicated header (unclosed delimiter) and a body referencing
  the seam it never took; landed one header with the `sys` seam
  parameter and the (dx:ax) `p` return the 0x1871 refresh law pins, and
  completed the half-applied call rename in `ord7_slot_free` (the
  0x1f2d frame-band walk rides the landed `ord7_frame_pos`, the same
  seg-1030 entry under the ord-7 table's spelling).

Gates (final stable single run, all lanes settled): `cargo test
--workspace --release` **744 passed / 0 failed / 29 ignored** (603
baseline + the command/form/roll/roster-models/core lanes' 141);
`cargo clippy --workspace --all-targets --release` **0 warnings**;
`cargo run -p hwh-logic --release --bin hwh-play --quiet --
demo.hhi --first-shot-check` → **P1 DISPATCH SELF-CHECK PASS**. My
band's own: `cargo test -p hwh-logic --test core` **42 passed / 0
failed**.

## 2026-11-07 round 54 — the wells mirror by the authored law; gates 603

**Landed (integration).** The pose wells' mirror now follows the cast DB's
authored flip law — mirrored ⇔ member facing ≠ the design's facing0
(ACTR w12; facing+facing0=3 on the ACTORS1 designs, 0/2 quartets on the
rest). The GUI's earlier `facing != 0` shortcut mirrored Lilly's pose-3
well, which the authors draw unmirrored (the owner's witness, gate-locked
in roster's corpus suite); the wells now agree with the picker art. The
rebuild key carries the resolved mirror bit alongside design+pose, so a
facing change repaints. The lanes' merged GUI wiring (script-pane typing,
the +57 band on the lit well, the op-4 facing setter that stops flips
dying on save) compiles as one story: `--nogui` prints the round-trip
gates (script-typing, flip 0↔1, pose-click) and exits green.

**Gates.** `cargo build --workspace --release`: 0 warnings.
`cargo test --workspace --release`: 603 passed / 0 failed / 29 ignored
(roster 18/0, src2_models 24/0, chrome_models 6/0 joined the corpus).
`cargo clippy --workspace --all-targets --release`: 0 warnings.
`--nogui`: all gates PASS. `hwh-play demo.hhi --first-shot-check`: PASS.

**Next.** Wave 3 in flight (engine core band 0x10d0); the animation band's
producer (DH0000's 13 remaining members) and the picker screen's widget
geometry; wave-2 mock gates (SRC2-GATES-2).

## 2026-11-07 round 57 — the cast picker becomes the design art grid

**Landed (GUI integration, `hwh-editor-gui/src/app.rs` only).** A
character-slot click no longer stages the palette entry directly: it
opens THE DESIGN PICKER — the C's cast-screen look as an egui grid over
the chrome canvas (the Actions…-picker precedent). One cell per ACTR
design, CastDb order (Larry 1 … **Lilly 12** … Gus 11 … Ed 22 — the
ticket's "Lilly design 1" corrected against the DB census), 4 columns ×
6 rows of ~100px cells: the design's pose-0 stance icon at 2×
(`CelResolver::pose_thumb`, the +56 icon family, NEAREST-sampled) over
the ACTR name; the slot's current design carries the chrome's red
selection frame (RED_RGB — the +57 band's editor-side twin), the rest a
thin gray cell frame. A cell click stages through the CastBtn path
verbatim (`add_cast_member` + the voice lookup + `chrome_char_sel`) and
closes; the × closes without staging. The 22 stance icons resolve ONCE
on first open (`design_icons`, never rebuilt — the cast DB is immutable
at runtime, unlike the pose wells' re-resolution law); textures build
lazily in the UI pass with the sprite 0-law (index 0 = black ink, 255
transparent) through the realized palette. All 22 icons resolve
(50×48-49 each; probed before wiring).

New seam: `HWH_EDITOR_PICKER_PROBE=<slot>` opens the picker on the
first frame — the GUI smoke path for a click-free capture (`screencapture`
the popup; the `--nogui` gate cannot see egui widgets).

**Gates.** `cargo test -p hwh-editor-gui`: ok; `cargo clippy -p
hwh-editor-gui --all-targets --release`: 0 warnings; `--nogui`: OK (all
PASS lines). Workspace: `cargo test --workspace --release` **603 passed
/ 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets
--release`: **0 warnings**; `hwh-play demo.hhi --first-shot-check`:
**P1 DISPATCH SELF-CHECK PASS**. Visual: the probe frame
(`/tmp/pk.png`) shows the 4×6 grid — distinct stance art per cell, name
labels, red frame on the slot's design, no number cells.

**Next.** Wave 3 (0x10d0) + the animation band's producer still in
flight; the picker screen's widget geometry lane owns the palette-slot
art (the popup supersedes the 7-design reach limit it leaves behind).

## 2026-11-08 round 62 — the roster band gets its gates (SRC2-GATES-2)

**Landed (tests only, `crates/hwh-logic/tests/roster_models.rs`, 1390 ln).**
A recording `RosterSys` mock emitted mechanically from the trait signatures
(the round-52 recorder idiom, no new generator: one canonical
`name(args)` line per extern, the `out_*` knobs staging the C's far out-arg
AFTER the record so the log shows the argument the C passed, and one scripted
FIFO per method — a gate's FIFO IS the resource file it replays) plus 22
gates over round 50's `hwh-logic::roster`: the cast-MEMBER family (EC1354
fns 13-16, ED1814 fn17, EG1CA2 fn25, EB0B10 fn09) and the cast-LIST roster
(HH025C fns 03/04 + the fn27/28/29 cell trio, HI03CC fns 05/06, HO0978 fn14).

**Laws pinned (values, ORDER, counters — every gate cites its src2 module +
in-span offset).** CastNew: the 0x1367 `FarAlloc(0x64)` → 0x1388 `CastCount`
→ 0x139f `CastInit(this, 0x11, n)` ladder, the 0x13c4/0x13d6 inits, the 0x13ec
NAME adopt, the 0x1413 space-skip (the byte at COUNT−1 read through the slot-4
vcall gates it; the count−1 WRAP on an empty list appends), the 0x1491 LINE
adopt, THE CLAMP as `> 0x1e` with `DynListPurge` re-deriving the count, +0x41
= 0, and `gInstCount += 1` LAST on ALL paths (0x014ed) — with the packed-LONG
view asserted alongside (the ctor prices 4: three `TextListInit` + the +1).
CastFree: the decrement BEFORE the null test, `DynListDtor(+0x54)` then
`(+0x44)`, `CastDrop(p, 0)` (0, not `flag`), the bit-1 free. CastDup: the
slot arm IS the source (no ctor, no refund) vs the new-expression arm's
ctor-then-`−0x15` refund (0x01613 → 0x01628, order is the law; the cell nets
+1 +1 −0x15). CastFieldSet: 0x01728 appends into the SOURCE's +0x44 before
0x01744 appends into `this`'s own list base, and Grow34's `len = Len1(h)`
(0x01467) re-derives the count so the ctor's phantom space byte is priced out.
CastTextLoad: NAME fetched first, THE LINE PUSHED FIRST into `RecFmt`
(0x01861), the drop→`tally += ObjDrop`→armed-delete pair per object, and the
0x1a05 error pair landing AFTER both release ladders on the `fh == −1` arm.
CastImport: the two DGROUP templates move A-then-B (0x01d3d..0x01d5c) before
the 0x01d84 `ScanFields(rec+8, ds:0x1e52, …)`, `nf != 3` → the 0x19d1 pair and
the arms continue, the normalize-then-refetch law per arm. CacheLoad: the
0xfa tag-run loop (0x0bff `RecFind(handle, pos + i)`), the 17-word `Rec34`
build in the target's scrambled store order (field 12 LAST), the flags==0 vs
else ctor split (the 0x36 ThingRef arm's IN-ARM −0xb at 0x0f20 vs the 0x26
Scene arm's −7 at 0x0ed2), the flags ladder (1 = the 0x1e window fits with
`hi := pos + 0x1d`, 2 = `pos == hi`, 4 = untyped, 8 = the `RecIsEmpty`
return), the gCache dance, the scope-end dtors `l2` then `l1`, the return IS
`gCache`. The fn27/28/29 trio: `ListInit33` before the vt store,
`HAlloc1(n*16 + 4)`, `HInit1(…, 0x10, n, 0x215, ds:0x348)`, the 0x2285 assert
arm with its +1, the dtor's decrement-first + `HFree1(h, 6, 0x10, 0, 0x1d,
ds:0x235)` + the free OUTSIDE the null test, and THE CELL-STRIDE LAW (`count >
idx` asserts on all five in-range indices, the 6th reads no cell; cell =
`*(es:bx+8) + idx<<4`). The roster ctor/dtor: the five wells nested BETWEEN
the row list's clear and its init, the `di < 5` walk releasing each well by its
stride address, the four releases and the −2 net. ScriptIdGet/Put: kind 4 on
the [0x4f48] cell with the handle READ FIRST on both arms. CastDump: the
ds:0x2220 head, one row flush per row by the END law (`start + len − 1`), the
ds:0x2252 tail, the head/tail pair always flushing.

**GUI seam (no invented abstraction).** `hwh-editor-gui`'s pane seam is a
concrete `App` today, so the pane's laws stay pinned through the existing
`--nogui` round-trips and `hwh-editor::doc::write_facing_op`; this lane
added no GUI file. The roster's data-side contract for that pane
(`ScriptIdGet`/`ScriptIdPut`, kind 4 on `[0x4f48]`) is in the gate set above.

**Gates.** `cargo test -p hwh-logic --release --test roster_models`: **22
passed / 0 failed**; workspace `cargo test --workspace --release`,
`cargo clippy --workspace --all-targets --release` and
`hwh-play demo.hhi --first-shot-check` totals in the readout.

**Next.** Wave 3's engine band (0x10d0 + command 0x1188 + world/thing
0x1120/0x10f0/0x1180) gets the same recorder idiom; the roster lane's
remaining unwired pieces (`ord7_list_dtor`/`ord7_state_cmp`/`ord7_stub`, the
`PoseIcon` filmstrip helpers) ride with the animation band's producer.

## 2026-11-08 round 58 — src2 wave 3: the command band (0x1188) (CmdBand finish)

**Landed (`crates/hwh-logic/src/command.rs` 1322 ln +
`crates/hwh-logic/tests/command.rs` 997 ln; the module landed from the
crashed wave-3 CmdBand lane, this round compiled it, fixed it fn-for-fn
against the src2, and closed the band).** Band MAIN16 gid 0x1188 =
export ord 50 = THE WORLD-HANDLE / THE COMMAND FARM: `PP0334` (the
0x100-byte world ctor fn3 + dtor fn4, the field setters fn5/fn6, the
farm PROTOTYPE cmd7 fn7), `PQ0E6E` (fn8..fn39 — the 31 literal
per-fn handler bodies per the R2 cmpwin4 no-factoring law, the relays,
the flag/cs selects), `PO1D87` (the segment tail fn40..fn44 + THE
MEGA-RELAY, and the RUN [0x2356,0x23a8) 82 B fx29 dispatch residue =
41 entry words = ordinals 4..44 — ported verbatim as
`command::DISPATCH`, offsets as law). Seam: the `CommandSys` trait =
the C's extern table (seg4/10/12/16/17/29/37/40/42/47/48/49/51/54/55 +
the [0x4f0c] APIV slots 0x324/0x328/0x338); `World` = the flat 0x100
word store so `this->[si*2+0x34]` and the `(char far *)this + off`
arithmetic land verbatim (u16 wrap is behavior); LONG args ride the
far-call cell as WORD halves (the owner-shapes class-4 law, fn18).

**Fixes this round (fn-for-fn, each cites the C).** `DISPATCH_RUN_SIZE`
0x82 → 0x52 (PO1D87 "RUN [0x2356,0x23a8) 82 B": 0x23a8−0x2356 = 0x52
= 41 words); the mock's `apiv_s324/s328/s338` arms logged the scripted
FIFO value instead of the ARGUMENT the C passed (the fn20/fn9 gates
pin v = `obj+0x15` / `r+0x15` riding the slot call); the tests'
FARMCELL stride literal 0x1032 → 0x32 (the C's 16-bit far-offset
arithmetic: 0xffff·2+0x34 = 0x10032 wraps the offset to 0x0032); the
cmd16 head/tail gate's cell law (FARMCHK zeroes the cell, so the
summed `+= ax` rides start at 0: 0+0x8000+0x8000 wraps to 0 and THE
FARMTAIL ARM FIRES — the crashed lane's gate expected the pre-zero sum);
five malformed mock arms + three format-string/literal defects from the
crash.

**Coverage closed** — every fn in the three headers has a row (module +
coverage table, Round 58): fns 0-2 trio prologue (`TRIO_OFFSETS`), fn3
`ctor3`, fn4 `dtor4`, fn5/6 `set10`/`clear10`, fn7 `cmd7`, fn8..fn39
(`register8`…`cmd39`), census fn39 GAP row (offset unrendered), fn40
`reset34`/`reset40` twin pair, fn41/42 `rel35a`/`rel35b` +
`relay41`/`relay42` twins, fn43 header relay (`FN43_OFFSET`) rendered
by `fwd35`, fn44 `mega44`. Gap-noted rows: fn3's sub-ctor continuation
[0x0579,0x06c6), fn4's field sweep, fn43's body, census fn39 — all
header-pinned facts carried, [VERIFY] at every access.

**Gates.** `cargo test -p hwh-logic --test command`: **23 passed / 0
failed** (verified on a scratch workspace while roster.rs settled;
workspace totals in the readout). The recording-mock idiom (round-52
convention): every gate asserts the C's observable — the field value,
the CALL ORDER, the cell/counter arithmetic — never a re-render of the
C's text.

**Next.** The wave-3 remainder: world/thing 0x1120/0x10f0/0x1180;
`CommandSys`'s foreign arms land as the band lanes around them port
(the round-60 `roll` band already calls the same ord50 ladder).

## 2026-11-08 round 61 — DH0000 finishes: the animation band 16/16 (ticket 003)

`DH0000` (HH16 gid 0x1030 ord 7, 8219 B, md5 de90fd56) is fn-for-fn
complete: the band's **16 decomp FUN defs** all have ports, plus the
census-split spans they call. Evidence: the census walk (fndump7, 26
spans, 4 ARTIFACTS rows) + the EXE fixup table (ord7:51 rows — every
seam resolved) + the tail-run bytes (the BCC RTTI: the record's class
is **AttrListEl**, name string @0x1f6b, size word 0x59 in the
descriptor @0x1f7b). The record (`AnimRec`) now carries the FULL
89-byte layout: the +8/+0xc record chain, the +0x12/+0x16 arm-anchor
pair (fn 0ed2 reads it — its jne 0xef8 lives in the [0x0ef6,0x0f3e)
run), the +0x1d ARM-SIZE dword (byte-packed over w1c.hi..w20.lo —
`AnimRec::arm_size`/`set_arm_size`), +0x3c cell id, +0x40 slice,
+0x44/+0x4c tracks, the nine-word +0x50 tail (fn 0be4's memcpy), the
+0x58 dirty byte.

Landed in `roster.rs`: the producers (`ord7_anim_new` 0260 /
`ord7_anim_new_copy` 03cb / `ord7_anim_dup` 0557 /
`ord7_anim_new_cell` 064d — the ladder defaults, the class-1 cell
ctor), the record free (07b7 — the vt slot, tally −1 twice with the
base-list free), the chain pair (`ord7_insert_after` 084a /
`ord7_chain_unlink` 08a7), the frame band (094a — the class-1 id
release, the seg40:0x30b release-count-into-tally, the vtbl release),
the ARTIFACT fns (`ord7_arm_new` 0a34 — the offsets-table slicer;
`ord7_anim_split` 0be4 — the pos split with the arm re-anchor and the
+0x2d marker walks; `ord7_splice` 1378 — the 1356-B giant with the
right-carrier law @0x143e, the −1 sentinel, the fn-0f3e re-eval walk;
`ord7_range_extract` 1b58 — the −1 sentinel + the seg15:0xb49 id dup),
the position getter (0ed2 + its run tail — seg14:0x138a), the range
delete (18e8 — the `+0x32 &= 0xfeff` run-flag clear), the anchor map
(1df3), the track pair (1e95/1ee7), and the node-list family
(007a/00d0/0126/0177/0225). `RosterSys` gains twelve fixup-resolved
seams (ord7_arm_next/seek/resolve/pos/size/mark/marker/reset,
release_count, id_free2/id_free/id_dup) with DEFAULT bodies so the
siblings' mocks compile unchanged; `tests/roster.rs`'s Host scripts
them. The consumer law `animation_selected` is unchanged; the
**producer→consumer gate** is pinned by
`the_producer_feeds_animation_selected_on_the_same_bytes` (fn 0260
builds the bytes, the picker law reads them).

**Gates.** `cargo test -p hwh-logic --test roster`: **30 passed /
0 failed** (18 prior + 12 new ord7 gates). Workspace totals in the
readout.

**Next.** The band's callers (the MAIN16 pose picker that stages
+8 and the ord-13 export the coverage table named) are the natural
next wave; the consumption half of fn 0f3e (0x1121..0x1305) is
flagged [VERIFY] in the coverage row and rides `ord7_state_eval`.

## 2026-11-08 round 59 — src2 editor-form bands (0x1010-0x1038) (FormsFinish)

**Landed (`crates/hwh-logic/src/forms.rs` 1242 ln +
`crates/hwh-logic/tests/forms.rs` 1140 ln; the module landed from the
crashed forms lane, this round compiled it, fixed it fn-for-fn against
the src2, and closed the five gids).** One module, five HH16.EXE gids:
0x1010 (`DB0000` the GDI/DDEML import band + `PDP09C1` the popup-window
family, ord 3), 0x1018 (`DE0000` the DDEML band, ord 4), 0x1020
(`DF0000` the scene-effects band, ord 5), 0x1028 (`DG0000` the MMSYSTEM
band, ord 6), 0x1038 (`DI0000` the window/clipboard band + `SCN0035`
the scene-manager stem TU, ord 8) — **31 ported functions**, ONE
`FormsSys` seam for all five gids (the C's extern table: the
GDI/KERNEL/DDEML/MMSYSTEM imports, the class-1E `es:[bx]` far-access
idiom, the WIN87EM-loaded FPU probes), the five modules' EXE-DGROUP
cells in `FormsDgroup` (the DA0000 EXE-DGROUP law; SCN0035's block-2
proof owns the 16-B window-name cell at 0x11EA the DI0000 launchers
consume), the packed records as `Raw<N>` byte grids (the 0x24 popup
node, the 0x14 DDE node, the 0x34 DEVMODE, the 8-word wipe rects). The
band's crown jewel is **THE FPU TWEEN FN** (`ord3_fpu_tween`, fn
[0x285b,0x2a09) 430B fx38 — all 28 x87 instructions of the segment plus
30 of its 39 WIN87EM FP-patch sites): the x/y scale chains (`fild`
word-pair differences over `fild` dwords), the import-pair gate, the
four fild/fdiv/fadd-dword-[0xb19]/KERNEL-FP-lcall chains and the 9-push
BlockTransfer frame ride as the C's own arithmetic — the x87 real
semantics and the u16 wrap are behavior, the FP probe rides the seam.

**Fixes this round (fn-for-fn, each cites the C).** THE FPU TWEEN'S
GATE LITERAL: the import pair opens on `cmp word [bp+0xa], 0x22`
(0x28e5) = **34**, and `si` is preset 0xa (0x288b) and becomes 9 only
at 0x29ff — the tween gate's recorder line carried the word as hex. THE
PER-ARM SCALE LAW: NodeScale fires ONCE PER ARM (the target's call
sites 0x09e4/0x09fb), the tag-0x28 arm shifts `<< 2` (0x09ea `c1 e0
02`), the other arm `× 3` (the 0x0a01-0x0a08 `2ax+ax` chain — the
app-window2 ledger 2026-10-20 settles the census's ×5 label as a decode
error). THE OVERLAPPING FIELD GRID: the fixture's m2 rides the C's own
grid — +0x04 = 4 is BOTH the x-scale denominator and the y-scale
minuend, +0x08 = 8 the x numerator — so the real scales are 0.5 and
−0.25, the four chain results a/b/c/d are [4.0, −12.0, 6.0, −24.0] and
the frame's word-diffs ride the 9-push BlockTransfer ([bp-0x26..-0x20]).
THE PAIR-GUARD OVERLAP: the filter's mask-0x10 arm passes `p->+0x8` AND
`p->+0xa`, so the seeded node's key LONG at +0x0c rides INSIDE b
(b = key<<16): `a == 0` → guard FALSE, no import, the walk fails; a
live pair fires the DdeCallback lcall with the OVERLAPPING dwords. THE
SIGNED STEP GATE: the 0x358f `or si,si` is a WORD/i16 test, so 0xffff =
−1 ≤ 0 takes the 0xa default — the same march as step 0. THE REGISTER'S
TAIL is the FULL `Ord6Open(0)` ladder, so a COLD [0x11d8] arms the
KERNEL:116 device-id fetch BEFORE the probe/send pair. The recorder's
canonical form (plain WORDS decimal, far pairs and DGROUP cells hex) is
noted at the tween gate. Plus the lint pass to zero: `loop`→labeled
block (the filter's 0x12ca head test), `while`→`if` (the AL-gated
`je loop` renders ONE march step, both wipes), the `si` default late-init
in the clipboard sextet, seven doc-list continuations, and the C's
8-param tween fn's `too_many_arguments` allowance.

**Coverage closed** — 31 rows, every fn in the seven headers has a row
(`docs/SRC2-PORT.md` Round 59): gid 0x1010 `ord3_dib_pair`/
`ord3_transform` (+ its byte-identical twin 0x027d, ONE port, the SIB
law)/`ord3_fpu_tween`/`ord3_devmode` + `node_scale` 0x0a0d /
`popup_dispatch` 0x09c1; gid 0x1018 `ord4_flag_get` 0x06ff,
`ord4_dde_driver` 0x0717 (the 1016-B fx37 band), the 21-B stub ×9 /
35-B forwarder ×6 CLASSES as one port each, `ord4_inst_get`/`set`
0x0e30/0x0e48, `ord4_pair_guard` 0x11a4, THE DDE FILTER 0x11f7 (the
five-mask ladder), `ord4_transact` 0x15f9, `ord4_res_load` 0x1b5d; gid
0x1020 `ord5_state_get` 0x0000, the runner pair 0x01b0/0x020e (the
+0x9 variant), the +0x14 relay 0x2271, THE WIPE PAIR 0x3561/0x3b1f,
THE 13-CASE cs-JUMP-TABLE DISPATCHER 0x3c30 (the run [0x3d2f,0x3d49) =
the table); gid 0x1028 `ord6_open` 0x0000 (THE DEVICE-ID SINGLETON),
`ord6_register` 0x003d, the 5-case MCI dispatcher 0x006d, `ord6_notify`
0x00b9 (all 2 of the module's FUN defs); gid 0x1038 `ord8_ctor` 0x0000,
the launcher pair 0x0035/0x0066, `ord8_clip_open` 0x135f,
`ord8_gdi_alloc` 0x13ee, `ord8_flag_reset` 0x1484 + SCN0035's
`CELL_11EA_NAME` (no fn defs — the stem TU owns DGROUP block 2).
Gap-noted rows: DB0000's FPU-helper run [0x26ed,0x2817) (9 FP-patch
sites) + the unrendered spans; DE0000's head/mid/tail census bands
(19 FUN defs, 15 spans); DF0000's 11 case bodies (0x2a5d, 0x2acd THE
SEGMENT GIANT, 0x346c, 0x35d6, 0x364c, 0x373d, 0x382d, 0x391d, 0x3a0e,
0x3a96, 0x3ba7) + the 22 unrendered spans; DI0000's window band + THE
fx62 POINTER-TABLE RUN [0x0aa1,0x0bd9) — offsets, sizes and fx counts
carried, the phase level.

**Gates.** `cargo test -p hwh-logic --test forms`: **26 passed / 0
failed** (the src2_models recording-mock convention — every gate asserts
the C's observable, never a re-render of its text); verified on the
settled workspace. The tween's FPU arithmetic (scales + a/b/c/d + the
frame), the filter's mask ladder, the MCI opener's singleton ladder,
both wipe marches, the dispatcher arms, the launchers' 0xb count sandwich
and the clipboard sextet order all pin.

**Next.** The dispatcher's 11 case bodies (the 241B fx4 quartet
0x382d/0x391d/0x3a0e/0x3a96 + 0x2acd's giant) are the band's biggest
remaining phase; DE0000's head band (137B/322B/241B/278B) and DI0000's
window band ride behind it; the popup family's ELEVEN callers
(1010:0881/090b/0dfc/0ef8/0f84/114a/1202/148b/16c2/1920/19b5 — the
app-window2 band) are the consumer wave the `popup_dispatch` gate is
ready for.

## 2026-11-08 round 63 — the script-exec + textlist externs and the
## thing_vm/timeline bands get their gates (SRC2-GATES-4)

Four new gate suites over the wave-3 recorder idiom (`tests/core.rs`
MockCore convention — FIFO-per-method, canonical `name(args)` records,
the packed-LONG counter as ONE cell):

- `tests/script_exec_models.rs` (13): the `ScriptHost` recording mock
  over band 0x1130 — script_stop's `[0x4f0c]+0x400` dispatch
  (`h12, h14, 3, ds:0x2944`, ST025C 0x026d/0x028b), the ctor's
  Help6-then-stamps-then-tally order (0x02c0..0x02f7), the release
  decrement BEFORE the null check (0x031c/0x0322), cmd_exec's tail arms
  (e==0x63 / kind∉{1,2} fire nothing, SX0454 0x0472/0x0479), the e==3
  DONE arm's extern order (api_2d4 → ScriptStop → stop=1 →
  api_400(c,c,3,ds:0x294e) → api_2bc(1,1,0,ffff,ffff,cursor) →
  sel5 → the SIGNED jg → sel3, 0x0495..0x055d, 0x8000-polarity pinned),
  the e==4 gScriptIdx decrement-then-optimize (0x04d7..0x04ed), the e==5
  doneFlag routing (0x04b1/0x04ff), ScriptArm's ladder + gExpr
  `[[0x4f50]]->[0x6a]` threading + put4(0xc7, sym) + the set4 WORD wrap
  + the null-gExpr fault (SB0360 0x0374..0x0448), and ScriptOptimize's
  double step_use per item + finish5(5) + the UNCONDITIONAL final
  dispose + the bit-15 jl skip (SO05A8 0x05cc..0x06ae).
- `tests/textlist_models.rs` (9): the `Ord33Host`/`PropHost`/`PaneHost`
  recording mocks over bands 0x1108/0x1160 — TextListInit's +1 per
  construction on BOTH arms (JW0E42 0x0e93..0x0f2c), TextAlloc2/TextOf's
  +1 with the ord33 dup BEFORE the tick (KB12CC 0x1368, KD14FA
  0x1542/0x156e/0x1585), Grow34's `len = Len1(h)` re-derive + the
  EntryQuery companion (KC13E5 0x01405/0x01467/0x14e8), PropFree's −1
  first + `(LONG)(WORD)PushFree55` zero-extended add on the ONE packed
  cell (JA025C 0x0377/0x03d2), PropLoad's success-path −1 quirk with the
  full stitch order (JD05FE 0x069c..0x077e), and ClipPaste45's arms —
  A (0x3a19 → +1/−4/+1 = −2 net, ARM C's single-tail insert), B
  (CF_TEXT CR-strip keeps 0x0d skips 0x0a, NX133D 0x14df..0x1529), the
  null-si epilogue with the tally untouched (0x1446 → 0x185f).
- `tests/thing_vm_models.rs` (14): the pure-decode band (pilot evidence,
  not a src2 C render) — every op of the corrected 11-op table in
  JUMP-TABLE order with the full appender field split (op-4's
  A/B.lo/B.hi/C/D/E at rec+1/+5/+7/+9/0xb/0xc), op 9 = the error arm,
  off-table ops → Invalid (`1020:1944`), the ApiSlots speed law
  (DEFAULT_SPEED_TICKS = 6, `10a0:10a0`), and the ACTN runner's 5-way
  frame-op table order (`1178:0564`).
- `tests/timeline_models.rs` (5): the golden tick constants as observed
  values (TICKS_PER_SECOND=30, TITLE_HOLD=60, WALK_LEAD=60, EXIT_GAP=45,
  DEAD_AIR=60, BEAT_SETTLE=50, EPSILON=15, ACTION_WORD=5,
  RESTAGE_DRAIN=15 — readout 000/002 + main16_raw.c cites), the op-1
  inline fire law's word counter + span clamp + wrap polarity
  (`action_fire_tick`), and the cursor pump's never-rewind wrap law.

`world_models.rs` does NOT exist: `hwh_logic::world` has not landed
(the `Obj::World` slot still rides `command.rs`).

Workspace at landing (three consecutive clean captures): **788 passed /
0 failed / 0 ignored** across 92 suites; `cargo clippy --workspace
--all-targets --release` 0 warnings; `hwh-play demo.hhi
--first-shot-check` → P1 DISPATCH SELF-CHECK PASS.

## 2026-11-08 round 64 — fn 0f3e grows the consume half (SRC2-ANIM-2)

`roster::ord7_state_eval` is now the FULL fn-0f3e (compare + consume),
fn-for-fn decode-cited; the three [VERIFY]s the DH0000 finish flagged are
resolved/re-flagged. Evidence base: the linear decode of fn 0f3e's
967 B (fndump7 -v, the 20 long-jccs) + the gid-0x1068 arm band decoded
this round (FUN_1068_0000 ctor, 0x0b6d/0x0bad/0x0bf7+run walkers,
FUN_1068_0c92, FUN_1068_138a, FUN_1068_141c, FUN_1068_14ba+run,
FUN_1140_030b) + the ord7 fixup table re-read (the three 14:0xbf7 sites
in the consume at 0x11b9/0x11ef/0x1220, memcpy 0x127a, seg40:0x30b at
0x12bc).

- **THE ARM-OBJECT LAW (gid 0x1068, offsets as law)**: +0x08 far link
  (the +8 chain the seek walks to its tail), +0x10/+0x12 and +0x14/+0x16
  far links (resolve/pos walk + sibling advance), the +0x18 flag byte,
  +0x1d SIZE dword (the ctor FUN_1068_0000 zeroes +0x2d/+0x3d at
  0x00bb/0x00d3), +0x2d MARKER far ptr, +0x3d run byte. The four seams'
  real ABIs pinned in the `RosterSys` docs: seg14:0xb6d = ONE far arg,
  walk +8 to the tail; seg14:0x14ba = (cell, pos dword, out far ptr,
  flag byte) — walks the +0x14 ring by +0x1d sums while
  `sum + size < pos` (signed jl), `*out = pos − acc`, recurses;
  seg14:0xbf7 = the +8-descent/+0x10-descent/+0x14-sibling walk with the
  +0x18 counter; seg14:0x138a = the recursive +0x1d ring sum;
  seg40:0x30b = `p = *(far*)(rec + flag)` (flag = a WORD offset), the
  count = `word[far_ptr_at(p−8) + 0x1a]`. (The round-61 "MAIN16" label
  was a misnomer — the family is HH16.EXE's own ordinal 14, gid 0x1068;
  HH16's modrefs don't even list MAIN16.)
- **`ord7_state_eval(sys, recs, nodes, rec)`** renders the whole law:
  the null-bound gate; the +0x40 gate (the ladder is SKIPPED for a
  slice-0 record over a class-1 bound — 0x0f7f `jne 0x1121`; the 0x0f74
  arm is dead behind the 0x0f5b exit); the class-1 exits (0x0f97/0x0fa7);
  the seventeen-word ladder; then the CONSUME — the anchor match clears
  +0x58 (and the arm's +0x3d at a zero +0x16), the nonzero-+0x16
  pre-advance re-prices avail (`−= cur->+0x1d − bound->+0x16`), the
  stamping walk marks +0x2d while `avail > 0` (signed jg; mark-then-
  subtract, the C walks into 0:0 and the port stops — the fn-0be4
  convention), the exact-boundary zero-size tail (0x122d), the ladder
  adoption (st->+0x40 == 0 → the 0x22-byte memcpy, ord1:0x480f), the
  +0x40 accumulate, the fn-08a7 unlink (0x129e, the cs-near call), the
  release block (seg40:0x30b joins ss:[0x10], the slot-0 vcall
  `(bound, 3)`, EH 14 → 6), `mov al,1`. Same call sites: fn 1378's
  re-eval walk (0x1878) — now consuming before the break — and fn
  18e8's found re-eval (0x1ae4). `animation_selected` keeps the picker's
  compare law untouched.
- **BYTE-LAW FIX**: +0x32 IS the seventeenth compare — the last
  `jne 0x1307` at 0x111d (the 20 long-jccs = 3 gate jccs + 17 compares).
  The round-61 phase render (and the old gate) had 0x32 "never compared";
  `ord7_seventeen_eq` (the shared ladder helper, the C's compare order)
  now ends `&& w32 == w32`, and the compare gate asserts the w32
  mismatch exits 0 (decode-cited).
- **THE [VERIFY] LEDGER**: (1) the consumption half — RESOLVED (ported);
  (2) the vt slot-0 release — CARRIED with the sharpened cite: the slot-0
  fixup target 0x1f7b sits INSIDE the RTTI descriptor run (the AttrListEl
  name string at 0x1f6b, descriptor data — NOT a FUN), a loader-supplied
  binding the static bytes cannot name; (3) fn 1378's `right = rec->+8`
  at 0x14b6 — CARRIED, cite sharpened: the bytes read the ARG rec
  unambiguously, reached at ANY exact-boundary walk exit (not only the
  never-advanced case), the C's intent unnameable.
- Gates: `tests/roster.rs` +4 (the skip-gate consume with the arm-stamp
  order, the ladder ride, the accumulate, the unlink splice and the
  release block; the compare route with the zero-size tail; the four
  exit-0 laws leaving the heap untouched; the producer→consumer
  round-trip on fn-0260/fn-064d/fn-081d bytes), and the splice gate
  rewritten to the consume era (rec 9 = 5 + the adopted 4, the unlink
  splice onto the carrier, the ONE release_count + ONE far_free, the
  −1 tally). `cargo test -p hwh-logic --test roster` 34/0.
- Docs: the SRC2-PORT.md fn-0f3e row rewritten (the consumption half no
  longer "beyond the src2 C's render"), rows 110/118's [VERIFY] cites
  sharpened; readout `docs/readouts/SRC2-ANIM-2.md`.

## 2026-11-08 round 70 — the GUI-side pane seams get their gates (SRC2-GATES-5)

**Landed (tests only, `crates/hwh-logic/tests/pane_models.rs`, 18 gates).**
Wave 4: the un-gated GUI-side seams are the ord45 text-list pane family the
editor drives — NT025C fns 3-9 (`ReleaseAll45`/`ShowHide45`, the pair-gate
quad `PairSet45`/`PairClear45`/`PairApply45`/`Gate45`, `Sync45`) and NU05A9
fns 10-18 (`DispId45`'s triple-query + cs-jump table, `Relink45`'s
five-refetch copy law, `Reload45`, and the six ord12 forwarders) — over the
full-`PaneHost` recorder (`MockPane` copied from `tests/textlist_models.rs`,
the round-62 idiom). `world_models.rs` does NOT exist as a separate suite:
`hwh_logic::world` landed in round 66 WITH its own 39-gate recording
`WorldSys` suite (`tests/world.rs`), so the ticket's conditional resolves to
"already gated".

**Laws pinned (values, ORDER — every gate cites its src2 module + in-span
offset).** ReleaseAll45 (NT025C 0x1160:0x025c fn3): one Ord24Get(+0x18, si) +
TextRelease33 per item, the 0x029c movsx SIGN-extended bound (negative count
→ no walk, the +0x48/+0x4c zeroing still lands). ShowHide45 (fn4 0x02ca):
flag byte gates the release arm; the pinned double +0x91 write
(0x02f1/0x030c); Ord44Relink LAST. PairSet45 (fn5 0x0324): the double gate
(slot->[0] != d1 66-cmp && !+0x9), the arm ladder d0/d4/chg → Gate45 →
+0x9 = 1 LAST, and any blocked gate records nothing. PairClear45 (fn6
0x0389): !armed && d0 != 0 → zero d0/d4 + chg = 1, NO externs. PairApply45
(fn7 0x03d1): chg gates everything — Ord44Bind with the off:seg split
(+2 = bits 16..31 of slot->[0]), slot->[0] == 0 → Gate45((LONG)(int)si)
(the 0x12 sentinel −2 observed), Ord24Get(+0x8, di) + Sync45, then BOTH
slot bytes cleared LAST; a quiet slot records nothing. Gate45 (fn8 0x047c):
the 0x0497 SIGNED jge early return (a non-negative gate never moves, even
for 0x12), the 0x04af sentinel −2, the 0x04cf downward-only min. Sync45
(fn9 0x0536): Find5 hit → 1 with no Add5; miss → Add5 + 0. DispId45
(NU05A9 fn10 0x05a9): di == 3 → exactly three Ord42Query calls with ids
3/0xf/0x10 (0x05ff/0x0621/0x0643); other di → ONE query; bx = di − 2 WORD
wrap, bx > 0x11 (ja UNSIGNED) → Assert29(0x2c3a) with no case body (di = 1
wraps to 0xffff; di = 0x14 → 0x12); the five rendered heads route
Ord12Call(0x0942/0x09b8/0x0b78/0x091f) / Ord35Call(0x1536, item, +0x48)
with item = Ord24Get(+0x8, si) INSIDE each case; an in-range unrendered bx
(0x11 via di = 0x13) queries but records nothing (the 13 DATA-table words).
Relink45 (fn11 0x080f): Find42(this, 0), then per item the FIVE slots
0x1536/0x15c4/0x1646/0x16c8/0x174a IN ORDER, then +0x30 != 0 → Reload45;
a negative count skips the walk but Find42 still fires. Reload45 (fn12
0x0961): +0x28 = the dword. The six forwarders (fns 13-18, 0x0982..0x0a58):
the exact slot offsets 0x0a2e/0x0ad1 (3-word), 0x0b27 (4-word, THE Ord12Put
slot), 0x1217 (3-word), 0x0b5b/0x0b78 (2-word twins = ord27@0x1da8).

**Gates at landing:** `tests/pane_models` 18/0; workspace
`cargo test --workspace --release`: **849 passed / 0 failed / 29 ignored**;
clippy `--workspace --all-targets --release` 0 warnings;
`hwh-play demo.hhi --first-shot-check` PASS (the P1 DISPATCH SELF-CHECK).
Not committed (the orchestrator integrates). Readout
`docs/readouts/SRC2-GATES-5.md`; next ticket `docs/tickets/SRC2-GATES-6.md`.

## 2026-11-08 round 69 — the gid-0x1030 importer census (SRC2-ANIM-3)

- **THE ORDINAL LAW CORRECTED**: the wave-2 GAP row's "ordinals 1-6,
  8-13 (12 members)" guess is retired with cite. HH16.EXE's NE entry
  table exports FOUR named ordinals — ord1 `WINNETSETUPDIALOGPROC` →
  seg2@0x0289, ord2 `SDLOGWINPROC` → seg34@0x0c02, ord3/4 mangled C++
  → seg35@0x0c19/0x013f (entry-table bytes at NE+0x5bb, 28 B: `04ff
  01cd3f 028902 01cd3f 220c02 01cd3f 23190c 01cd3f 233f01 0000`;
  ordinals 5+ the UNUSED bundle; resident-name walk NE+0x26). NONE of
  the four targets seg 7 — the band's "exports" in the census sense
  are its INBOUND far fixups, enumerated by the fixup-table method
  (census7 `fix_targets`) over all 43 segments.
- **THE IMPORTERS**: 152 inbound sites — self 51, seg13 (0x1060, the
  scene/act band) 39, seg14 (0x1068, the arm band) 36, seg15 (0x1070)
  13, seg19 (0x1090) 10, seg31 (0x10f0, world/stage-prop) 3. The GAP
  row's guessed importer range 1-6/8-13 contains exactly ONE true
  importer (13); 14/15/19/31 sit outside it; 1-6 and 8-12 import ZERO.
- **THE SURFACE**: external fn entries 23 offsets / 95 sites — heaviest
  `anim_pos_get` 0x0ed2 ×21 (seg13 ×7 + seg14 ×11 + seg15 ×3); single
  callers state_eval (seg13@0x208c), splice (seg14@0x31d3),
  range_delete (seg14@0x4e39); the stub ×7 rides seg13. Plus 6 DATA
  sites (0x1f64 ×2, 0x1f7b the AttrListEl RTTI descriptor ×3, 0x1fd9
  ×1). Internal-only spans: anim_dup 0x0557, insert_after 0x084a,
  chain_unlink 0x08a7.
- **ROUTING**: no NEW FUN defs — the band was already 26/26 classified
  (round 61), every def rides a coverage row. The census is pinned by
  the new gate `the_ord7_importer_census_is_pinned` (decode-cited
  constants; the roster header docs carry the full census block).
  Gates: `cargo test -p hwh-logic --test roster` **35/0** (34 + the
  census gate), clippy 0 on the touched files.
- Docs: the SRC2-PORT.md census row inserted after the stub row;
  readout `docs/readouts/SRC2-ANIM-3.md`; next ticket
  `docs/tickets/SRC2-ANIM-4.md`.

## 2026-11-08 round 67 — the DynArray family + the event band (src2 0x1118 + 0x1140 + 0x1148)

- **LANDED**: `hwh-logic::dynarray` (dynarray.rs, ~1300 ln) — all 14
  modules of the three gids ported fn-for-fn from the P1-roll-6 C
  renders: 0x1118 ord 36 (KZ0000 list core, LB0279 object module,
  LC04C2 CHK farm, LD0536 resource), 0x1140 ord 41 (the FOUR DynArray
  instantiations A-D + HH16 seg-41's six GSP4DEE slot shims), 0x1148
  ord 42 (MB02F8 scanner, MC0F0F register, MD133E fields, NZ1796 tail,
  ZZ0048 MenuEntryInit trio). Module name = the C's own census
  vocabulary (LX0000 "DynArray family instantiation"; one 0x10
  `{tag, vt, count, items, cap}` header runs the whole family).
- **Seam**: `DynSys` — one trait, every method citing its seg:fn (seg1
  heap, seg5/24 list ops, seg22 rsrc ops, the [0x4f0c] 0xac/0xb0/0xb4
  APIVTBL slots, the foreign far-field read/write seams, the event
  band's seg2/44/51/55/29 faces, the seg34 menu family). Additive
  `actor::Obj::List10`/`Rsrc12` variants + typed `Heap` accessors;
  grids `ListObj` (0x10) / `RsrcObj` (0x12, +0xa = the handle-high
  word) / `Dg1140` (the six 0x4dee..0x4df8 slots); the shared
  `textlist::Tally`.
- **THE LAWS**: the dtor's −1-first + free-outside-the-null-gate; the
  assign's same-cell skip / LONG cap gate / `(WORD)(cap-word)*4`
  realloc / `(WORD)(i*2)` WORD-pair copy; ObjNew's BOTH-PATHS init +
  quiet exhaustion; the rsrc reload's apiSetB0(key = [+0xc] dword,
  arg = [+0xa] the handle-high word) and SetRes's old-query rebind;
  the GSP4DEE shims are set-and-return-OLD (the census half-read
  corrected) with 0x4df6's never-zero clamp riding the PRE-clamp old;
  the ZZ trio's arg-order variance (node-targeted query/init/release,
  unread src, the double release); the register triple's literal
  siblings; NZ1796's twelve setter siblings BY REFERENCE
  (`SETTER_SPANS_1148`) + the two walk-artifact TRUE-end fixes
  (0x1b16→0x1db5, 0x2a4a→0x2a89).
- **Reconciled**: world.rs's `Rsrc*Ctor36`-family WorldSys methods are
  the round-66 extern model of the SAME seg36 fns (caller-convention
  args) — bodies now live here, no seam rewiring; core.rs's
  `menu_entry_init1` stays GA0048's own view, ZZ0048 ported separately
  (the ZW0048-sibling variance).
- Gates: `tests/dynarray.rs` 44 gates over the recording mock; workspace
  at landing `cargo test --workspace --release` **894 passed / 0 failed /
  29 ignored**, clippy `--workspace --all-targets --release` 0 warnings,
  `hwh-play demo.hhi --first-shot-check` PASS. Docs: SRC2-PORT.md
  round-67 coverage table + the three inventory "?" rows closed.
- Not committed (the orchestrator integrates).

## 2026-11-08 round 68 — the selector bands 0x1150 + 0x1168 + 0x1170 (SRC2-SELECT)

Band-home port of the scene-selection machinery (16 modules, 89 fns,
~2500 ln) as `hwh-logic::selector` (`selector.rs` + `tests/selector.rs`
62 gates): **0x1150** (NE0280/NF0611 — the handler dispatch: pick,
reload, open, the 146-B literal QUAD trio, set-two, chain, tag-put,
adopt, reset, the EH-block ctor), **0x1168** (OQ025C..OU0B5C — the
picker classes: the 0x894-class ctor/dtor/assign, the DGROUP-literal
picker + string builder, self-id/relay/ctor2, the trio-2, the 0xd1b
pair + setter + lookup twins), **0x1170** (OV025C..PE1BD5 — THE SCENE
OBJECT: the 0xea ctor with the geometry table, the dtor's two-channel
release walks, mute/resume, world-pair/scene-assign, the stop pair,
the sibling families + the scroll engine, the select engine + walkers
+ node builders, the hit formulas + hitwalk + world gate + toggle, the
grow pair + rect test + find). THE GROUP LAW: the 0x1170 selector
routes every pick through the 0x1150 dispatch — the C's own extern
table pins the aliases (`Ord43Route` = ord43:0x0611 = `ord43_set_two`,
`Ord43Go` = `ord43_chain`, `Ord43Go2` = `ord43_tag_put`,
`Ord43Ping2` = `ord43_adopt`, `Ord43Ping` = `ord43_new`) — and THE
SINGLETON [0x2c8c] is shared across all three bands (OV025C stores it,
OW061A clears it, PC13B5/PD1838/PE1BD5 walk it, NF0611 stamps its
+0x2c). Seam: `SelectorSys` (the C's per-TU extern table, one method
per rendered call with its seg:fn cite), `SelectorDgroup` (the
singleton, BUILD_TAG 0x2106, the script window, the world pair, the
DGROUP list head, the APIVTBL, the builders' literal tables), and four
byte-grained stores (`Rec43` [VERIFY 0x68], `Class894` 0x56, `Class1e`
0x1e, `Scene47` 0xea with the channel/geometry field map).
Cross-band reconciliation (one source, two views): this module's ports
are the same seg:fn sites world.rs imports (`f43_0362`, `op48_*`,
`fetch40_*`, the ord34 string quartet, `fetch24`/`ord24_ins`/
`ord24_find`, `ord7_*`) — carried under this band's render names, no
foreign Sys touched. Discovered laws pinned: the movzx release riders
render as differing literals but the extern comment pins `+= ax`; fn16
measure's Fit2 IS fn47 World47 (ord47:0x18b3 — the measure calls the
world GATE twice); fn36's bump loops bump ALL rows (the render's
si<6/si<7 over the header's 0..5/0..6 census); the scroll callbacks
are the band's own fn pointers (walker15/top = 0x154f/0x1876,
walker82/top2101 = 0x1d5a/0x2101).

Gates at landing: `tests/selector` 62/0; workspace
`cargo test --workspace --release` **956 passed / 0 failed / 29
ignored** (96 suites); clippy `--workspace --all-targets --release`
0 warnings; `hwh-play demo.hhi --first-shot-check` PASS. Docs:
SRC2-PORT.md round-68 coverage table (the 0x1168/0x1170 "?" rows
closed). Not committed (the orchestrator integrates).

## 2026-11-08 round 71 — `ord7_range_delete`'s acc readback retired (SRC2-ANIM-4)

The [VERIFY] on `ord7_range_delete`'s acc ("the caller's [bp+0xa] cell
the fn adds into — the caller's readback") is RETIRED with the decode of
the band's one range_delete import site: the seg14 (0x1068) caller fn
[0x4703,0x4e4e) at lcall 0x4e38 (fixup word 0x4e39). The bytes show acc
is a BY-VALUE dword arg, not a cell the caller owns:

- Callee (DH0000 fn [0x18e8,0x1af8)): both adds land in the callee's own
  arg stack cell — `66 01 46 0a` `add dword ptr [bp+0xa], eax` at
  0x1975 (the partial first arm) and 0x1a1a (the whole-arm loop). No
  deref anywhere: the running total dies at the `retf` (0x1af7).
- Caller (seg14 @0x4e38): pushes the seed by value —
  `66 ff 76 b4` `push dword ptr [bp-0x4c]` at 0x4e2e — the long the
  seg7 import at 0x4750 (`lcall` fixup 0x4750, arg = rec->+0x2d)
  returned into the [bp-0x4c]/[bp-0x4a] local pair; the args at the
  call are `(rec=[bp-0x48], acc=[bp-0x4c], start=[bp-0x44]-[bp-0x4c],
  len=[bp-0x50])`, and the far return is DISCARDED (`add sp, 0x10`
  at 0x4e3d, no store; epilogue reads [bp-0x2c] only). Neither
  [bp-0x4c] nor [bp-0x4a] is read after 0x4e38 — there is NO readback;
  the seed's only downstream use is the class-1 `seg15:0xa89` pair
  release inside the callee.
- Port cutover: `ord7_range_delete(..., acc: u32, ...)` — the seed now
  passes by value exactly like the bytes; the fn accumulates into its
  own local. The lone test caller
  (`the_range_delete_empties_arms_and_frees_cell_ids`) updated with the
  cite; its `assert_eq!(acc, 10)` readback assertion is retired (the
  bytes show no such readback exists).
- The vt slot-0 [VERIFY] stays OUT (loader-supplied binding, carried
  from ANIM-2, per the ticket's optional clause).

Gates: `cargo test -p hwh-logic --test roster` 35/0; workspace
`cargo test --workspace --release` **960 passed / 0 failed / 29
ignored**; `cargo clippy --workspace --all-targets --release`
0 warnings (the 0x1975 add carries a `let _ =` with the cite — the
store is dead on that path in the C too). `hwh-play demo.hhi --first-shot-check` PASS.
Not committed (the orchestrator integrates).

## 2026-11-08 round 72 — the thin suites deepened: the strict audio queue + the rider arms (SRC2-GATES-6)

Ticket `SRC2-GATES-6` offered deepen-or-close; took **deepen** (its
priority-1 option), scoped to laws the pilot evidence actually pins.

- `tests/timeline_models.rs` 5 → **9 gates** (+4, all over the REAL RF
  clock): THE STRICT AUDIO QUEUE (ticket 002's owner interjection) —
  parallel one-shots 1122+1123@3135 serialize back-to-back (cues at
  3135/3180, queue 3135..3219) while the VISUAL gate stays the max 3180,
  never the serialized sum 3219; the rider arms (readout 000 §1.4/§2) —
  mid/end-text one-shots 857+1111@4830 cost ZERO visually but still
  queue serialized at the first free tick; the surface riders
  8/12/13/14/17 are zero-cost AND enter no queue; the owner ruling
  2026-11-05 — an op-1 fires only after the REAL audio queue drains
  (`stamp_for_action` held at the queue end past the word-law position).
  The `thing_vm` ACTN runner half of the ticket's option resolves to
  "already gated": `run_stage_frame_table_order` pins all 5 frame-op
  slots PLUS the >4 error arm — no untested arm remains, and inventing
  deeper pins for slots the corpus never carries (Stop/ChildSpan beyond
  the decode) would violate the ticket's no-invented-laws rule.
- Gates at landing: `cargo test --workspace --release` **960 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
  0; `hwh-play demo.hhi --first-shot-check` PASS. Not committed (the
  orchestrator integrates).

## 2026-11-08 round 73 — the forms [VERIFY] sweep: the four surviving clusters retired with byte decodes (SRC2-FORMS-4)

Ticket `SRC2-FORMS-4` (accept round-65's closures, sweep the surviving
[VERIFY]s). The decode window opened: a full NE fixup-record parser
(`tmp/ne_fixups_full.py` + `tmp/forms_decode.py`, layout proven against
the census — seg3 359 ✓, seg5 274-all-internal ✓) over HH16.EXE segs
4/5/8; DI0000 and the neighbor gid 0x1040 are decomp-skipped, so these
are first renders.

- **fn 0x2a5d (case 0)** is a THIRD WIPE MARCH over DGROUP [0x0ffc]
  (chk(8); the w2 step with the 0xa default; words 1/3 moved apart;
  the paint pair; the bare paint's AL ends the march) — NOT the
  0x2271 relay. The dispatcher decode also resolved ALL 13 near-call
  targets + the 13-word cs table + the arg map (si=[bp+8]=w2,
  di=[bp+0xa]=m1) + the prelude 0x10b0 = chk(0) + near call 0xeb7
  (the tick-engine twin).
- **THE QUARTET** = THE EDGE-EXPAND WIPE: a 16-word DGROUP quad per
  arm (+0x20 per arm) into four interleaved stack rects, C's edge
  toward the arm's side (bottom→0x200 / top→0 / left→0 / right→0x1e0),
  TWO paint pairs ([0x62d2] and [0x6316]), B→A adopt. THE 241/240
  SPLIT IS THE ONE-BYTE GATE ENCODING (7-byte `81 /0` imm16 bound in
  0x364c/0x391d vs 6-byte `83 /7 0` zero compare in 0x373d/0x382d),
  NOT the literal payload.
- **THE fx62 RUN** = the 0x11c-record class's POINTER GRID (60
  relocated far fn ptrs: 26 DI band fns + 3 SIB twins + 33 of gid
  0x1040 + slot 0 → the run's own 68B descriptor tail; one NULL) +
  the tail ({0x011c,3}/0x26/{0x1077,3}/0x3c, the ASCII run, 2 stray
  far ptrs). CONSUMER byte-proven: fn 0x0352 = the 0x11c-record CTOR
  (FarAlloc(0x11c) via ord1:0x415e; init → gid-0x1040 fn 0; record
  +0 = 0x0aa9 literal, +2 = 0x0aa1 fixup — both INTO the grid; +0x118
  dword; the ss:[0x10] tally) and fn 0x03b8 = the +0x118 setter.
- **WINDOW-BAND FRAMES**: all 48 code spans walk clean start→`retf`
  at exact census ends (uniform `8c d0 90 45 55 8b ec 1e` prologue).
- Two neighboring markers retired WITH PORT FIXES: the wipes LOOP
  internally (the C render's one-step collapse superseded —
  `ord5_wipe_x`/`ord5_wipe_y` now loop until the gate exits or the
  paint's AL != 0), the dispatcher's wipe arms pass w2 as the step,
  and wipe_y pushes [bp-0x12] (words 4..8) FIRST (the byte order).
  Band site tables unchanged (the decode confirms their order).
- Gates at landing: `cargo test --workspace --release` **960 passed /
  0 failed / 29 ignored**; clippy 0 warnings; `hwh-play demo.hhi
  --first-shot-check` PASS. Not committed (the orchestrator
  integrates).

## 2026-11-08 round 74 — the ANIM/cast band's verification phase CLOSED (SRC2-ANIM-5)

Ticket `SRC2-ANIM-5` (optional): route further ANIM-band decode threads
or close the band's verification phase. Took CLOSE, backed by a fresh
byte probe rather than the round-71 assumption alone:

- Probe 1 (`tmp/anim5_probe.py`): capstone displacement scan over every
  CastRec-reaching fn — seg12 EC1354 CastNew/CastFree/CastDup/
  CastFieldSet/CastTextLoad/CastImport + seg21 CastInit(0x1884)/
  CastDrop(0x18fa)/CastBind(0x1962) — for ANY memory access with disp in
  the [VERIFY] head-cell ranges (+0x10..0x17 / +0x1c..0x3f / +0x40).
  Result: ONLY stack-arg displacements ([bp+0x10..0x26] pushes/compares,
  plain caller frames); ZERO record-field hits. The head cells have no
  static accessor in any of the band's fns.
- Probe 2: the vt chain the thunks dispatch through is RUNTIME-BOUND.
  Every Cast* entry point is `les bx,[0x6c64]; les bx,es:[bx]; lcall
  es:[bx+N]` over the ds:0x6c64 singleton; a byte-pattern scan of all 43
  segments for 0x6c64/0x6c66 operands found exactly ONE writer — seg21
  0x1542 `mov word ptr [0x6c64], ax` inside the binding fn [0x14ec,
  0x15b0), which FarAllocs 0x22 bytes, runs the ctor chain (fixups:
  seg1:0x41cb, seg21:0x14c8/0x14d6 thunks, seg10:0 ctor), stores the
  far pointer, and vcalls es:[bx+4]. The class bodies the slots reach
  are chosen at runtime — the bytes cannot name them, so the head-cell
  [VERIFY]s CLOSE as "no static accessor; loader-bound chain" (roster.rs
  doc cites updated, fields stay zero-filled Raw/u8) and the ANIMREC
  vt slot-0 [VERIFY] (ORD7_VT_REC, round-61 law) STAYS OUT on the same
  evidence class.
- The acc readback thread stays closed (round 71). No port changes, no
  test changes; the band's verification phase is CLOSED at 35 roster
  gates + the census gate.
- Gates at landing: `cargo test --workspace --release` **960 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
  0 warnings; `hwh-play demo.hhi --first-shot-check` PASS. Not
  committed (the orchestrator integrates).

## 2026-11-08 round 75 — gid 0x1040 DECODE-DRIVEN port: the fx62 grid's 33 fns (`hwh-logic::gridclass`)

The round-73 flagged scope decision taken: the neighbor segment gid
0x1040 (ord 9, file 0x18000, len 0x2e7f = 11903B — decomp-skipped, no
src2/app render) ported fn-for-fn from the HH16.EXE bytes. The decode
window (`tmp/gid1040_decode.py`) reuses the forms lane's proven NE
fixup parser + capstone CS_MODE_16 over seg 9. FINDINGS:

- The fx62 grid's 33 unique seg-9 targets ALL land on fn starts (the
  round-73 "33 fns" count confirmed; 8099B); every one opens with the
  uniform `8c d0 90 45 55 8b ec 1e` prologue and closes `1f 5d 4d cb`.
  The seg-9 fixup table resolves EVERY patched lcall (seg1 ChkN
  0x41cb, the CRT copies 0x480f/LMUL 0x395c, seg22 allocators
  0x054e/0x03dd, seg37 the huge-memory manager + KERNEL.113 __AHSHIFT
  ×7 — the repo-proven st5 import law, seg8 direct 0x0ea1/0x0f03 and
  the virtual-di rows).
- THE GRID ROW is the class vtable: row = the grid from cell 2
  (0x0aa9 — the ctor's +0 literal), 59 slots = 33 seg-9 fns + 26
  DI0000 fns, pinned cell-exact (`GRID_ROW_TARGETS`).
- THE CLASS decoded: the 0x11c record = a linked document list (+0x10
  link; +0x10c the 0x28 sub-record; +0x110 a flush CALLBACK called as
  es:[this+0x110] — a record FIELD, not the vtable; +0x114 the master
  handle flag); the sub holds a 0xe-byte-item array (list key dword /
  count BE word stored n-1 / entry-block handle / base) + a byte
  pool; entries are 0xc bytes (flags byte, 24-bit color with the
  0xffffff sentinel, handle dword). BIG-ENDIAN everywhere: the
  `(w&0xff)<<8 | (w>>8)` word and the 4-step dword swap idioms.
- HIGHLIGHTS: `ord9_open` (1424B — the descriptor read, the -0x27
  null-sub fallback with the 0x10000/0x10000/0xffff stamps + the
  0x0622 DGROUP ticket id, the (n+1)*0xe+2 array, per-item (n+1)*0xc
  blocks, the P+off/Q tail HUGE copies), `ord9_save` (1161B — the
  header + count + (n+1)*8 + item headers with the running file
  OFFSET + entries + pool streamed back, the BE size stamp, the
  staged-head write-back), `ord9_free_all`, `ord9_delete_entry` (627B
  — the 12-byte entry shift + 0xc shrink + the 0xe item shift + the L
  refresh + THE DIRTY 0x2000 stamp), `ord9_flush_entry` (638B — the
  color resolver call + the +0x110 callback pair + the BE length/data
  writes), the seek pair (0x24c7/0x26a0 — 0xff91), the push trio
  (0x2747/0x28a2/0x29bd) + `ord9_add` (0xff94) + `ord9_pos_in_item`.
- EIGHT fns own flow tails the forward walk files as gaps — the TRUE
  spans folded (0x0514/0x05e9/0x114e/0x1241/0x231a/0x23a8/0x2439/
  0x2c24; 0x2c24's exit lives in the segment tail via je 0x2d18).
  Classification: 33/33 grid fns PORTED; two [VERIFY-decode] markers
  carried with addresses (0x2693 the seek dx half = the unset [bp-4]
  frame slot; 0x2127 the delete idx sign direction); the +0x110
  callback semantics and import ordinals stay census [INFERENCE];
  the segment's 18 non-grid spans + the 0x2d22..0x2e7f data island
  gap-cited. `tmp/gid1040_decode.py` kept (cited by the round).
- Gates at landing: `cargo test --workspace --release` **983 passed /
  0 failed / 29 ignored** (was 960/0/29 — +23 gridclass gates); clippy
  `--workspace --all-targets --release` **0 warnings**; `hwh-play
  demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK). Not
  committed (the orchestrator integrates).

## 2026-11-08 round 76 — golden parity re-measure at HEAD: bioclass 8.5206 → 9.9539, three regression classes triaged (PARITY-BIOCLASS)

The re-measure ticket: the bioclass golden baseline
(`golden/baselines/bioclass.perframe.txt` + meta @ ab432d88, mean 8.5206)
re-struck against HEAD with the FROZEN wave-33 procedure and triaged.
Readout: `port/docs/readouts/PARITY-BIOCLASS.md`; head table +
`golden/baselines/bioclass.perframe.head.json` (baseline untouched).

- **The frozen chain lives only in git**: `port/tools/goldendiff` was
  rewritten for the 2 fps VM-manifest sessions (tick pairing, full-res crop,
  no 125×250 chain); the bioclass chain (sips bmp crop 16,48,1296,964 →
  455×640 → 125×250, BT.601 u8 luma cache, ±4 slide, `--start 396`) survives
  only at `recomp/tools/goldendiff` @ 2b0987ef (recomp/ deleted by c06d3131).
  Rebuilt that single-file tool verbatim as a standalone crate; golden side =
  `original-bioclass` frames (the crop rect is authored for its 1308×978
  geometry; `bioclass-vm-capture` is the 2 fps 1280×768 incident session and
  cannot take the frozen crop — readout §golden-side interpretation).
- **Render at HEAD** (`hwh-play --video`, 1 tick = 1 frame @ 30 tps): only
  `--lut` survives from the freeze render flags (`--fps/--bg/--font`
  internalized); `--video-end 1688` + prune to exactly 1689 files pins the
  frozen tool's n-clip onto the identical golden range 396..2084 (1689
  pairs). Pairing sanity: mode(golden_idx − port_idx) = 400 in both tables
  (freeze 1460/1689, head 1531/1689) — registration intact.
- **Cache pre-warm byte-verified**: 9 port + 5 golden cache entries deleted,
  recomputed cold by the frozen tool itself, output `cmp`-identical (×3 runs).
- **THE DELTAS**: head 9.9539 (worse 1179 rows / better 510). Span map:
  396-819 **+1.369** (title card held 0..391 + captions late);
  820-1220 **−0.378** and 1221-1392 −0.109 (BETTER — static-scene fidelity
  landed); 1393-1456 **+0.847** (golden speech window vs static port);
  1516-2084 **+3.458** (worst: port plays Gus entrance/restage ~300-580
  ticks early; worst rows Δ up to +5.03 at golden 2063-2084).
- **THREE TICKETS** (`port/docs/tickets/PARITY-*.md`, pixel+tick evidence):
  **PARITY-1** (High): freeze `--lut` bound paras to durations.json absolute
  golden ticks (`bind_para_segments`); HEAD `--lut` feeds only tts-dir
  injections → bioclass runs floored structural windows (PARA_WINDOWS is
  demo-only data). Captions/dialog/walk drift vs golden; Gus at port tick
  ~1500 vs golden ≥1780 (outside the compared window); port caption absent
  at tick 1503 where golden shows Susan's line. **PARITY-2** (High): op-9
  "Biology Class" title rendered ticks 0..391 (the sentinel law's
  "next line unit's arrival" inherits PARITY-1's unbound cadence); golden
  title band luma 76.9 flat through the entire capture (nothing observable ≥
  tick 0); freeze law held style×30 = 120 and left span A at the 8.6 floor.
  **PARITY-3** (Normal): golden mouths animate inside LUT windows (diff bbox
  x228-257 y310-323 during "So Susan"); port frames byte-static
  (f00995 vs f01005 zero-diff) — mouth tables exist only for injected paras
  since the sidecar doctrine.
- Tool notes: `--video` needs the output dir to pre-exist (post-walk
  create_dir_all); plain `sips -s format bmp` on indexed PNGs emits
  headerless bytes (the resample path is fine — measurement unaffected).
- Gates at landing: `cargo test --workspace --release` **983 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
  **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**
  (P1 DISPATCH SELF-CHECK). Not committed (the orchestrator integrates).

## 2026-11-08 round 77 — the residual-marker census: 450 swept, 31 retired with byte cites (RESIDUAL-SWEEP)

The residual-verification sweep ticket: census every `[VERIFY]`,
`[VERIFY-*]`, `[INFERENCE]` marker across `port/crates` (450 lines, 61
files), classify each (decodable / needs-VM-evidence / carried-by-
design), retire what the in-tree bytes decide. THREE finds, two of
them corrections to standing census laws:

- **MAIN16.DLL IS BACK IN-TREE**: `iso_extract/MAIN16.DLL` (57 segs,
  the full game ISO extraction) — the roll/selector/command bands'
  byte source, plus the complete Win3.1 runtime at
  `.vm/win31/Win/WINDOWS/SYSTEM/` (KRNL386/USER/GDI/MMSYSTEM/DDEML/
  COMMDLG/WIN87EM — every import's name table). New tool
  `tmp/import_names.py`: NE fixups are fixed 8-byte rows, tgtinfo
  at byte 1 (0x01 = import, 1-based modrefs, ordinal in the tail
  word; 0x05 = osfixup/__AHSHIFT patches) — **250 distinct named
  HH16 imports** pinned against the DLL export tables.
- **THE CENSUS IMPORT LABELS WERE MIS-MAPPED** (its modref list
  dropped WIN87EM): DG0000 is the TASK-MESSAGE band, not MCI —
  USER.118 RegisterWindowMessage / KERNEL.36 GetCurrentTask /
  USER.116 PostAppMessage (the registered-message notify path);
  DI0000's clipboard family named exactly (GetActiveWindow/
  OpenClipboard/GetClipboardData(CF_TEXT)/CloseClipboard/GlobalSize/
  EmptyClipboard/SetClipboardData/GlobalAlloc(0x42)/GlobalLock/
  GlobalUnlock, per-site fixup offsets); Ord8Launch/Ord8Counted's
  lcalls are INTERNAL (seg17:0x0619 ×3, gid 0x1080) and cx=0xb rides
  seg1:0x480f (the BCC CRT copy helper — 11 WORDS, not an item
  count); the "begin-paint sandwich" and "KERNEL:116/GDI:36" glosses
  are retired. `forms.rs` rewrote its import law + 17 sites.
- **THE STAGE-SINGLETON + WORLD-PAIR WRITERS PINNED** (full-DLL
  skip-decode scan): [0x2c8c]/[0x2c8e] has NO PV025C writer — seg47
  (gid 0x1170, the selector band) owns it (ctor store 0x03b6/0x03ba,
  dtor clear 0x074f; what `selector.rs` already ports); the PV025C
  fn36 header's "singleton stores" line was a decomp mis-summary.
  [0x4f50]/[0x4f52] writers = seg20 (gid 0x1098, unported)
  0x0901/0x0c5a/0x0e28 + five dword-zero clears; [0x4f4c]/[0x4f4e] =
  seg23 (gid 0x10b8) 0x0607/0x0836. `roll.rs`/`actor.rs`/
  `tests/roll.rs` carry the cites. MAIN16 seg50 fn36/fn37 byte
  entries pinned (0x1f0b/0x1fb0, 165 B spans confirmed, cells at
  0x1f32/0x1fa1/0x1fd7/0x2046) — `command.rs`'s two `[VERIFY
  offset]`s closed.
- **THE CENSUS TABLE** lives in `port/docs/SRC2-PORT.md` § "Residual
  markers — the round-77 census": 419 open rows classified —
  **152 DECODABLE-PENDING** (in-tree bytes can decide; enumerated for
  follow-up campaigns), **212 VM-CAPTURE** (SVTTS/SVTRAN capture or
  golden-session ground truth; parked with their lanes), **55
  CARRIED** (resolved-closed documentation, doc-grade-by-design hhi
  rows, dev-box `say` empirics, human-gloss labels). Every row has
  exactly one verdict.

- Gates at landing: `cargo test --workspace --release` **983 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets
  --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check`
  **PASS**. Not committed (the orchestrator integrates).

## 2026-11-08 round 78 — the golden LUT law restored: paras bind duration runs at absolute golden ticks (PARITY-1)

`--lut` binds paras to RUNS of durations.json segments at absolute golden
ticks — the freeze law (recomp play_hhi @ 2b0987ef `bind_para_segments` +
`sec_to_tick`), restored after the port's `--lut` had only ever bound by
EXACT single-segment identity (bfc717f3; bioclass's sentence-per-segment
transcription missed every para → 22-tick floors → Gus ~1100 ticks early).
Three pieces, each data-grounded:

- **The click offset** (`paras.rs::from_durations_json`): ticks =
  `round((s − playback_start_s) × 30)`. bioclass is the only session with
  `playback_start_s ≠ 0` (13.23); demo/005/jjfood/philned carry 0 — a
  no-op for the whole corpus (zero-delta gates hold by construction).
- **The run binding** (`paras.rs::RuntimeWindows::bind_run`): the freeze
  law verbatim — anchor = first unused segment whose normalized text
  prefixes the para, extend while following unused segments are contained;
  `used[]` per walk (walk-local, so GUI replays re-bind); sentinel marker
  rows (injection 60k / errata 55k) never anchor or extend. Resolution
  order: exact identity (demo/005/injections/errata — untouched, their
  tests pass unchanged) → run → baked demo table → floor.
- **The absolute-tick walk** (`dispatch.rs::walk_play_opt`): the line's
  window resolves BEFORE `begin_line` and a run-bound para advances the
  cursor to its window start (`advance_to` = wrap-max), so the arrival,
  speech open and inline stage ops anchor at the golden ticks. Exact-bound
  and floored paras keep the sequential-arrival law (their gates are
  pinned).

bioclass walk (`walk.tsv` in `port/target/gd-render-bioclass-parity1/`):
rows 1-4 now `0..824 / 968..1060 / 1122..1514 / 1536..1780` (was four
22-tick floors); arrivals 968/1122/1536 = the golden seg starts exactly;
the `"end": null` tail stays an OPEN row (no window invented); the
uncovered remainder floors from 1780. Gus's entrance line arrives **2317**
(HEAD 1207) — past the LUT's last bound window and past the entire
compared window (tick 1688 = golden idx 2084). Captions: tick 0/50 = seg 1
text, tick 1503 = seg 12 text (golden idx 1900's caption), the JSON gaps
bare; band bytes = the pages' own draws
(`tests/captions.rs::corpus_bioclass_paras_bind_golden_runs_over_the_click_anchored_lut`).

- Re-measure (frozen goldendiff @ 2b0987ef rebuilt standalone; 1689 pairs;
  `golden/baselines/bioclass.perframe.parity1.{txt,json}`): total
  **9.9539 → 9.2227** (freeze pin 8.5206); 1149 rows better / 540 worse.
  Span A (396-819) **10.0223 → 9.2342**; the Gus span (1516-2084)
  **11.6319 → 9.4179** (−2.21); So-Susan −0.37; 1457-1515 −0.77. The two
  caption-era spans that moved up (820-1220 +0.93, 1221-1392 +0.32) are
  the golden MARQUEE (the oracle's own notes: captions scroll; partial ink
  persists through the JSON's inter-segment gaps — pixel-probed at golden
  idx 940/tick 540: a flat band delta across gap rows), which the port's
  uniform paging does not draw and HEAD's misaligned grid papered over by
  accident — a caption-lane law, not the binding. The arrival-based
  variant (no cursor advance) measured 9.1324 mid-round; the shipped law
  is the frozen one (golden arrivals) per the ticket's fix direction.
- Readout: `port/docs/readouts/PARITY-1-TIMELINE-LUT.md`. Gates recorded
  in the round-79/80 entries' re-run (this lane's clippy loop warning
  fixed at `paras.rs::bind_run`; workspace gates re-run once after all
  PARITY lanes settle — the orchestrator integrates). Not committed.

## 2026-11-08 round 80 — the mouth law un-gated from the injection flow: LUT-bound/floored spoken paras animate (PARITY-3)

`dispatch.rs::arm_after_text_crossing` no longer early-returns without
tts-dir injections: injected paras keep the FINAL-window + per-phoneme
stream; LUT-bound and floored spoken paras arm the same uniform word-slot
mouth over `timeline.line_display_window()` and record their actual slices
into the `--mouth-table` evidence table (directions never arm; caption
pages stay injection-gated — the LUT page paths unchanged, zero-delta).
LUT-bound paras re-arm the identical arm the op-7 installed, so the demo's
golden-verified mouth law is byte-identical. Baseline reproduction: HEAD
f00995 vs f01005 + all 100 consecutive pairs in 960-1060 zero-diff; after:
floored window 428..450 has 11/22 changing pairs, 25 armed timelines in the
table; with a simulated bound LUT window (1365..1457) the mouth animates on
the 9-tick word-slot cadence, bbox x 125-138 y 121-130. Full probe lands
with PARITY-1's real window binding (bioclass paras are floored at HEAD;
re-measure after PARITY-1/2). Readout: `port/docs/readouts/PARITY-3-MOUTH.md`.

- Gates at landing: `cargo test --workspace --release` **983 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets --release`
  **0 warnings from PARITY-3** (one transient warning in
  `paras.rs:656` belongs to PARITY-1's in-flight edit); `hwh-play
  demo.hhi --first-shot-check` **PASS**. Not committed (the
  orchestrator integrates).

## 2026-11-08 round 79 — PARITY-2: the play-open poster title law (bioclass op-9 cleared pre-click)

The op-9 "Biology Class" title held 0..391 at HEAD (the "bed-gated
completion 391" window — the unbound line cadence, PARITY-1's dependency);
the golden capture shows NO title at any frame ≥ 386. Frame decode of
`original-bioclass/frames` (yellow-pixel count in the title text zone):
title visible g36..g385 (267-285 px — the theater's play-open wait, BEFORE
the click at playback_start_s 13.23 = frame 396.9), clears g385→g386
(282→168), never returns. The walk window IS playback (tick 0 = the
click), so the opening-line text-less op-9 is the PLAY-OPEN POSTER: it
arms already-expired (`until = draw tick`) and is never visible at tick
≥ 0. New `state.play_open_line` feed (line index 0); op-9 arm + LAW #1
docs updated. Untouched by corpus anchors: demo R3 opener title (text
after → stamp+60, golden f00002), title2 3180..3240, THE END persist,
op-8 v100 opener titles (jjfood f010: title VISIBLE during playback).
Executor pacing unchanged (walk row 0 still `title 0..391`).

- Re-measure (frozen goldendiff @ 2b0987ef rebuilt from git; 1689 pairs;
  combined with PARITY-1's landed LUT binding): total **9.9539 → 9.1324**;
  span A (396-819) **10.0223 → 9.2342** (g396 row 10.0995 → 9.1694).
  Residual over the freeze pin 8.6536 is PARITY-1 window timing + PARITY-3
  mouths (PARITY-3's mouth arm landed round 78; full probe owes the
  re-measure). Render verified: band luma + yellow count flat at ticks
  0..420, tick-0 frame shows the staged classroom with NO title.
- Gates: `cargo test --workspace --release` **983/0/29**;
  `demo.hhi --first-shot-check` **PASS**. Clippy: 2 warnings at
  dispatch.rs:752 + paras.rs:656 are PARITY-1's in-flight edits (round 76
  recorded 0 from this lane's surface); re-run owed after PARITY-1
  settles. Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/PARITY-2.md`; next:
  `port/docs/tickets/PARITY-2-NEXT.md`.

## 2026-11-08 round 81 — the caption marquee decoded: chop pagination + stream holds/clears restored (PARITY-REFREEZE)

The bioclass re-measure at HEAD (head2, frozen chain: goldendiff @
2b0987ef rebuilt + the frozen sips recipe) confirmed the settled three-fix
number **9.2227** byte-identical to parity1's table. The flagged "caption
marquee" decoded from the golden pixels as NO scroll: one page per
CHOPPED speech span (MAIN16 `FUN_1158_3c10`, 76-byte cap, tier order
\r/sentence/clause/word — seg 11's 113-byte line shows both pages
verbatim, golden flip 1308, instant swaps, no fade), HOLDING across a
bound run's transcription slack (golden idx 940: seg 5's text persists
through the 528..559 gap) and CLEARING at every caption-stream end
(para tails 826/1062/1516 and the op-13 beat at 1634 — all end+2,
band-bare pixel-probed). Fixed end-to-end:

- `speech.rs` restored (the freeze chopper verbatim, 14 tests) —
  `captions.rs` now pages by chop spans tiled byte-proportionally
  (round-half-up), the hold RESTRICTED to the walk's bound runs
  (`paras.rs::bind_run_rows` → `state.lut_runs`, recorded at the
  pre-begin resolve), tails clear at their row end, and an op-13 beat
  on a row boundary splits the stream (`dispatch.rs::beat_split_row`,
  the exact `para_texts` coordinates). Exact-bound paras (005/demo)
  record nothing — byte-identical (005's reverse-stored LUT never
  extended under the freeze law either). The uniform word split's
  wrong seg-11 pages (12-word split, flip 1269) are gone.
- Re-measure (`bioclass.perframe.refreeze.{txt,json}`): **9.2227 →
  9.1991** (freeze pin 8.5206); **231 rows better / 0 worse / 1458
  equal** vs head2 — the re-freeze law holds per row. The +0.68
  residual vs the pin is triaged non-caption (biofloor2's redraw floor
  T_A/T_C + PARITY-3's approximate visemes + Gus-span tail staging,
  golden 2063-2084 at +2.5/row the largest per-row residual). The pin
  itself carried stale gap text at the stream ends the port now clears
  (1457-1515 stays −0.95 FOR the pin).
- Readout: `port/docs/readouts/PARITY-REFREEZE.md` (full before/after
  table + the pixel probes + the decode). NOTE: the user committed the
  caption law mid-round in their own 01cb7a0a/035fbc5a commits.
- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed / 29 ignored** (987 + 14 chopper tests); clippy
  `--workspace --all-targets --release` **0 warnings**;
  `hwh-play demo.hhi --first-shot-check` **PASS**. Not committed by
  this lane (the user's commits carry the code).

## 2026-11-08 round 82 — the MarkersA census lane: 27 rows retired (25 with byte cites), 2 port fixes (SRC2-PORT round-82)

The round-77 census's DECODABLE-PENDING rows for
`actor.rs` (16) / `cel_resolution.rs` (6 retired + 2 re-classified to
VM-CAPTURE) / `hwh-editor-gui/app.rs` (3), decoded from the in-tree
bytes (`tmp/marker_decode.py` — the new gid:span disassembler with
resolved fixups over HH16.EXE + MAIN16.DLL, plus RF-map censuses of
iso_extract/*.RF):

- **The build-tag law**: ds:[0x2106] DGROUP-inits to 1; the only writer
  is WS0995's version gate (packed seg51:0x0f4b(0x27e) != 0xd776 → 0x2c
  @0x0d4e, else 0x3f @0x0d94) — `Machine::build_tag` stages 0x2c (the
  shipped branch). The world cells [0x4f50]/[0x4f52] BSS-init zero
  (round-77 writer law stands).
- **The scanner-family arg law** (seg1:0x2c65): the decomp's "extra word
  arg" rows are the base far ptr's HIGH HALVES; five far args exactly.
- **PORT FIX 1 — the KX1B5B row cells**: ScanRow parses the KEY WORD
  ([bp-0x48]; Find12 consumes it, not the status); the row record =
  FarAlloc(0xa) + five field scans (0x268f/0x2694/0x2699/0x269e/0x26a3);
  OrdPut([bp-0x22], find) + OrdPut([bp-0x12], rec) with the tail
  landing **+0x54 ← finds, +0x44 ← record pointers** — the port had the
  destinations swapped and passed `base` where the record pointer
  belongs. `Sys::scan_row` → `RowScan { w, status }`, new
  `Sys::scan_far`, `SZ_ROWREC` + the five LIT_FIELD fmt cells.
- **PORT FIX 2 — the census word**: BuildCast scans the WORD at +0x17
  (0x0ef6), so `CastRow.census` moved +0x16 → +0x17 (struct total 0x59
  exact).
- **PORT FIX 3 — Buf57**: PV025C fn20/fn22 allocate `push 0x57`
  (0x0c2c/0x0d76), not the decomp's New(0x54) gloss — `Buf54`/`SZ_BUF54`
  renamed/resized; the +0x54/+0x56 fields are in-bounds. FD07BA fn28
  returns the constant 2 (alloca(0) + `mov ax,2` @0x0bac) — ported as a
  fn, the Sys seam deleted. KV174A fn25's [bp-0x40] shunt = alloca(0xbc)
  residue (documented; port keeps 0).
- **The editor role law**: `profile_role` stages the play's `Char:` role
  id − 1 (round-42 pin; demo.hhi Gus 9/Gary 7/Larry 11 byte-checked;
  round-8 golden "slacker" preserved), falling back to the ACTR
  defaultRole word (words[7], round 43); the strip mini's role line
  follows the same law. The pose-well quartet fallback documented as the
  no-design placeholder (the 88 POSE rows cover every real design).
- **The RF partitions**: SCENES1/2/3 = exactly 110-293/350-523/530-663;
  ACTR runs 1-10/11-15/16-18/19-22; ACTN ids = design×100+n, n from 1
  (the 1-based arg law). Re-classified to VM-CAPTURE with reasons:
  cel_resolution:156 (the mood relay's entry+6 is a runtime-DB read, no
  RF source) and :367 (the Char→row matcher is not in the rendered
  decomp; tuple/name agree on all corpus chars).

Census counts: DECODABLE-PENDING 154 → **127**, VM-CAPTURE 203 → **205**,
total open 419 → **394**. Round-82 law section in
`port/docs/SRC2-PORT.md`. Remaining in this lane: scene.rs/tables.rs/
tests-scene.rs markers (5 rows) need their own RF/HH16 decode pass.
- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed / 29 ignored**; clippy **2 warnings, both in forms.rs**
  (MarkersB's lane, flagged to that peer — empty-line-after-doc 545,
  unused w6 940); `hwh-play demo.hhi --first-shot-check` **PASS**.

## 2026-11-08 round 83 — the markers campaign, first lane (MarkersB): 53 DECODABLE-PENDING rows retired, 9 port-vs-bytes bugs fixed (SRC2-FORMS/COMMAND/CORE/SELECTOR/WORLD)

The in-tree bytes decide the pending rows: HH16.EXE (43 segs) +
MAIN16.DLL NE fixup/import decode (`tmp/markersb_decode.py` —
per-segment fixup records + Borland prologue scan + DGROUP image
reads; API names via the in-tree Win3.1 export tables,
`tmp/import_names.py`).

- **THE FPU TWEEN CLUSTER** (forms.rs `ord3_fpu_tween`, 1010:0x285b):
  chains 3/4 are **a + rectWidth/xs + k** / **b + rectHeight/ys + k**
  (chain 3/4 fild the PRIOR chain's WORD then the rect dimension,
  faddp, fadd dword [0xb19]); chain 2 is **rect.top − obj.top**
  ([bp-8], not [bp-0xa]); the [bp-0xa..-4] quad = the **USER.79
  IntersectRect** destination (rect, obj, dims), gated by **USER.75
  IsRectEmpty**; the fdiv wire = `fdiv qword [bp-0x12]/[bp-0x1a]`
  (the fstp'd xs/ys); **[0xb19] = f32 0.5** (`00 00 00 3f`, MAIN16
  law: HH16 DGROUP seg 43 image) read via `f32::from_bits`; the four
  chain lcalls target **seg1:0x11dd INTERNAL** (the BCC FTOL:
  fnstcw/or 0xc/fldcw/fistp qword → dx:ax, the tween keeps ax — the
  "KERNEL-FP" gloss retired). The tail = **GDI.439 StretchDIBits**
  (fixup @0x29f4): the 16-word frame = hdc, the IntersectRect dst
  rect (l/t/w/h), the chain words as the src rect (a, word(m2+8)−d,
  c−a, d−b), box/m2 far pairs, iUsage 0, dwRop — `TweenFrame` →
  `StretchDibFrame`, fields byte-renamed. `ord3_fpu_tween` signature
  reordered to the C frame (w2@bp+6 first; m2 is a FAR ptr).
- **FORMS**: Devmode = the **PrintDlg** capsule (COMMDLG.20, fixup
  @0x2a6a): base [bp-0x36], hDevMode/hDevNames at +6/+8, flags +0xc,
  the RETURN = +0xa (hdc), explicit +0x10/+0x12/+0x14 zeros +
  **+0x16 = 0xfffe** (0x2a5f) — the port's ±2 aliasing question and
  the r[0]@12 map retire; the dib trio = **KERNEL.84 _llseek ×3**
  (save/measure/restore — "GDI:84" retired; GDI.84 = GetPolyFillMode);
  transform1 = **USER.32 GetWindowRect** only; transform2 = **USER.33
  GetClientRect** + two POINT splits + **USER.28 ClientToScreen** ×2;
  the pair-guard lcall = **seg1:0x153a far strcmp** (both exits
  `mov al,1`/`mov al,0` byte-pinned — `return !ax` exact); ord4
  transact = the helper arms 0x13a3/0x1406 (seg21:0x16cf/0x1745
  thunks + the [0x6c64] vtable wire, dispatch lcall = seg21:0x1873
  slot +0x50) — the "DDEML:80"/pair-guard-collapse rows retired;
  the MCI dispatcher TABLE (bytes 0x00af.. = `8d 00 ab 00 9b 00 a2 00
  a4 00`): **cases 1/3 are no-ops, 2/4 carry the seg23:0xc3b/0xd1a
  lcalls** — the port's case map was reversed (FIXED);
  ord8_clip_open returns the **seg22:0x3dd dx:ax pair** (not si) and
  ord8_gdi_alloc wires USER.60→137(ax)→139→141→138 with the
  seg1:0x156c far strcpy (the old clip_fetch/global_unlock folds
  fixed); the DdeNode NEXT field = (off,seg) via the 0x12c3 dword
  load; EngineNodeQuery = **chk(4)** (fixup @0x0a1b → seg1:0x41cb —
  the trait site removed); 0x0219's span rides the continuation law
  (the si!=0 arm jumps INTO 0x0251).
- **COMMAND (0x1188)**: ctor3 = **New(0xb4)** (not 0x100) + the stamp
  pair {[this+0]=0x2380, [this+2]=0x2378} (BOTH ctor and dtor stamp
  the identical pair) + the continuation decode (New 0xea/0xaf + the
  seg29/47/54:**0x25c** sub-ctor ladder — the "[0x579,0x6c6)
  unrendered" row closes); **dtor4's seven arms = null-guard →
  seg55:0x30b tally-free → movzx += ss:[0x10] → `push 3; lcall
  es:[bx]` (vtable slot-0 delete)** + the ss:[0x10] ENTRY dec — the
  ehRelease55 fold fixed; **fn5 set10 = the 7-slot vtable slot-8
  broadcast (seg48:0x1d29 head + `lcall es:[bx+0x20]` ×7 + the
  cmd7(this, 0) tail)** — the render's "ord48 swap field store" law
  retired; the o37 prototype ABI = SEVEN words (no far-return cell);
  the fn7 pair-cmp = dx:ax vs the (b,a) request; the DISPATCH offsets
  verified by the seg50 Borland-prologue scan (45 starts; every row
  lands exactly).
- **CORE (0x10d0) + WORLD (0x10f0) + SELECTOR (0x1150/0x1168/0x1170)**:
  the stack construct far pairs push **ss** (0x10d0:0x0070-class — no
  fixup); Pose26's ctor writes only +0/+2/+6/+8/+0x16 (+ the flag-
  gated DGROUP label appends); RefArrayRemoveAt (1020:0aa1) = the
  **ds:0x5648-headed unlink**, no index, no count store; the MAIN16
  DGROUP image proves ss:[0x10]/ds:[0x4f4c..54] load-time ZERO; the
  0x0903 +0x48 store is UNREACHABLE with r = 0 (the 0x08a7 je exits);
  ORD12CELL rows 3/4 cell words = **3df/3e0/3e1 + 3e2/3e3/3e4** (the
  port's zero rows FIXED); DGROUP 0x2cac = **0xffffffff ×6 + 0**
  (`LIT_2CAC_DGROUP` pinned); the World object = the ctor3 **0xb4**
  block (the farm's 0x40 words end at +0xb4); thingHelper8 =
  seg5:0x95b(cell, &ret).

**9 behavior fixes** (each with the byte cite + test updates):
StretchDibFrame + the chain math, the Devmode map + 0xfffe, the MCI
case map, the clip-open return/arg wires, the dtor4 arm shape, the
set10 broadcast, ctor3 New(0xb4) + stamps, ORD12CELL rows 3/4, the
transact helper arms. Trait surfaces updated where the wire changed
(`fpu_probe`/`stretch_dibits`/`tally_free55`/`vtable_delete`/
`o48_set_base`/`subobj_set_long`/`global_size`/`clip_empty`/
`far_strcpy`/`clip_text_guard`/`transact_result_arm`/
`transact_release_arm`; `engine_node_query`/`clip_fetch`/
`block_transfer`/`TweenFrame` retired).

**Census**: 53 rows move to the round-83 ledger — DECODABLE-PENDING
127 → **74**, total open → **341**. Remaining in the hwh-logic lane:
selector.rs 0x68-cb + find42 word + Grow50 callee-pops (4), roll.rs
(15), roster.rs (10), hwh-play.rs 1 — the census rows stay for the
follow-up campaign.

- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets
  --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check`
  **PASS**. Not committed (the orchestrator integrates).

## 2026-11-08 round 85 — the markers campaign, second lane (MarkersD): 11 DECODABLE-PENDING rows retired + 2 reclassified, 1 port-vs-bytes bug fixed, 4 stale census labels audited (SRC2-SELECTOR/ASSETS + the label audit)

The selector bands + the RF/loader pass + the census-label audit
(`tmp/markersd_decode.py`: NE entry tables, cross-seg fixup scans,
aligned seg disasm with import resolution; API names via
`tmp/import_names.py`).

- **SELECTOR (0x1150/0x1168/0x1170) — 4 rows retired**: the Rec43
  handler's ctor IS in-tree — **seg35:0x280** (KM0280 fn3 `SceneNew`,
  the 0x68 selection-scene class): the null arm news EXACTLY 0x68
  (`FarAlloc(0x68)` seg1:0x402a @0x2a4; the KO0850 @0x868 / KX1B5B
  @0x1b81 twins), zero-fills 0x12 words, stamps {0x21fa,sel}/
  {0x225a,sel} @+0/+2/+0x18/+0x1a, ListNews +0x44/+0x54 — cb 0x68
  pinned, the +0x64/+0x66 tail words inside it (`SZ_43REC` +
  `Rec43` headers). **OrdFind42's ABI decoded** (ord42:0x1db5, plain
  `retf`): `a` = the searched list (Extents 0x3be5 / Move3 0x3c46 run
  over it; [a+0x84] flag + [a+0x2c] fallback read UNCONDITIONALLY),
  `b` = an optional OUT pair ([bp+0xa] dword, *(b) = found-start when
  non-zero); ALL 15 sites push exactly (realptr, 0L) 8 bytes +
  `add sp,8` — the "single-arg form / frame word rides" row void.
  **BUG FIXED (port-vs-bytes)**: fn8/fn9's `ord_find42(FarPtr::NULL,
  h)` renders were inverted — the bytes pass (h, FarPtr::NULL) at
  seg47 0xaaf/0xbd4 (pushes @0xaa3/0xaa7/0xaaa and @0xbc8/0xbcb/
  0xbcf); renders + the tests/selector.rs `ord47_world_pair` pin
  corrected with the cite. **Grow52 callee-pops disproven**: fn48's
  grow site 0x197a pushes exactly the far `this` (`add sp,4` @0x1985),
  fn52 reads only [bp+6]/[bp+8], plain `retf` @0x1c35; fn51's wrapper
  push agrees — no extra n word exists.
- **RF/LOADER (hwh-assets) — 5 retired, 2 reclassified**: the RF
  loader (MAIN16 `10f0:0x4c1`) marshals ids only — `imul ax,si,0xa`
  @0x4f2/0x504 — it reads NO SCNE words, so the jungle-30 override is
  INERT to loading (origin gloss carried, art stays 150..153);
  scene.rs field2/tail[3] have NO decoded consumer (the SCNE tag has
  exactly 5 references in MAIN16, none in HH16; the only consumer
  path is the [0x4f0c] APIV link-time surface) → moved to VM-CAPTURE
  with their RF-DB data laws recorded (field2 5..16 per-file
  clusters; tail[1]=306 in 51/52 rows, tail[0]=17 in 44/52, tail[2]
  343..507, MAIN#9 all 0). **Spot axis law DATA-proven**: (w0,w1,
  w2,w3) = (left,top,right,bottom) — spot 1/4 are the left/right
  x-halves (x 7..257 / 257..500) over the full y band, spot 3/5 the
  top/bottom y-bands (y −20..10 / 510..660) over the full x span;
  degenerates 0/8/9 = zero-area points. MAIN "nowhere"'s **ambience 5
  = a dangling id**: MAIN.RF carries no `snd ` resources at all and
  the SCENES snd bands start at 1510 — the row is silent by the
  RF-DB census.
- **SVSet* params (tables.rs) — 2 rows retired**: HH16 binds SVTTS's
  SVSet* exports DYNAMICALLY (seg43 name table
  "SVSetRate@8/SVSetPitch@8/SVSetF0Perturb@8/SVSetF0Range@8/
  SVSetAVBias@8/SVSetVowelFactor@8/SVSetPersonality@8/
  SVSetVoicingMode@8/SVSetF0Style@8" + SVNarrate@20 — no glottal,
  gender, or AH/AF bias binds) into seg39 cells 0x8dc4..0x8e02; the
  apply fn **seg39:0x61d** wires obj+0x10→SetRate, +0x14→SetPitch,
  +0x1c→SetF0Perturb, +0x1e→SetF0Range, +0x20→SetAVBias, +0x22→
  SetVowelFactor, +0x26→SetPersonality, +0x28→SetVoicingMode, +0x2c→
  SetF0Style. The six VOX words map by range onto six of those nine
  fields: **w1 = rate %** (100..200), **w3 = pitch word** (70..300),
  **w4 = F0Range %** (80..250 — melodic castings 200..250), **w2 =
  AVBias signed** (−12 robotic … +3 large-male), **w0 = F0Perturb**
  (0..120 — quivering/TheFly 90..120), **w5 = vowel factor** (8..14
  even); the word→field order is range-corroborated, not byte-pinned
  (the copy rides the dynamic dispatch) — carried as a marked
  inference in the cite.
- **hwh-play.rs — 1 row moved to CARRIED**: the timeline string now
  cites the open lanes (paras.rs/captions.rs) instead of carrying its
  own [VERIFY]; it was a cross-reference, not an independent law.
- **THE LABEL AUDIT**: every MODULE.N dot-form gloss in SRC2-PORT.md +
  the crates resolves correctly against the in-tree Win3.1 export
  tables (26 distinct (module, ord) — zero mismatches). The
  colon-form sweep found 4 stale pre-round-73 coverage-table labels,
  FIXED in place: Ord4Transact's "DDEML:80 lcall @0x1621" →
  seg21:0x1873 INTERNAL (vtable slot +0x50 of the [0x6c64] singleton,
  fixup @0x1622); Ord8ClipOpen's "KERNEL:60 → :137 → :142 → :138 →
  :139" → USER.60/.137/.142/.138/.139; Ord8GdiAlloc's "GDI:15/
  GDI:18/:19" → KERNEL.15 GlobalAlloc / KERNEL.18/.19 GlobalLock/
  GlobalUnlock (+ its "KERNEL 60/137/139/141/138 clipboard tail" →
  USER.*); Ord8Counted's "BEGIN-PAINT SANDWICH" headline →
  seg17:0x0619 INTERNAL + the seg1:0x480f CRT copy (cx = the copy
  word count). The remaining colon-form occurrences are
  marked-retired historical quotes (verified accurate as history);
  the find42 coverage row's arg order updated per the decode above.
- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets
  --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check`
  **PASS** (rc 0). Not committed (the orchestrator integrates).

## 2026-11-08 round 84 — the markers campaign, roster+roll lane (MarkersC): 25 DECODABLE-PENDING rows closed (24 retired + 1 carried), 4 port-vs-bytes bugs fixed (SRC2-PORT round-84)

The in-tree bytes decide the pending rows: MAIN16.DLL NE
fixup/import/DGROUP decode (`tmp/marker_decode.py` +
`tmp/markersb_decode.py`; span-4 vs span-2 fixup classification is the
workhorse — a span-4 record patches a far-call operand, a span-2 record
patches an immediate), API names via the in-tree Win3.1 export tables.

- **THE SIZE LAWS** (four port bugs, tests re-pinned): PU fn3 allocs
  **0x19** (0x0274 `push 0x19`; the decomp's 0x416 gloss = the +0x00
  vt word @0x02a1, +2 twin loader-patched to ord52:0x040e), PV fn3
  allocs **0x1b** (the 0x9af gloss = the vt word), PV fn20 allocs
  **0x57** (the MarkersA `actor::SZ_BUF57` law re-decoded; the 0x54
  gloss read the +0x54 FIELD offset), PU fn19 allocs **0x2b** (the
  0x1187 gloss = the vt word). `roll.rs` consts renamed to the truth
  (`SZ_PU_BASE`/`SZ_PV_BASE`/`SZ_BUF57`/`SZ_PU_CELL`).
- **THE VT-STAMP LAW**: ord52:0x0c94/0x0c84/0x0c74/0x117f and
  ord53:0x09a7/0x0947/0x08d7/0x1cbb/0x1676 are NEVER far-called (the
  span-4 fixup census has zero hits) — the decomp's `Ord52Vt*`/
  `Ord53Vt*`/`Ord53Relay` "calls" are inline imm stores (PV fn20/fn21's
  "Ord53Relay x2" = the 0x167e/0x16da raw vt words with 0x1676 twin
  patches). Nine phantom `RollSys` imports removed with their mock
  impls; fn19/fn20 PU/PV render streams re-pinned (`tests/roll.rs`).
- **THE SHARED-CALLEE LAW**: cmp34 = ONE extern seg34:0x0f3c (21 seg53
  + 14 seg52 span-4 sites; mode-2 at PU fn19/fn20 and PV fn21);
  ord34_mid (0x11fd) and fn38's "0x1790 twin" are DISTINCT single-
  caller externs. THE CTOR ARTIFACT: the shared ctor HONORS a nonnull
  p (in-place init of the caller's object; `New` only on the null arm)
  and takes FIVE args; Ord51Clear is CONDITIONAL ([+0xc] != 0 → the
  far result → +0x10, else +0x10 = 3).
- **PW025C decoded**: fn30/fn31/fn32 = three New(1)-ctor sibling
  wrappers (cs-near helpers 0x0cff/0x0d1c/0x0cff — the "7-arg compose"
  was the callers' frames); fn24 THE GET is now BYTE-RENDERED — the
  single far forward `seg34:0x043f(this+0x72, *(arg2+8..0xc))` whose
  dx:ax is the return (the 0 sentinel retired; the "[0x0ccf,0x0d00)
  table run" is the next TU's CODE); the engine's real law (New(0xaf),
  six seg12:0x1c58 string members +0x18..+0x63 stride 0xf, five
  `[0x4f0c]`+0x34 msgsends with the 0x3be-0x3c2 tags, the 0x38-B
  message struct + two +0x138 vtable calls).
- **RTL8 confirmed by census**: fn32 THE THROW's ten ord1:0x14db calls
  @0x153a-0x186b + fn25/fn28 as imm patches @0x1522/0x1525; fn48's five
  @0x2895-0x299a; fn0 EhRegister's record FULLY decoded (the
  seg1:0x0113 call → +0xe; +0xc = the fn48-unwind loader patch; the
  ss:[0x14] CHAIN PUSH).
- **roster.rs**: the fmt literal `<< %hd %s %s >>` read INLINE at
  ds:0x1e42 (MAIN16 DGROUP seg 57; the "DGROUP ord 8" guess named the
  wrong band); the polymorphic-twin law CLOSED (vt tables fully named:
  slot +0 = the class descriptor — 0x1fc1→0x1f7b "AttrListEl *",
  0x1fcd→0x1fd9; slot +8 = the function — 0x1fc9→seg7:0x7b7, 0x1fd5→
  seg7:0xd0; the port's direct dispatch IS the byte law); CastList
  +0x04..0x14 = the base-0x17 sub-object (ctor seg19:0x1518); RowRec
  +4/+8 byte-pinned (CastDump 0x09cb/0x09d3), +0x00 unobserved;
  ThingRefObj ADOPTS the source lists' [+8..+0xc] pointers (ctor
  seg26:0x025c → seg34:0x10a6); the space-skip = the DWORD count−1
  through the list's vtable slot +4 (fetch lands before the buffer on
  empty); CastCellGet's `ja` polarity byte-verbatim (0x1ac8 `77 0c` →
  the assert @0x1acf, IN-RANGE); the 0x14b6 splice read re-verified →
  moved to CARRIED.
- Flagged for a follow-up lane (NOT touched — no marker on them): the
  same decomp size-gloss class likely applies to `SZ_C7C`/`SZ_C9C`/
  `SZ_C8C`/`SZ_8DF` and the QUARTET "New 0x1a1d/0x1a0d/0x19f5/0x19ed"
  rows, and the fn15/fn36 call-site offset cites in the `concat34`/
  `xfer34`/`ord53_cell36` docs (~14 bytes off vs the fixup census).
- Census: SRC2-PORT DECODABLE-PENDING table −25 rows (24 retired + 1 →
  CARRIED), round-84 ledger in; verdict cells re-counted from row
  truth: **36 / 205 / 64 / 305**.
- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed / 29 ignored**; clippy `--workspace --all-targets
  --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check`
  **PASS** (rc 0). Not committed (the orchestrator integrates).

## 2026-11-08 round 86 — the markers campaign closes (MarkersE): the DECODABLE-PENDING census emptied — 36 rows resolved (27 retired + 6 VM-CAPTURE + 3 CARRIED), 3 port-vs-bytes bugs fixed, the roll size-gloss cluster + RowRec writer band decoded

- **THE SIZE-GLOSS CLUSTER (round-84 flag, closed)**: every PU025C/PV025C
  class ctor's REAL alloc is the prologue `push`: fn9 **0x1d**, fn12
  **0x21**, fn15 **0x31**, PV fn15 **0x4b**, QUARTET **0x19/0x19/0x25/
  0x19** — the header glosses (0xc9c/0xc8c/0xc7c/0x8df/0x1a1d/0x1a0d/
  0x19f5/0x19ed) are the +0x00 vt words (or fn33's +2 TWIN target; the
  stored word is 0x19fd). THE WORD = TWIN+8 LAW holds for all eight
  classes. `roll.rs` consts renamed to the truth (`SZ_C9C` 0x1d,
  `SZ_C8C` 0x21, `SZ_C7C` 0x31, `SZ_8DF` 0x4b, `QUARTET` sizes +
  `QUARTET_VT` words).
- **BUG 1 (roll)**: `ord52_build15` allocated `new1(0xc7c)` — re-rendered
  byte-true (new1(0x31); the guarded Ord24Node(list,0L) ctor-arg fetch
  0x0a85; the in-place shared-ctor call 0x0a9b; Init18(p+0x1d) 0x0aba;
  the Ord24Node(list,si) loop 0x0ad8 → Ord5Set(n, p+0x1d) 0x0af6; the
  [p+0x2d] gate 0x0b14/0x0b3d); `tests/roll.rs` re-pinned.
- **BUG 2 (roll)**: `ord53_cell36` passed `ord42_put(this_)` — the bytes
  pass the [0x4f50] WORLD PAIR ([bp+6] never read in the body); the
  call sites were 14-42 B off (trio 0x1a47, concat34 0x1a59,
  ord42_put 0x1a7e, xfer34 0x1ab2/0x1ae8) — render + trait docs +
  test corrected; the flagged concat34/xfer34 cite offsets fixed from
  the fixup census.
- **BUG 3 (textlist)**: clip_paste block 2's Extract34 start arg is
  **r+1** (`mov eax,[bp-0x90]; inc eax` @0x17bf-0x17c7 — [bp-0x90] IS
  r; r2 at [bp-0x94] is never read) — the header prose "q+1" was
  byte-true, the render "r2+1" the mis-read; fixed (unreachable as
  modeled, test-pinned).
- **THE ROWREC WRITER BAND (round-84 open thread, closed)**: the
  0xc-record class ctor fn [0x17ce,0x183e) stamps +0x00 = **0x1984**
  (twin 0x197c — the word = twin+8 law), stores +4/+8, self-allocs
  New(0xc) @0x17e6; the builder fn [0x0d7b,0x126d) near-calls it
  @0x0df2/@0x1018 and inserts via Ord5Set(rec, p+0x27) @0x0e22.
  `RowRec::word0` pinned 0x1984 (doc + test).
- **DP SWEEP**: gridclass 10 retired (0x02f7/0x0872/0x2127/0x2134/
  0x2266/0x2693/0x28b7 byte-cited + the dispatch-path and import-name
  [INFERENCE] rows); script_exec 5 retired (the four DGROUP literals
  "Play"/"Play"/"Silence"/"\\" plain-ASCII; the Help6 myth void — the
  Script base ctor seg7:0x025c writes +0x0a..+0x12 at construction;
  the Z1 local = Concat34(0, &local)); textlist 6 retired + the BUG 3
  render fix (Move1 NUL-inclusive byte law; the 36-B cs-jump table
  enumerated; the "0xbc layout" gloss void — no such alloc in either
  binary); thing_vm 1 retired (the SetCel flag setter 1178:05bf
  decoded) + 3 → VM-CAPTURE; overlay 1 retired + 3 → VM-CAPTURE (the
  [0x4f0c] cell is zero at build — runtime-linked factory surface);
  tests 4 retired + 1 stale-census note + 3 → CARRIED.
- Census: verdict cells re-counted from ROW TRUTH with a counter
  script (every cell equals its section's actual `| \`` rows):
  **0 DP / 211 VM / 67 CARRIED / 278 total open** (was 36/205/64/305).
- Gates at landing: `cargo test --workspace --release` **1001 passed /
  0 failed** (29 ignored); clippy `--workspace --all-targets
  --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check`
  **PASS** (rc 0). Not committed (the orchestrator integrates).

## 2026-11-08 round 88 — the visual sweep: port render vs golden captures, 4 VIS tickets (VISUAL ANALYST)
- **Method**: tick-aligned demo.hhi comparison — port `/tmp/vs_demo` (5235 frames, `hwh-play --video`) vs `golden/macos9/sessions/demo-vm-capture` (`frames_map.tsv` epoch 1791780677.467 = tick 0, ~2 fps). Golden window content 642×462 ≈ port 640×455 canvas → window-relative 1:1 measures. States compared: t0 (title card), tick 600, tick 3990, end; plus theater-idle and OS9 UI stills. All measurements numeric (PIL/numpy), composites + glyph zooms on disk (/tmp/comp_*.png, /tmp/*_line2.png, /tmp/apos_*.png, /tmp/exit_*.png).
- **Parity confirmed (numerically, no ticket)**: caption line width 302 vs 303 px, glyph h 13 both, caption top 0.688 vs 0.684 frame height, line start 0.188 vs 0.187 frame width; caption text content identical; scene staging/palette/beam/EXIT/reel art match per composite; desktop/menu-bar in captures = capture artifact, out of port scope.
- **Tickets opened** (`port/docs/tickets/`): **VIS-1** apostrophe glyph wrong (curly hook vs straight tick; High, engine); **VIS-2** play-screen rect ~2.6% wider / ~6.8% taller window-relative, screen bottom 0.657 vs 0.621 frame height (Normal, engine); **VIS-3** caption fill flat (203,217,163) vs golden core (220,222,168), flat vs AA halo (Low, engine, JPEG-bias flagged); **VIS-4** OS9 window furniture facade for the GUI (title bar metrics pinned; coordinates with the theater-idle Im08 strip lane) (Normal, GUI).
- **Readout**: `port/docs/readouts/VIS-88.md`. Read-only lane — no port source touched; gates untouched by this lane (fix lanes own the re-run).

## 2026-11-08 round 92 — VIS-3 closed: caption fill is palette byte law, golden "warm core" is capture bias; halo = no AA in the bytes (executor)
- **Fill verdict — port matches the bytes, ticket retired**: `MAIN.RF clut 999` entry 61 = **(203,217,163)** raw (2,056 B resource, 256×8-B entries decoded from the RF map; `pltt 999` entry-for-entry identical, tolerance-10 PaletteManager wrapper) — byte-exact the port's `CAPTION_SLOT` law and its rendered pixels (851 ink px exactly (203,217,163) in f03990 rows 310-330). The golden "core" (220,222,168) matches **no palette entry** (nearest [42] L1 23) — a color the indexed original could not display. All six RFs share clut 999 verbatim; `palette::realize`'s 18 swaps never touch slot 61.
- **Capture-bias proof**: golden caption ink is never palette-exact (0 exact pixels for [61]/[42]/[50]) while the same crop's flats ARE palette-exact — bg (24,24,24) = clut[223] modal (7,227 px), (9,0,3) = clut[241]. Every ink pixel is edge-only (13 px glyphs, 1-2 px strokes, interior count 0). Two-ink smear consistency: title palette[53] (217,231,65) → captured (216,223,87) = L1 31, caption palette[61] → (220,222,168) = L1 27 — same capture chain, same ~30 smear on both inks. Port→JPEG control (q60-90) scatters ink COOL (toward [50]/[78], never warm [42]) — the warm shift is the video-encode stage [INFERENCE on mechanism; the off-palette core is byte-proven].
- **Halo verdict — no AA law, do not implement**: MAIN16.DLL imports KERNEL/USER/WIN87EM only (no GDI); HH16's GDI surface is the DIB/printer blit band (`heatdib.c` error strings, DISPLAY device); **no text API strings exist in either binary** (TextOut/ExtTextOut/DrawText/SetTextColor/GetGlyphOutline byte-scan empty — the window_manager census "SetTextColor @ 1098:1bb9" [VERIFY] guess is refuted). Text = engine's own pre-rendered glyph cache (FontPreRender `1018:1bf0` / FontGetGlyph `1018:1c51`) + indexed mask blit (the port's law, "writes only slot 61" test green). Palette has no AA ramp at the ink↔bg edge (corridor nearest entries = scattered art colors L1 2-36); golden halo spreads continuously (1,920 distinct colors, median off-palette L1 13) exactly like the port→JPEG control (1,424 / L1 11) — capture smear, not source AA.
- **New finding — per-play caption ink (ticketed VIS-5, not fixed)**: bioclass captions draw olive ≈ (157,170,68) (3,098 px in p00420.jpg; stable across all 30 capline strips) — L1 ≈ 180 from the demo sage, not capture bias (cross-session shared art agrees: title yellow L1 20), and **off-palette** (nearest entry L1 51). Ruled out: .hhi color fields/attribute bytes, per-RF palettes, MOD 128 (1 byte), `mov al,0x3d`-family code immediates. Port impact: `CAPTION_SLOT=61` draws for every play → bioclass caption band structurally wrong; the 8.5206 bioclass pin absorbs it via resample blur. No fix without a byte law.
- **Files**: readout `port/docs/readouts/VIS-3.md`; ticket `port/docs/tickets/VIS-5-bioclass-caption-ink.md`; this ledger. **No port source/test/asset changed** (the byte law already matched the port).
- **Gates at landing** (this lane's single run): `cargo test --workspace --release` **1004 passed / 0 failed** (29 ignored); clippy `--workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**. Not committed.

## 2026-11-08 round 91 — VIS-2 play-screen rect: measurement artifact, parity already exact (executor)
- **Finding**: no port bug. The chrome frame-line rect (slot-108 color 139,143,49, |Δ|<90 probe) is **502×252 at identical columns** in golden (f00006 / f00050=tick600 / f00136=tick3990: rows 23..274, cols 70..571 in the (315,81) crop = engine rows 22..273, cols 69..570) and the port renders (f00000/f00600/f03990: rows 20..271, cols 69..570) — the row delta is exactly the documented −2 registration shift (readout 000 §5). Screen bottom 274/462 = 0.593 golden vs 271/455 = 0.596 port (1.2 px-equiv; ticket's ±3 px acceptance met). Static across scenes confirmed.
- **Root cause of the VIS-88 numbers**: a low-threshold bright-pixel bbox swept in beam glow / EXIT sign / bottom film-reel art, which extend differently relative to the two frame heights (462 vs 455) — fabricated the ~16 px "offset".
- **Law cite** (already pinned): five MAIN.RF chrome strips 640×23 / 70×250 / 70×250 / 640×72 / 640×117, anchors (0,0)(0,23)(570,23)(0,273)(0,344) (`MAIN16 11a8:03fb..04bb`, `HH16 10f0:3e52`) → stage gap 500×250 at engine (70,23); editor composes through the same `hwh_host::compose`/`STAGE_ORIGIN` (no divergent rect).
- **Files**: readout `port/docs/readouts/VIS-2.md`; no port source changed. Composites `/tmp/vis2_full.png`, `/tmp/vis2_lowerband.png`.
- **Gates at landing**: `cargo test --workspace --release` **1002 passed / 0 failed** (29 ignored — +1 test from a sibling lane); clippy `--workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**. Not committed.

## 2026-11-08 round 90 — VIS-1 closed: the caption apostrophe was a METRICS bug (executor lane)
- **Ticket**: VIS-1 (round 88) — captions rendered "'" as a curly hook ("I˘m", "didn˘t"). Root cause NOT the bitmap: every atlas's 0x27 glyph is a straight 1px tick (dumped from font.bin, comic, font-times14 alike). The generated atlas stored x-TIGHT cells and the pen blitted cells AT the pen — the tick's natural 1px LEFT BEARING was lost, so the tick inked ON the preceding "I"'s serif (old: I ink 227–230, tick 231, fused at cap height = the hook look).
- **Fix — the LEFT-BEARING LAW** (`gen_times14_atlas.py`): each glyph cell carries `max(bearing, 0)` blank leading columns (negatives clamp tight — only 'j'), so ink lands at pen + bearing, the original engine's cache-cell behavior. `fonts/font-times14.bin` regenerated deterministically (toolchain first reproduced the committed bin byte-identically): 95 glyphs, 11,374 B, sha256 55ca2c782a956aea… (FONT-LAW §5 v4 updated).
- **Verification**: golden f00136 runs map the ticks to cols 232/320 window-relative; the re-rendered f03990 inks them at exactly 232/320, each one straight 4-row cap-height column; the "I'm" tick now has blanks on both sides (col 231, the old fused position, blank); line width 302→303 = VIS-88's golden measure. Zooms `/tmp/vis1b/after_hey_im.png`, `after_didnt.png` vs golden `/tmp/apos_g.png`. Residual on record: port 'n' rasterizes 7px vs golden's apparent 6, so the didn't tick's left side is edge-adjacent (1 shared row) where golden shows a full blank — JPEG-threshold ambiguity, not chased.
- **Tests**: +`the_apostrophe_cell_carries_its_left_bearing_tick` (cell law + adjacent quote glyphs ` / ,), +`caption_ticks_ink_one_straight_column_at_the_golden_columns` (gold-exact tick columns, 303px line); extent pin (254,386)→(254,387). Files: font-times14.bin, gen_times14_atlas.py, FONT-LAW.md, hwh-host/tests/text.rs, hwh-assets/tests/glyph_atlas.rs; readout `port/docs/readouts/VIS-1.md`.
- **Gates at landing** (this lane's run): `cargo test --workspace --release` **1004 passed / 0 failed** (29 ignored); clippy `--workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS**. Not committed.

## 2026-11-08 round 87 — the four corpus pins re-measured at HEAD (PARITY-REMEASURE): demo IMPROVED 3.4342→3.3421, but 005/jjfood/philned REGRESSED +250%/+45%/+75% on ONE root cause — the port never carried the recomp's corpus cast-art law (ticket PARITY-4)

- **The chain**: meta render_flags adapted per the bioclass law (only
  `--lut` survives), `hwh-play --video` pruned to each pin's frozen pair
  set (video-end = the pin's last paired tick → skipped rows reproduce the
  pins EXACTLY: 6/72/0/0 = the beyond-end manifest rows), diffed with
  `port/tools/goldendiff --pairing asof` (whose doc law IS the pin shape),
  crop 316,84,957,539 (all four VM captures 1280×768). Deliverables
  `golden/baselines/<play>.perframe.head.{txt,json}`; baselines untouched.
- **THE TABLE**: demo 181 rows 3.4342→**3.3421** (134/47 IMPROVED; best
  3135 −2.72, 300 −2.13, 3660, 4830, 0; residual caption pocket
  2880–3075 +1.15..+1.81 = the page-flip class); 005 281 rows
  5.0950→**17.8467** (245 worse; +31..+43.5 on the 2620–4191 confrontation
  era, worst +44.94); jjfood 435 rows 7.8665→**11.4030** (402 worse; flat
  0–812 while the opener title covers the stage, then +2.2..+5.6 as actors
  show); philned 506 rows 4.8723→**8.5077** (503 worse, +2.6..+6.1
  everywhere).
- **THE ROOT CAUSE (pixel-proven, timeline exonerated)**: the 005 walk's
  LUT windows match durations.json VERBATIM through the whole tail
  (walk.tsv 3180..3225/…/3930..4200 = the segments) — the deltas are the
  STAGED ACTORS. `resolve_design`'s fallback `design = body_type` maps
  corpus bodies onto the demo ACTR row-id space: body 19 → design 19 =
  **Baby** (005 DblO5, philned Ned, jjfood Billie), 16 → Gary (DblO4),
  14 → Jenny (John-Luke/Larry), 17 → Ruth (Phil). Philned t6620: golden
  croc/fox/woman trio vs port **BABY**/fox/creature; 005 t2775–3606: golden
  lit-GRAY confrontation stage (mean 56.3) vs port black fill (12.4) —
  the no-backdrop fill is per-scene (scene 67 gray, scene 68 black; cels
  910/920 exist nowhere, inventory tops at 663). The wave-20..27 recomp
  carried ALL of this VM-verified (db.rs family bindings, hh16 renderer,
  SCNE-addressed op-8 opener with NCC over every corpus frame, shot
  variant digits) — intact in git @ 3d326120, absent from port/ (no db.rs,
  `family_binding` grep empty). → **`PARITY-4-corpus-cast-art.md`** (High,
  with the mechanism table, pixel evidence, recovery sources, acceptance
  probes). Not fixed in-lane (the fix = the recomp→port migration of the
  corpus staging lane, not a byte-decidable one-liner).
- Instruments left under `port/target/` (gitignored, ticket-cited):
  `rm_triage.py` (pin↔head tick join + spans), `rm_probe.py` (block
  localization on the goldendiff cache), `rm_match.py` (cel template
  match), renders `gd-rm-{demo,005,jjfood,philned}/`; warm cache
  `gd-cache-corpus`.
- Gates at landing (workspace untouched by this lane): `cargo test
  --workspace --release` **1004 passed / 0 failed / 29 ignored** (97
  suites; sibling lanes landed +3 tests since round 86's 1001); clippy
  `--workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi
  --first-shot-check` **PASS** (rc 0). Not committed (the orchestrator
  integrates).

## 2026-11-08 round 89 — the golden-tree sessions inventoried and the five measurable VM sessions measured at HEAD (PARITY-SESSIONS): bioclass-vm/theater-idle manifests built, the corpus sessions re-chained on the port tool, 005's gray-interlude divergence found (77 rows @ 46.5), PARITY-4/5/6 ticketed

- **THE ENABLER (goldendiff)**: `scan_port_frames` now also accepts
  `--video` frames (`fTTTTT.png`, tick-only, idx 0; `parse_frame_name`
  factored + unit-tested) — the 2 fps VM manifests (15-tick stride) cannot
  asof-pair against shot-boundary snapshots. In-tree tool, no behavior
  change for the shot layout.
- **MANIFESTS**: bioclass-vm-capture + theater-idle-capture had none —
  `tools/session_vm_manifests.py` builds them from their own
  timestamps.tsv + play_click*.tsv (tick = (epoch − click) × 30; 8
  pre-click rows skipped on bioclass-vm; theater-idle keeps ONLY the play
  rows f21..f54 = ticks 15..603 — theater idle/post-play is app chrome no
  play render can produce). philned/jjfood/005 already carry in-tree
  manifests (005's lives in 005-lut/ and points ../005/frames). Window-rect
  landmark probe: bioclass-vm + theater-idle crop_applies=True (61..119 /
  104); corpus title-bar chrome differs on that boot but the crop is
  gate-validated by the wave-15 RESID chain gates.
- **THE FIVE TABLES** (full-res 640×455 luma MAE — NOT the frozen 250×125
  chain's scale; `golden/baselines/<session>.perframe.head.{txt,json}` × 5,
  commit 24a6f0aa, all commands in the metas): theater-idle (demo.hhi, 34
  pairs, **3.2684** — the chain's floor proof), bioclass-vm (bioclass.hhi,
  392, **7.8935**, flat 6-11), 005-vm (353, **15.7600**), jjfood-vm (435,
  **11.4030**), philned-vm (506, **8.5570**). Renders:
  `hwh-play --video … --lut <session LUT>`; diffs: `--crop-golden
  316,84,957,539 --pairing asof --cache port/target/gd-cache-vm`. Census:
  `tools/session_span_census.py` (new; VM self-MAE quartiles — 0.0-0.9
  across sessions, capture noise is not the driver). Registration ±36 px
  best-shift at every worst row: **(0,0) everywhere** — all residual is
  content realization, never placement.
- **THE 005 DIVERGENCE (→ PARITY-4, High)**: golden ticks 2781..3921 hold a
  gray empty-stage inter-scene interlude (slacker standing, frame luma
  56.3); the port plays the baby/high-chair scene there (luma 14.3, stage
  MAE 108.7, caption diff 0.0). 77 rows @ mean 46.54 (max 47.30) dominate
  005-vm's mean; elsewhere the table is ≈7.1 (tick 3966 whole MAE 1.12).
  The run's edges are the wave-14 fire-lag probe's op fires 2745/3930 —
  that probe's open "lead" question, now pixel-evidenced.
- **jjfood CEL CLASS (→ PARITY-5, Normal)**: static holds 3876..5556 at
  ~15 (rest 5.5-12.4). Frame pair tick 4161: same cafeteria scene + same
  caption, port art larger/higher (menu board cut by the stage frame,
  dither band over rows ~20..64); counter row-peak agrees (262/260) →
  per-cel scale/anchor law (the corpus analogue of the 33g VERBATIM-anchor
  law), not a shift.
- **STATIC FLOOR (→ PARITY-6, Low)**: philned tail + bioclass-vm holds at
  9-11 vs theater-idle's 3-4 proof; decompose at HEAD (RESID format)
  before any code change. The philned pre-play rows (tick 5/20 = 34.05,
  self-MAE 36.74 between them) are the documented capture-transient class,
  excluded from floor claims.
- **NOT MEASURABLE (inventory verdicts in the readout)**: user-recording-
  1108 = a live EDITOR session of an unsaved ad-hoc skit (custom characters
  Melody / Mabel Pabel in no HH data bank) — its parity value is already
  banked as the round-36 caption-duration law; demo-original = LUT-seed
  session, no frames (the demo golden side is demo-vm-capture, the
  ReMeasure lane's sweep); v100-unlock-gate = the ORIGINAL's gate dialogs
  (the port plays everything by design — the recorded faithfulness
  divergence); svwin = the Windows SVTTS audio reference, not a screen
  session.
- Gates at landing: `cargo test --workspace --release` **1004 passed /
  0 failed** (29 ignored; the total includes goldendiff's 13, among them
  the new frame-name test); clippy
  `--workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi
  --first-shot-check` **PASS** (rc 0). Not committed (the orchestrator
  integrates).

## 2026-11-08 round 93 — PARITY-4 lands: the recomp corpus cast-art law ports into port/ (corpus-staging lane) — 005 17.85→3.86 (BEATS its 5.10 pin), philned 8.51→6.98, demo holds 3.34, jjfood deferred to PARITY-5

- **THE CAST LAW** (`cel_resolution::resolve_design`, supersedes the
  identity-tuple cascade): ported law-for-law from recomp @ 3d326120
  `hwh-host/src/player.rs::cast_body` (decomp MAIN16 FUN_1170_2010
  @33278 + FUN_1170_1e55 @33213 + FUN_1068_0dfc @12287), split by play
  header version — **v110**: design = 9 + slot + 1 pure slot arithmetic
  (005's renamed slots draw Gus 11/Matt 13/Gary 16/Ed 22; body_type is
  designer-picker junk — the old `body ∈ 1..=22 → body` fallback was the
  Baby/Gary/Jenny/Ruth bug), out-of-range → the raw 7/8 pair, slot 0 =
  narrator no sprite; **v100**: the Char castId IS the sprite family
  (Phil 4 → Alligator 4106, Sid 2 → 2106, Ned 1 → Hippie Rat 1106).
- **THE STAGE-FILL LAW** (recomp `player.rs::stage_fill`): a REAL op-18
  feature whose SCNE (feature+24) is absent arms the placeholder GRAY
  (nearest realized entry to the 005-VM-measured (113,111,111)); the
  `<<18 68 0>>` explicit clear stays BLACK (SCNE 92 never exists by
  design). `CelResolver` inventories SCNE ids once (MAIN + SCENES1/2/3);
  `compose` gained an explicit fill index (default CANVAS_FILL — all
  direct callers byte-identical).
- **Verified conforming, no change**: op-8 opener `row×10` NO +24;
  op-18 scene = feature+24; the wave-5 +0 backdrop (no camera law).
- **Re-measure (round-87 chain, `*.perframe.head3.*` NEW files)**: demo
  181 @ **3.3429** (pin 3.4342, pre-P4 3.3421 — holds ±0.05); 005 281 @
  **3.8626** (pin 5.0950 — below pin; 258/281 rows better, worst band
  −44.94; t801 = 5.91 with Gus+Matt, t3156 = 0.58 gray-interlude);
  philned 506 @ **6.9808** (440 better; t6620 = 8.02, left slot Ned 1106
  NOT Baby); jjfood 435 @ **11.4558** — cast law a near no-op there (its
  v100 tuples already matched ACTR rows exactly under the old cascade);
  the residual 11.46 vs pin 7.87 is PARITY-5's per-cel scale/anchor
  staging (ticketed separately, out of this lane).
- **Tests updated to the landed law**: bioclass cast = slot arithmetic
  (Sternwell slot 12 → ACTR 22, the roster top), synthetic 005/mouth
  rigs pinned to header 110, 005 slot 2 → design 12.
- Gates: `cargo test --workspace --release` **1004 passed / 0 failed**
  (29 ignored); clippy **0 warnings**; `--first-shot-check` **PASS**
  (rc 0). Not committed (the orchestrator integrates).

## 2026-11-08 round 95 — VIS-5 adjudicated CARRIED: the bioclass "olive caption ink" is session state, not play data (two golden sessions of the SAME play draw two different inks) — the port's slot-61 law is pixel-verified on the VM chains, no code lands

- **THE DECISIVE MEASUREMENT** (`tools/vis5_ink_pixel_probe.py`): caption
  ink medians in the glyph band — demo-vm **(212,217,144)**, bioclass-vm
  **(213,217,145)** (L1 1 apart, two DIFFERENT plays on the same VM
  capture chain), original-bioclass 30fps **(159,172,70)** uniform across
  the whole play. Same play (bioclass.hhi), two sessions, two inks → the
  ink is PER-SESSION, so every per-play carrier (.hhi fields, op-9 style
  maps, runtime palette-patch ops, SCNE words) dies on measurement before
  bytes. The port's bioclass render emits exactly (203,217,163) in the
  band (8,613 px, zero other bright colors).
- **THE BYTE HUNT (ruled-out set extended)**: full RF inventory — color
  resources are ONLY clut/pltt 999, entry-for-entry identical, in
  ACTORS1-4/MAIN/SCENES2/UNMAIN (`tools/vis5_ink_scan.py`); MAIN16/HH16/
  UNMAIN16/UNLOCK scanned for BOTH inks under 8 encodings (u8 RGB/BGR,
  PALETTEENTRY, RGBQUAD, Mac RGBColor ×257 + low-byte, 565/555 packed) —
  NEITHER ink exists as a binary constant (`tools/vis5_ink_binary_scan.py`);
  the seg-1138 color accessor reads a record field (no constants at call
  sites; Font band has zero direct xrefs — virtual dispatch,
  `tools/vis5_text_xref2.py`). The olive's source is the 30fps machine's
  rendition state (its TITLE ink also sits L1 69 from its palette-exact
  source) — parked VM-CAPTURE; readout `port/docs/readouts/VIS-5.md`.
- **Text.rs comment-only**: the VIS-5 note on `CAPTION_SLOT` (per-play
  ink does not exist) so no future lane re-chases it. Bioclass-vm at
  HEAD re-measured: `bioclass-vm.perframe.head4.*` 392 pairs @ **7.8938**
  (pre-P4 head 7.8935 — holds; the frozen original-bioclass 250×125 pin
  8.5206 is untouched by this lane and absorbs the session delta).

## 2026-11-08 round 95 (PARITY-6) — the corpus VM static floor decomposed at HEAD: palette realize ≈ 0, caption ink none, backdrop fill ≤3%, cel/detail staging = 97-99% of the stage share, resampler none (theater-idle proof re-frozen at 3.2684, delta 0.0000) — no decodable constant remains, no code lands

- **THE TOOL** (`tools/corpus_vm_floor_decomp.py`, RESID3-format output
  under `port/target/corpus-vm-floor/<session>/`): full-res 640×455
  region split (top chrome / stage / caption band+text rows / side /
  bottom chrome) + the ticket's named-share levers per span: per-region
  dRGB means + L1-optimal constant offset closable, caption ink counts,
  flat-flat (fill) vs detail stage split by 3×3 luma-std, span
  self-MAE (T1). Inputs: the HEAD head tables (bioclass-vm head4 fresh,
  philned head3 = PARITY-4's own HEAD table, theater-idle head4 fresh).
- **Static-run census at HEAD**: bioclass-vm worst hold 4230..4890 @
  10.14 (the ticket's band, unchanged); philned tail holds now 6.35-8.56
  (the cast law already moved the 10-11 pre-P4 band); pre-play transient
  rows (philned t5/20 @ 34.6) excluded from all floor claims.
- **Named-share verdicts**: stage L1-opt offset closes **0.000 MAE on
  every span** and stage dRGB flips sign across spans (bioclass +3.05 @
  t3015 vs −0.82 @ t4560) → palette realize ≈ 0; caption ink = golden
  ink (VIS-5) → no share; backdrop fill (flat-flat) 0.2-2.8% of stage
  |d| → the P4 gray-fill law holds, nothing left; **cel/detail
  realization = 97-99% of the stage share (80-93% of all |d|) at (0,0)
  registration** — the PARITY-5-class corpus staging detail (jjfood =
  the sibling lane's per-cel scale/anchor; bioclass/philned = the same
  class as art/pose micro-detail, recomp 33e pose-family slice, flagged
  not ticketed here); resampler: the VM chain compares 1:1 — none acts;
  chain floor proof re-frozen: theater-idle head4 @ **3.2684**
  (identical to round 89; T1 0.09, stage detail 67.8%, fill 0.2% — the
  same decomposition shape at floor amplitude).
- **Floor statement**: bioclass-vm static 7.8222 (T1 0.245), philned
  static 6.7911 (T1 0.253), floor 3.2684 → systematic ~3.5-4.6, all in
  stage detail. No code change follows (the measuring-tool law: it
  measures, it does not tune); the detail remainder is ticketed
  **PARITY-7** (`port/docs/tickets/PARITY-7-corpus-stage-detail-floor.md`,
  Low — recomp 33e pose-family decode; jjfood's slice stays PARITY-5);
  readout `port/docs/readouts/PARITY-6.md`.

## 2026-11-08 round 96 (PARITY-5b) — the jjfood `--bg 600` lead falsified by experiment (pin rebuilt @3d326120 and re-rendered: its board is the SAME dither, flag inert — overwritten by the tick-0 opener); the golden board adjudicated a MAC-side art variant of SCENES1 Im08 170 (same-index-two-colors proof) — not implementable from corpus bytes, no code lands; the pin→HEAD residual re-localized to the staged-actor band in the holds (port 60.94 vs pin 24.45 actor-band MAE @4161); head4 frozen 435 @ 11.4043, gates green

- **THE DECODE** (`git show 3d326120`): `--bg <i16>` → one startup
  `player.set_bg_id(600)` (play_hhi.rs:141-146/321-324; player.rs:1695-1721 —
  bg + spots + family+1 overlay; 600 = SCENES3 row 60 "classroom", the DEMO
  pin's pre-shot backdrop per the W54 comment). jjfood is v100: the opener
  cluster dispatches at tick 0 and `opening_scene(17)` re-sets 170 with NO
  guard — the rebuilt pin's own `events.jsonl` lines 1/13: `bg Im08 600
  (override)` then `opening scene_key 17: bg Im08 170`, SAME tick 0, and the
  title card covers the stage through ~812. The port has no `--bg` (HEAD
  usage); the internalized equivalents (opener `row×10`, op-18 `feature+24`)
  verified conforming round 93.
- **THE EXPERIMENT**: worktree @3d326120 rebuilt clean; jjfood rendered with
  the meta's exact render_flags (6501 frames rc 0, `/tmp/pin-jjfood/`).
  Board rect (193..447 × 21..110) pin↔port MAE **1.03** (actor-free tick-336
  pair); pin 51.49 / port 51.95 vs golden — the white board is in NEITHER
  chain, so the 7.87-pin never had it. FINDINGS' "unexplained delta" = nothing.
- **THE BOARD VERDICT** (byte probe through `hwh_assets::im08`, index map
  `/tmp/cel170_idx.raw`): the Win cel's dither specks + text ink = idx 60
  (11.84% of the rect; port realizes (0,15,61) navy); the golden renders the
  SAME cel-60 positions NEAR-WHITE (14 samples at cel col 122 → window col
  192: golden ~(240,250,240) vs pin (0,15,61)) — while the golden's board
  TEXT is dark at Win-ink-80-family positions whose port realization is the
  off-white eye-whites slot, and the golden's ACTORS keep white eyes. One
  palette cannot render one slot two ways in one frame → the golden board is
  a DIFFERENT AUTHORING of Im08 170 (same layout/strings re-baked), carried
  by the Mac CD's RFs, absent from the repo (no .RF under golden/; menu
  strings exist nowhere as data; SCNE 17 has no rect fields). CARRIED,
  VIS-5 class; PARITY-5 ticket updated with the verdict (acceptance
  re-scoped: criterion 1 is VOID — the port already reproduces the corpus
  cel exactly).
- **THE REAL RESIDUAL**: pin→HEAD jjfood delta is the STAGED-ACTOR band in
  the holds 3876..5556 (whole-frame diff @4161 = 135,771 px in rows
  65..260; actor band port 60.94 vs pin 24.45 vs golden; pin per-row edge
  +5.7..+6.5 across the four holds spans). Pin traces: tick 3915 move slot
  0x22 rec 18 payload 2, tick 4110 pose job slot 0x18 rec 19 payload 0,
  tick 4185 move rec 20 payload 1; golden/pin stage Chuck BEHIND the pig,
  the port stages him fully in front; counter band the port BEATS the pin
  (14.60 vs 29.23 — old chain's reverted W46-PAL overlay law). This is the
  RE-MEASURE's waves-20-27 staging class (pose-kind 1110:16c8,
  ring/restage, shot-variant digits), PARITY-4-umbrella material — handed
  off with traces, not decoded in-lane.
- **HEAD RE-MEASURE** (`gd-p5b-jjfood` render + goldendiff, round-93 chain,
  `--lut jjfood-pages.json`): `golden/baselines/jjfood.perframe.head4.{txt,
  json}` — 435 pairs @ **11.4043** (HOLD vs head3 11.4558; row 0 identical
  12.4476; median 11.7469; holds 14.87/14.97/14.17/14.26 vs pin
  8.41/8.59/8.50/8.21; rest 10.42).
- Gates: `cargo test --workspace --release` **1004 passed / 0 failed / 29
  ignored**; `cargo clippy --workspace --all-targets --release` **0
  warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0). No
  code changed (verdict lane); instruments throwaway (worktree removed;
  `/tmp` + `port/target/gd-p5b-jjfood`); readout
  `port/docs/readouts/PARITY-5b.md`.

## 2026-11-09 round 97 (PARITY-7) — the recomp's VM-verified pose/ring/restage staging laws migrated into the port (ring draw order + entrance restages, the op-12 facing latch, the 33e pose-family commits + caption-boundary fires, the walk-end restage; the v100 corpus scope gate) — jjfood 11.4043 → 10.7409 (holds band 14.5 → 12.53, the 4161 actor band 60.94 → 52.55), philned 6.9808 → 6.9157, the other four tables hold byte-stable; gates green

- **THE MIGRATION** (`git show 3d326120`, law-for-law; readout
  `port/docs/readouts/PARITY-7.md`): (1) THE RING LAW — `ring_seq`
  per actor (tail-append at op-8 list-order placements / op-3 place /
  op-15 walk-in / op-16 re-show of an absent-or-hidden actor;
  slot-ASC re-stamp ONLY at boundary-crossing entrance completions;
  draw order = ring-ASC — the op-18 z is never the draw key, recomp
  `host_player.rs:874-1134/:2866-2905`); (2) THE OP-12 FACING LATCH —
  recorded at dispatch, promoted at the first speech stop/start
  strictly after (strict `<`; sites: op-7 speak start, the injected
  crossing, close_line, the walk-end restage), the applied latch
  selects base-vs-+50 via `base_side_is_right` (recomp
  `state_ops.rs`, verbatim); (3) THE 33e POSE-FAMILY COMMITS —
  `family_binding`/`op_commit_frame` verbatim (`state_ops.rs` NEW +
  tests), fired commits speech-scoped / silent commits persistent,
  drawn `design×1000 + family×100 + (+50) + frame` with the composite
  overlays keyed on the commit family; (4) THE CAPTION-BOUNDARY
  FIRES — `arm_text_tick` + `snap_state_fire` + the run-row boundary
  set (recomp play_hhi.rs:2493-2509/:2664-2674), armed-slot
  replace + fire-once drain; (5) THE WALK-END RESTAGE — the glide-end
  drain consumes the latch and re-stamps the ring on entrance joins
  (`Glide::entered` = the materialization's absent/hidden state —
  the port's equivalent of the recomp's `job.x0` test under the
  landed op-15 absolute-start law).
- **THE SCOPE GATE** (the recomp's own falsifier, play_hhi.rs:2231-2236
  "demo's Matt band is the falsifier: committing there = +33 MAE
  bands"): the fired/silent family commits + the boundary fires run
  ONLY on header-v100 plays (`state.corpus_v100`); the ungated build
  measured demo 3.5503 (+0.21 — the fired commits pinning v110 school
  art over the landed facing flips; probe
  /tmp/demo_school_golden_old_new.png) and jjfood 10.8045; the gate +
  the `entered`-predicate fix landed the final table. v110
  (demo/bioclass/005) keeps its landed stamps/art laws byte-stable;
  the ring law + the dormant op-12 latch apply engine-wide.
- **THE SIX TABLES** (round-93/96 chain; `golden/baselines/{jjfood,
  philned}.perframe.head5.*` NEW, git add -f'd): demo 181 @ **3.3464**
  (head3 3.3429, +0.0035 HOLDS), 005 281 @ **3.8626** (0.0000,
  byte-stable), jjfood 435 @ **10.7409** (head4 11.4043, **−0.6634**;
  holds 3876..5556 14.5 → **12.5259**, worst 4656 16.02 → 14.47, the
  4161 actor band 60.94 → **52.55** vs pin 24.45), philned 506 @
  **6.9157** (head3 6.9808, −0.0651), bioclass-vm 392 @ **7.8938**
  (0.0000, byte-stable), theater-idle 34 @ **3.2685** (the chain
  floor, +0.0001). Every table holds or improves ✓.
- **RESIDUAL**: jjfood's band keeps ~4 carried points (the Mac board)
  + the pin's walk-bank pacer cels / TTS-anchored flip windows —
  RE-MEASURE waves the port never carried, not decodable from
  3d326120's staging laws; the bioclass 33e bindings wait on the
  v110 mirror_init reconciliation (open, documented).
- Gates: `cargo test --workspace --release` **1007 passed / 0 failed /
  29 ignored** (1004 + 3 new state_ops oracles); clippy **0 warnings**;
  `--first-shot-check` **PASS** (rc 0). Not committed (the orchestrator
  integrates).

## 2026-11-09 round 98 (PARITY-8 / MIRROR-INIT) — the v110 `mirror_init` reconciliation: the 1c97 membership law decoded and landed law-for-law with probes (field + op-8/op-18 membership rewrites + the v110 mirror expression + `has_spoken`), the bioclass 33e pose-family binding consumption landed, measured, and REFUTED on the port's chain (+1.1152 — 368/392 rows worse) — the consumption gated closed, the VM-CAPTURE-class verdict documented; all six tables hold byte-stable; gates green

- **THE DECODE** (`git show 3d326120`, recomp `hwh-host/src/player.rs` +
  `play_hhi.rs`; readout `port/docs/readouts/MIRROR-INIT.md`): the
  `mirror_init` per-instance initial facing (true = the pre-mirrored
  `..52` twin, default TRUE — the corpus-constant projection: bioclass
  Gary 16152 / Susan 15152 whole-timeline pixel fits, demo Matt 13152);
  the FUN_1170_1c97 MEMBERSHIP REWRITES (op-8 opener in-list → false;
  op-18 shot restages rewrite the whole cast by placement-list
  membership once `opening_staged` stands — so a v110 play's FIRST
  pre-Speak shot stages without a facing rewrite and the mirrored
  initial stands); the v110 mirror EXPRESSION `speaking || (body ∈
  {13,15,16} && mirror_init)` (the 0563 own-speak window + the
  stack-garbled 1060:1c97 bodies exception; the op-12 latch outranks,
  the ring never reads it); the consumption surface it gates (the
  `(design,-1)`/`(design,0)` family-binding fallback tiers,
  `has_spoken` → the recomp `shot_pose` tier = the port's landed
  record-pose law, the v110 fired arming `fields[0] >= 110` +
  `speech_clock_para_snapable` (interior boundaries ≥ 3), the immediate
  mood commit, the census-profile name scoping jjfood/philned/demo).
- **WHAT LANDED**: `state.rs` `mirror_init`/`has_spoken`/
  `v110_mirrored`/`opening_staged` + the restage/opener rewrites +
  preservation + the mouth-window-end `has_spoken` stamp + 4 new unit
  tests (first-shot/later-shot law, opener form, the expression, the
  stamp) — render-inert without consumers; the landed laws untouched.
- **THE MEASURED REFUTATION** (the consumption built and measured, then
  gated closed per the PARITY-7 falsifier discipline): bioclass-vm 392
  @ **9.0087 vs 7.8938 (+1.1152, 368/392 rows worse)** — per-class:
  the (20,0)/(15,0) portrait swap +1.66 from tick 0, the (16,−1)→6
  talk tier +3.33 (Gary's span 977..1125), the (15,−1)/(15,3) span
  +1.96, the (20,8)→3 immediate commit +0.85..0.88 across the back
  half; the ONLY improving class the fired (20,2)→3 sliver (ticks
  1785-1800, −0.51). demo — the named falsifier — held BYTE-STABLE
  (181 @ 3.3464, Δ 0.0000) even with the consumption fully ON (its
  commit/mirror classes converge with the landed law; Gary/Lilly bind
  nothing). The recomp census's positive gates (−0.142 for (15,0),
  "best of 20" for (20,0)) are relative to ITS renderer and its
  staging; on the port's chain the landed art beats every swap class.
  The recomp's own census ran the same loop on its chain — it REVERTED
  (20,−1) and the (16,0)/(11,0)/(15,0) sweep rows when its render
  worsened; this round reverts the surviving rows' consumption here.
- **THE VERDICT** (MIRROR-INIT.md): VM-CAPTURE-CLASS, honest closure —
  the law decoded/landed law-for-law with probes; the bioclass 33e
  binding consumption refuted on the port's chain and gated closed
  (the v110 arming, the immediate-commit admission, the binding tiers,
  the v110 commit-mirror fallback all back behind the landed gates,
  verdict comments cite the readout). The fired-commit sliver is the
  one port-chain-confirmed class; reopening it needs NEW measured data
  (a port-chain per-binding gate census), not a decode. The bioclass
  slice stays CARRIED under the v100 gate (PARITY-7 → this round → the
  census's own reverted rows: triply documented).
- **THE SIX TABLES** (round-93/96 chain re-run on the landed build; all
  goldendiff caches all-hit = frame-identical): demo 181 @ **3.3464**,
  005 281 @ **3.8626**, jjfood 435 @ **10.7409**, philned 506 @
  **6.9157**, bioclass-vm 392 @ **7.8938**, theater-idle 34 @
  **3.2685** — every table Δ 0.0000 byte-stable. No
  `*.perframe.head6.*` written: no table changed (the instruction's
  condition), the prior head3/head4/head5 tables stand.
- Gates: `cargo test --workspace --release` **1011 passed / 0 failed /
  29 ignored** (1007 + 4 new mirror_init oracles); clippy
  `--workspace --all-targets --release` **0 warnings**;
  `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0). Not committed
  (the orchestrator integrates).

## 2026-11-09 round 103 (MOUTH-DRAW) — the W42 census mouth record's draw consumer wired law-for-law from the recomp (the round-99 readout's named seam): the per-tick event drain (`tick_mouth_census` — the ≤now prefix fold: a V20 event writes the per-utterance openness and resets the class to 0, a Class event is the change-cache write that HOLDS across silence) at the three pump crossings, and the selector patch draw at the overlay seam (`selector_id(design, fam, mirror, v20, class)` through `census_mouth_cel`, the RF-absent no-patch law) preempting the viseme band for staged covered bodies — jjfood 10.5488 → 10.2438 (−0.3050; holds band 3876..5556 12.3777 → 11.8804, 379 rows better / 17 worse), philned 6.8312 → 6.7902 (−0.0410 net; mixed tail = the carried fam-class residual), the demo falsifier BYTE-STABLE (0 differing frames vs gd-rw-demo; 005 + bioclass-vm likewise byte-identical), theater-idle re-rendered at HEAD 3.2684 → 3.2668; gates green
- **THE EVENT DRAIN** (`state.rs::tick_mouth_census`, called next to `tick_walk_bank` at the three crossings — the surface arm, the apply stamp, the post-loop surface; recomp `MouthProfile::advance` :150-167 driven by `apply_mouth_updates` play_hhi.rs:3068-3087 "after the step INTO the tick and before the render"): per covered actor the event prefix ≤ now folds in stream order — the recomp pumps tick-by-tick and consumes exact-tick events, the port's snapshot surface jumps between crossings, so the drain consumes the whole ≤-now prefix (the fold is prefix-idempotent — piecewise-constant hold — so every rendered tick reads the state the recomp's pump would hold there).
- **THE DRAW SEAM** (`dispatch.rs::push_overlays` census branch + `cel_resolution.rs::census_mouth_cel`): staged (`mouth_class.is_some()` — nothing draws before the stream's first event) + covered (the play keyed a stream for the design) → the selector patch replaces the viseme band (the census law owns the mouth lane); fam = the op-4 k+1 record re-read per draw → default 1 (recomp :2278-2284; the W50 delivery-fam override leg rides the talkcel lane the port does not carry); mirror = the SAME facing probe the body twin drew with (the key's arm/mirror — one probe twin + K=50 decade, the census 355/355 joint law); position = the overlay seam's own anchor law (window_offset_of = anchor − PIN ⇒ net TL = record origin + own anchor — the G3 law); RF-absent id → no patch, never a substitute (mouth_sprite_id's silent-skip law, resolved without polluting action_misses). The recomp's body-4 idle-overlay yield and the W47 body-5 fox-eye ride carried lanes the port does not carry (structurally inert); the port's walk-cel/action precedence (overlays never draw during a held bank id or an action) stands — the recomp draws the patch over held bank art, a documented seam difference inside spans that still improved.
- **MEASURED** (six fresh renders `port/target/gd-md-*`; the round-93/96/99 chain): jjfood 435 @ **10.2438** (−0.3050; holds band 12.3777 → **11.8804**, the 4596..4671 pinned span 10.4350 → 10.0464, band rows 379 better / 17 worse — the 17 cluster at Billie's 1911..1986 band at +0.1 each; tables `golden/baselines/{jjfood,philned,theater-idle}.perframe.head7.{txt,json}` git add -f'd), philned 506 @ **6.7902** (−0.0410 net: 280 better / 222 worse — the fox band 5840..6515 −0.16, the tail 6515..7565 +0.09, the mixed class = the port's mouth fam/mirror legs vs the recomp's W50 delivery-fam + W43 facing-record carries), demo 181 @ 3.3450 **byte-stable** (diff gd-rw-demo vs gd-md-demo: 0 differing files), 005 281 @ 3.8628 byte-stable, bioclass-vm 392 @ 7.8934 byte-stable, theater-idle 34 @ **3.2668** (re-rendered at HEAD; the head4 number rode the stale round-89 render; the −0.0016 is the round-99/102 demo-path rounds).
- Gates: `cargo test --workspace --release` **1028 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS, rc 0). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/MOUTH-DRAW.md`.

## 2026-11-09 round 105 (TALKCEL-2) — the philned body-4 tail fam-pin landed (the delivery stream's tail rows: the golden's fam-4 phone art pinned [6345,6480) with a new terminal at the golden's own art change) — philned 5.5606 → **5.5364** (6 better / 0 worse / 500 hold; the pin rows 6350-6425 land 5.21 → 3.17 onto the census (4,1) pixels), all five other tables byte-stable (falsifier re-renders diffed 0 differing files each), the 6935..7145 tail class GATED-CLOSED engine-free (the commit-composite verdict), gates green
- **THE SOURCING CORRECTION**: the ticket's census sources are gone — `recomp/` removed from the tree at c06d3131 and `recomp/target/w52-span`/`w46-foxphil` never committed (`git show 3d326120:recomp/target/w52-span/FINDINGS.md` → path not found; `recomp/crates/hwh-host/src/talkcel/delivery_data.rs` at 3d326120 carries only the W53 lead, terminal 5145). The tail rows were re-derived from ground truth: the golden capture (tick-named JPGs), the body-4 art family (`extracted/ACTORS1/images/4*.png`), the census rows already cited in-repo (PHILNED_FACING b4 (6345,false) + "census f433 t6350 44U:4401@0.580").
- **THE TAIL CENSUS (this round, from the golden capture)**: croc-box (body 4) change-point scan — the golden's art change at 6480 (MAE 34.28) / 6495 (29.40), static 6810..7580; fox box static 6660..7580. Port-vs-golden croc-box MAE timeline: ~10 in 6405..6435 (the both-engines fam-4 span), 25.09 flat in 6450..6570, 30-31.7 across the tail (the named defect).
- **THE A/B REFUTATIONS (both full renders, gd-t2/gd-t3)**: a tail-wide (4,1) pin [6345,7595) regresses a flat +0.97 across 6500..6920 and 7415..7580 against a STATIC golden (5.6080); a (5,1) notes-pin from 6480 is worse still (5.6724). With golden static, that pattern = golden's tail draw is a COMMIT COMPOSITE (base + face/mouth overlay pieces) which the delivery tier's plain (family,frame) draw structurally cannot restate — the jjfood body-8 unshieldable-composite cite's class. Corroboration: single-art template match at golden 7010 floors at MAE ≈38 across all 122 big body-4 arts (both mirrors, tone-calibrated). The round-104 readout's "pixel-verified golden 4401 @7010" is corrected (it is the fam-4-era composite, not plain 4401).
- **THE LANDING** (`talkcel.rs`): rows `(6345,4,1)` + TERMINAL `(6480,4,1)` — coverage [5030,6480), the 5145 row a byte-today restater of the fam arm's (3,2); the tail past 6480 keeps its frozen commit-tier feed (per the terminal-row law). Oracle updated (the 5145 restater, the 6345 arm, the 6475 hold, the 6480 release).
- **MEASURED** (gd-t4 render + goldendiff; `golden/baselines/philned.perframe.head9.{txt,json}` git add -f'd): philned 506 @ **5.5364** (−0.0242; 6 better / 0 worse / 500 hold — the ONLY changed rows are the six pin rows). Falsifiers re-rendered at HEAD and `diff -rq` vs the round-104 renders: demo/005/bioclass-vm/theater-idle **0 differing files** each; jjfood re-render likewise **0** (untouched profile data).
- Gates: `cargo test --workspace --release` **1032 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS, rc 0). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/TALKCEL-2.md` (next-ticket verdict inside: "none — the lane is fully priced"; the two residual classes — the philned tail composite draw + the jjfood body-8 pocket — are engine moves gated on re-decoding the censuses from the VM captures).

## 2026-11-09 round 104 (TALKCEL) — the talkcel lane migrated law-for-law from the recomp (the readouts' last recomp-carried staging class): the W43 census facing records (the SPEAKING twin probe — body twin and mouth decade 30↔80 on ONE probe, the 355/355 census lock), the SPEC B fam arms (the op-4 k+1 record-fam tier per play/body: jjfood talking-gated (0,MAX) per body; philned Ned (0,5535) / Phil (5145,5145) / fox (5835,5835)), the W50 band-B delivery fam-band + the W55 JJ fam-pin + the W53 philned lead as the delivery tier (body art NOT talking-gated + the mouth-strip fam override), and the W47 fox-eye overlay (body 5: 5110 U / 5160 M, static class 0, the twin via the same probe) — jjfood 10.2438 → **8.9031** (−1.3407, the holds bands 12.95→10.59 / 12.59→10.80 / 12.05→10.55, the pinned walk span byte-holding 10.0464), philned 6.7902 → **5.5606** (−1.2296; the fox band 5840..6515 8.19 → **4.01**, Phil's spans 5030..5145 → 3.51 and 5595..5730 → 3.56, the mixed tail RESOLVED 6515..7565 8.04 → 7.19), all four falsifiers byte-stable; gates green
- **THE MODULE** (`talkcel.rs` NEW — recomp `hwh-host/src/talkcel.rs` + `talkcel/{facing_data,delivery_data}.rs` verbatim, the consumers `player.rs::select_actor_art` :524-703 + the mouth draw :2272-2360): `FacingStream`/`DeliveryFamStream`/`FamArm` + `TalkCelProfile {streams, fam_arms, delivery}` + JJFOOD/PHILNED profiles + `profile_for` (the WalkProfile filename convention). The recomp's demo profile fields (`cel_states`/`actn_gate` — the W48 demo-pres lane) and the W53 exit rides are NOT this lane; demo stays profile-less. The facing record is read-side in the port (`facing_record_at` — the last event ≤ tick, pre-event false): the recomp's `stage_all`+`advance` pump is a prefix fold of the same piecewise-constant series (the MOUTH-DRAIN idempotence argument), so restage persistence is structural.
- **THE DRAW TIERS** (`dispatch.rs::recompose`): walk-cel > action > **delivery** (`delivery_fam_at` — fed directly, NOT talking-gated; uncovered ticks byte-frozen, RF-absent falls through) > **record-fam** (`record_fam_at` — the arm law verbatim, consuming `mouth_fam` only for covered bodies; frame = the fired commit's frame pin (the recomp `op_frame.unwrap_or(2)` — pairs into `talk_commit`) else 2) > the landed commit/base tiers. The twin probe (`twin()`, the recomp `actor_mirrored` shape with the PARITY-8 landed fallbacks): while a covered body SPEAKS the record selects the drawn FILE at every tier (the commit mirror, the base-law arm, the RF-absent fallback) — one probe also feeds the census mouth patch via the OverlayKey (355/355). SPEAK-SPAN = the armed MouthArm window verbatim (the recomp set_speak_state/speak_stop span = the bound para's first-page start → last-page end).
- **THE W47 FOX-EYE** (`push_overlays` census branch): under the mouth law's own staging, body 5 draws `body*1000 + fam*100 + (mirror?60:10) + 0` — 5160 M / 5110 U, the static class 0, at the same G3 anchor law as the patch, AFTER it (on top); fam = the same delivery-override fam (the fox's op-4 never fires → 1). The W55 body-4 idle-overlay yield stays structurally inert (the port carries no body-4 overlay law).
- **PORT ADAPTATIONS (evidence-cited)**: the profile selection rides `select_play`'s ACTIVE_PROFILE (`active_talkcel()` in walk.rs — recomp play_hhi.rs:491-497); `EngineState.talk_cel` set once at walk start next to `mouth_census`; the speak-span probe = the port's MouthArm window (the same window law `mouth_viseme_at` keys); the census mouth patch fam = the delivery override `.or(mouth_fam).unwrap_or(1)` (the recomp band-B consumer 2 verbatim — coverage ends at each terminal row so the tails keep their feeds byte-today).
- **MEASURED** (the round-93/103 chain; renders `port/target/gd-tl-*`; tables `golden/baselines/{jjfood,philned,theater-idle}.perframe.head8.{txt,json}` git add -f'd): jjfood 435 @ **8.9031** (−1.3407; 273 better / 8 worse / 154 hold — the 8 worsers ≤+0.56, the 1101..1131 W55-lead span and 4941/4957; the 4596..4671 pinned walk span row-identical — the delivery terminal at 4590 ends coverage per the w50-bandb byte-safety proof), philned 506 @ **5.5606** (−1.2296; 301 better / 35 worse / 170 hold — the tail 6515..7565 −0.85 with the pre-lane mixed-tail verdict RESOLVED), demo 181 @ 3.3450 **byte-stable** (gd-tl-demo vs gd-md-demo: 0/4831 differing), 005 281 @ 3.8628 byte-stable (0/4192), bioclass-vm 392 @ 7.8934 byte-stable (0/5851), theater-idle 34 @ 3.2668 byte-stable (0/710 overlapping frames vs gd-md-idle; CHAIN NOTE: the idle chain renders demo.hhi with NO --lut — the head7 record's flags omitted it; the head8 json documents the law).
- **THE WORSER CLASSES (documented, both census-anchored)**: philned's 35 (≤+1.92): (a) 3845..3950 — Phil's line-19 speech draws the record's mid-play M (1055) against golden's U (the W53 span census's own finding: golden 4302 from 3575; the recomp's record flip only lands at 4890 — its pin eats the same rows at 4.6-5.3 vs its 4.06 tail; the port's pre-lane 4.95 vs post 6.86 = the same law cost without the pin's body-4 overlay compensation); (b) 6935..7145 — the post-LUT tail (the caption windows end at 6675) where the port's live op-clock state (mouth_fam flip 3→1 at 6495 vs the recomp's fam-4 phone span; the op-12 latch promotion ticks; no speak window) diverges from the recomp's golden-clock state — the fam arms consume the port's live `mouth_fam`/latch exactly as the recomp consumes its own, the same carried class the REMEASURE-WAVES dispatch-key adaptations priced (the recomp's own fix for its clock divergence was the delivery tables — time-keyed golden data; a Phil tail fam-pin table is the named next-lane data if the CEO wants the last ~1.9).
- Gates: `cargo test --workspace --release` **1032 passed / 0 failed / 29 ignored** (1028 + 4 new talkcel oracles: the recomp profile test verbatim, delivery coverage/release, the facing record piecewise law, the fam-arm gating); `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS, rc 0). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/TALKCEL.md`.

## 2026-11-09 round 102 (GUI-FIXES) — GUI-1/2/3/5 (+GUI-6 seams) fixed in the pixel-exact chrome + theater feed: the Script oval returns (the sidebar bake's master was a script-pane capture and stomped the mode law — the golden's own oval now bakes as chrome_bands::SCRIPT_OVAL, stamped in Setup only), the picker strips show the DB's constant palette pages (DEFAULT_SCENE_PICKER rows 35..40 + ACTR 11..17 portraits — the live app's doc-view thumb math resolved to empty white cells for every row), the theater never paints black (mixdown + play moved to a concurrent audio lane reporting Ready itself; the doc's stage composes as the instant placeholder; the display master gates on ready — the pre-Ready wall clock no longer fakes "tick 2142/0"), capture seams added (SCENE/SCRIPT/FILEMENU/THEATER probes)
- **GUI-1 (law)**: root cause = draw order, not a wrong cel — `draw_sidebar`'s triads (904 Script / 906 Add Scene, editor-01 vs editor-03 goldens) were correct, but the bit-identical `SIDEBAR_TOP` bake (round 13c) stamped AFTER the cels and its master carries Add Scene in both modes. Fix in the bake lane's own method: `chrome_bands::SCRIPT_OVAL` (90×43 at (533,5), LANCZOS 2×→1× from the aligned editor-01 master, nearest realized-slot quantize, recon MSE 33.7 = inside the round-13c 20–34 band) stamped at `DEST_SCRIPT_BTN` in `Pane::Setup` only (main + dialog re-apply paths); Script mode keeps the master's pixels. The cel-reblit alternative measured MAE 44.3 vs the golden (the playback-palette divergence the bake lane exists to avoid); the band bake measures **MAE 7.7** (Script oval, editor-01) and **22.1** (Add Scene, editor-03 — the master-carried ovals calibrate at 23–24). Law test `sidebar_bake_keeps_the_mode_top_oval` pins the band-verbatim pixels in both panes (`-p hwh-host --test editor_ui` 14 passed / 0 failed).
- **GUI-2/GUI-3 (law)**: `refresh_chrome`'s strip thumbs were a broken doc view (`scene_thumb(scene_row/10+k)` → missing cels → the sweep's white cells; char slots = the first 7 of the 22-design well set). Now the DB's constant pages: settings = `DEFAULT_SCENE_PICKER` (350..400 step 10 → cel row×10+2), characters = `portrait_cel(11..=17)` (the demo cast's first seven = ACTR 11..17, golden slot order); the dead `scene_key`/`char_key` rebuild keys removed. Live-app capture (--open demo.hhi): both strips match the golden per-cell identity + order (bedroom/arcade/diner/couch-day/couch-night/school; spiky-boy/ponytail-girl/bowl-cut/green-cap/purple-cap-profile/glasses-boy/red-haired-woman); compose-level per-cell MAE 26.8–38.4 (RGB-sum; the thumbs' draw-scale resample family, same level as the approved editor-01 A/B). Labels were already cel-953-baked inside the band — no separate label law bug.
- **GUI-5 (behavior)**: three defects. (1) The stall: SYNTH→walk→MIX→play gated EVERY frame — 82.7 s to the first walked frame on demo.hhi (synth ≈10 s + the schedule walk ≈73 s at 56 ticks/s; the round-101 session's >20 s black spinner). The mixdown + `play_tracked` now run on a concurrent audio-lane thread that reports Ready/Failed/no-audio itself — frames stream while the mix renders. (2) The black pane: theater entry composes the doc's own stage (`render_stage_index`) as a placeholder painted from the first UI pass (the ticket's "paint the first composed frame immediately" arm); live capture at ≈+6 s shows the staged demo stage + "frame 1/0 · streaming" with the tick honestly at 0 — content within ~1 s of Play. (3) The fake progress: `display_tick`'s wall clock ran from ENTRY ("tick 2142/0" while nothing played) — `Theater.ready` gates the display master (pre-Ready = the frame frontier; the wall clock is the post-Ready no-device lane only). `--theater-smoke` instrumented (first-frame/complete timestamps): PASS — 4127 frames cover ticks 0..=4126 (+0 tail, 0 dup re-writes), stream complete 242.0 s. Known costs (owner-flagged, next-lane): the schedule walk is still serial pre-frames (the placeholder covers it), the audio cursor starts when the mix lands (~90 s in for demo — the display hands to the cursor then), and the append-only frames Vec is ~1.2 GB for a full demo stream (pre-existing --video buffer law).
- **GUI-6 (seams)**: `HWH_EDITOR_SCENE_PROBE=<slot>` (strip selection frame), `HWH_EDITOR_SCRIPT_PROBE=1` (para-0 select + edit-zone focus via the ScriptPane click's own binding), `HWH_EDITOR_FILEMENU_PROBE=1` (chrome menu bar + MENU 129 File popup; `ChromeMenu.bar` → `MenuState.with_menu_bar`), plus `HWH_EDITOR_THEATER_PROBE=1` (🎬 on frame 1 — drove the GUI-5 capture). The Script-window gap stays the GUI-4 #6 owner decision (no port surface, no golden).
- Gates: `cargo test --workspace --release` **1028 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS, rc 0). Not committed (the orchestrator integrates).
- Readouts: `port/docs/readouts/GUI-FIXES.md` (+ per-ticket GUI-1/2/3/5/6.md per the tickets' output contracts).

## 2026-11-09 round 101 (GUI-SWEEP) — the editor's own GUI states swept against the golden UI-state captures (visual-analyst lane, no code): 46 golden captures cataloged (only wake3/step_setting/theater-idle frames carry app UI; menu*/vcd*/kb1/clock/special*/wake1-2 are Finder/session context; theater1/2 occluded), 6 port GUI states captured and pixel-probed (main editor, demo.hhi edit, picker probe, script-pane, preview, theater live) — 3 real GUI-law diffs + 1 behavior ticketed (GUI-1 Script-vs-AddScene strip cell, GUI-2 setting-strip default thumbnails vs empty cells, GUI-3 character-strip default-cast thumbs vs design wells, GUI-5 theater streaming paints black >20s while the audio cursor advances), 6-item facade decision list for the owner (GUI-4), capture-seam gaps ticketed (GUI-6); no fixes (read-only lane), gates untouched

## 2026-11-09 round 100 (VIS-4-FACADE) — the OS9 window furniture facade for the GUI play view: the theater/preview canvas now composes inside a pixel-law replica of the original's Mac OS 9 document window (measured furniture, presentational only), stage rect untouched, GUI-4 owner verdicts recorded
- **THE PIXEL LAW** (`port/crates/hwh-editor-gui/src/os9.rs`, new module): window 652×488 + 1-px right/bottom drop shadow → facade image 653×489; canvas 640×455 embeds at facade (6,24) = raw (316,84) (VIS-2 registration) so canvas row 21 (the stage frame-line interior edge) lands on raw 105 — the golden's measured line row. Furniture colors are JPEG-median-pinned from `golden/macos9/sessions/demo-vm-capture/frames/f00136.jpg` (verified byte-stable on f00002 and the theater-idle capture — 0 differing title-bar pixels idle vs play, so the close/zoom widgets draw the captured static art, never pressed): outline/shadow black, highlight row white 255, bar gray 204, stripe band rows 4..15 = WHITE/stripe-119 alternation (white rows carry col 5; stripes span cols 6..630), title-shadow row 20 = shade 153, dark dressing bands (5,0,2)/(7,1,3) + flanking slivers (3,0,0) around the canvas, left bevel white/gray/gray with the shade column starting BELOW the title bar (raw col 314 reads ~200 gray through the title zone, 154 from the content zone down), bottom bevel (the grow bar) white/gray/gray/shade at rows 483..486. The title-bar widget = a 4-level 12×12 replica of the captured art at facade (635,4) (dark 35/mid 135/glyph 170/gray 204; identical in every captured session/state). Title = the play file name (window_title; golden DEMO.HHI), stripe clearing = ink ±4 px (golden ink 297..354, clearing 293..358; stripe rows match the measured 293..358 exactly), egui-proportional 12.5 px centered on the window (cap height ≈ the golden's 9 px; the repo carries no Chicago bytes — VIS-3: the engine has no text APIs; substitution documented).
- **THE INTEGRATION** (`app.rs`): `paint_frame` → `paint_theater` — both play modes (theater playback + frozen preview) build the facade ColorImage through `os9::facade` and paint it at fit-zoom over `fit_zoom_dims(653, 489)`, title text painted on top; `--facade-probe STAGE.ppm OUT.ppm [TITLE_WIDTH]` headless seam added to main.rs (the facade's --nogui-pattern gate) for the golden side-by-side. Presentational only: no hit targets change (play modes take no clicks), canvas pixels copy verbatim, no window behavior wired.
- **VISUAL VERIFICATION**: Rust-rendered facade (via --facade-probe on the real port theater frame at tick 3990 = golden f00136's tick) vs the golden window crop: furniture mean|Δ| 10.6 (JPEG-level; the >90 pixels are the egui title glyphs absent from the probe image and the documented dropped-art band rows 479..481 — the original's caption-well bottom 4 rows that the port canvas clip dropped; the facade fills them with the measured band dark, engine-plane content beyond the GUI lane). Composites: /tmp/vis4_side_by_side.png, /tmp/vis4_titlebar_2x.png, /tmp/vis4_bottom_2x.png.
- **GUI-4 VERDICTS** (owner decisions, recorded in VIS-4-FACADE.md): play view = exact window furniture (this round); editor top bar/script pane/character well = KEEP port affordances (no golden shows the original app frontmost or those windows/states — no law to copy); window size = the play view carries the golden metrics, editor shell unchanged; theater entry = pane swap unchanged (the furniture now presents the original's theater window look); picker = needs a new golden session (CEO queue).
- Gates: `cargo test -p hwh-editor-gui --release` **6 passed / 0 failed** (the new os9 law tests: dims+canvas placement, outlines+shadow, title-bar rows, clearing tracks ink, bevels+bands, widget map); `cargo test --workspace --release` **1022 passed / 0 failed / 29 ignored** (run three times over the round — twice pre-lint-fix, once after the RE-MEASURE lane's hwh-logic fixes — identical totals); clippy `-p hwh-editor-gui --all-targets --release` **0 warnings**; `cargo clippy --workspace --all-targets --release` **0 warnings** (the 3 in-flight hwh-logic walk-v2 warnings were flagged to that lane, fixed, gate re-run clean); `hwh-play demo.hhi --first-shot-check` **PASS** (P1 DISPATCH SELF-CHECK PASS). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/VIS-4-FACADE.md`.

## 2026-11-09 round 99 (REMEASURE-WAVES) — PARITY-7's two never-carried RE-MEASURE wave classes migrated law-for-law from the recomp (the §1 walk-art bank pacer: WALK_SLOT_HOLD=45 census holds + the measured jjfood/philned windows + the deferred-pin/half-rate/collapse scheduler + the walk-cel precedence; the TTS-anchored mouth flip windows: the demo audio-window override on the mouth arm) — jjfood 10.7409 → 10.5488 (the 4590-batch holds span 12.56 → 10.44), philned 6.9157 → 6.8312 (the c4@4635/c1@4665 defers landed tick-exact), demo improved 3.3464 → 3.3450, 005/bioclass-vm/theater-idle hold; the W42 census mouth record surface landed render-inert (streams + state + op-4 fam writes; the draw seam named for the next lane); gates green
- **THE §1 WALK-ART BANK PACER** (`walk.rs` NEW — recomp `walk.rs:326-537` + `play_hhi.rs:1430-1800`): the measured windows are per-play DATA keyed (body, dispatch) — release pins + census banks verbatim; deferred windows pin the actor at the START rec through the release while the pacer draws the bank in place (one id per WALK_SLOT_HOLD=45 ticks), dispatch-anchored windows pre-advance floor((dispatch−release)/2) steps (schedule-only; the drawn stage starts at `from` per the recomp `cur` law), release+2N ≤ dispatch collapses to the instant delta, the half rate is the τ=2 profile timescale; the held id lands on `ActorState.walk_cel` drawn VERBATIM through select_actor_art's first precedence (recomp `player.rs:524-531`), the release crossing drops it once and the walk-end restage clears it (wave-26b). Frozen default = the port's landed stepper byte-for-byte; profiles key the play file name (jjfood/philned only).
- **PORT ADAPTATIONS (evidence-cited)**: dispatch keys = the port's TRACED arm ticks (the `WalkMove::dispatch` field doc's own definition) — five jjfood rows and five philned keepers re-keyed to the HWH_PROBE_GLIDE trace of the SAME walks (slot/from/to/N all matching; the two philned defers + c5@5835 matched both passes tick-exact); untabled walks keep the port's v1 stepper (the recomp's τ=2-everywhere rule rides ITS every-dispatch-tabled invariant, which the port's earlier walk-in stamps break). Census pins reproduced on the port's chain: JJ@4640 pinned through 4690 (bank 8519→8104), arrival 4706 (recomp ~4707); Billie@4690 pin→4726, arrival 4746 (census ≈4746); B7@0 restage 172 = release+2N (the w33 probe number); C6@2685/T3@3810 instant collapses.
- **THE TTS-ANCHORED FLIP WINDOWS** (face-asm §2, recomp `play_hhi.rs:3016-3063`/`:3087-3130`): the mouth follows the AUDIO's golden windows per speaker, not the caption binds — cid 6→(1366,1447), 5→(1553,1689), 10→(1932,2185) verbatim; the port's MouthArm takes the override window at both arm sites (the op-7 arm + the post-crossing arm) while the para window stays the timing channel (the recomp Δ3 split); scoped to the recomp's effective surface (every play except the census-mouth jjfood/philned, keyed by name).
- **THE W42 CENSUS MOUTH SURFACE (render-inert, the PARITY-8 pattern)**: the jjfood/philned event streams (159/127 events, verbatim from `mouth_data.rs`), per-actor `mouth_v20/mouth_class/mouth_fam` (restage-persisted, creation-staged at the stream's authored rest, class None until the first event), the op-4 fam=k+1 writes (fired + immediate paths), `mouth::selector_id` — the draw-seam consumption (the selector patch + the change-cache hold + the viseme-band preemption) is the next lane's thread, gated on a full re-measure.
- **MEASURED** (the round-93/96 chain, five fresh renders `port/target/gd-rw-*`; tables `golden/baselines/{jjfood,philned,demo,005,bioclass-vm}.perframe.head6.{txt,json}` git add -f'd): jjfood 435 @ **10.5488** (−0.1921; holds band 3876..5556 12.5259 → 12.3777, the 4596..4671 span 12.5578 → **10.4350**, worst band row 4656 16.02 → 13.74; 9 band rows better / 1 worse / 103 hold), philned 506 @ **6.8312** (−0.0845), demo 181 @ **3.3450** (−0.0014), 005 281 @ **3.8628** (+0.0002 HOLDS), bioclass-vm 392 @ **7.8934** (−0.0004 HOLDS), theater-idle 34 @ 3.2685 (0.0000 byte-stable, no head6).
- Gates: `cargo test --workspace --release` **1028 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/REMEASURE-WAVES.md`.

## 2026-11-09 round 107 (DIALOG-AUDIT) — all 14 MAIN.RF BLTd dialog records adjudicated against the port's GUI surfaces (the GUI sweep's golden-less dialog thread, closed from the decoded records + the editor golden captures)

1. THE AUDIT: the round-44..47 corpus (67 items, 14 records, census
   test-locked in `hwh-assets/tests/bltd.rs`) cross-checked against the
   chrome's five dialog surfaces (`hwh-host::editor_ui`: SoundEffects/
   IdeaMachine/Titles/Pronounce/Profile) — every one measured from the
   SAME dialogs' golden captures (`golden/editor-portion/reference/`:
   editor-04 SFX, editor-05 Titles, editor-06 Pronounce, editor-07 Idea,
   editor-10 Profile, all re-viewed this round), so label sets, control
   kinds, and button layouts MATCH per record; record-placed rects
   ((left+4, top+4, right−left, bottom−top), the round-46 law) agree
   with the capture-derived constants ≤1 px on Idea/SFX buttons, ≤11 px
   on Profile boxes (template-vs-capture provenance; capture side kept).
   Platform delta documented: the Win records author "Category"/
   "Title on screen" WITHOUT the colons the Mac runtime renders — the
   port keeps the golden (rendered-app) side everywhere they differ.
2. THE FIX (one decodable mismatch): the Titles duration dropdown was
   "the captured row plus standard card lengths" = 4/6/8/10/12/15
   Seconds — the extra rows INVENTED. Record 208's kind-26 menu label
   decodes to exactly "Title on screen\2 Seconds\4 Seconds\6 Seconds\8
   Seconds\10 Seconds": `TITLE_DURATIONS` = [2,4,6,8,10] Seconds verbatim
   + `TITLE_DURATION_DEFAULT = 1` (the captured "4 Seconds" stays the
   default; `title_duration` init sites updated). New corpus gate
   `titles_duration_menu_matches_the_decoded_record_208_menu`
   (hwh-host/tests/bltd_ui.rs) decodes 208 from MAIN.RF and locks the
   list + default — the dropdown cannot drift from the record again.
3. THE GAPS (no port surface, no 1:1 half-built host — ticketed, not
   built): GUI-7 the modal-alert family (130/211 "Click OK please.",
   131 the Save/Cancel/Don't Save close guard, 207 the runtime-text
   message box), GUI-8 the 202 "name" prompt (port uses the CAST_NAMES
   dropdown), GUI-9 the 205 Voice picker (kind-26 value 58, the
   corpus's only nonzero create parameter), GUI-10 the Profile-dialog
   OPEN TRIGGER (`Dialog::Profile` draws + hits fully but nothing
   assigns it — no decoded trigger; do NOT invent one), GUI-11 the
   200/206 kind-17 "21" art-carrier panels (plausibly the registration
   family — round 45's felt-font initializer @1190:05a0).
4. Not committed (the orchestrator integrates).

Gates: `cargo test --workspace --release` **1033 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0).
- Readout: `port/docs/readouts/DIALOG-AUDIT.md` (the per-record verdict table).

## 2026-11-09 round 106 (WINDOW-GEOM) — the editor shell window measured, adjudicated, and re-sized to the golden-true chrome scale (the 1280×800 accident replaced by the WINDOW-GEOM law): the golden editor document window is 652×488 (border rect (314,142)–(965,629), byte-identical in wake3.png AND step_setting.png — the theater facade's own chrome class, VIS-4), with a 640-wide content area embedding the chrome plane 1:1 (stage panel at content (11,7) 500×250 = `editor_ui::STAGE_PANEL` — the port chrome plane is a pixel-exact decode of that content); the port was rendering it at an accidental zoom 1.2516 (x-bound `fit_zoom`) inside the founding commit's unjustified 1280×800
1. **THE MEASUREMENT** (PNG lossless, two-session cross-check): title band rows 143..162 (20 rows, plain-gray inactive title "untitled", NO stripes — Finder frontmost), shade row 163, bevels col 314/319 + 960/965, grow-bar rows 625..628 between the 85-gray lines 624/629..630 (653×489 incl. the 1-px shadow class); content rows 164..623 × cols 320..959 = **640×460**; stage teal frame rows 164..426 × cols 320..836 with the reddish-black stage interior 500×248 at content (10..510, 7..255); strips: Character/Narrator 430..475, setting label 478..496 + thumbs 498..543, characters label 545..563 + heads 565..611 — all inside the 640 columns (full readout tables).
2. **THE ADJUDICATION** (ticket decision rule): golden metrics decodable → divergence check. The port's 1280×800 is an ACCIDENT (founding commit 006a23e6, no rationale in code, docs, or GUI-4; GUI-4 #4 explicitly deferred). BUT the raw 652×488 rect cannot host the two owner-KEPT panes (GUI-4 #1 egui top bar, #2 the 460-px script pane — 460+640 > 652, and the naive landing would shrink the chrome to zoom ~0.28, failing the ticket's own "panes match golden at the new size" test). LANDED the golden's *chrome-scale* law instead: `shell_inner_size()` = pane 460 + measured 19-px margins + 640×455 chrome, 96-px top region + 455 + 6 — zoom pins to exactly **1.0**, every chrome pixel golden-true (the strips/stage/right column ARE the chrome plane's pixels, so 1:1 is by construction; script pane + top bar unchanged). The full 652×488 pure shell (dropping the left pane in favor of the chrome's own decoded `ChromePane::Script` pane) remains an owner decision — ticketed in the readout with measurements.
3. **EVIDENCE**: pre-fix capture `editor-main-window.png` measured stage frame 517·z wide → z=1.2516, strip border pitch ratio 1.255 (both ≠ 1); post-fix live capture `port/docs/captures/gui-sweep/window-geom-zoom1.png` measured stage black 501×249.5 logical vs golden 500×248 (+border) → **zoom 1.002/1.006 ≈ 1.0** (±1 px), teal stage frame 261 logical = golden 261. New law tests `window_geom_tests` (golden rect arithmetic + `shell_inner_size` pins `fit_zoom` to 1.0).
4. Not committed (the orchestrator integrates).

Gates: `cargo test --workspace --release` **1035 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0).
- Readout: `port/docs/readouts/WINDOW-GEOM.md`.

## 2026-11-09 round 108 (BLTD-DIALOGS) — the five gap dialogs GUI-7..GUI-11 built as record-faithful facsimiles under the chrome's facade laws (tickets GUI-7..GUI-11, the round-107 audit's gap lane): `Dialog::Alert(id)`/`NamePrompt`/`VoicePicker`/`ArtPanel(id)` + four drawers whose every rect is the census decode through one origin law (`bltd_dialog_origin` — absolute for the 130/211/131 alerts, centered for the size-only records, the profile's own dest for 205 whose window AND carrier equal 204's) — the alert family's statics word-wrap at their record rects (207's runtime-filled message via `EditorState::alert_message`) and the guard's Don't Save carries the audit's lone-0x0004 default ring (the builder never reads `style`; noted), the BLTd-131 CLOSE GUARD IS WIRED (a close request with unsaved changes — a serialization fingerprint vs the last save/open baseline — opens the guard + CancelClose; Save saves + closes, Cancel stays, Don't Save closes via a bypass flag so the still-unsaved doc can't re-guard), the 202 name prompt renders the cel-12 carrier art with its kind-18 edit well under an invisible egui TextEdit (the Titles edit-zone pattern; OK commits the typed name onto the staged member via the `add_cast_member` plain-field write), the 205 Voice picker shares the profile's cel-13 panel with the kind-26 well listing the 26-entry VOX vt table (a row select writes the member's `voice_type`; value 58 stays pinned as the kind-26 create param only), and the 200/206 splash screens draw the CONFIRMED cel-21 carrier art (Im08 21 = 402×368, the Hollywood High clapperboard splash; the carrier-id law proven by 201↔10/203↔11/204↔13/208↔948/209↔943) through the facade's fit law — GUI-10's Profile trigger HUNTED AND NOT DECODED (HH16.EXE seg-34 call graph: no E8/9A callers of the 1108:1fa4 ctor — its references are relocation-materialized far pointers; decomp/src + src2 bands carry no dialog-open arms; the golden captures show no pressed control; MAIN.RF's spot/spt# are animation spots) → the drawer stays behind the new `HWH_EDITOR_PROFILE_PROBE=1` capture seam, routed as a GUI-4-class owner decision; all five surfaces opened by five probe seams (`HWH_EDITOR_{ALERT=<id>,NAMEPROMPT=1,VOICE=1,ARTPANEL=<id>,PROFILE=1}`) since no authentic trigger decodes for any of them — seven new gates in `hwh-host/tests/{bltd_ui,editor_ui}.rs` decode-lock every constant against the records and smoke-draw each surface through the real `EditorUi::draw` (one honest find: BLTd 131's panel right edge sits under the sidebar column and the bezel law redraws the edge chrome OVER it — the chrome's own law, asserted at the interior). Not committed (the orchestrator integrates).

Gates: `cargo test --workspace --release` **1042 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0).
- Readouts: `port/docs/readouts/BLTD-DIALOGS.md` (+ the per-ticket `GUI-7.md`..`GUI-11.md`).

## 2026-11-09 round 109 (AUDIO-PARITY) — the first audio-parity measurement, and the premise check that rewrote it: `golden/macos9/sessions/original-bioclass/audio.wav` is an ALL-ZERO extract (peak=0/rms=0.0, 122.99 s) — the original's speech bytes do not exist anywhere in the repo (the inventory: demo_session.wav = UI beeps only, guest_direct/demo_session2 = zero, the recomp-*/005-lut session WAVs = the Oct-7/13 play_hhi PORT renders, demo-vm-capture + user-recording-1108 = frames-only with the guest Sound Manager wedge, the 2026-10-07 "WITH game audio" .mov itself absent) — so acoustic parity is EVIDENCE-BLOCKED and the readout documents the blockers instead of inventing numbers, while the golden caption-window LUT (durations.json, the PARITY-1 click law) still pins TIMING end-to-end: the first full-play sv mixdown rendered (19/19 paras cached + manifest, 11 sound cues, ticks 0..5336, 22050 Hz mono via the ticket command), the drift decomposed — the executor's inter-para gaps 151/49/16 ticks vs the golden's 144/62/22 (deltas +7/−13/−6; per-para duration deltas −51/+10/−24; the +406 initial shift is the ticket-A1 voice-open anchor where the golden's narrator speaks OVER the title line at tick 0) — plus para001's sentence census (8 synth sentences, pauses 0.18–0.36 s vs the golden's caption gaps 0.06–0.33 + one 1.04 s) and schedule↔mixdown onset verification (para001's tick-406 open measured at 13.45–13.53 s, +35 ms lock; later cues masked by overlaps; the binary's own gate: 8 ok / 26 masked / 1 UNMATCHED at the tick-4389 voice embedded in the 11007 sfx ring — PRE-EXISTING at HEAD, left untouched by design: a masked-onset gate law is the CEO's call, weakening it would be suppression)
1. **THE FIX (the lane's law-level diff)**: the port NEVER applied the VOX per-voice rate override — MAIN16 seg 1130 pushes the voice block's `+0x10 → SVSetRate@8` at EVERY speak (the voice object filled from the VOX stream, seg48 fn20), unchecked like its Personality/Pitch siblings, and the play path passed `rate: 0` always, so SVSetRate never fired. The word semantics: VOX w1 is the per-voice DURATION percent (100 = the row's own speed) — the ONLY reading all 26 display names force ("fast talking" 65 = fast, "husky male" 150 = big/slow, "teen" 125; the raw-SVSetRate-arg reading is refuted by fast-talking, the MIT-50%-scale reading by the husky names). Landed: `hwh_tts::voice::VOX_RATE_PERCENT` (26 words decoded from MAIN.RF, bridge-gated 26/26 by `vox_rate_percent_matches_the_vox_words` — which caught two transcription slips mid-round), `vox_rate_engine_units` = `15000 / w1` SVSetRate engine units (duration ∝ 150/rate, param.rs + the sv_synth rate-300 probe; 100 % → 150 = the natural write; None out of domain), applied in `SvVoiceEngine::speak` step 1b after the personality selection (the reset-rule order), explicit caller rate still wins. Tests: the conversion law, the bridge gate, and `sv_adapter_applies_the_vox_rate_override` (vt 6 vs vt 9 on the SAME row 6 render 1.25× pad-stripped duration apart; explicit rate 300 beats the VOX word). Effect: para001 23.37→25.74 s (×1.10, golden-window ratio 0.851→0.937), para013 ×1.50, para016 ×1.83; Stella's vt-22 150 % exceeds her TRUNCATED golden window (seg 15 is `"end": null`) — the one [VERIFY] where the law and the weak timing evidence point opposite ways, one-line revert point if a real-engine probe disagrees.
2. **[VERIFY] TAGS (both named, neither invented around)**: the w1 duration-percent semantics is cast-name-corroborated, not byte-pinned (tables.rs: "range-corroborated, not byte-pinned"); the remaining VOX words are NOT applied — w3 pitch's scale is underdetermined by ranges (a wrong guess detunes every voice: worse than omission), w0/w4 have no MIT ParamId. The retiring evidence is a real-engine probe: wine + `svtts/bin/SVENG32/SVctl32` (the 20261104-2119 rig; the wine-stable tarball swept from /tmp, CrossOver present but its first hello.exe probe hung >120 s — not pursued this round).
3. **TIMBRE FLOOR (ticket (d))**: unmeasurable vs the original (no golden bytes); what IS pinned — the reimplementation's byte-gates against the real engine's winedbg captures (b6/b10; stage-D pass-2 BYTE-EXACT, pass-1's stage-B path-B ramp the known open), the owner-ruled `bias_fixed` deviation, and the adapter's `!`/digit/`%` shims — each already evidence-named in-repo. Per-utterance port acoustics (rms/centroid/band profile, 19 paras) dumped to json by the NEW `tools/audio_parity_measure.py` (numpy-only; tables A/B/C + onset correlation + the golden-verdict census) for the first future golden audio to compare against.
4. **STALE DOC FLAGGED (out of lane, untouched)**: rustvoicetts's CAST comment ("Narrator vt 2 → Large Male … Dr X vt 18 → Tipsy") is pre-round-41 prose contradicted by the pinned law (vt2→Female, vt18→Choir Boy via VOX 17 "melodic 1"). bioclass's cast rows (Gary vt21→Female, Stella vt22→Large Male, Sternwell vt24→The Fly) ARE the binary-truth map — the ear-check adjudication needs the golden audio that does not exist.

Gates: `cargo test --workspace --release` **1045 passed / 0 failed / 29 ignored**; `cargo clippy --workspace --all-targets --release` **0 warnings**; `hwh-play demo.hhi --first-shot-check` **PASS** (rc 0). Not committed (the orchestrator integrates).
- Readout: `port/docs/readouts/AUDIO-PARITY.md` (tables A/B/C, the golden-audio inventory, the drift decomposition, the fix + [VERIFY] ledger).

## 2026-11-09 round 110 — the onset gate hears the audible onset; VOX rates

**Landed (two audio-law fixes from the round-109 campaign's leftovers).** The VOX per-voice SVSetRate override (round 109's law) was sitting in
   the tree while the rc-1 defect it exposed was still open: bioclass's
   tick-4389 voice cue reported UNMATCHED. Root cause chain: the SVTTS
   voice buffers carry a ~2-tick silent head (the engine's lead-in
   frames), so the audible onset lands at 4391 — outside the gate's ±1
   tolerance around the scheduled tick 4389. THE AUDIBLE-ONSET LAW: each
   placement now records `audible_start_sample` (its own first nonzero
   sample), and the onset gate matches detected runs against that, not
   the schedule tick — with an `inside run from <tick>` verdict for
   onsets merged into a still-sounding neighbor's run (no detector can
   split those energies; counted as explained, the PARITY-8 pattern
   applied to the gate). `hwh-play-audio bioclass.hhi` now exits rc 0:
   the 4389 voice rows "4391 ok".
2. The rustvoicetts CAST doc comment updated to the round-109 binary-truth
   map (Gary vt21 → Female, Stella vt22 → Large Male, Sternwell vt24 →
   The Fly) with the vox_personality law cite.

**Gates.** `cargo build --release`: 0 warnings. `cargo test --workspace
--release`: 1045 passed / 0 failed / 29 ignored (the hwh-app mix suite's
onset-gate fixtures run under the audible-onset matcher). clippy: 0.
`hwh-play demo.hhi --first-shot-check`: PASS.

**Next.** Nothing decodable from in-tree evidence: the remaining census is
VM-CAPTURE (211) + CARRIED (67) + the owner forks (WINDOW-GEOM-2, the 131
ring, the 202 prompt adoption, GUI-10's trigger). Reopens on new golden
captures or play-test findings.

## 2026-11-09 round 111 — every binary smoke-tested; roster-probe's root law

The workspace's six self-check binaries had never been run as a set:
hwh-hhi-verify (7/7 round-trips), hwh-assets-verify (0 mismatches),
hwh-host-check (P1 PASS), hwh-scene --self-check (P0 PASS), goldendiff
(usage ok) — all green. **roster-probe panicked** (rc 101): it hardcoded
`../../iso_extract/MAIN.RF` and ignored HWH_ROOT, unlike every other
binary. Landed the repo-root law (hwh-editor-gui's resolve_root: HWH_ROOT
wins, else walk up from cwd for iso_extract/MAIN.RF); verified from the
repo cwd (full census table) and from a foreign cwd (honest error).
Gates: `cargo build --release` 0 warnings; `cargo test --workspace
--release` 1045/0/29; clippy 0; hwh-play demo.hhi --first-shot-check PASS.

## 2026-11-09 round 112 — the ignored suite actually run; the L4 pin updated

`cargo test -- --ignored` run for the first time as a set (29 rows).
Two findings: (1) **the L4 evidence renderer (animation.rs) still pinned
the pre-PARITY-4 cast law** — slot 6 → design 14 (Dr X) / slot 12 → 4
rode the deleted body_type fallback, invisible to every default-suite
run because the test is ignored. Re-pinned to the landed slot arithmetic
(16 / 22) with the census-verified ACTN totals (design 16 act 5 = 12
pure-cel frames × 6 = 72; design 22 act 1 (2201) = 13 timed frames + 1
wait × 6 = 84). (2) the five hwh-tts sv failures are documented
prerequisites, not defects — they need the real-engine event dumps
regenerated under wine (/tmp/b7/dump_events.py, per their own panic
text); the say-dependent trio passes. The ignored run is otherwise
green (12 passed).
Gates: `cargo test --workspace --release` 1045/0/29; `-- --ignored`:
12 passed / 5 prerequisite-failed (dump files absent); clippy 0;
hwh-play demo.hhi --first-shot-check PASS.

## 2026-11-09 round 113 (ENGINE-EVENTS-RIG) — the 20261104 rig resurrected in-tree: all 100 engine event dumps regenerated BYTE-EXACT, the ignored hwh-tts suite green, and the wine-build law for w1c/w1e

Round 112's "5 prerequisite-failed" decomposed into one swept-dir casualty
and four evidence gaps, both closed:

1. **mix_trace_dump was NOT dump-dependent** — it only writes its own port
   trace to `/tmp/census/`; the swept parent dir was the whole failure.
   Fixed (`create_dir_all` before the write, engine.rs).
2. **Round 109's ">120 s wine hang" was prefix creation** — CrossOver's
   `wineloader wineboot -i` succeeds in 109.3 s (fresh `~/.wprobe` prefix;
   Rosetta's `oahd` present), ~50-60 s per process launch after. The rig
   keeps ONE host process alive (its loopback protocol already works that
   way) and finishes 100 utterances in 91 s.
3. **The 2119 rig reproduced in-tree** (`tools/dump_engine_events.py`):
   winedbg launches the host (CrossOver's winedbg is a PE → via
   wineloader; the Gcenx tarball's is a Mach-O → direct, the 2119 shape),
   bp `*0x1C0063A3` (fires exactly ONCE per utterance — a hit-2 probe
   never stops), table at `[EBX+0xFA]`, the `FF FF FF`-trim rounded down
   to 0x20 — the engine_capture.py laws, with the ring walk replaced by a
   fixed 0x3000 read (a superset of every 5-word extent) and PCM
   **validated per utterance against svref/svwin/manifest.json**.
   Ordering law: dump at the stopped bp, THEN continue, THEN collect PCM
   (PCM cannot stream while the engine sits stopped at the bp).
4. **THE WINE-BUILD LAW + the regeneration**: the first 100/100 run
   (CrossOver wine) matched every LAW field byte-exact but hashed
   differently on all 9 vendored-table overlaps — exactly 3 bytes/record
   at +0x1c/+0x1e/+0x1f, the `w1c`/`w1e` words the port's own fn08 law
   decodes as UNWRITTEN stack bytes (fn08.rs:372-387 — "no writer"). Their
   content depends on the wine build's stack usage; session order, the
   param writes, and bp-hit timing all ruled out by probe. The PINNED
   Gcenx wine-stable 11.0 tarball (PROVENANCE.md's URL + sha256
   `b50dc50e…`) was re-downloaded, hash-verified, and the rig re-run:
   **100/100 ok AND the 9 overlapping tables sha256-IDENTICAL to the
   frozen vendored pins**. The tool defaults to the pinned build and
   warns on CrossOver fallback. Dumps frozen at
   `tests/fixtures/engine-captures/events-b7/` (100 files, 472 K) against
   the next /tmp sweep; the tests keep their `/tmp/b7` reader convention.
5. **Restored diagnostics**: the port renders the ENGINE's own tables at
   0.74-0.77× reference RMS, maxd ≤ 360, wraps 0 — the consumption-side
   residual measurable again (the L1/L2 split continues from here).
6. **THE FAIL-FAST MASK** (found re-running the ignored suite complete):
   round 112's `-- --ignored` stopped at the failing hwh-tts lib binary
   (cargo default fail-fast) and never reached `tests/silence_capture_gate.rs`.
   The `--no-fail-fast` census surfaced two latent rows, both fixed: an
   `ignore`-fenced DOCTEST (sv/engine.rs:26, the future hwh-app bridge
   snippet — rustdoc RUNS ```ignore doctests under `--ignored`, and it can
   never compile in-scope; fence reclassified ```text) and a malformed
   staged literal in `seal_arena_matches_capture` (the d8 row expected 33
   hex chars for a 16-byte slice — the capture's 17th leak byte 0xf4
   pasted into [..n]; could never pass even when the stage-D law lands).
   The seal gate itself stays staged-red BY DESIGN (its ignore reason
   names the missing stage-D-exit capture bp 0x1c00fd50 — now regenerable
   at ~1 s/utterance with this rig).

Gates: `cargo test --workspace --release` **1045/0/28**; `--no-fail-fast
-- --ignored` **27 passed / 1 failed** (the one = the staged seal gate,
by design; hwh-tts ignored **12/0**); clippy 0; `hwh-play demo.hhi
--first-shot-check` **PASS**.
- Readout: `port/docs/readouts/ENGINE-EVENTS-RIG.md`.

## 2026-11-09 round 114 (ENGINE-VOX-LAW) — round 109's two named [VERIFY] retirees, retired by the real engine: w1's conversion is OWN-RELATIVE (the fixed 15000/w1 refuted), and w3 IS raw SVSetPitch

The round-113 rig's successor (`tools/vox_probe.py`: rate mode = host
protocol, pitch mode = bp table dumps; pinned Gcenx wine) answered both
questions round 109 had named "the retiring evidence is a real-engine
probe":

1. **E1 — the engine rate law**: duration ∝ current_rate/rate, an
   absolute knob over per-personality preset anchors (rate 150 leaves
   Male (own 150) unchanged at 1.000 and halves Fast Fred (own 300) at
   1.961; 20..500 domain, ±4% soft at ≥400).
2. **E2 — THE W1 DISCRIMINATOR**: the game's own casting refutes round
   109's `15000/w1` — vt10 "fast talking" = Fast Fred (own 300) + w1 65;
   the fixed law's arg 230 measured **1.293×** own (SLOWER), the
   relative arg 462 measured **0.674×** (predicted 0.65). Choir Boy
   w1=65 → 0.651 vs 0.65; Fast Fred w1=180 → 1.794 vs 1.80; Female
   w1=110 → 1.093 vs 1.10. **LANDED: `vox_rate_engine_units` =
   own_rate × 100 / w1** (own_rate = the selected personality's
   PRESETS_WIN16 w2). Changed rows: vt10 230→461, vt13 75→70, vt23
   93→71; own-150 rows unchanged (the adapter's 1.25× vt6/vt9 test
   holds identically — both Mellow Male).
3. **E3 — the pitch column**: one absolute line for every personality,
   col = param × 11.887 (45..480 → 534..5706), and every preset's own
   w0 lands exactly on it (Male 90→1069, Fast Fred 135→1604, Choir Boy
   310→3685). **w3 = raw SVSetPitch units** (corpus 70..300 ⊂ the
   45..480 preset domain) — LANDED: `VOX_PITCH` (bridge-gated vs
   MAIN.RF) + `vox_pitch_engine_units` verbatim + the adapter applies it
   after the personality selection (pitch==0 = the play path's unset
   value, an explicit caller pitch wins). Word-order corroboration now
   4-of-6 by display name + both w3/w4 ranges fit the engine domains.
4. **Residual (named)**: WHERE MAIN16 computes the w1 transform (the
   seg48 fn20 object fill vs the push site) is not byte-located —
   MAIN16's raw decomp is not in-tree; the EFFECTIVE rate law is
   engine-proven and the port implements exactly it.

Gates: `cargo test --workspace --release` **1047/0/28** (+2: the pitch
bridge gate + the pass-through test); `--no-fail-fast -- --ignored`
**27/1** (the one = the staged seal gate, by design); clippy 0;
`hwh-play-audio bioclass.hhi` rc 0 on a CLEARED tts cache (the onset
gate re-hears every placement under the new renders; para016 = 640
ticks ≈ round 109's 21.35 s — Large Male is an own-150 row, coherent);
`hwh-play demo.hhi --first-shot-check` **PASS**.
- Readout: `port/docs/readouts/ENGINE-VOX-LAW.md` (+ AUDIO-PARITY's
  round-114 addendum superseding §5's conversion).

## 2026-11-09 round 115 (CONTOUR-SEAL) — the staged seal gate decoded GREEN: four contour-law transcription bugs + the fitted run-fill retired, and the ignored suite fully green for the first time (28/0)

The `[VERIFY-seal-anchor-b]` lane closed by pure decode — the vendored
captures (stageD_exit_seal.txt h1/h2 + engine_arena_seal_u1.txt) against
SVctl32 disassembly at the port's own cited addresses (Xcode
llvm-objdump):

1. **Stage B path-B drop**: `(115·step + 50)/100` — the old decode
   stopped at 23·step+50, missing the final `leal ×5` (0x1c00f740-
   0x1c00f74d). Seal's step-11 legs drop 13, not 3.
2. **Stage B's tail leg**: TWO stores — the last stressed slot gets
   `(acc − drop) >> 2`, then `subl %edx,%ebx` feeds `cc[f2] = (acc −
   drop − per) >> 2` (0x1c00f7d0-0x1c00f7ef); the port had stored the
   post-drop value at both.
3. **THE CASCADE'S MIXED DIFF + REGISTER WALKERS**: ecx/esi/edi are not
   the cells — they reload only at each stressed anchor's exit
   (0x1c0101c2), so through a run they address the LEFT anchor p; the
   gap is `d0[p] − c8[anchor]` (register d0 minus the re-blended cell),
   negative-halved into d0[p]/c8[anchor]. The old port diffed
   d0[k]−c8[k] at the right anchor and fitted constants to the wrong
   diff.
4. **THE LITERAL SHAPE ARMS** (0x1c01011d/0x1c010141): inner 1 →
   `c8 = d0[p]; cc = d0[p] − diff/2; d0 = c8 − diff`; inner 2 → the
   30/60/20/40-percent chain. The capture-fitted run-fill law RETIRED;
   inner ≥ 3 (the D = d0−0x34 unrolled family) stays
   [VERIFY-run-fill-inner3+] — no probe exercises it. Plus: stage-D
   tail's pair-8 AND 0x80 blocks are both behind the `e0 & 0x20` gate.
5. **THE ROW-MAP LAW**: the u1 cursors decode — c8/cc/d0/dc ride
   Σwalked (aliased rows); d4/d8/e0/e4 are UNADVANCED (direct rows) —
   so the d8 row's `d8[15] = 0xf4` is a REAL arena byte (the pass-2
   tail's wrapped write, f4 at stage-E entry in h2). Round 113's
   "17th leak byte" truncation of the staged literal was wrong; the
   port now reproduces the f4.
6. **jrich events re-generated BYTE-IDENTICAL** to the vendored pin
   (the rig's third independent cross-check); the stale PROVENANCE
   Contents row + the abbreviated sha resolved.

Gates: `cargo test --workspace --release` **1048/0/28** (+1 = the
un-staged seal gate); `--no-fail-fast -- --ignored` **28 passed / 0
failed — FULLY GREEN for the first time** (round 112: 12/5 under the
fail-fast mask; round 113: 27/1); clippy 0; `hwh-play-audio bioclass.hhi`
rc 0 on a CLEARED tts cache (the arena feeds the pitch column — every
render changed); `hwh-play demo.hhi --first-shot-check` **PASS**.
- Readout: `port/docs/readouts/CONTOUR-SEAL.md`.

## 2026-11-09 round 116 (CONTOUR-INNER3) — the last [VERIFY] in the cascade decoded: the inner≥3 shape arms (0x1c00ffe9-0x1c01011c literal), validated byte-exact by fresh staged engine probes

The `[VERIFY-run-fill-inner3+]` lane closed with a NEW probe mode
(`tools/vox_probe.py arena|stages`): the arena mode dumps the final rows
at the area cursors; the stages mode breaks INSIDE the contour pipeline
(post-B/C/D/E, fill, pursuit, walk, interp, smoothing — all [esp+4] ctx
heads) for base-relative staged rows.

1. **THE INNER≥3 FAMILY (literal)**: D = d0[p] − 0x34 drives three
   unrolled slots — c8[p+1] = d0[p], cc[p+1] = d0[p] − (22D+50)/100,
   d0[p+1] = c8[p+1] − (45D+50)/100; c8[p+2] = d0[p+1], cc[p+2] =
   d0[p+1] − (18D+50)/100, d0[p+2] = c8[p+2] − (35D+50)/100; c8[p+3] =
   d0[p+2], cc[p+3] = d0[p+2] + TRUNC(−10·(D+5)/100) (the ONE step
   without the +50 rounding), d0[p+3] = c8[p+3] − (20D+50)/100 — then a
   FLAT tail for the remaining inner−3 slots: c8 = d0 = d0[j−1], cc =
   d0[j−1] + 2·(e0[j]&0xf). The old capture-fitted fallback RETIRED.
2. **THE VALIDATION**: "the alphabetical organizer" (inner 4: head +
   one tail slot) is byte-exact vs the port on EVERY row including cc;
   "a memorable misunderstanding" (inner 6) is byte-exact on d0/d4/d8
   and cc[4..], with the staged stops proving the port's B/C/D/E/fill
   chain EXACTLY equals the engine's staged states at every stop.
3. **[VERIFY-walk-cc-decay] (new, named)**: the engine's FINAL memorial
   cc[f0..f0+3) carries a −1 applied in the post-pursuit window — the
   staged stops exonerate the pursuit, the reader's cursor block
   (SVENG32 0x1c203c33-c76 is read+increment only), fn08, interp,
   smoothing, and the prep; the VM dispatch's per-record call tree is
   the remaining suspect. organizer shows NO decay (conditional law,
   possibly the run's lone 0x80-voiced byte). The gate pins the port's
   pre-decay values there with the engine bytes documented.
4. **The two probe sentences vendored** (arena_inner3_probe.txt) + a
   permanent gate (`inner3_cascade_arms_match_the_probe`) + a diagnostic
   trace (`memorial_stage_trace`).

Gates: `cargo test --workspace --release` **1049/0/29** (+1 = the inner3
gate; the +1 ignored = the memorial trace diagnostic); `--no-fail-fast
-- --ignored` **29/0**; clippy 0; `hwh-play demo.hhi --first-shot-check`
**PASS**.
- Readout: the fixture `arena_inner3_probe.txt` (the staged table IS the
  readout) + the gate's inline law docs.

## 2026-11-09 round 117 (CONTOUR-INNER3-CORRECTION) — the "[VERIFY-walk-cc-decay]" residual dissolved: it was a fixture transcription swap; both inner≥3 probes are byte-exact on every row

Round 116's one residual dissolved under a new probe mode
(`tools/vox_probe.py bisect`): hardware watchpoints no-op under Rosetta
(debug registers don't translate — the `watch` mode armed silently and
never fired), so the bisection stops on the walk entry, the pass heads,
and the utterance-init bp, dumping cc[0..5] at the FIXED base address.

1. **THE FINDING**: cc NEVER decays — at the utterance-init stop it is
   still the walk-entry value (37 46 40 3a 35), byte-equal to the port.
   Round 116's "engine final cc = 37453f39…" was a transcription swap of
   the cursor-row law: the probe's cc-CURSOR row shows **d0**; the true
   cc rides the C8-cursor row. The engine's true memorial rows are ALL
   FOUR byte-exact vs the port (cc 3746403a…, d0 37453f39…, d4, d8), and
   organizer likewise — **the inner≥3 cascade law is fully validated
   with ZERO residual**.
2. Landed: the gate's cc assert flipped to the true engine bytes with
   the correction note; the fixture's row-law section corrected; the
   memorial trace's reference lines fixed (the port now prints
   byte-exact against all four engine rows).
3. The `watch` mode stays in the tool (documented as Rosetta-no-op) and
   `bisect` as the software fallback — the staged/bisect probe family is
   the standing instrument for any future arena question.

Gates: `cargo test --workspace --release` **1049/0/29**; `--no-fail-fast
-- --ignored` **29/0**; clippy 0; `hwh-play demo.hhi --first-shot-check`
**PASS**.
- Evidence: `provenance/arena_inner3_probe.txt` (the corrected row law
  + both byte-exact tables) + the bisect transcript in the run log.

## 2026-11-09 round 118 (CONSUMPTION-LAW) — the "consumption-side DSP residual" DISSOLVED: the port's renderer is SAMPLE-EXACT vs the live engine (0/7074), and the svref deltas were the engine's own run-to-run noise

The biggest open TTS parity question closed with the 2119 rig's last
capture class, made live: `port/tools/dump_mix_trace.py` (copied from
the frozen peak-census fixture, patched for the pinned prefix + an
EAGAIN drain bug that aborted after one stop) breaks at the output
stage bp 0x1c008c3 — one debugger stop PER SAMPLE — capturing the
engine's emitted words for p00 banana (7074 stops, ~15 min).

1. **THE LAW**: the port's CTL renderer, fed the engine's own event
   table, reproduces the live engine's output **BYTE-EXACTLY — 0/7074
   samples differ**. Landed as a permanent gate
   (`consumption_render_is_sample_exact_vs_the_live_engine`, the
   vendored trace `mixtrace_p00_banana.txt`).
2. **THE DISSOLUTION**: engine-live vs the frozen svref WAV differs in
   **5.7% of samples, first diff at 578** — the EXACT signature rounds
   109/113/117 attributed to the port (the "0.74× RMS", the "event-5
   first-diffs"). This is the engine's own documented run-to-run
   nondeterminism (the svtts README's "up to 7% of samples" noise
   floor); cafe's byte-exactness was the below-noise case. Round 117's
   scoping addendum is corrected in-place.
3. **The TTS port's consumption chain is now ALL pinned law**: emission
   (b10 byte-exact event gates) → arena (rounds 115-117 byte-exact at
   every staged stop) → render (this round, sample-exact). The L1/L2
   split question is answered: NO consumption residual exists; future
   golden-audio deltas decompose into emission rows + the engine's
   ~5.7% noise floor.

Gates: `cargo test --workspace --release` **1050/0/29** (+1 = the
consumption gate); `--no-fail-fast -- --ignored` **29/0**; clippy 0;
`hwh-play demo.hhi --first-shot-check` **PASS**.
- Evidence: `mixtrace_p00_banana.txt` (the 7074-word trace) + the
  AUDIO-PARITY round-118 addendum (the 0/7074 vs 5.7% tables).

## 2026-11-09 round 119 (DOC-TRUTH) — three stale/ambiguous docs corrected against pinned evidence + the end-to-end audio smoke

A [VERIFY]-census sweep (the remaining tags are historical CLOSED markers
or gated-behavior decode-path notes — none behaviorally open) plus three
truth-fixes:

1. **stage_a's 0x3d/0x3e constant ambiguity RESOLVED**: the round-116
   staged post-B capture (memorial, e8=1/f4=2 → cc[f0] = 0x44 = 0x43 +
   the second half's +1) pins 0x3d directly; the 0x3e reading would give
   0x45. The 20261104-1727 lilyFILL note ("0x3f with e8=1/f4=1") is
   superseded — its state-word reading was off by one voiced count.
2. **frames.rs's "[VERIFY-streams] is the next decode" STALE**: B8
   resolved it — plain text carries `[B+0x00] = 0` (the VM's empty path)
   for every ring capture; the only stream producer would be the
   `[\keyword]` annotation path, which the game never speaks. Module doc
   updated.
3. **AGENTS.md / RUN.md banner'd STALE** (the CLAUDE.md gotcha): each
   now carries a pointer banner to port/README.md + PROGRESS.md —
   content kept for history.
4. **The end-to-end smoke**: `hwh-play-audio demo.hhi` rc 0 on a CLEARED
   tts cache — all 20 paras placed and heard through the full chain
   (LTS → contour → fn08 → CTL render), the first demo-play audio run
   since the arena/emission/render laws all landed.

Gates: `cargo test --workspace --release` **1050/0/29**; clippy 0;
`hwh-play demo.hhi --first-shot-check` **PASS**; the demo audio rc 0
above.

## 2026-11-09 round 120 (CROSS-UTT) — the engine's noise floor DECODED: it carries state ACROSS utterances; the port is byte-exact against a fresh-process render

Round 118 attributed the svref deltas to the engine's run-to-run
nondeterminism. Round 120 measured it (new tool `tools/utt_lengths.py`,
host protocol, no debugger — the cheap instrument this needed):

| comparison | result |
|---|---|
| two FRESH processes, utt1 vs utt1 | **0/7227 differ** — the engine IS deterministic |
| ONE process, utt1 vs utt2 | first diff at sample 578, **3.4%** differ |
| one process, ten utterances | lengths constant (7227 ×10) — no drift |
| under CPU load | unchanged — not timing |
| **port render vs fresh-process engine render** | **0/7227 — byte-exact** |

1. **THE CAUSE**: the engine's .data state (the fn08 emitter's sticky
   class word 0x1c25175a and neighbours) persists INTO the next
   utterance. The frozen svref references were rendered after ~99 prior
   utterances in one session, so they carry residue a fresh process
   does not — the port (per-utterance, the 2119 capture convention)
   equals a FRESH-process render exactly. The fn08 `sticky_class` doc
   now carries the measurements; the residue's own law is named
   [VERIFY-vox-cross-utt].
2. **A second consumption gate** — `consumption_matches_a_fresh_process_engine_render`
   (vendored `engine_pcm_fresh_p00_banana.pcm`, sha256 `63c59380…`) —
   alongside round 118's debugger-trace gate. Both byte-exact; the svref
   WAV is explicitly NOT the per-utterance reference.
3. **Round 118's readout claim CORRECTED in place** (the deltas are
   cross-utterance carryover, not per-render noise).

Gates: `cargo test --workspace --release` **1051/0/29** (+1 = the
fresh-process consumption gate); `--no-fail-fast -- --ignored` **29/0**;
clippy 0; `hwh-play demo.hhi --first-shot-check` **PASS**.
- Evidence: `engine_pcm_fresh_p00_banana.pcm` + the AUDIO-PARITY
  round-120 addendum's comparison table.

## 2026-11-10 round 121 (CROSS-UTT-FIDELITY) — the port now REPRODUCES the engine's cross-utterance carry (byte-exact), and the synthesis cache learns the carried state

Round 120 named the carryover but left the port on the wrong side of it:
the port built a FRESH CTL renderer per speak, so it never carried — while
the original game spoke every utterance in one process and DID carry.
Round 121 closed that.

1. **WHERE THE CARRY LIVES (measured)**: the engine's event TABLES are
   identical across utterances (0/117 records differ) — so the carry is
   NOT in the emission; it is in the CTL's coefficient ramp accumulators,
   which the binary's per-utterance init (0x1c0063a3 → 0x1c006319) leaves
   STALE (it zeroes only the y1/y2 + amplitude/pitch accumulators). The
   port's `begin_utterance` already implemented that law exactly — it was
   simply applied per-SENTENCE instead of per-UTTERANCE, and the
   renderer was discarded between speaks.
2. **THE FIX**: the renderer is now ENGINE-SCOPED (`SvEngine.renderer`,
   a `RefCell<CtlRenderer>`), the per-utterance init fires at every
   speak, and the renderer is NOT reset between speaks. The port's
   utterance 2 now equals the ENGINE's utterance 2 byte-exactly (the
   carry probe: port-carried utt2 vs engine utt2 = 0/7227; a fresh
   renderer missed the same 406 samples).
3. **THE CACHE LAW**: a stateful engine's repeated utterance is NOT the
   same audio, so the synthesis cache key now folds the engine's
   CARRIED-STATE FINGERPRINT (`CtlRenderer::state_fingerprint` — the
   nine resonators' ramp accumulators + the gain/amplitude accumulators;
   `VoiceEngine::state_fingerprint` defaults to 0 for stateless
   engines). Without it the cache would serve utterance 1's render for
   utterance 2. The bioclass play now writes 39 distinct entries for 19
   paras (the state evolves per utterance) and exits rc 0.
4. **THE DETERMINISM LAW, CORRECTED**: `real_text_renders_the_grounded_chain`
   asserted two renders on one engine were identical — true for the
   stateless port, FALSE for the original. It now asserts the binary's
   law: a FRESH engine reproduces its first render; a second render on
   the same engine carries.

Gates: `cargo test --workspace --release` **1052/0/30** (+1 = the
cross-utterance carry gate, +1 ignored = the diagnostic); clippy 0;
`hwh-play-audio bioclass.hhi` rc 0 on a CLEARED cache; `hwh-play demo.hhi
--first-shot-check` **PASS**.
- Evidence: `engine_pcm_utt{1,2}_p00_banana.pcm` (the engine's own pair)
  + the `cross_utterance_carry_matches_the_engine` gate.

## 2026-11-10 round 122 (CAPTION-CLEAR-LAG) — the caption stream's close law decoded (+2, four pixel probes) and the pin-vs-today parity gap proven golden-side, not a port regression

1. **THE MEASUREMENT CHAIN REPRODUCED**: the frozen goldendiff rebuilt
standalone (`git show 2b0987ef:recomp/tools/goldendiff/src/main.rs`, std-only,
compiles as-is) plus the `meta.toml` (fps 30 / tick_rate 30) the render dir
needs, run with the recipe `--start 396 --crop-golden 16,48,1296,964 --cache
port/target/gd-cache` on a fresh render (pruned to f00000..f01688): the
refreeze's own head2 render scores **9.22 today vs its recorded 9.2227** — the
chain is verified. The pin's own render (`gd-render-bioclass-refreeze/frames`)
scores **9.20** today = today's fresh render's **9.2001**. **The +0.68 pin gap
is golden-side drift** (the untracked capture frames vs the 8.5206-era capture
at ab432d88), NOT a port regression: identical renders, today's golden side.
The honest current number is 9.20.
2. **THE CLEAR-LAG LAW**: the golden's caption stream closes TWO ticks after
the LUT's inclusive `end` — pixel-probed ×4 on bioclass: 826, 1062, 1516, 1634
(the LUT `end_tick` is inclusive per 005.meta's floor decomposition). The port
closed at end+0 (`pages_of_row`'s `unwrap_or(end)`), leaving the band bare two
ticks early at every stream end. New `captions::CAPTION_CLEAR_LAG: u16 = 2`;
all four clears now pixel-exact (measured on the re-render), **including the
op-13 beat clear at 1634 — the documented carried residual, now exact**. The
Gus-span page law re-verified inside the 1–3-tick quantization band
(golden/port): page-1 1171/1171, page-2 1308/1304, page-3 1370/1371, appear
1536/1536 — the paging law is settled. Open: the seg-13 appear runs 6 late
(port 1670 vs golden 1664 = the beat lead).
3. **THE GUS-SPAN RESIDUAL DECOMPOSED** (the +1.19 span = 59% of the pin-gap;
region MAEs at canvas scale): the **stage panel (canvas y 0–257) dominates at
~16** — the actor talkcel/pose phase (the LUT-replay mouth floor; SVTTS never
shipped); the caption band second (7–28, the ±2–6-tick page offsets); the
facade floor 5.5–7.3 (texture/JPEG). The named Gus-TAIL staging decoded from
frames + the hhi: golden **Susan's raised-hand pose fires at tick 1664 = the
beat-13 onset** (`<< 13 1 >>` in the "I hate to say" para), her zone mean a
constant −11.9 vs the port through 1688; the port draws arm-down. The beat
para carries NO Susan op (`<< 13 1 >><< 4 10 2 >>` = Gary facing 2) — her tail
pose rides the pose-group/facing lane armed by the mood-3 "Very funny Gary"
para (`<< 2 5 3 >>`, `<< 4 5 2 >>`). Golden Susan shows THREE pose states in
the span (hand-up 1171–1516, down 1517–1663, up 1664+); the port sits at one.

Gates: `cargo test --workspace --release` 1052/0/30; captions 14/14 (window
pins re-frozen at end+lag: seg 7 (3180,3227), seg 23's last page (1350,1412) —
the grown window shifts the byte-proportional tile one tick); clippy 0;
hwh-play demo.hhi --first-shot-check PASS.

Next: (a) Susan's pose-group/facing lane through the Gus span — the raised-hand
cel at the 1171/1517/1664 boundaries (the stage-panel ~16 MAE is the largest
in-port term); (b) the seg-13 caption appear beat lead (−6 ticks); (c) the
stage-panel mouth phase against the in-tree engine event dumps (round 113's
regenerated 100 dumps — the prerequisite is met).

## 2026-11-10 rounds 123-125 (FIRE-WORDGROUP-LAW) — the state-op fire clock decoded: consumed-text law ticks, word-group boundary set, inclusive snap, and the payload-0 revert fam

The bioclass 33e Susan lane (golden: books 15352 1171-1206, hip 15152
1206-1371, base 15452 1376-1516, clear 15202 1517-1663) sat at ONE fam
commit for 343 ticks; the fires rode the RAW stream bytes. The instrument
(susan_probe, `--ignored --nocapture`) + the ARMI trace pinned the law,
three legs:
1. **BOUNDARIES = WORD-GROUPS, not row heads** (round 124):
   `para_run_boundaries` chops every run row's text to ≤21-char groups
   (`speech::chop`, the caption-word granularity) proportional on the
   row's OWN display window, plus the run end. The 21-char group is the
   fired-slot drain granularity — the engine drains state ops at the
   mouth's word flips, NOT the 76-char caption pages and not the row
   onsets alone (the hip fires mid-row 10).
2. **LAW TICK = CONSUMED-TEXT CLOCK** (round 125):
   `para_fire_offsets` attaches each record at the assembled-text
   CHARACTER count (`bind_fragment` trim+" " model, the voice's clock),
   not the `<<` raw byte offset — the head record rides zero text (fires
   at the para onset), the hip record rides "Very funny Gary. " (17
   chars = the word-group the 15152 commit occupies). The raw byte
   accumulator is gone.
3. **SNAP = FIRST BOUNDARY AT-OR-AFTER the law tick** (inclusive,
   round 125; the strict-UP law cost the head record one word-group):
   a record at offset 0 fires AT the para window start = the golden
   books onset 1171.
Measured (probe): fires 1171 / 1313 / 1406 = the golden books / hip /
base windows, all within ONE word-group (35 ticks); the bioclass stream
is books(3,2) 1171→hip(1,2)→base(4,2)→clear 1536. Demo 33e publishes the
same law through its own stream (38e@1517 = head of the 1510 law tick,
in-window 1514-1536; 1541@1510 = +29 = the 38e window 1541-1731) — the
UP-on-boundaries form stays published for the demo's LUT (its 36-tick
word-groups absorb the one-group overshoot).
4. **THE PAYLOAD-0 REVERT COMMITS ITS FAM LANE** (round 125):
   `drain_due_state_ops` op-4 payload 0 = the NEUTRAL REVERT — the census
   binds it ((15,0)→fam4 = the 15452 listening idle, (16,0)→fam1,
   (13,0)→fam1) — it commits `family_binding(design, 0)`, and clears the
   commit ONLY when the roster carries no payload-0 binding (recomp
   `fire_state_op` :1481-1487 keeps the mouth-fam k+1 write).

Gates: `cargo test --workspace --release` 1052/0/29; `-- --ignored`
31/0 (the ten dump-backed sv gates included — round 113's in-tree dumps);
clippy 0; hwh-play demo.hhi --first-shot-check PASS.

Next: (a) the tail pose-group lane — Susan's raised-hand 1664 fire
(round 122's beat-13 staging, the stage-panel ~16 MAE = the largest
in-port term); (b) the hip's one-word-group overshoot (closed by round
126's char-ride form); (c) the seg-13 caption appear beat lead (−6
ticks).

## 2026-11-10 round 126 (FIRE-CHAR-RIDE) — the word-group law in its final form: records ride their consumed-text CHAR on the group head

Round 125's law TICK (proportional tick from the char offset, UP-snap in
tick space) left the bioclass hip 107 ticks late (1313 vs the golden
1206). The final form removes the tick-space hop: each record's
CONSUMED-TEXT char rides directly on the boundary set, and the fire is
the head of the group containing it — `snap_state_fire(law_char, window,
&[(char, tick)])`, the last boundary whose char ≤ the record's.
Boundaries carry chars in both paths: `para_run_boundaries` chops the
run rows in RUN-GLOBAL chars (row onset `(run_char, s)`, group chops
`(run_char + span, proportional tick on the row's window)`) and returns
the PARA ROW's run-char as `base`, so the para stream and the row
stream share one clock (the head record's char 0 = its row's onset =
1171); the fallback `para_page_boundaries` paginates the para's own
text in para-relative chars. `arm_text_tick` is gone from dispatch.

Measured (susan_probe, fires): 1171 books / 1208 hip / 1438
base / 1536 clear — books(3,2) rides the golden books window start
(1171-1206, cel 15352), hip(1,2) fires TWO ticks off the golden hip
onset (1206-1371, 15152), base(4,2) INSIDE the golden base (1376-1516,
15452) via the payload-0 revert's own fam lane (the 15452 listening
idle), the fired-form clear landing the golden 15202 window (1517-1536).
Demo 33e/38e and the v100 lanes re-measure green through the same law.
Gates: `cargo test --workspace --release` 1052/0/29; `-- --ignored`
31/0; clippy 0; hwh-play demo.hhi --first-shot-check PASS.

Next: (a) the tail pose-group lane — Susan's raised-hand 1664 fire
(round 122's beat-13 staging, the stage-panel ~16 MAE); (b) the seg-13
caption appear beat lead (−6 ticks); (c) a full goldendiff re-freeze
measure on the bioclass pin (9.20 today) — the fired-lane improvements
are stage-panel terms, so the re-measure belongs once (a) lands.

## 2026-11-10 round 127 (LISTENING-IDLE-LANE) — the tail pose-group decoded: every staged slot re-commits its census idle fam at each para head

Round 122 (a): the golden Gus span shows Susan in FIVE art windows from
THREE records — books (3,2) 1171, hip (1,2) 1206, base (4,2) 1438, the
fired-form clear (pose 2) ~1538, and the arm-RAISED phone 15452 at
1664+ (census (15,0)→fam4 = "the listening idle"). The port sat at the
clear through the tail — the 4th/5th windows have NO records of their
own; the engine re-fires the STAGED fam lane at every para boundary.

**THE LAW** (`dispatch` arming, every LUT-bound para): each actor with
a census payload-0 binding (`family_binding(design, 0)` — Susan f4 =
15452, Stella f7 = 20702, Gary f6) re-arms an op-4 cue carrying its
LANDED FACING, firing at the para window start — run-bound w0, else
the runtime-LUT row onset (`para_lut.find(text)`), else the walk
cursor. The drain applies the census fam commit at the boundary; the
para's own records then override at their word-group heads (the
char-ride law). One lane, both actors: Stella's op-4 `<< 4 10 2 >>`
(census (20,2) @~1671) rides her own para's groups; her idle rides
everyone else's.

Measured (susan_probe): books 1171 → hip 1208 → base 1438 → clear
~1538 → idle-phone (4,2) from the next para begin (the unbound-beat
para's LUT row resolves at its dispatch = the tail rides one LUT row
behind the golden 1664; the census fam lane itself is exact). The
drain census pins Stella's (20,0)-fam7 and Gary's (16,1)-fam2 idle
fires on every foreign para. The 21-char word-group + consumed-text +
payload-0-fam + idle-re-commit chain now reproduces all five golden
tail windows from three records.

Gates: `cargo test --workspace --release` 1052/0/29; `-- --ignored`
31/0; clippy 0; hwh-play demo.hhi --first-shot-check PASS.

Next: (a) the tail's one-row window lag (1731 vs 1664) — the
unbound-beat para's LUT onset resolves at dispatch; arming the idle
cue at the PREVIOUS drain boundary would close it; (b) the seg-13
caption appear beat lead (−6 ticks); (c) the bioclass goldendiff
re-freeze measure — the fired-lane + idle-lane improvements are all
stage-panel terms, due now.

## 2026-11-10 round 128 (IDLE-GATE-ROW-LAW) — the idle lane gated on the fired op-4, and armed at RUN-INTERIOR row onsets (the phone fires at the voice handoff, not at dispatch)

Round 127's ungated census commit regressed the bioclass act-1 span:
the goldendiff delta 401–782 (382 rows, span mean +1.9). Two probes
closed it:

1. **THE GATE** (`_act1_probe`, `_act1cel` — new throwaways): the act-1
wide shot (391–824) carries ZERO commands (all staged slots pose 0
facing 0, no fires) and the golden draws design-15 fam0 base — the
golden-cel MAD probe locks 15001 (2nd 15002, margin) on EVERY golden
frame 397–781. The idle re-commit lane therefore rides only slots
whose op-4 lane is LIVE (`mouth_fam.is_some()` — a fired op-4 wrote
it); a slot with no fired op-4 stays on its base pose. The tail keeps
every round-127 window (Susan's 1143 `<< 2 5 3 >>` fires before the
tail heads).
2. **THE RUN-INTERIOR ROW BOUNDARY** (replaces the one-para-ahead
arming): a RUN-bound para consumes several ENGINE CAPTION ROWS
(durations.json segments = the engine's own pages); the interior row
onset is a voice handoff MID-PARA — the idle re-commit arms there.
Stella's tail para binds (1536,1780) as rows 12–13: row 13
"if you had worked…" opens at **1670** — the golden's raised-arm
phone (4,2)=15452 onset (pixel 1664 = the −6 caption appear lead,
round 122) — while the walk dispatches it at 1780. The arming reads
`pre_run_rows` (the run this para consumes), onsets `lut.segs[i].1`
for i in lo+1..=hi, gated s ≤ w1. Probe: the (4,2) cue fires at 1670.

**THE MEASUREMENT CHAIN, REPRODUCED EXACTLY** (the frozen tool =
`git show 2b0987ef:recomp/tools/goldendiff/src/main.rs` standalone,
rustc -O): plain `goldendiff <port_frames fTTTTT.png> <golden pNNNNN frames>
--start 396 --crop-golden 16,48,1296,964 --cache port/target/gd-cache`
(the `--vm-manifest` TSV is the 392-row VM capture — NOT the pin's
manifest). Chain verified: the round-122 commit's own render scores
9.23 on the first 783 pairs. Full 1689-pair means: round 122 (parity1)
**9.2227** → round 127 **9.6619** → round 128 **9.2572**
(50 worse / 40 better / 1599 hold, net +0.034 over round 122). The
residual is the Gus-span word-group fires (1360–1392/1457–1465/
1506–1513, the round-126 lane, hip fires two ticks off onset) plus
the phone's tail-extent (the port holds (4,2) to 1780; golden reverts
at ~1731) and the 1664–1670 lead window (8 rows).

Gates: `cargo test --workspace --release` 1052/0; clippy 0 (two
throwaway-probe warnings swept); hwh-play demo.hhi --first-shot-check
PASS; susan_probe tail windows unchanged through the gate.

Next: (a) the phone tail-extent — the golden reverts (4,2)→(2,2) at
~1731 (Stella's third page / the next stream row); durations has no
1731 row, so the revert rides the para-page boundary law; (b) the
Gus-span word-group fires (1360–1513, +0.03); (c) the seg-13 caption
appear beat lead (−6 ticks); (d) re-freeze the bioclass pin at 9.26
with a fresh perframe capture (the capture drifted golden-side, round
122 §1 — pin-vs-today is 9.2227 vs 9.23, +0.007, benign).

## 2026-11-10 round 129 (PHONE-ONSET-LAW) — the phone arms on the COMMIT lane at the row onset MINUS the caption appear lead (golden holds the raised arm 1664→1776, no 1731 revert)

Round 128's run-interior cue armed on the `mouth_fam` snapshot and
never fired: at Stella's arm (walk 1536) Susan's 1438 base-fire has
not drained, so `mouth_fam` reads None and the cue set is empty
(`[RUNCUE] fire 1670 slots [] susan Some((None, 15))`). The lane that
IS live at arm time is the **commit** lane — the head cue armed
`talk_commit` (the (4,2) the 1438 fire writes at drain 1536). Gate
the run-interior cue on `talk_commit.is_some()` (+ design-0 fam
binding), keeping the census-idle fam (the cue commits the design-0
fam at the slot's facing, unchanged).

THE GOLDEN GROUND TRUTH (JPEG-tolerant pink-zone counts, Susan's
close-up zone, golden frames every 8 ticks 1664→1784): 2118 = the
raised-arm phone (4,2) = HELD THROUGH 1776, no (2,2) revert at 1731 —
round 122's window edge was the caption page chop, not the pose end.
The 1731-revert item is CLOSED; the port's tail-extent was already
right.

THE ONSET: the golden's phone pixels appear at 1664 = Stella's
row-13 LUT onset 1670 MINUS 6 = the seg-13 caption APPEAR beat lead
(round 122) — the pose rides the caption's appear, not the row
boundary. The row cue fires at `saturating_sub(6)`. Probe:
`tick 1664 susan ... talk Some((4,2))` — exact.

Measured (frozen 2b0987ef goldendiff, 1689 pairs, renders
gd-render-128/129b/129c): 9.2572 → **9.2602**; vs parity1 the worsened
set LOSES the tail (1664–1671 gone; worsened = 1360–1392/1457–1465/
1506–1513 only) and the better set (40 rows, −40.45) = the base@1438
landing golden's hip window — the Gus-span word-group lane swap
(golden fires base 1360→hip 1393; the port base@1438 = +78 late; the
33+9+8 residual rows, net +63.33/1689 = +0.038). Determinism check:
129b/129c byte-identical renders, identical scores.

Gates: `cargo test --workspace --release` 1052/0; susan_probe phone
windows intact (books 1171, hip 1208); demo.hhi first-shot in gate
suite.

Next: (b) the Gus-span word-group swap — the golden base onset 1360
is row 11's ONSET (1371) minus the appear lead = the base record's
char (global 133) rides the row-HEAD boundary, not a mid-row 21-char
proportional chop (port 1438); the golden hip2 1393 = row 11's FIRST
mid-row chop (char ~103). `para_run_boundaries` chops proportional on
the row window; the golden says the group grid is denser at the row
heads; (c) seg-13 caption appear lead (−6) generalization; (d) pin
re-freeze.

## 2026-11-10 round 130 (GRID-PLATEAU-LAW) — the word-group grid rides ≤18 chars; the fired-slot DRAIN absorbs every finer grid (census sweep, measured)

The Gus-span base (4,2) landed +78 late (port 1438 vs golden 1360,
pin-curve windows: hip 1206–1371, base **1360–1392**, hip2 1393–1437
— the windows established this round from the parity1 per-frame
steps). Swept the `para_run_boundaries` group grid
(HWH_GRIDW × head/center mode) through the full 1689-pair chain,
one render per config:

| grid | 12 | 14 | 16 | 18 | 21 | 24 |
|------|----|----|----|----|----|----|
| 1689-mean | 9.2516 | 9.2516 | **9.2516** | 9.2516 | 9.2602 | 9.2555 |

THE LAW: the grid is **≤18 chars** — 12/14/16/18 all score the
identical plateau (the fired-slot drain quantizes every ≤18 grid to
the same mouth group; head-vs-center t is likewise absorbed — the
render is byte-identical). The base moved 1438 → ~1405 (rows
1401–1437 flipped to the (4,2) base = the better set grew 40 → 51
rows, −51.55). Default grid_w = 16.

Full curve (addendum, same session): **W38 = 9.2710** — 12–18 =
9.2516 plateau | 21 = 9.2602 | 24 = 9.2555 | 38 = 9.2710: every W's
snapped head of `gchar 133` lands 1403–1406 for W ≤ 21 (the drain
absorbs it); W38 snaps elsewhere. The base's −45 (1405 → golden
1360) is a CHAR-AXIS offset (~22 chars on the voice clock), NOT a
grid-width effect: grid_w = 16 stands.

Residual (vs pin, 1689): worse 50 (+45.55) — 1360–1392 (33, the base
still +45 late: 1405 vs 1360 = ONE DRAIN GROUP early: the golden's
base commits in the mouth group the base word STARTS in, the port
commits one group later), 1457–1465 (9), 1506–1513 (8).

Gates: suite 1052/0; clippy 0; renders deterministic (129b/129c
byte-identical, head-W16 ≡ center-W16 full-mean 10.2697).

Next: (b) the one-drain-group-early base: fire the base cue at the
mouth-group HEAD containing the record's word (1371−6 lead), i.e.
drain at the group the word rides, not the one it completes;
(c) seg-13 appear-lead generalization (−6 = per-page, golden
row-11 page appear = 1371−11); (d) pin re-freeze at 9.25.

## 2026-11-10 round 131 (JOINER-CLOCK-LAW) — the voice clock does NOT count the bind joiners: records ride the char axis MINUS the joiners, realigning the whole tail (9.2516 → 9.0772)

The round-130 char-axis residual (base +45 late) resolved: the
engine's consumed-char clock counts the JOINED caption stream,
while the recomp bind walk counts `trim(fragment) + " "` — the
joiner is NOT a consumed char. Snapping `base + off − gshi()`
(HWH_GSHI knob) swept the full 1689-pair chain, one render per
config:

| GSHI | 0 | 2 | 4 | 6 | 8 | 10 | 12–18 | 22 | 32 |
|------|---|---|---|---|---|----|-------|----|----|
| mean | 9.2516 | 9.0772 | 9.0772 | **9.0772** | 9.0772 | 9.0826 | 9.1012 | 9.1453 | 9.1461 |

A 2–8 plateau = one joiner of slack at every record group boundary
(the grid + drain absorb ±6 chars). Default gshi = 6 (plateau
middle). THE GAIN: hip lands the golden onset 1206 exactly (was
1208, r126's +2); the tail 1514–1739 (226 rows) and 1931–2084 (154
rows) realign = −294.53 total, better set 51 → 407 rows.

Residual vs pin: worse 50 (+43.70) — 1360–1392 (33, base now +35
late), 1457–1465 (9), 1506–1513 (8).

Gates: suite 1052/0; clippy 0; first-shot PASS (bg_93 run).

Next: (b) base −35: the op-17 SURFACES count shorter than the raw
record offsets on the voice clock — derive the shift at
para_fire_offsets from the para's own joiner/surface ledger (the
constant knob becomes computed); (c) seg-13 appear-lead
generalization; (d) pin re-freeze at 9.08.

## 2026-11-10 round 132 (JOINER-CLOCK DERIVED) — the shift is the para's own bind ledger, not a tuned constant: (joiners + op-17 surface deltas) per record reproduces the GSHI-6 plateau exactly

`para_fire_offsets` now returns a third component per record =
`engine_shift` = the chars the engine's voice clock omits up to that
record's attach point: +1 per `trim(fragment) + " "` bind (the joiner
is not consumed), and per op-17 `last_bind + 1` (the replaced word
AND its joiner drop, only the SURFACE is consumed — `consumed`
itself is rebased `−last_bind −1 +surface`). The fire snaps at
`base + off − (shift + gshi())`; HWH_GSHI is a pure override
(default 0).

Measured: **9.0772, byte-for-byte the GSHI-6 plateau score** (worse
50 / better 447 / hold 1192; identical row spans 1360–1392/1457–1465/
1506–1513) = the swept optimum was the derived law, confirmed on the
full 1689-pair chain with no env. hip lands golden onset 1206
exactly; base commits ≤1450 (window 1360–1392: −35 residual = the
op-17 surface-vs-raw count on the RECORD's own clock — the record
attaches BEFORE its surface's word is bound).

Gates: suite 1052/0; clippy 0; demo.hhi --first-shot-check PASS.

Next: (b) base −35 residual: the record's attach point precedes its
own word's bind — for a fired record, ride the char of the word the
record SAYS (attach offset + the surface/fragment it governs), then
the grid snap; (c) seg-13 appear-lead generalization; (d) pin
re-freeze at 9.08.

## 2026-11-10 round 133 (WORD-PRECEDENCE, REFUTED) — records ride their ATTACH char, not the word the voice says

Hypothesis (round 132 Next-b): a fired record rides the word that
PRECEDES its attach point (the TTS says the word, the state op
drains at it). Census (`[OFFS]` print, Susan's tail para w0 1122):
records attach at off 0/17/131, the fragments before them end in
words 0/6/9 chars. Snapping `base + off − shift − prior` (prior =
the last word of the immediately preceding bind fragment) scored
**9.0826** vs round 132's **9.0772** (better 431 < 447; hip window
1206 intact, phone slides one group late 1664 → 1680). REFUTED —
the record rides its attach char; reverted, the `prior` component
stays in the `para_fire_offsets` tuple for the census print.

Gates: suite 1052/0; clippy 0; first-shot PASS (bg_97 run).

Next: (b) base −35 residual is now a pure GRID-ANCHOR question —
the base char (131−2, grid W16 head 112) snaps one group late vs
the golden 1360 window; anchor the row-11 grid at the row-11 onset
CHAR (row boundaries are grid heads — already true) and census
which head the golden base rides (1371−6 = the row-11 HEAD = the
engine fires records that attach within the first word-group of a
row at the row head); (c) seg-13 appear-lead generalization; (d)
pin re-freeze at 9.08.

## 2026-11-10 round 134 (SNAP-DIRECTION ADJUDICATED) — LAST-HEAD beats GROUP-CONTAINMENT 9.0772 to 9.2415

The base −35 residual tested the snap direction. GROUP-CONTAINMENT
(record fires at the FIRST grid head at/after its char = drains at
the end of the group its char rides) scored **9.2415** (worse 50
rows +45.55; the better set collapsed 447 → 64: hip lands a group
late — books rides to @1300, phone back at 1664). LAST-HEAD (the
group opened at the last head at/before the char) = **9.0772**, the
standing law: hip fires the head-0 group (~1190), drains 1206 =
golden onset exact.

Adjudication: the grid heads at W16 word-align the run's row
boundary so the base's snapped head lands ~35 ticks after the
golden 1360 window open; the residual is a ROW-10-LAST-GROUP head
placement (word-aligned chop of the row key, `speech::chop`
granularity), not a snap-direction effect.

Gates: suite 1052/0; clippy 0; first-shot PASS; 9.0772 re-verified
after revert.

Next: (b) sweep the RUN-BOUNDARY GRID ANCHOR: the row-10 grid is
anchored at the run start (row 9, 17 chars); anchor per-row at each
row's own onset char (head = row head + k×W) and test W ∈ {16, 21}
(the base head then rides the row-10 end ≈ 113 = 1368 − lead);
(c) seg-13 appear-lead generalization; (d) pin re-freeze at 9.08.

## 2026-11-10 round 135 (GROUP-LEAD, REFUTED) — the chop boundaries want NO group lead: 9.0772 at lead-0 beats 20/35/50

Census (direct hwh-play walk, `[OFFS]` print): base (gi 21, off 131,
shift 2) fires **1356**, drains/commits **1393** — the DRAIN lag is
one mouth group (37 ticks); par1 golden rows 1360–1392 = 7.90,
round 134's = 8.85 = one-group-late. hip (off 17, shift 1) fires
~1190, drains 1206 = golden onset EXACT; Stella's head cues (gi 28
1640, gi 30 1772) ride her run rows.

Tested the HWH_GLEAD knob (subtract L ticks from every chop-
boundary t, floor s−12): lead 20 = 9.0995, 35 = 9.1084, 50 = 9.1135
— every lead trades the base window against the tail lanes
(1514–1739/1931–2084) and loses. LEAD 0 = 9.0772 stands.

Adjudication: the base's −33 is bound up with the same drain
schedule that makes hip EXACT at 1206 and the tail lanes exact;
the residual is one drain group on a single record = the floor of
the current mouth-group model. Next model lever (round 136): the
DRAIN quantizer itself — drain at the group containing the fire
(commit 1356+), not the next group (1393).

Gates: suite 1052/0; clippy 0; first-shot PASS.

Next: (a) drain-at-containing-group: `fire_tick` commits ride the
mouth group the fire lands IN (quantize down, not up) — hip must
stay at 1206, books at 1171; (b) pin re-freeze at 9.08.

## 2026-11-10 round 136 (SMALL LEADS + ONSET MEASURED) — the base commit lands at 1366 (6 ticks late), lead 0 the law

The round-135 census read the base's 1356→1393 as a 37-tick drain
lag; the probe (ticks 1366/1390 added to susan_probe) refines it:
the (4,2) commit is LIVE by **1366** — the walk applies the 1356
boundary within ~10 ticks. The golden base window opens 1360 = a
6-tick onset miss (6–8 rows), not a group.

Small-lead sweep (every chop boundary, HWH_GLEAD): 0 = **9.0772** |
4 = 9.0817 | 6 = 9.0839 | 8 = 9.0861 | 20 = 9.0995 | 35 = 9.1084 |
50 = 9.1135 — monotone. LEAD 0 = the law; the grid+drain combo is
at its optimum for the whole tail (the lead trades the 6-row base
onset against the 400+ better rows).

Gates: suite green at r135 (knob no-op); probe ticks 1366/1390 in
the susan_probe set from this round.

Next: (a) the bioclass census is CLOSED at 9.0772 (worse 50 =
33+9+8 rows = the word-group floor: base onset 6, hip2/base tail
edges); move to (a) the pin re-freeze at 9.08 with a fresh perframe
capture, then (b) play-test the editor GUI on bioclass/demo
(visual parity sweep: the lane laws are all stage-panel terms);
(c) seg-13 appear-lead generalization (−6 per-page).

## 2026-11-10 round 137 (PIN RE-FREEZE) — the bioclass pin re-frozen at the round-136 law: 9.2227 → 9.0772

`golden/baselines/bioclass.perframe.parity1.txt` replaced with the
pruned 1689-pair capture of the round-136 render (`/tmp/gd134f.txt`,
the deterministic render byte-identical 134f/135/136, frozen
2b0987ef tool, `--start 396 --crop-golden 16,48,1296,964`). Header
rewritten `pairs 1689 / mean 9.0772`; self-score delta 0.000000
over 1689 rows (the pin's own render scores its own mean = the
gate).

AMENDMENT (folds round 122 §1): the pin era's capture had a
golden-side drift (pin 9.2227 vs the same render today 9.23,
+0.007, benign). The new pin is the word-group-era baseline: grid
W16, derived joiner-clock shift, LAST-HEAD snap, lead 0. The 50
residual rows (33 base onset, 9 + 8 tail edges) are the census
floor; every future round measures against 9.0772.

Gates: measure-after-commit re-run = 0.0000 delta; suite 1052/0
(r136 binary); probes hip 1206 / base 1366 / phone 1664 intact.

Next: (a) editor-GUI play-test on bioclass/demo — visual parity
sweep of the new tail lanes (phone 1664–1776 raised arm, the 447
better rows are all stage-panel terms); (b) seg-13 appear-lead
generalization (−6 per-page, golden row-11 page appear 1371−11);
(c) the next corpus session capture (VM-CAPTURE lane, 211 rows).

## 2026-11-10 round 138 (JJFOOD COMMIT-FRAME WINDOWS) — the eyes-and-bottom-halves dropout: the census commit frames are SPAN art, not static pins

User report: jjfood renders show characters' eyes and lower bodies
routinely disappearing. Causal law found: the MEASURED_JJFOOD
op_commit_frame table (7,1)/(7,2)→40, (7,3)→30, (10,2)→41, (10,3)→40
pinned the golden portrait-span frames as STATIC for every commit —
the title-span pose_commit (op-2 mood 9 @t0) drew 7140 (the
interrogation-portrait head, 64×33 art) from tick 0: the pig's
"eyes + bottom half" vanish. Golden title f00020 = full-figure 7101
(red afro, eyes, sweater, 124×196).

The frames are census rows of ZOOM-SPAN art (golden 2fps: portrait
zoom 1476–1830 = f00098–f00122; the table cites @1476/@1551/@1596/@1821
all inside it). Law now: `op_commit_frame(roster, family, tick)` —
(7,1)/(7,2) 40 in the zoom window else 1; (7,3) 30/1; (10,2) 41 in
its measured windows else 1; (10,3) 40 in 1821–1881 else 1; (8,*) 4
and (6,3) 4 static (golden-verified); unmeasured → None (the base
2/52 law). All three arm sites thread the tick (op-2 immediate,
op-4 silent-para, drain_due_state_ops fire tick). Frame-1 cels
7101/7310/10201/10301 RF-verified present.

Proof: port f00040 = full-figure Billie (7101) + JJ — pixel-class
match to golden f00020 (eyes, sweater, afro, counter). The HWH_CELLS
per-tick actor census print (dispatch recompose) rides as the probe.

Measurement channel for the corpus captures documented:
goldendiff `--vm-manifest` (frozen 2b0987ef tool) pairs golden JPGs
keyed by wall-clock tick against 30fps render frames (meta.toml
fps=30; numeric-stem mirror required); jjfood golden window =
640×455 @ (378,103) in the 1280×768 capture. Current chain score:
68.49 mean MAE / 398 pairs (dominated by the ZOOM lane: golden art
plane = the 33e board zoom, render = wide).

Gates: suite 1052/0, clippy 0, `demo.hhi --first-shot-check` PASS;
table test rewritten for the windowed signature (census ticks +
title ticks).

Next: (a) THE BOARD ZOOM LANE — the golden jjfood art plane is the
33e zoom window (title/menu crop ~1.25× the wide base; round-96
--bg 600 law decoded, hwh-play draws wide): find the zoom law in
the recomp's player.rs board code, apply per span, measure against
68.49; (b) verify the Lucille 1596/2151/1821 windows on the golden
frames (2fps bounds ±15); (c) eye-patch spot-check the mid/late
span frames (Stella/Chuck staged designs).

## 2026-11-11 round 139 (THE 131 RING DECODED; 202/205 TRIGGERS src2-NEGATIVE) — the BLTd dialog style law decoded from the HH16 seg-34 builder bytes; the round-108 label-keyed ring refuted

Item 1 — THE RING (landed): the runtime DOES read the authored style
word. Decode chain (HH16.EXE seg 34 = the BLTd consumer band, census
stubs as bytes): the dialog ctor 1108:1fa4 fetches the record by tag
"BLTd" (0x64544c42) through seg4:0x14d8 (arg = the resource id) and
calls the builder 1108:0bbd @1108:20c8; the builder's plain-button arm
tests `test al, 8` @1108:1446 on the item's style word and ors 1 into
the control style @1108:144a (BS_DEFPUSHBUTTON — the ring; plain class
params at ds:0x339b, default at ds:0x3394); the engine-bits test
`test al, 2` @1108:131a ors 0x10000 (tabstop class, the census doc's
"+0x12 bit 1" law); the wndproc 1108:020f's WM_COMMAND/WM_LBUTTONUP
arms test `test al, 4` @1108:0356/0x059a → store the item id at
dialog+0x26 and close through 1108:2124 (the dialog-terminate law:
0x0004 = "click ends the dialog with this id as the result"). Captures
agree: editor-10 Profile OK (0x000e) rings; editor-05 Titles OK
(0x0004) draws plain. LANDED: `is_default_button(style) = style &
0x0008 != 0` replaces the label law; every button const table carries
the record's authored style word (12 tables); the guard rings SAVE
(0x000e) — Don't Save 0x0004 is terminate-only; 208's Titles OK
un-rings. Gates: new corpus gate
`ring_law_is_the_style_bit_over_the_whole_corpus` (13 records' kind-12
rows pin the ringed sets) + the assert_button_law gates now lock
styles verbatim; hwh-host 16/11 suites green (bltd_ui 11, editor_ui
16), hwh-editor-gui 8, clippy 0.

Items 2+3 — THE 202/205 TRIGGERS (src2-CONFIRMED NEGATIVE): the ctor
1108:1fa4's ONLY references are the api-table fixups (seg16:0x12bc/
0x12c3 → element 248 of the 369-entry dispatch table the seg16
api-table ctor builds); NO near/far caller, NE entry-table registration,
code immediate, or DGROUP data table anywhere in HH16.EXE carries the
ids 130..211 — the ids exist only in MAIN.RF. The dialogs open through
the engine's script/token dispatch (the table = the module-dispatch
the engine holds; M0.CPP's slot/4 law) with the id carried in the
token payload — an editor-UI trigger does not exist in the binary.
The GUI-8 adoption and the GUI-10 trigger therefore stay probe-only
(`HWH_EDITOR_NAMEPROMPT_PROBE`/`HWH_EDITOR_PROFILE_PROBE` intact);
the verdicts recorded on the app.rs probe docs. Round 108's honest
caveat on the ring ("the builder never reads style") is REFUTED by
1108:1446; its Don't-Save ring was wrong and is fixed to Save.

Files: port/crates/hwh-host/src/editor_ui.rs (style law + 12 styled
button tables + drawers + hit table), port/crates/hwh-host/tests/
bltd_ui.rs (styled assert_button_law + ring-law corpus gate + 208
un-ring pin), port/crates/hwh-host/tests/editor_ui.rs (smoke tuple),
port/crates/hwh-editor-gui/src/app.rs (probe verdict docs).

## 2026-11-11 round 139 (SRC2-SWEEP + EDITOR POLISH) — the src2 renders adjudicate the editor-lane modules (10 divergences fixed); the guard rings SAVE; the File popup draws the ⌘-key column; the theater footer stops clipping

SRC2 SWEEP (Src2Verify lane; the owner named `src2/` the byte-identical
source of truth — decomp/src no longer consulted): per-module diffs of
the four editor-lane ports against the src2/app renders, the riskiest
claims byte-verified against iso_extract/HH16.EXE.
- textlist.rs (NT025C/NU05A9/NX133D + JD05FE fn12/NX133D fn23): 2 fixes
  — Prop::load gains the APIVTBL +0x4 vcall its own byte-accounted
  header pins (0x06b6..0x06dd); clip_paste gains the OList48 head ctor
  pair (ord48:0x09d2) + epilog Ord48Dtor ×2 flag 2 (0x0a42).
- roster.rs: 5 fixes — cast_new/cast_list_new alloc-fail arms land ON
  the tally inc (EC1354 `je 0x14ed`, HH025C `je 0x2e0`); cast_text_load
  error pair = ED1814's own ds:0x1bbf (not EG1CA2's 0x1a05), the 0x019a9
  `+= 4` rides the DEAD local; cast_cell_get/cast_dump compares are
  UNSIGNED on the raw dwords (0x1ac4/0x09a4).
- forms.rs: 3 fixes — ord3_fpu_tween IsRectEmpty gate INVERTED (bytes
  `0b c0`/`0f 85 f2 00` @0x2907/0x2909: empty → exit 0); tween
  y-numerators read [bp+8]=obj (les @0x28af/0x28bd); ord8_gdi_alloc
  .alloc_src wire = the p far pair. +31 coverage walkers (DE/DF/DI).
- doc.rs: 0 divergences (vocabulary routes cite-verified @DG127CT
  0x1b48/0x1b63, DG1BB6T 0x20b2/0x20e0, exits 0x1ace/0x1ada); 2 gates
  added (poison rejections; fresh-opener writer-canonical bytes).
Observations carried: fresh-play opener flag_b=0 vs corpus 1 (no cited
law); DB0000 ~35 spans seamless (round-59 gap note stands).

EDITOR POLISH (parent lane; the owner's "polish around the Script
Editor" directive):
- THEATER FOOTER: paint_theater's fit-zoom now RESERVES the footer row
  (the progress bar / preview label) — fit_zoom_dims_reserve/
  footer_row_y; the facade + status row fit the panel in one column
  (live-captured demo/bioclass: "tick 293/14130 · frame 88/263" fully
  visible under the facade, was clipped).
- THE ⌘-KEY COLUMN (GUI-4 #6 seam, the extension point): MenuState
  gains `keys: Option<Vec<&str>>`; the File popup (MENU 129's cmd-key
  bytes) draws the right-aligned ⌘X column — procedural ⌘ loop glyph
  (draw_check precedent; the faces carry no 0x2318); the mood/voice/
  cast pickers stay plain. Gate file_menu_popup_draws_the_cmd_key_
  column pins: New/Save rows carry ink in the column band, Save As…
  and the keys:None popup stay clean. Live-captured: New ⌘N / Open ⌘O
  / Close ⌘W / Save ⌘S / Print ⌘P / Quit ⌘Q.
- Play-test: editor theater feed on bioclass.hhi + demo.hhi (THEATER_
  PROBE, 8 s): classroom/bedroom stages live, 6 staged actors, audio
  lane streaming — PASS (the round-137 Next-b sweep, stage-panel terms).

Gates: workspace 1058/0/33; clippy --workspace 0; demo --first-shot-
check PASS.

## 2026-11-11 round 140 (DB0000-TAIL-BAND + KEY-LANES) - the 0x1c2f-0x2bf7
DDE/file band ports fn-for-fn (21 bodies / 24 census rows, the 0x2092/
0x219e/0x255c SIB twins cite ONE port each) and the editor's ⌘-key +
popup lanes go LIVE on the chrome menus

DB0000 TAIL BAND (law: `port/docs/readouts/DB0000-BAND.md` - the
per-fn fixup map + the HH16 per-segment relo law: the count word
AFTER the image @0x8a00+0x2bf7 = 359 records, record (flg2, soff2,
w4_2, w6_2), import bit flg&0x100, modref = w4>>1 0-based, ordinal/
offset = w6; chk = the seg1:0x41cb helper, inert):
- THE BYTE-COPY WALK 0x1c2f (the add/adc + `mov cx,0xffff; shl`
  32-bit far-pointer sign-walk, the GDI.113 byte-probe class); THE
  GDI BITMAP FARM 0x1c82 (GDI.15/.18/.17 - GetStockObject/
  SelectObject/GetObject [INFERENCE] ladder on the si handle).
- THE CHUNKED FILE READ 0x1ea6 (KERNEL.28, the 0x7fff clamp + short-
  read exit) + THE CHUNKED FILE WRITE 0x1f2a (BOTH arms = GDI.86,
  fixups @0x1f5d/@0x1f97 - the probe arm pushes 0x7fff, the write
  arm the remainder; `cmp ax,count; jne` exits, success = dx:ax
  0xffff). THE DIB SURFACE MATH 0x1fbe: NO import; ((w*bpp+31) sdiv
  32)<<2 * h, the idiv keeps the top-down sign, the 32-bit wrap IS
  behavior.
- THE 39-B DDE WINDOW GUARD 0x201f + byte-identical twin 0x2092 (the
  census literal pair): hwnd==0 -> ax=0x14. THE 0xcc0020 FORWARDER
  TRIO 0x2108/0x2167/0x219e (2-word/6-word/6-word twins; the 2-word
  arm's 0 = 0x15) + THE WIDE FORWARDER 0x2817 (push 0xcc0020 + ten
  words -> cs:0x285b = the FPU tween, callee pops 0x16; adapter).
- THE COMPOSER 0x21d6: the five-arm `push cs; call` chain (setup ->
  post-close -> request -> twin -> init), every nonzero short-circuit
  `si = ax`, [bp-4] = the h out-cell; THE TRANSACTION SETUP 0x2280
  (es:[bx]=cb, the cs:0x0096 band fn, DDEML.7 -> GDI.88 21-byte map
  -> DDEML.377; negative -> cs:0x2380 tail, result 0xb); THE
  POST-CLOSE TWIN 0x2338/0x255c (DDEML.379/.380, the census cites
  the ordinals apart, the wire identical; ax<0 -> 1); THE REQUEST
  0x2360 (h==0 -> 0x14, the 460-B run rides the seam); THE INIT
  GUARD 0x2584 ([0x7d6] gate, DDEML.378, THE BAND'S ONE 21 LCALL
  (seg21:0x1241) between DDEML.34 and .68+.51, di=0x11 free path);
  THE INIT RUN 0x25e7 (KERNEL.51 dx:ax pair -> [0x4fe4]/[0x4fe2],
  KERNEL.92 0x7cc store overwrites the low word, KERNEL.89 bind,
  KERNEL.420 0xb0b 72-B frame, KERNEL.92 0x191 -> the instance
  [0x4fe0], [0x7d6]=1, DDEML.75 negative -> 0xd); THE SHUTDOWN 0x2680
  (KERNEL.53 + GDI.52, cells zero behind the frees); THE HANDLE MAP
  0x26c9 (DDEML.69, the FPU-helper run rides); THE STATE GETTER
  0x2a91 (`mov ax,[0x7d6]` IS the body); THE FRAME RUN 0x2aa9 (the
  KERNEL.90/113/114/109 18-B-frame group, `retf 4`, ax==0 &&
  [0x7d6]==0 -> 1); THE PROFILE MAP FRAME 0x2b10 (0x64-B map, the
  0x110 switch arm gates the KERNEL.420 0xb1d fill on the
  [0x4fe6]/[0x5018] byte pair, KERNEL.92 0x192 send, DDEML.22 ->
  .23, result 1, `retf 0xa`); THE SET-MAP FRAME 0x2bb9 (KERNEL.420
  0xb4b 60-B fill, KERNEL.92 0x193 on [0x4fe0]).
- DGROUP: init_7d6/inst_4fe0/hst_4fe2 (+ the 0x4fe6/0x5018 profile
  cells); FormsSys gains 34 granular import sites (one per lcall
  family - the composer/transaction/request/init/frames all ride
  them), the mock records every ladder.
- 19 gates: the 24-row census, every arm/exit (the 0xb map tail, the
  0x11 free path, the 0xd tx, the 0x14/0x15 arms, the 0xffff write
  success, the 0x7fff clamp walk, the negative-begin ladder, the
  five-arm order, the init-run dgroup stores 0x1234_0099/0x42/1, the
  idempotent shutdown) - forms.rs suite 51/0.

KEY-LANES (editor GUI, the GUI-4 #6 chrome law): MENU 129's cmd-key
bytes are LIVE - ⌘N new / ⌘O open / ⌘S save via consume_shortcut
(keys never leak into a focused edit); the chrome File popup routes
the same trio + the 131 close-guard law for Close/Quit; the
Character well's popup stages the picked kid (ACTR-row lookup, the
CastBtn path). LIVE-CAPTURED (cliclick/osascript, r140c/r140e):
demo.hhi opens v110/1 staged/30 lines, ⌘N "new play", ⌘S "saved
demo.hhi (137 bytes)", ⌘O re-parses what hit disk (v100/0/0 = the
serialize round-trip), the name dropdown -> Gus stages ("1 staged",
Cast 1 Gus, Voice 1, Gus face); demo.hhi restored after.

Gates: workspace 1078/0/33; clippy --workspace 0; demo --first-shot-
check PASS.

Next: (a) the 460-B request run (0x2390-0x255c) + the 0x26ed-0x2817
FPU-helper run - the band's two remaining phase-level spans; (b) the
0x0096 band fn + cs:0x2380 tail decode (the setup's two callees);
(c) Script-Editor polish per owner's call (the picker/typing lanes
are all live; GUI-4 #6 now ships the ⌘ column + real keys).

## 2026-11-12 round 141 (ORD32-SAVE-FARM + ORD33-TEXT-CORE + BAND-1058 + DB0000-PHASE-SPANS) — the src2 renders land the save/text/token bands fn-for-fn; the DB0000 band's four phase-level spans decode + port

ORD32 SAVE-TABLE FARM (law: `src2/app/H*.CPP` P1-roll-5 renders of
MAIN16.DLL gid 0x10f8 ord 32 — 7124 B, NE file 0x4ce00, md5 82698bdc…,
270 fixups, ZQ0048 header; the /tmp/p1r5 byte evidence is volatile, the
renders are the carriers): NEW `hwh-logic::savetable` — fn07 HJ044D
CastMerge (the five-arm token walk; EVERY body pass fetches n1/k2/n2 =
3 values, the guard 0x0493 `ja` rides CAST+8 vs the CURSOR — only merge
arms advance it), fns8-9 HK064A dirty clear/any, fn10-11 HL078E, fn12
HM07D1 CellScan (the 0x083c compare-collapse double fetch + the
cell_msg54/msg_build55 fallback), fn13 HN08B6 CastFlushDirty (flush
hits in di/si order, the 0x221d tail LAST), fn15 HP0A4D CellDup (di =
the fn16 NEAR twin on the KEY, OrdPut5 UNCONDITIONAL 0x0afb, the −3
tally), fns16-17 HQ0B16, fn18 HR0BE7 CastImport (adopt ds:0x2254 then
per entry the MenuEntry TRIO ds:0x225c/name/ds:0x225f), fn19 HS0D7B
CastCarve (1230 B, the FOUR literal arms exact/head/tail/middle, the
sort-insert by +8, the final order pass re-inserting the C's ZEROED
keep cell VERBATIM 0x1119), fn20 HT126D CastGrow (END/EXACT/SPLIT),
fn21 HU14BB CastFind (the exact-block adjust, the miss alloc ladder,
the 0x171c −1 tail), fn22 HV1736, fns23-25 HW183E (the SubFill23
near-call form is the ctor's (start, len) twin — +4 = len/+8 = start
pinned by the middle arm 0x0ffe), fns26-27 HX19AC, fn28 HY1AAB CellFetch
(the in-range `ja` assert polarity, the idx<<4 stride), fn29 HZ1AED.
The Z-trio MenuEntryInit fns 0-2 land as the TWELFTH placement (rendered
BY REFERENCE to the PROVEN GA0048 trio, cited to actor.rs); fns 3/4/5/6/
14/27/28/29 re-port the roster spans on the SaveSys seam (same-span
two-seam law). The DGROUP 0x10 gInstCount rides textlist::Tally.
21 gates (the recording-mock idiom: the ops ladder IS the assertion).
PORT FIX the gates adjudicated: fn27 SubCellFree's null arm (74 65 `je`)
jumps PAST the flag&1 FarFree 0x1a8e — the null path now emits no extern.

ORD33 TEXT-CORE FAMILY (law: src2 renders of gid 0x1100 ord 33,
IA0039..IU1B5D): NEW `hwh-logic::textcore` — the DynArray core twins
(fns1-5, the dynarray ListObj 0x10-header REUSE; fn5's DWORD stride is
the ord33 twin law vs ord36's WORD pairs — both pinned), the ctor pair
IB028E, the op forwarders IC0342, the text-cache ctor/dtor ID049E, the
221-B text-state reset IE055D, the wave trio IF08EE (load33's
scan-adopt chain, find33's 1..=n walk), the token pair IG0AC5, the
getter trio + label search IH0B98, the position-record trio IK0EBC, the
195-B range-set clip IL12A8 + dtor/in-range IM136B, the query/seek
IN1424, the six field comparators IR1736, IS19F4/IT1A6D, the
scroll-state IU1B5D (set_pos33 clamp + len re-derive, is_end33). The
Z-trio fns 19-21/33-35/39-41 are BYTE-IDENTICAL copies (per-fn md5
341d1577) — rendered BY REFERENCE to dynarray.rs's trio fns. The
`TextCoreSys` seam owns the foreign far calls (seg1 heap/string, seg5
DA, seg7 wave, seg24 token/list, seg29 init/drop, seg34, seg48 fetch,
seg51 clip, the [0x4f0c]+0x560 slot). 41 gates.

BAND 0x1058 (HH16.EXE seg 12, MC3A0.CPP token family — THE CHROME POPUP
ENGINE): NEW `hwh-host::chrome::band_1058` — all 19 crosswalk fns
0x03a0..0x1a24: TokenSwap/Init2/Eval (581 B, the 10-vs-15 arm gate
0x04b7)/Commit/Dispose/Raise/Drop/Popup/Span/Menu (the 0x1318 menu
builder)/Query/TokenFwd3/5/7/3b/14/14b + Sort2Far/Sort3Far. The
FAR-POINTER LAYOUT law (BCC's WORD-far* in 2 WORD locals, seg HIGHER)
byte-verified 0dfb/0e5a/0ab3; the R4 rec8 law on all six cx=8 sites;
the 66-form dword-load pairs (vPt/tokPair/menuPtr) model as (lo,hi)
pairs whose value is `pair_dword`. The ChromeHost seam gains
token_rec8_verify (the `66 ff 76 fa` by-value view push). chrome_models
32/0 (the mc3a0_gates ride the recording-host idiom).

DB0000 PHASE-SPANS (readout `DB0000-BAND.md` round-141 section — the
fixup rows verified on the segment-3 bytes: md5 8d06bad7…, count word
@0xb5f7 = 359, lcall site = soff−1; the 39 flg-0x0705 records decode
w4 = 0x0005/0x0006, so the census7 header's "WIN87EM ord 2/3" gloss
RETIRES on those bytes — the 9b/90 sites stay INERT (roll-7 ord48 law)):
- THE 460-B REQUEST RUN [0x2390,0x255c) → `dde_request_run`: the ten
  import sites in byte order (DDEML.68 name-service pair, the seg1:0x480f
  8-word CRT frames ×2, DDEML.38 create-pairs + the loop arm + the 0x24d8
  `or ax` gate, KERNEL.420 'Printing Band Number %d' + 'Sending bitmap
  to printer...', KERNEL.92 0x193 ×2, KERNEL.75).
- THE 298-B FPU-HELPER RUN [0x26ed,0x2817) → `dde_fpu_helper_run`:
  DDEML.80 advise ×4 (topics 8/0xa/0x58/0x5a — the three mode arms) +
  the seg1:0x11dd FTOL trunc; the nine 9b FP-patch sites INERT.
- THE 189-B BAND FN cs:0x0096 → `dde_band_fn0096` (WIRED into
  `dde_transaction_setup`): GDI.58 'windows'/'device' map, the three
  seg1:0x12cc ', ' string lookups, the GDI.88 bind ×2 onto the
  0x4fe6/0x5018 cells, DDEML.53 free.
- THE cs:0x2380 TAIL → `dde_map_abort_tail`: the byte-decidable span is
  the ALIGNED epilogue [0x2384,0x2390) (the 0x231e `push cs; call 0x2380`
  enters MISALIGNED — recorded, inert).
+5 gates; forms suite 56/0. The band's remaining spans: 0x2a09-0x2a91
(the DEVMODE fn + continuation), 0x2b8b-0x2bb9, 0x1cd0/0x1ef7/0x2046/
0x20b9 gaps.

EDITOR POLISH (parent lane): the theater top bar MIRRORS the lane's
terminal status ("theater: N frames buffered") when the walk finishes —
the stale "orchestrating…" string no longer strands at the end
(eframe app.rs, done-state gate).

Gates: workspace 1171/0/33; clippy --workspace --all-targets 0; demo
--first-shot-check PASS.

Next: (a) the DB0000 DEVMODE fn 0x2a09-0x2a91 + 0x2b8b-0x2bb9 and the
band's five gaps; (b) the ord32/ord33 lanes' first LIVE callers (the
editor Save path rides roster today — rewiring it onto CastFlushDirty
is the seam to prove); (c) Script-Editor polish per owner's call.

## 2026-11-12 round 142 (DB0000-RUNS — the six census runs, band complete)

- forms.rs — THE SIX CENSUS RUNS byte-decoded + ported (law:
  DB0000-BAND.md round-142 fixup rows, segment-3 md5 8d06bad7, lcall =
  soff−1, flg-0x105 = GDI.113 `mov cx,0xffff` probe literals):
  * [0x1cd0,0x1ea6) 470B fx9 `dib_load_run` (NEW): composer #1 reads
    the 14-B 'BM' header (magic gate 0x1ced), composer #2 the 40-B
    BITMAPINFOHEADER (biSize==0xc gate); biClrUsed normalization (di =
    word +0x20, `1 << bits` when 0, 0x18 keeps 0); biSizeImage
    normalization ((bits·w + 0x1f) &!0x1f >>3 · h); **GDI.19** lock
    probe @0x1da5 (AX unused), **GDI.16** realloc @0x1dc7 (LONG cb =
    di<<2 + base + bits; AX = the [bp-4] gate, zero → the free probe),
    **GDI.18** bits-select @0x1dde → dx:ax; composers #3/#4 read the
    palette + bits (the 0x1e0f/0x1e6e dst math is a WORD add, no adc);
    0x1e3e caller bits-position override; **GDI.19** unlock @0x1e97;
    `mov ax,si` — the handle IS the result; free pair @0x1e7e = GDI.19
    + GDI.17 @0x1e86
  * [0x1ef7,0x1f2a) 51B fx1 — file_read_long's read-loop tail: the
    count `sub dword`, the sign-extended (movsx/shld) buf add, loop;
    **return 1** @0x1f1e (retires round 140's "count as u16")
  * [0x2046,0x2092) + SIB [0x20b9,0x2108) — dde_window_guard tails
    (twin flag rides the 0x2092 census row): near `call 0x15c` =
    ord3_transform(hwnd, w8) → si; zero → 0x15; the 6-word cs:0x2167
    (twin 0x219e, +1 parity word) forwarder = dde_execute_forward6;
    near `call 0x1a1d` release (guard_release); returns [bp-4]
  * [0x2677,0x2680) 9B fx0 — dde_init_run's zero tail (census cite;
    byte-identical to the ord2 run [0x0153,0x015c), SIB literal)
  * [0x2b8b,0x2bb9) 46B fx1 — dde_map_frame's 0x111 arm: [0x7d6]=1,
    SendMessage(si, 0x193, ds:0xb29 'Cancelling printing, please
    wait.'), return 1 (dde_map_send193; the d param is new)
- 9 FormsSys seams (dib_read_header, dib_file_read, dib_mem_lock,
  dib_mem_realloc, dib_bits_select, dib_mem_unlock, dib_obj_free,
  guard_release, dde_map_send193); DB0000_TAIL_RUNS census const (6
  rows); dde_window_guard/dde_map_frame signatures ride the tails.
- gates: forms 56 → 62 (+3 dib_load_run arms, +1 guard tail, +1 map
  run arm, +1 runs census); file_read_long/guard/map gates updated to
  the run-ported behavior. THE BAND 0x1c2f–0x2bf7 IS FULLY PORTED:
  24 fn rows + 21 census runs, every span gated.
- Next: (d) DE0000 import-wrapper farm — expand the `dde_span` census
  stub bodies fn-for-fn (32 rows, law DE0000.CPP render + the band's
  fixup law); (e) Script-Editor polish per owner's call (the
  picker/typing lanes are all live; Gui-4 #6 now ships the ✳ column +
  real keys).

## 2026-11-12 round 143 (DE0000-HEAD — the 0x1018 head band, bodies expanded)

- forms.rs — THE HEAD BAND [0x0048,0x1344) fn-for-fn off the DE0000.CPP
  render (the Z-trio rides BY REFERENCE, ZQ0048 convention):
  * 21 NEW bodies: 0x0075 DDE.36 wrapper, 0x00b2 DDE.41 wrapper, 0x0139
    THE 153-B WIRE (the SETUPDATA record: rec word + LOCKED-SEG half on
    each of the three record dwords, GDI.58 profile string, the
    margin-default gate, COMMDLG.20, page-finish), 0x018b DDE.40 +
    hDC-seed store, 0x01cf DDE.51 wrapper, the builder trio
    0x051a/0x05af/0x0613 (BIHEADER stamp `0x28 w h 1 8 … movsx dxw`,
    +0x28/+0x2c bits-position pair, DDEML.439 SRCCOPY|dither single
    cell), the caps farm 0x02c9 (DDEML.68 → the instance-caps farm at
    0x58/0x5a/8/0xa, KERNEL.5096/5094 store, DDEML.66 twice, the
    compare-after-zero cache), 0x04d3 (caps×w/72 negate), the pair
    farm 0x06b6 (DDEML.53 caps → DDEML.129 caps → the twin's
    DDEML.355→128/210→389/390→82/83 ladder), the page-clamp pair
    0x070f/0x073f (DDEML.138 page caps, 1/0x270f clamps), 0x0819
    (DDEML.355→390→82→[0x272] seed), the blit pair 0x0886/0x08b6
    (DDEML.355→128→389→83→[0x272] seed; DDEML.50, cx = [0x272], dx =
    w − 1), 0x0940 THE 21-B FLUSH SHIM (the 0x2200/0x221d literals,
    the `add ax,2` stride over the 0x2204 record array, the [0x2246]
    walk, DDEML.271)
  * 14 STUB BODIES EXPANDED to the render's full arithmetic: fn01a5
    (DDE.19 free + hDC-seed clear), fn01d1 (GetProfileInt + the
    0xffff gate), fn0251/fn04aa THE TWINS (DDEML.368 hDC read, caps
    0x0e/0x1e/0x2e, DDEML.386, the Devmode w/h fill 0x08/0x0a,
    page-finish, DDEML.369, DDE.32; the twin adds DDEML.53 caps first),
    fn0285 THE 292-B DIALOG (the SETUPDATA capsule: +4 owner, the
    0x40104 flags read, the margins from rec +2/+4 twice, COMMDLG.20
    write-back FIRST then the cells, the 0x0238 margin gate, the 2
    page arms), fn0562 (the w>0 gate + DDEML.439 full page, seed 0),
    fn05dd (DDEML.50, cx = w, dx = 0), fn0686/fn06cb (the 0x2710-0x27ff
    rect-record alloc ladder + DDEML.52), fn06f1 (the 0x06f1 push cs;
    call 0x0613 stretch tail), fn075b (DDEML.53 caps + the four rect
    fields), fn07d2 (DDEML.355→389→82), fn0829 (the 0x111 arm:
    SendMessage(si,0x193,'Printing, please wait.') + [0x7d6]=0),
    fn087a (the 0x112 arm: the DDEML.355→128→389→83→[0x272]→DDEML.50
    blit)
  * SEAMS +9 on FormsSys (dde_obj_free, dde_get_free,
    caps_get_profile_int/string, caps_global_free, dde_map_global_lock,
    dde_map_global_free, dde_map_freeitem, dde_msgbox_193); the three
    head-band call sites VERIFIED on the true module (HH16.EXE seg 4
    file 0xc200, byte-identical to the DE0000.CPP listing): fn0623 =
    0xe8 0x2e0b (0x073f), fn064b = 0xe8 0x2d08 (0x0756), fn0674 =
    0xe8 0x2cd8 (0x0750) — the advisory's "9 FF FF 00 00" reads retired.
- gates: forms 62 → 73 (the setup1/setup2 capsule laws, the cache
  compute/hit arms, the BIHEADER stamp op ladder, the builder pair, the
  stretch wire, the caps/blit/flush pair chain; the walk gate absorbs
  the expanded span ops).
- Gates: workspace 1188/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS.

Next: (a) the DB0000 DEVMODE fn 0x2a09-0x2a91 + the band's five gaps;
(b) the DE0000 mid/tail census spans (the 0x1344-0x1c2f fill); (c) the
ord32/ord33 lanes' first LIVE callers (the editor Save path onto
CastFlushDirty); (d) Script-Editor polish per owner's call.

## 2026-11-12 round 144 (DEVMODE true span + DE0000-MID — the 0x1132-0x15f9 band)

- forms.rs — TWO halves:
  * DB0000 `ord3_devmode` THE TRUE SPAN: the census ARTIFACT row
    (walk-end 0x2a25) is closed — the run [0x2a25,0x2a91) is
    CONTINUATION: `16 8d 46 ca 50 9a` = push ss,&m; lcall COMMDLG.20
    PrintDlg at the fn tail. Body law: memset(&m,0,0x34) (the CRT
    lcall seg1:0x1410 @0x2a1b-0x2a29), size = 0x34 (0x2a2c dword),
    +4 = 0, w0/w1 = [0xb62]/[0xb64] at +6/+8, flags = 0x40102|0xc
    (0x2a45/0x2a4d), the 0x2a54-0x2a5e stores are EXPLICIT +0x10/
    +0x12/+0x14 zero fills (the memset-alias question closed) +
    +0x16 = 0xfffe, zero AX → 0 (`je 0x2a88`), else the
    hDevMode/hDevNames write-back and return m.+0xa (the hdc
    PrintDlg returned, 0x2a7e). FormsSys seam: `devmode_query
    (&mut Devmode) -> u16` (capsule by VALUE); the gate asserts the
    capsule FIELD-BY-FIELD via `devmode_seen`.
  * DE0000 THE MID BAND [0x1132,0x15f9) fn-for-fn, 10 bodies + the
    0x11f7 filter law expanded: fn1132 THE NODE RELAY (splice the
    ds:0xf76 sentinel +0/+4 from node next/prev, refresh
    [0xf76] = head, the key-pair probe → 0x0f7e, arm seg1:0x40be,
    return AX); fn12ed THE DRAIN (in-fn walk→relay→re-walk loop to
    empty, the 7-word wire via DrainCtx{mask,key,di,w_e,w_10,w_12});
    fn134a/fn1378 THE FORWARDERS (the 0x1a / 0x10 mask arms of the
    drain); fn13a3 THE FONT SANDWICH (save [gfont]@seg21:0x16cf, set
    the node +0x3f font / the -1 arm AND the null record set
    [0xf74], the `eb 13`→0x13f6 default leg verified on bytes);
    fn1406 THE RELEASE (set [saved]); fn1429 THE STRING MEASURE
    (filter mask 5 walk, the 0x14c5 nonzero-exit, delta = si − rec
    +0x10 + rec +0x14); fn14d8 THE DEFAULT PAIR (1429, fall to 152b);
    fn152b/fn15a1 THE SANDWICHES (13a3 legs + seg25:0x134c measure /
    seg25:0x13e3 data around, dx:ax is the return).
    SEAMS +3: gport_string_measure, gport_string_data,
    resident_client_arm. FormsDgroup += list_head_f76, inst_f74.
- DE0000_BANDS 47 → 68 entries; the walk gate re-anchored (got[35]/
  [36] = the transact find/release arms 0x13a3/0x1406).
- gates: forms 73 → 79 (relay splice+probe, drain-to-empty ladder,
  forwarder masks, font save/set/release chain incl. the -1 arm,
  measure sandwich 0x21c delta, data sandwich, string-measure
  single-node exit + the 14d8 fall-through ladder, the node_scale
  field grid + scale table, the devmode capsule true span).
- Gates: workspace 1194/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS.

Next: (a) the DE0000 tail census spans (the 0x15f9-0x1c2f fill);
(b) the DB0000 band's four remaining gaps; (c) the ord32/ord33
lanes' first LIVE callers (the editor Save path onto CastFlushDirty);
(d) Script-Editor polish per owner's call.

## 2026-11-12 round 145 (DE0000-TAIL — the 0x1672-0x1c51 band, fn-for-fn)

- forms.rs DE0000 TAIL BAND [0x1672,0x1c51) — 13 bodies, the census
  ARTIFACTS CLOSED on bytes (the walk-end 0x18bd is a CONTINUATION run
  270be77f — fn1888's TRUE span [0x1888,0x1987); fn1a9e `77 02 7f ca`
  = the jg-operand swallow, its run [0x1b27,0x1b5d) = 54B data
  residue, TRUE span [0x1a9e,0x1b5d)):
  * fn1672 THE DDE CLIENT-TRANSACTION WRAPPER: DDEML.68 (CX 0x106)
    bracketed by the [bp-0x22] capsule legs — measure(data+6,&cap)
    before, set(ct,cb,&cap) + a second measure after (0x168c-0x16cd).
  * fn16e0 THE 0x2E-ITEM PAIR: capsule measure of data+6 (result
    unused), the entry leg (push 0x2e,&cap) → dx:ax = h; h.lo nonzero
    → the item wire (h.hi, h.lo+1, ct, cb) + AL = 1 (0x1704-0x1727).
  * fn174d the −1 getter; the 39-B SIB pair 178f/17b6 (data+0x10
    ptr16, RP0667 twins) and the 33-B SIB pair 1800/1821 (far16).
  * fn1888 THE SLOT RECONCILER: lock far vs the [DS:0] first-slot
    delta; else [0x5644] = far+0x78 and the reconcile loop over slots
    1..9 (0x196a head): empty skip; slot ≥ far → the low-arr delta
    arm (≥ 0 returns, else [0x5644] = slot); slot < far → the
    handle-table hop (`les bx,[0x55f0]; les bx,es:[si]` refreshes
    the far, the slot wire rides, the 0x191f verify-clear); exit = 0.
  * fn1987 THE ITEM BIND: the wire over the [0x55f0] pair → SI; ≥10
    takes the 5-word grow wire (push 0, ds:0xfd7, ds:0xfc4) and a
    negative result stores through [0x5644] (the shared 0x18dd tail);
    slot.handle = DI, slot.data += the swapped lock far (the shl/shld
    0x19d3 wordswap), the LOWORD clamp.
  * fn1a26 THE ITEM MAP TWIN (RP0667 law: no factoring — no DI arm,
    no slot-handle store).
  * fn1a9e THE SLOT REMOVAL: the wire → DI; clear; the tail shifts
    one step down while `count > si` (0x1b25 es:cmp/jg — handle :=
    (si+1).data, data := (si+1).handle = the pair-swap shift); the
    vacated tail cleared; the closing wire discards dx:ax.
  * fn1b5d THE RESOURCE LOADER ([0x62e9] = 1, push 9 → [0x55f0],
    push 0xf → [0x55ec]); fn1b99 free-both-pairs (nonzero arms, zero
    the cells); fn1bf0 lock-both IN ORDER ([0x55ec] 0x1bfa THEN
    [0x55f0] 0x1c0e); fn1c25 the second-file item count (the wire
    over [0x55ec], return LOWORD+1).
  SEAMS +13: res_handle_get, res_pair_free, res_pair_lock,
  res_item_wire, res_entry_get, dde_capsule_measure, dde_capsule_set,
  dde_client68, dde_map_lock, dde_item_add5, dde_slot_wire,
  dde_ptr16, dde_far16. FormsDgroup += res_loaded_62e9, res_h_55f0,
  res_h_55ec, dde_slots [DdeSlot; 10], dde_low_arr [u16; 10],
  dde_count_5644 (the 0x55f4 farm + the 0x5644 count).
- DE0000_BANDS stays 68 entries: 0x18bd absorbed into fn1888, 0x1b5d
  added; the walk gate re-anchored.
- gates: forms 79 → 87 (the transaction bracket op ladder, the
  entry-leg wire pair (h.hi, h.lo+1), the SIB twins' offset law,
  the reconciler's THREE arms incl. the hop + verify-clear + the
  far+0x78 store, the grow arm, the twin bind + the negative-index
  exit, the removal pair-swap shift + vacated-tail clear, the
  resource lane load/free/lock ORDER + the LOWORD+1 count).
- Gates: workspace 1202/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS.

Next: (a) the DE0000 tail stubs [0x1c51,0x1f3e) (8 bodies, the band's
last); (b) the DB0000 band's four remaining gaps; (c) the ord32/ord33
lanes' first LIVE callers (the editor Save path onto CastFlushDirty);
(d) Script-Editor polish per owner's call.

## 2026-11-12 round 146 (DE0000-STUBS — the 0x1c51-0x1f3e band closes)

- forms.rs DE0000 STUB BAND [0x1c51,0x1f3e) — 8 bodies, the band's
  last stubs expanded fn-for-fn (bytes = HH16.EXE seg 4, fixups via
  census7.ne_segments/fix_targets; run md5s re-verified on the seg
  before decoding):
  * fn1c51 THE SECOND-FILE RECORD WIRE: chk(0) RETURNS the record
    index (AX, the seg1:0x41cb chk-return law); BX = [0x55ec] + 4·idx
    (shl 2 + add bx,ax), push es:[bx+2],es:[bx] → seg11:0x65d;
    the retf returns the wire's dx:ax.
  * fn1c84/fn1cb6 THE RECORD TAGGERS: the seg1e:0x61e wire over the
    [0x631a]:[0x631c] pair with the caller's far; the returned record
    far becomes es:bx — the 16-B twin stamps the caller's SEG at
    +0x10 (0x1ca7 xchg law), the 32-B twin (66-ops) the caller's FULL
    far dword at +6.
  * fn1ceb/fn1d5a THE COUNTERS: fn1c25 nested (`push cs; call` SIB
    law; fn1d5a calls the 21-B stub at 0x1c23 → count 0), the
    count-carrying wire (push ax FIRST), the count lands at +0x0e
    (+0x12 twin) and fn1ceb's retf RETURNS it (pop ax).
  * fn1d2a THE +0x0e GETTER (the wire, return es:[bx+0x0e]).
  * fn1d99 THE RECORD APPEND: chk(8); count<4 arm; the wire → far
    SAVED; +0x14 DIRTY set; the seg1:0x480f 8-byte dumper (CX = 8)
    copies record+2 into ds:0x6320 + 8·count (the dst far rides the
    count cell FRESH — no stored-slot array); seg24:0xcc8 grow
    (push -2,-2,dst); count++; seg15:0 free of the wire's temporary.
  * fn1e2d THE RECOMPACT COMPOSER (273B fx8, the band's tail): the
    wire → +0x14 CLEAN; the dumper fills the [bp-0xe] ss-capsule;
    open (seg13:0 over [0x62d2] + the [bp-0x14] capsule) → grow
    (seg24:0xcc8) → write (seg14:0x1060 over [0x1498]) → close
    (seg13:0x3a); count cell ZEROED; then the FIRST file is swept
    from n−2 DOWN (the entry jumps to the tail `dec si` — the NEWEST
    record is skipped), dirty records only, re-dumped into the slot
    math while count < 5 (0x1f2e cmp/jl).
  SEAMS +10: dde_chk0_ret, res2_wire, rec_wire, rec_wire_cnt,
  rec_dup8, rec_grow, rec_free, rec_open, rec_write, rec_close (+
  the lane's write_byte trait addition). FormsDgroup +=
  rec_pair_631a, rec_count_631e, comp_pair_62d2, wr_pair_1498.
- DE0000_BANDS 68 → 69 entries (fn1ceb→fn1c25 nesting inserted;
  fn1d5a's stub twin rides no span); the walk gate re-anchored.
- gates: forms 87 → 92 (the chk-index farm-entry wire, the tagger
  pair's +0x10/+6 stamp laws, the counter trio incl. the nested
  1c25 span + the return-count, the append ladder + the count≥4 arm,
  the composer chain + the n−2 sweep with the newest-skip, dirty
  filter, and slot math).
- Gates: workspace 1207/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS. DE0000 (0x0048-0x1f3e) is now FULLY PORTED.

Next: (a) the DB0000 band's four remaining gaps; (b) the ord32/ord33
lanes' first LIVE callers (the editor Save path onto CastFlushDirty);
(c) Script-Editor polish per owner's call.

## 2026-11-12 round 147 (LIVE SAVE TABLE — ord32's first production SaveSys)

- NEW `hwh-editor/src/savetable.rs`: THE LIVE SAVE TABLE — the editor's
  production `SaveSys` host over the ported ord-32 farm (round 141).
  The C++ object graph at the C's shapes: the five-cell SubCell cast
  table (CAST_CELLS = 5 = the cast wells, cell `di = slot mod 5`
  [INFERENCE] on the CallScan21 key law), each cell's FarList IS the
  ord-24/5 data block (`push_cell` = OrdPut5 0x0593, count rides the
  vec; `list_fetch24` seg24:0x0ec1 reads the REAL cells, not a FIFO),
  0x24-B entry records in `entries` (SaveEntry field offsets), 0x22-B
  DUPREC payloads with THE DIRTY BYTE at +0x14 (deref-through-arg
  maps). `Sys` (extern table: heap, deref cells, flush slot, the five
  data-blocks) is split from the graph fields so the engine calls take
  three disjoint borrows; `sync_counts` re-knits the SubCell counts
  (the walks read `(count, data)` off the FarList).
- THE FLUSH STREAM = fn13 HN08B6 verbatim: `flush()` → `Hit(si, di)`
  per dirty cell (ds:0x2200) in di-then-si order + the single `End`
  (ds:0x221d) LAST; FLUSH DOES NOT CLEAR; `clear_dirty()` = fn08;
  `any_dirty()` = fn09. Staging (editor lane — the C's fills ride the
  seg29 CastImport/CastCarve lanes): payload FarAlloc(0x22) + entry
  (gate 1, key12 = slot) appended to the slot's well.
- LIVE CALLERS: `PlayDoc.save` (new pub field) — the import stages the
  cast CLEAN; `move_member`/`set_member_stance` mark the slot (the fn22
  +0x14 store); GUI cast-popup `add_cast_member` → `stage_cast_slot`
  (new = DIRTY); GUI `save_play` rides CastFlushDirty FIRST (the C++
  ⌘S order) — status gains "· flushed N cell(s)".
- `hwh_logic::actor::FarPtr` gains the `LowerHex` surface (`{:#010x}` =
  the SEG:OFF display) for host logging.
- gates: `hwh-editor/tests/save_lane.rs` 3 (flush order/tail/no-clear
  + clear, the six-slot wrap at si 1, the demo doc lane: import CLEAN,
  move/stance/popup dirty, flush streams cell 1 + cell 4 + tail);
  editor suite 23/0.
- Gates: workspace 1210/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS.

Next: (a) the DB0000 band's four remaining gaps (VERIFIED CLOSED by
round 142 — the six census runs 0x1cd0/0x1ef7/0x2046/0x20b9/0x2677/
0x2b8b all ported; the Next prose was stale); (b) the ord33 text-core
lane's first LIVE caller; (c) Script-Editor polish per owner's call.

## 2026-11-12 round 148 (LIVE TEXT SCROLL — ord33's clip/seek lane in the GUI)

- NEW `hwh-editor/src/textscroll.rs`: THE LIVE TEXT SCROLL — the editor's
  production `TextCoreSys` host over the ported ord33 farm (round 141,
  gid 0x1100). The C++ list-window shapes: the DA header @0x1000 (the
  dynarray ListObj law: +4 count, +8 items far = the 256-B-slot line
  block @0x2000+i·0x100, NUL-terminated the textlist BYTE LAW), the
  text object @0x1100 (+4 the pane's CURRENT-LINE-LENGTH register —
  [INFERENCE] TextOf-on-select, the lane's `sync_line_len`; +8 the DA;
  +0xc the top row BYTE offset), the fn42 ClipObj (IL12A8: +4 len =
  hi−lo, +8 the DA, +0xc lo, +0x10 hi).
- THE LAW WIRING: `set_view` = fn42 ClipSet (pane RESIZE range
  [0, rows−view]; the last-(rows,view) gate re-runs per resize, not per
  frame — the tally rides the resize count); `top_for` = fn44 ClipGet
  (lo+off, the 0x13e9 UNSIGNED bounds arm → ds:0x22e1 assert + the
  `xor dx,dx` ZERO return); `seek_row` = fn46 ScrollSeek (the
  text-base build list→+8/+0xa + this→+0xc with the u16 wrap; the
  LEN1 == this→+4 gate; the Move1 STRIDE COPY re-fills the target slot
  from the TOP row; 0x2305/0x2331 mismatch arms logged); the APIVTBL
  +0x560 getter (fn45's buffer) rides the top row's text. The Host
  (arena + extern log) / TextScroll (clip + tally) split gives the
  engine its three disjoint borrows; the DA items-far stamp (ctor
  +0x08 = 0x2000) and the +0xc BYTE-offset stride law are pinned.
- LIVE CALLERS (GUI Script pane): the pane frame `refresh_scroll` +
  `set_view(fit)` + `set_top(chrome_scroll)`; the scroll-until-visible
  clamp (select) and ScrollDown ride `top_for` (fn44 replaces the
  hand `.min()` law); the SELECT rides fn46 — sync_line_len + seek_row
  stride-copy + the edit buffer reads the ROW SLOT; typing commits
  through `set_text` + `refresh_scroll` (the slot rides the edit);
  open_play refreshes, new_play rebuilds the lane.
- gates: `hwh-editor/tests/text_scroll.rs` 5 (fn42 window stamps + the
  resize gate + the tally, fn44 reads + the 0x22e1 arm, the stride
  copy top→target, the equal/mismatch arms, the fn45 getter law).
- Gates: workspace 1215/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 12 s smoke (no panic, the pane
  draws through the clip/seek lane).

Next: (a) the ord33 DynArray-family lanes' live callers (textlist/
caption stream onto the DA twins); (b) Script-Editor polish per owner's
call; (c) /tmp/hh RE tooling is gone (volatile) — census7 regenerates.

## 2026-11-12 round 149 (LIVE LINE-EDIT — ord34's text object in the GUI)

- NEW `hwh-editor/src/lineedit.rs`: THE LIVE LINE-EDIT OBJECT — the
  production host of the ord34 TextList class (round 141 farm, gid
  0x1108). The C++ text-list pane's CURRENT LINE is one of these:
  `new` = TextAlloc2 (KB12CC 0x12cc open shape), `load` = TextListInit
  (JW0E42 0x0e42 — every select/typing re-inits in place, the C's
  leak-on-reinit census rides `tally`), `text` = TextDup2 display read,
  `insert_at` = Splice (KG1907 0x1907: Grow34 ja gate, tail SHIFT loop
  with the hit-stop, fragment COPY, len RE-DERIVE from the NUL — an
  embedded NUL in the fragment PINS what pastes), `append` = EntryQuery
  (KC13E5 0x1486 NUL-inclusive concat — the Z-trio placement lane's
  cell), `find_char` = the KD14FA 0x15e2 SINGLE position check, `scan`
  = the NX133D 0x15f9/0x166f ladder (first occurrence, terminator
  cell), `upper`/`lower` = the KE1668 0xe0 8-bit-WRAP / 0x20 maps (the
  loops run to LEN, not the NUL), `reset`/`sync_len`/`grow` = the
  KE1668/KC13E5 law trio.
- C FAR-HEAP SLACK MODEL (textlist.rs, cite-pinned): the Grow34 ja gate
  may leave cap == m+n (no grow) while the splice loops write up to
  (WORD)(m+n) into the far block's slack; TextDup2's Move1 is
  SRC-driven (copies Len1+1 bytes into the (WORD)cap HAlloc block —
  len == cap rides the slack, [VERIFY] marked). The port sizes the Vec
  to the write window; the cap CELL and the gates (textlist_models 9/9)
  stand.
- LIVE CALLERS (GUI Script pane): the edited row IS the object — the
  fn46 select lane `load`s the stride-copied slot's text (the C++
  current-line ctor), typing commits `load` the edited buffer (the
  in-place re-init), the display reads back through `text()`.
- gates: `hwh-editor/tests/line_edit.rs` 13 (the alloc open shape, the
  init load law + ctor census, the NUL display read, the splice
  insertion law at head/mid/tail + the empty-fragment early return +
  the NUL-truncated fragment, the entry_query concat, the single-check
  + the scan ladder, the case-map windows, reset keeps cap, the grow
  UNSIGNED gate + len RE-DERIVE, the tally census, the pane lane round
  trip).
- Gates: workspace 1228/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 12 s smoke (no panic).
- NOTE: the C's ONE gInstCount cell is modeled per-lane (SaveTable,
  TextScroll, LineEdit each own a Tally instance — the ctor census per
  lane); the single-cell aggregation is plumbing deferred.

Next: (a) the ord45 pane pair-gates (PairSet/PairApply/Sync45 — the
picker's cast-pair law) as the next live lane; (b) Script-Editor polish
per owner's call; (c) /tmp/hh RE tooling is volatile — census7
regenerates.

## 2026-11-12 round 150 (LIVE PICKER GATE — ord45's pane in the popup)

- NEW `hwh-editor/src/picker.rs`: THE LIVE PICKER GATE — the production
  host of the ord45 TEXT-LIST PANE (round 141 farm, gid 0x1160). The
  design-picker popup IS the C++ cast-screen pane: `open` = ShowHide45
  (NT025C fn4 0x02ca — ReleaseAll census, the +0x91/+0x92 show bytes
  with the 0x02f1/0x030c double write, +0xbb, Ord44Relink's FIVE-slot
  relight per cell 0x1536/15c4/1646/16c8/174a, the +0x30 → Reload45 →
  +0x28 tail); `arm` = PairSet45 (fn5 0x0324: d1-differs && unarmed gate,
  chg+armed, the NEAR Gate45); `disarm` = PairClear45 (fn6 0x0389:
  unarmed && d0 != 0); `confirm` = PairApply45 (fn7 0x03d1: the chg
  gate, Ord44Bind with the GateSlot::w2 far-ptr off:seg split, the
  d0 == 0 arm's Gate45((LONG)(int)si), Ord24Get(+8, di) = THE PICKED
  KID, Sync45's Find5/Add5 keys the +0x38 list once per design, the
  disarm); Gate45 (fn8 0x047c) = the signed-min law + the 0x12 → −2
  terminal sentinel (the dead g == 0x12 arm carried). Pane/GateSlot/
  PickerHost = the C's three disjoint participants (pane object, gate
  far-cell, DGROUP-side recorder) — the trait-object borrows mirror the
  far-call shapes.
- LIVE CALLERS (GUI design picker): open_design_picker `open`s the
  pane's cell array (the design ids, one cell per ACTR design — the
  relink relights every stance cell); the cell click `arm`s the pair
  (d1 = design label LONG, d2 = the character slot, the popup modal
  gate −2) and runs `confirm` — the staging path below stays the
  CastBtn twin (round 140 KEY-LANES); close-without-pick `disarm`s.
- gates: `hwh-editor/tests/picker_gate.rs` 8 (the show-hide relight
  census, the pair-set arm gate, the signed-min + sentinel law, the
  pair-apply bind/kid/sync/disarm law + the d1-differs re-arm block,
  the clear-then-confirm d0 == 0 gate, Sync45 once-per-design, the
  relink reload tail, the two-kid popup session).
- Gates: workspace 1236/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 12 s smoke (no panic).

Next: (a) the ord45 DispId45 dispatch (NU05A9 fn10 0x05a9 — the di == 3
triple-query max ladder + the 18-case table) as the pane's per-op lane;
(b) Script-Editor polish per owner's call; (c) /tmp/hh RE tooling is
volatile — census7 regenerates.

## 2026-11-12 round 151 (LIVE PASTE LINE — ClipPaste45 on ⌘V)

- NEW `hwh-editor/src/pasteline.rs`: THE LIVE PASTE LINE — the
  production host of the ord45 pane's ClipPaste45 (round 141 farm,
  NX133D fn23 0x133d, 1486 B). ARM B (the GUI's path): U139Fetch
  CF_TEXT → K20Size → Grow34(size+1) → THE CR-STRIP COPY LOOP (0x14df
  — skip 0x0a, KEEP 0x0d: CRLF text becomes CR-broken rows) → Ord34End1
  (SyncLen) → the single Ord2Insert of the WHOLE Grow34 buffer (0x1570
  — cap = size+2 bytes: string + NUL + slack, the list control's rows
  are the CR-split) → U138Close → the release ladder (the −4
  gInstCount quirk, 0x1496). ARM A: U142Fetch 0x3a19 → lock →
  TextListInit → −4 → the SECOND U137Open (0x1423) → ARM C's walk (the
  0x3c single-check at last_idx = 0 admits ONE block-1 pass: Ord10Show
  the label pair + Ord2Insert, Ord8Add census 0 — the render law).
  Epilogue: the +0x60 dirty byte, Ord42Extents x2 (+ the opening one =
  3), Ord42Sync, the vt +0xc redraw, the API +0x290 close, the OList48
  scope-end pair (0x1a then 0xe, flag 2 — [INFERENCE] order).
- LIVE CALLERS (GUI ⌘V): the Script pane (unfocused row) consumes
  ⌘COMMAND-V → `paste_paras` — the rows append through Para::new (the
  op-7 seeding law); a row's "Label<quote" pair (Ord10Show/Ord2Insert
  fused) resolves the speaker by cast name (case-insensitive), a
  marker-less row rides the STANDING label (the pane's current
  speaker); a focused edit keeps TextEdit's native inline paste.
- gates: `hwh-editor/tests/paste_line.rs` 6 (the CR-strip single-insert
  law + the Grow34 buffer shape, the ctor + −4-quirk tally, the
  empty-clipboard early epilogue + the OList48 scope law, the ARM A
  second-open + one-step walk (Ord8Add census 0), the GUI
  Label-quote/standing-label law, the epilogue refresh census).
- Gates: workspace 1242/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 12 s smoke (no panic).

Next: (a) the ord45 DispId45 dispatch (NU05A9 fn10 0x05a9 — the di == 3
triple-query max ladder + the 18-case table) as the pane's per-op lane;
(b) Script-Editor polish per owner's call; (c) /tmp/hh RE tooling is
volatile — census7 regenerates.

## 2026-11-12 round 152 (LIVE PANE OPS — DispId45 drives the scroll)

- `TextPane` +`r_bp6` — the [bp-6] ladder RESULT cell (the C carries r
  to its epilogue; every disp_id arm writes it: −1 / q1 / q2 / q3 / the
  single query).
- NEW `hwh-editor/src/paneops.rs`: THE LIVE PANE OPS — the production
  host of DispId45 (NU05A9 fn10 0x05a9, 578 B). di == 3 = the
  TRIPLE-query in the pinned order 3 / 0xf / 0x10 (0x05ff/0x0621/
  0x0643 — the engine's scroll-delta candidates; the host answers from
  a QUEUE by id, so the ORDER is gated, not assumed) + the max ladder
  (the 66-cmp/jle signed law: all zero → −1; q1 > q2 → q1; q2 > q3 →
  q2; TIES FALL TO q3 — NOT a true max); other di run ONE query;
  bx = di − 2 (WORD wrap), bx > 0x11 (ja — UNSIGNED) →
  Assert29(0x2c3a); the table routes the five rendered heads (bx 0 →
  ord12:0x0942, 1 → 0x09b8, 2 → ord35:0x1536 pair relay, 3 → 0x0b78,
  4 → 0x091f), each fetching item = Ord24Get(+8, si) INSIDE the case.
  The Make-Visible metric law ([INFERENCE] on values, BYTE-pinned on
  order + ladder): id 3 = the TOP-align delta (idx − top), 0xf = the
  BOTTOM-align delta (idx + 1 − fit − top), 0x10 = the SUM cell;
  q1 − q2 = fit − 1 makes the top-align arm the STANDING LAW.
- LIVE CALLER (GUI Script pane): the scroll-until-visible clamp IS the
  di == 3 op — set_rows, the triple-query, the ladder, the top rides
  top + r through the fn44 ClipGet (round 148); r = 0 = the no-op at
  the window top; the hand two-window shrink (top-align above,
  bottom-align below) collapses into the one pinned law: the row lands
  at the window TOP.
- gates: `hwh-editor/tests/pane_ops.rs` 6 (the triple-query order law,
  the four ladder arms incl. the q3 tie fall-through + the single
  query, the five-head routing with the per-case item, the bx
  WORD-wrap/UNSIGNED ja arms incl. the 0x13 default, the top-align
  make_visible law, the composed GUI lane top + r = idx).
- Gates: workspace 1248/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 12 s smoke (no panic).

Next: (a) the ord42 layout-engine cells (Find42/Extents/Sync) as the
pane geometry lane; (b) Script-Editor polish per owner's call; (c) the
ord45 fn13-18 forwarders (fwd_94/ad1/b27/217/b5b/b78) live census.

## 2026-11-12 round 153 (LIVE PANE RELIGHT — the frame rides Relink45)

- `PaneOps` EXTENDED (paneops.rs): THE PANE GEOMETRY + RELIGHT — the
  ord42 engine cells are LIVE: Find42 = the selection pair LONG (−1 =
  nothing selected, the OpsHost default sentinel), Ord42Extents = the
  viewport (first visible, count) = the pane's (top, fit), Ord42Sync =
  the resync census; `relight` = ShowHide45(flag 0) → Relink45 (fn11
  0x080f): Find42 pair, then per item the FIVE-slot copy law
  (0x1536/15c4/1646/16c8/174a — the five-refetch law 0x0865..0x091d)
  with the pair carried, item = Ord24Get(+8, si), then the +0x30
  reload tail. The census (`relit`) rides the LAST relight; per-frame
  cost = five pushes per row.
- LIVE CALLER (GUI Script pane frame): after the make-visible op the
  frame stamps the geometry (set_geometry(top, fit) + set_selection)
  and `relight`s — the pane's redraw IS the C++ relink: every visible
  frame the five-slot law re-lights every row slot with the selected
  row's pair.
- gates: `hwh-editor/tests/pane_ops.rs` +2 (the five-slot copy law
  with the pair carried incl. the −1 sentinel and the last-relight
  census; the geometry cells + the selection default). Suite 8.
- Gates: workspace 1250/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) the ord45 fn13-18 forwarders (fwd_94/ad1/b27/217/b5b/b78)
live census through the head lanes; (b) Script-Editor polish per
owner's call; (c) the Prop band (ord34 stage props) live twin = the
chrome's scene well.

## 2026-11-12 round 154 (LIVE FORWARDER RELAY — the popup's list traffic)

- `PickerGate` RELAY (picker.rs): the ord45 fn13-18 forwarders ride
  LIVE on the cast-well popup lane — `arm` probes the current pair
  through FwdB5b (NU05A9 fn17 0x0a1d → Ord12x0b5b, two words: design,
  slot) and `confirm` writes the picked item through FwdB27 (NU05A9
  fn15 0x09ec → Ord12x0b27, four words: sel66, item, si, di).
  [VERIFY] The popup semantics (find-probe on the arm, Ord12Put
  write-back on the apply) are [INFERENCE]: fn13-18 are the ord45
  object's leaf API — the NU05A9 renders carry the definitions only,
  EXE-side callers unrendered; the Rust lane rides the slot shapes
  verbatim. The `PickerHost` fwd census records (slot, words) per
  relay call — the live call ORDER is gated, not assumed.
- LIVE CALLER: the GUI cast-well popup (round 141's staged kid) now
  rides the C++ traffic twin (cell-click arm → probe, confirm → pair
  apply + put; the mapping [INFERENCE] per above). The GUI itself is
  unchanged (the lane was live; the relay rides existing arm/confirm).
- gates: `hwh-editor/tests/picker_gate.rs` +1 (the relay census: the
  find probe rides the arm, the put rides the apply, words in order).
  Suite 9.
- Gates: workspace 1251/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 50 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) the
remaining ord12 forwarders (fwd_94/ad1/217/b78) as the heads' relight
tail census.

## 2026-11-12 round 155 (SCENE-WELL RELIGHT — content edits relink)

- GUI RELIGHT TAIL (app.rs `relight_script_pane`): a scene-well edit —
  the SettingThumb row click and the Scene-id DragValue's lost_focus
  apply, both through `doc::set_scene_row` → `rewrite_restage_op` —
  EDITS pane content, and the frame now relinks: geometry cells
  stamped (Extents = the live fit viewport, Find42 = the selection
  pair), rows re-counted, Relink45's five-slot copy law re-lights
  every row. fn11 relink is the law ridden (the round-153 lane); the
  EDIT-frame trigger is [INFERENCE] — fn11's EXE-side callers are
  unrendered (the survey found no src2 call sites).
- gates: `hwh-editor/tests/pane_ops.rs` +1 (the scene-edit relight:
  the new row count re-lights, the edit's viewport stamp stands, the
  pair rides every slot). Suite 9.
- Gates: workspace 1252/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 50 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders' EXE-side
callers are unrendered].

## 2026-11-12 round 156 (LIVE CELL CLICK — PairSet45 arms the pane)

- `PaneOps` PAIR LANE (paneops.rs): the pane object's gate slot is
  LIVE — `cell_click` = PairSet45 (NT025C fn5 0x0324): the slot takes
  the pair ONLY when d0 differs and it is unarmed (0x033c/0x034a),
  Gate45 rides the arm (0x0377); `disarm` = PairClear45 (fn6 0x0389);
  `pair_confirm` = PairApply45 (fn7 0x03d1): chg gates, Ord44Bind the
  armed pair (the far-ptr off:seg split rides GateSlot::w2), the
  d0 == 0 arm's Gate45((LONG)(int)si), Ord24Get(+8, di) fetches the
  clicked row's item, Sync45 keys it, the slot disarms. The GUI
  Script pane's row click (the pane's existing hit lane) is the LIVE
  CALLER: select → set_rows + arm(row id, slot 0, −2) + apply — the
  one-stage twin (the popup's two-stage arm/confirm stays the cast
  well's law); the selection relight rides the round-153 frame.
- gates: `hwh-editor/tests/pane_ops.rs` +1 (the arm law: take/block
  on d0 + armed, Gate45(−2) on the arm, the apply's row fetch,
  disarm-clear, the cleared pair's d0 == 0 apply arm, re-arm on the
  freed slot). Suite 10.
- Gates: workspace 1253/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 50 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 157 (LIVE KEYBOARD SELECT — arrows ride the pair)

- GUI KEYBOARD LANE (app.rs): the Script pane's Up/Down arrows move
  the selection — the C++ list control's keyboard twin — riding the
  round-156 ONE-STAGE pair lane verbatim: set_rows → PairSet45 arm
  (row id, slot 0, −2) → PairApply45 apply; the pair cell + relight
  ride the pane frame (round 153). THE KEY-OWNERSHIP LAW: the pane
  owns the arrows ONLY while no widget holds egui's live focus
  (`ctx.memory(focused().is_none())` — the edit zone's TextEdit, the
  scene DragValue's native arrow stepping, a prompt zone). The
  `script_focus` latch alone is NOT the guard: it is the one-shot arm
  and stands cleared while the zone types, so an unguarded lane steals
  arrows mid-typing and overwrites the live edit buffer with the
  jumped row's text (the round-148 re-sync law's class).
- Selection step: Some(i) + Up = i−1 (saturating), + Down = i+1 (clamped
  to the row count), none = first row; the edit buffer follows the
  selection, `dirty` stamps the frame.
- Gates: workspace 1253/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 50 s smoke (no panic). Keyboard
  input itself: no automated harness — the pair lane under the lane is
  gated (round 156).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 158 (LIVE THUMB DRAG — the size box inverse)

- `script_thumb_top_to_scroll` (editor_ui.rs): THE SIZE-BOX INVERSE —
  the drag law inverting `script_thumb_rect`'s travel law (travel =
  trough 103 − thumb 17 − 2 = 84, `ty = 319 + t·84/max`): top =
  `(y − 319)·max / 84`, clamped to the resize range. [INFERENCE] the
  C++ size box is the classic Mac proportional scroller (the geometry
  is the golden measurement; the integer arithmetic rides the same
  division law as the forward map).
- GUI THUMB DRAG (app.rs): a drag-start press ON the thumb (hit
  trough + pointer inside `script_thumb_rect`) grabs it — `thumb_grab
  = Some(offset into the thumb)`; every drag frame the pointer row
  minus the offset IS the thumb top and the scroll top rides the
  inverse law (dirty stamps the frame); drag-stop releases, the thumb
  keeps the top it rode to. Presses below/above the thumb stay the
  page-toward law. The round-152/153 frame (ClipGet top_for, make-
  visible, relight) rides the drag like any scroll move.
- gates: `hwh-host/tests/editor_ui.rs` +1 (the inverse size box:
  endpoints round-trip, monotone clamp, EVERY trough row resolves
  into the thumb whose 17-row body covers the press row, above/below
  clamps, no-travel pins 0). Suite 17.
- Gates: workspace 1254/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 50 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 159 (LIVE PAGE KEYS — the selection pages the fit)

- Keyboard lane EXTENDED (app.rs, round 157's lane): PageUp/PageDown
  join Up/Down — THE PAGE LAW: the page keys step the pane's own
  FIT (the same fit the scroll thumbs, `script_page`), the arrows
  step 1; saturating up, clamped down, none = first row. All four
  ride the ONE-STAGE pair lane (PairSet45 arm + PairApply45 apply,
  round 156) and the key-ownership law (no focused widget, round
  157). C++ twin = the list control's page-key stepping [INFERENCE:
  the page = the viewport's fit law is ours, verified; the key
  binding is the standard Mac list-control twin].
- Gates: workspace 1254/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 160 (LIVE ⌘Z — the Mac single-slot insert undo)

- GUI UNDO TWIN (app.rs): EDIT MENU 130's "Undo ⌘Z" item is LIVE —
  Mac classic text undo is the LAST insert: ONE slot
  (`undo_slot: Option<(row, text)>`), and ⌘Z TOGGLES it with the
  row's text (press twice = back and forth, the classic single
  record). THE FILING LAW: leaving an EDITED row files its text —
  both selection lanes (the round-156 click, the round-157/159
  keyboard) check `row_edited` (set by the commit lane's
  `set_text(Ok)` = the insert rides) and file the row's text,
  clearing the flag. THE SWAP LAW: `open_play`/`new_play` clear the
  slot — a record indexes the OLD doc's rows, and ⌘Z after a swap
  would graft doc A's text into doc B (⌘S makes it permanent). The
  ⌘Z key rides even while a widget is focused (a menu command, the
  Mac law); the apply re-syncs `refresh_scroll` + the edit buffer
  when the row is the selected one, stamps `dirty`, and re-arms
  `row_edited` so leaving files the toggled text (the toggle pair).
- [INFERENCE] the record's granularity: Mac TEVO undo restores the
  last insert unit (word-boundary chopping is TextEdit-internal);
  the port files the row's FULL text at the last selection change =
  the sentence-unit record (the pane edits whole cues — the
  line-unit law, doc.rs).
- Gates: workspace 1254/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic). ⌘Z
  itself: no automated harness (the lane rides `set_text`, gated in
  the doc suite).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 161 (LIVE MENU BAR — the MBAR labels open popups)

- `EditorHit::MenuBar` CARRIES THE X (editor_ui.rs): the bar hit keeps
  the click column; `menu_bar_cols` = THE DRAW PEN LAW — File at 26,
  each label's x rides the running pen (+16 after the label's width,
  the same pen `draw_menu_bar` walks). The label owns its column.
- LIVE BAR (app.rs `MenuBar(x)`): a bar click opens that menu's popup
  at the label's x, MENU_BAR_H below, the bar riding above (the
  round-140 seam's ChromeMenu law): File = MENU 129's eleven items +
  ⌘-key column; Edit = MENU 130's eight; Online = the P3 stub row.
  The popup dispatches by item count (all lengths distinct: 11/8/13/
  20/26).
- THE EDIT POPUP (MENU 130) IS LIVE: Undo = the round-160 `undo_toggle`
  (the single insert record, ⌘Z twin — extracted as the shared lane);
  Cut = copy + clear; Copy = `copy_sel_row` → THE SCRAP CELL
  (`clip_cell`, the Mac scrap twin inside the port); Paste = the
  scrap replayed through the ClipPaste45 lane (`paste_paras`, round
  151 — ⌘V keeps the system Event::Paste twin); Clear = the row's
  text zeroes (an insert twin — `row_edited` rides); Select All =
  the single-pair-slot status line (the pane is single-select).
- gates: `hwh-host/tests/editor_ui.rs` +1 (the bar pen: File at 26,
  +16 gaps — the labels own their columns). Suite 18.
- Gates: workspace 1255/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 162 (LIVE APPLE MENU + EDIT KEYS — bar completion)

- APPLE COLUMN (app.rs, round 161's bar): a click LEFT of File (the
  rainbow apple's column, x < the pen's File start) opens the Apple
  menu's single row "About Hollywood High…" — selecting it opens the
  BLTd ALERT record 130 [INFERENCE: the box's record id + text are
  the BLTd payload, unrendered by src2]. The Online column's stub
  row answers the P3-lane status line.
- EDIT-MENU KEY BYTES (MENU 130's ⌘ column, the round-151 ⌘V twin
  law): ⌘X = Cut (copy + clear — the Mac law), ⌘C = Copy (the scrap
  cell), ⌘A = the single-pair-slot status. They ride the PANE-KEY
  census (no focused widget) — a focused field keeps egui's native
  inline cut/copy, the ⌘V lane's law.
- Gates: workspace 1255/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 163 (LIVE MAC LIST KEYS — ⌫/Del/type-ahead)

- SHARED SELECT LANE (app.rs `select_script_row`): the leaving row's
  insert record files, the row is taken, the one-stage pair lane
  rides (PairSet45 arm + PairApply45 apply) — the keyboard lane
  (157/159), Backspace, and type-ahead now share ONE law.
- THE MAC LIST KEYS (the pane-key census, rounds 157/162's
  ownership): Backspace selects the row ABOVE (the classic
  list-control law); Delete = Clear (the MENU 130 item lane, round
  161); TYPE-AHEAD: a plain character jumps to the NEXT row whose
  HEAD starts with it, wrapping through the selection's start.
  THE HEAD LAW: a Speak row's head is its speaker's CAST NAME (the
  pane prints "Name:"), every other row's is its text [INFERENCE —
  the Mac type-select law over the pane's displayed heads].
- Gates: workspace 1255/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic). Keys: no
  automated harness (the pair lane under them is gated, round 156).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 164 (LIVE PICKER KEYBOARD — the grid takes keys)

- PICKER KEYBOARD (app.rs): the OPEN design grid owns the keys (the
  Mac modal-popup law) — arrows move the highlight FOUR CELLS PER ROW
  (±1 / ±4, clamped to the grid; the grid draws `(k + 1) % 4`
  end_rows — the law it answers), Enter STAGES the highlighted cell,
  Esc CLOSES it through the PairClear45 disarm (the round-154 twin).
- STAGING LAW extracted (`stage_design_cell`): the CastBtn path
  verbatim — PairSet45 arm (design, slot, −2), confirm (Ord44Bind,
  Ord24Get(di) = the picked kid, Sync45 keys the popup list), the
  voice rides the ACTR row, the member stages at center. The mouse
  cell click and the keyboard Enter ride the SAME fn; opening the
  grid resets the highlight (a fresh grid starts unhighlighted).
- Gates: workspace 1255/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke WITH THE PICKER OPEN
  (`HWH_EDITOR_PICKER_PROBE=0` — the probe seam opens the grid, no
  panic). Keyboard grid nav: no automated harness (the gate under it
  is gated, round 150).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 165 (LIVE MENU KEYBOARD — every popup takes keys)

- MENU KEYBOARD (app.rs, the shared `ChromeMenu` lane = File popup +
  MenuBar popups + Voice picker + Mood picker + Apple): Up/Down step
  the popup's REAL rows — the separator "" rows are GAPS, not rows
  (`step_menu`: from no highlight Down takes the first real row, Up
  the last, the ends pin — the Mac menu law); Enter picks the
  highlighted row through the SAME `MenuItem` dispatch the mouse
  rides (no second staging path); Esc closes. The popup's PURPLE
  HIGHLIGHT BAND (the `MenuState.highlighted` draw law, dead since
  round 60) is now LIVE, fed by `ChromeMenu.sel`.
- Gates: workspace 1256/0 (NEW inline gate
  `menu_step_skips_the_separator_gaps` — the FILE_MENU_ITEMS 11 rows,
  Close→Save / SaveAs→PageSetup gap-steps, end pins, unlit open
  lands first/last); clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) the Prop band
(ord34 stage props) live twin = the chrome's scene well; (c) wiring
the remaining ord12 forwarders (fwd_94/ad1/217/b78) into a pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 166 (LIVE POPUP TYPE-AHEAD — letters jump rows)

- TYPE-AHEAD (app.rs, `menu_typed` + `seek_menu`): a printable key
  (no ⌘ riding — `Event::Text` is egui's printable lane, arrows and
  modifiers stay out) jumps the open popup's highlight to the NEXT
  real row whose HEAD LETTER matches, case-insensitive, scanning
  FORWARD and CYCLING past the tail — typing the same letter again
  walks to the next match (the Mac type-select law). The lane rides
  BOTH popups: the `ChromeMenu` list (File/MenuBar/Voice/Mood/Apple)
  and the round-164 design grid (the design NAME is the row head —
  the grid's cell cue status line rides the jump). The letter is
  CONSUMED (`input_mut` + drop the `Text` events — the modal law:
  the focused line edit under the popup must not also receive it).
- GRID HIGHLIGHT IS VISIBLE (the round-164 arrow/type-ahead selection
  now paints): the lit cell rides the theme's selection band —
  the fill ALPHAed (`gamma_multiply(0.35)`: egui 0.37's theme fill is
  an opaque `from_rgb`, unaltered it blanks the stance icon it marks)
  under the selection stroke. MOOD/VOICE popups open LIT on the
  checked row (System 7: arrows walk FROM the current value, Enter
  alone re-selects it) — `sel: checked` at those constructions.
- Gates: workspace 1257/0 (NEW inline gate
  `menu_seek_cycles_from_the_highlight` — 's' from unlit lands Save,
  re-typing CYCLES to SaveAs, forward-wrap, 'q'→Quit, a letter with
  no row head changes nothing); clippy --workspace --all-targets 0;
  demo --first-shot-check PASS; GUI live 45 s smoke WITH THE PICKER
  OPEN (`HWH_EDITOR_PICKER_PROBE=0`, no panic).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models;
(c) wiring the remaining ord12 forwarders (fwd_94/ad1/217/b78) into
the pane-lane
relay [VERIFY — slot semantics inferred; the leaf forwarders'
EXE-side callers are unrendered].

## 2026-11-12 round 167 (LIVE DIALOG KEYBOARD — Enter = default)

- DIALOG KEYBOARD (app.rs): the open chrome dialog answers ENTER with
  its DEFAULT button (the thick-bordered one — the mouse OK rides the
  SAME `DialogOk` dispatch: Titles commit, Name-Prompt rename, Voice
  apply, Profile, alert buttons) and ESC with the Cancel button
  (System 7's leftmost). Enter rides UNCONDITIONALLY — the
  Titles/Name-Prompt zones carry their text in the app-side buffers
  and `DialogOk` IS their commit, focused field or not (the zone
  docs' own "commit = DialogOk" law).
- The keyboard family is now COMPLETE across every live surface:
  script pane (163), design grid (164/166), every popup (165/166),
  dialogs (167).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke WITH THE 130 ALERT
  OPEN (`HWH_EDITOR_ALERT_PROBE=130` — the close-guard's three-button
  alert, no panic). Keys: no automated harness (dispatch is the
  mouse-gated lane's, rounds 139/141).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 168 (LIVE DOCUMENT TITLE — name + dirty dot)

- DOCUMENT TITLE (app.rs): the OS title bar now carries the Mac
  classic document-window law — the play file's name (the
  `window_title` law, the theater facade's twin: file name, "untitled"
  on an empty path) plus the UNSAVED-CHANGES DOT (` ●` on the bar
  while the record has unsaved changes — the close-guard's own
  `unsaved_changes` fingerprint verdict, re-measured on the mutation
  frames (the repaint flag alone is not the document state). The
  command is sent through `ViewportCommand::Title` ONLY on change
  (`shown_title` remembers the last string).
- 167 AMENDMENT: the dialog Enter law rides UNCONDITIONALLY (the
  focus-yield gate was a fabricated twin — the zones' commit IS
  `DialogOk`, buffers carrying the text; the lane now dispatches it
  focused-field-or-not).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke WITH THE 130 ALERT
  OPEN (no panic).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 169 (LIVE MENU 129 CENSUS — all six ⌘ bytes)

- ⌘W CLOSE / ⌘Q QUIT / ⌘P PRINT (app.rs): the File popup's row census
  (ENGINE.RF MENU 129) is now ALL LIVE on the keyboard — New ⌘N,
  Open ⌘O, Save ⌘S (round 141) joined by Close ⌘W, Quit ⌘Q (the
  popup's `2 | 10` rows extracted to the SHARED `close_play` lane:
  unsaved changes opens the 131 alert, else the queued close) and
  Print ⌘P (the popup's `7 | 8` P3-lane status twin). One fn per
  menu action: the popup row and its ⌘ byte ride the same path.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 170 (LIVE ACTIONS POPUP KEYBOARD — the pose list)

- ACTIONS… KEYBOARD (app.rs): the char strip's pose list (the design's
  POSE rows over the canvas) answers Up/Down (clamped), Enter applies
  the lit row, Esc closes (the modal law the design grid rides). The
  lit row BOLDS in the list (the popup highlight family, twin of the
  grid's selection band); opening through the well's ActionBtn resets
  the highlight (a fresh list opens unlit).
- POSE LANE extracted (`apply_pose`): `set_member_stance` with the
  design's own pose id — mood/facing ride through untouched. The
  window's button row and the keyboard Enter ride the SAME fn (no
  second staging path, the round-164 extraction pattern).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic). Keys: no
  automated harness (the stance lane under it is gated, rounds 40+).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 171 (LIVE MENU BAR TOGGLE — click-again dismissal)

- BAR TOGGLE (app.rs, the live MBAR 128 consumer): clicking the OPEN
  label closes its popup — the Mac click-again dismissal (the bar's
  labels are File/Edit/Online + the apple column, each popup rides
  its clamped column x, so the open column is the popup's own x).
  The keyboard family's Esc dismissal (rounds 164–167) keeps parity.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke WITH THE FILE POPUP
  OPEN (`HWH_EDITOR_FILEMENU_PROBE=1`, no panic).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 172 (LIVE CAST CYCLE KEYS — the strip takes arrows)

- CAST CYCLE (app.rs): ← / → walk the cast strip in the CAST VECTOR's
  order — the wells and the stage's +57 red band follow the selection
  (the strip-click twin, no drag grab: the keys only point). No
  member lit → the first arrow takes the first member. The one-row
  list-control reading is [INFERENCE — the original's strip key
  semantics are unrendered: `FUN_1110_19ca` forwards to an unrendered
  handler; the `FUN_1098_04fb` census row rides [VERIFY]]. The
  CONSUME rides the round-163 focus guard, so a focused/armed script
  edit keeps its own ←/→ cursor.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic). Keys: no
  automated harness (the selection lane under it is gated, rounds 40+).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 173 (LIVE WELL LIGHTS ON DOC SWAP)

- DOC-SWAP RESETS (app.rs `open_play`/`new_play`): the Character/
  Scene wells' red selection frames rode the PREVIOUS play's picks
  (`chrome_char_sel`/`chrome_scene_sel` survived the swap) — a
  swapped doc now opens unlit, the strip-click twin's clean state
  (the record fields join the selection/script/undo set the swap
  lanes already cleared, round 143's law).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; the logic crate is untouched — the
  round-172 first-shot PASS stands).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 174 (LIVE STRIP ENTER — the cast strip is mouse-free)

- STRIP ENTER (app.rs): with the round-172 cycle lit and nothing open
  over the strip (grid/menu/dialog/actions all closed, the row edit
  unarmed), ENTER opens the design picker for the selected member —
  the slot click's twin at the strip's default anchor (the probe
  seam's `min(6)` clamp rides). The full cast staging loop runs
  KEYBOARD-ONLY: ←/→ pick the member (172), Enter opens the grid,
  grid arrows/type-ahead move the highlight (164/166), Enter stages
  (164), Esc dismisses through the PairClear45 disarm.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 175 (LIVE SCENE CYCLE KEYS — [ / ] walk the strip)

- SCENE CYCLE (app.rs): [ and ] walk the setting strip's six slots —
  the doc row rides the strip's own law (the tens base of the current
  row + the slot, the backdrop-cel family per row block) and the pane
  RELINKS through the restage rewrite (the Relink45 five-slot law).
  The thumb click and the keys ride ONE fn (`select_setting`, the
  round-164/170 extraction pattern). The consume rides the focus
  guard: a focused row edit keeps [ and ] as TYPE.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 176 (LIVE STRIP DELETE — the clear twin)

- STRIP DELETE (app.rs): Delete strikes the lit strip slot — the Mac
  one-row list control's clear twin (the script pane's Del law, round
  163, riding the strip). The member leaves the cast (the vec
  shifts), the live save table marks the slot DIRTY (the round-147
  `stage_cast_slot` law — the struck member's cells flush on the next
  Save), and the selection KEEPS the lit slot: the successor slides
  in and rides lit (the classic list Del law; the tail falls back to
  the last member). The consume rides the round-163 focus guard.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; demo
  --first-shot-check PASS; GUI live 45 s smoke (no panic).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 177 (LIVE STRIP TYPE-AHEAD — the seek law rides)

- STRIP TYPE-AHEAD (app.rs): a letter jumps the cast strip to the
  NEXT member whose name starts with it — the round-166 seek law
  (`seek_menu` verbatim: from the lit slot scan forward, cycling past
  the tail; the same letter walks the matches) on the cast vec's
  names, with the round-166 consume law (the strip takes the letter
  before the focused edit zone). The hit lights the slot AND the
  Character well's frame — the strip is the cast screen's list
  control [INFERENCE: the wells' co-lighting is the port's law; the
  C renders the red frame, the co-move unpinned].
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 178 (LIVE SCENE ENTER — the Setup pane opens)

- SCENE ENTER (app.rs): Enter with the setting strip lit flips the
  pane to Setup — the EditSceneOval twin. The cast strip's
  round-174 Enter lane consumes FIRST when the cast is lit, so the
  precedence (cast over scene) is the consume ORDER [INFERENCE]; a
  dark cast strip lets the setting strip take the key. The setting
  lane is keyboard-complete: [ / ] walk the slots (175), Enter opens
  the Setup pane the row rides.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 179 (LIVE PANE FLIP KEY — TAB toggles the pane)

- PANE FLIP (app.rs): TAB toggles the pane Setup ↔ Script — the
  ScriptOval/SceneOval twin under the keyboard (the two-variant
  match IS the ovals' toggle law, 2878). AMENDMENT (round 180,
  pre-freeze): TAB is a BARE key — it rides the round-163 focus guard
  (a focused row edit keeps it as TYPE) plus the dialog-closed guard
  (an open dialog owns its TextEdit: the Titles/NamePrompt field
  ring); the initial "rides UNCONDITIONALLY" claim covered only the
  ⌘-chord census law of round 160. [INFERENCE: the TAB semantics are
  classic-Mac convention; the C's TAB handling is unrendered.]
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 180 (LIVE STATUS LAW PARITY + TAB GATE AMENDMENT)

- STATUS LAW (app.rs): the three silent strip lanes now report — the
  scene cycle says `setting strip → slot N` (175's [ / ]), the scene
  Enter says `setup pane up (setting strip)` (178), and the pane
  flip says `pane: setup|script` (179). Every key lane speaks (the
  census law the rounds 162-177 lanes all ride).
- TAB GATE (app.rs, pre-freeze amendment): TAB now rides the
  round-163 focus guard + the dialog-closed guard — the Titles/
  NamePrompt dialogs own their TextEdit (the field ring), and the
  armed row edit keeps Tab as TYPE. The round-179 census row carries
  the AMENDMENT note: unconditional was the ⌘-chord law, not a
  bare-key law.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 181 (LIVE BLOCK JUMP — ⇧[ / ⇧] hop a tens block)

- BLOCK JUMP (app.rs): ⇧[ / ⇧] hop the scene row a TENS BLOCK — the
  strip rides row-space (base = row − row%10, the six slots are
  base..base+5, the backdrop-cel family per block); the row clamps
  to the SCENE census's blocks (0..=90) and `set_scene_row` owns the
  restage rewrite (the row-space law) with the pane relink. The lit
  slot rides through untouched. [INFERENCE: the ⇧ stride is the
  port's choice; the block law itself is the strip's.]
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 182 (LIVE STRIP WINDOW — ⇧← / ⇧→ across long casts)

- STRIP WINDOW (app.rs): the strip's art is the FIXED seven thumbs; a
  cast longer than seven now rides a WINDOW (`strip_base` — seven-slot
  window start, an index into the cast vec). ⇧← / ⇧→ slide the window
  (cast > 7 only; the red frame resets with it); the ←/→ cycle
  SCROLLS the window with the walk (`base = next / 7`); the letter
  type-ahead follows its hit (`base = pos / 7`, frame `pos % 7`); the
  thumb click opens the picker for the WINDOWED member
  (`base * 7 + i`). [INFERENCE: the window law is the port's — the
  C's strip handler is unrendered.]
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 183 (LIVE PICKER SLOT LAW — windowed staging)

- PICKER SLOT (app.rs Strip Enter, 174): the design grid opens for
  the member's CAST-VECTOR POSITION, not `pos.min(6)` — the clamp
  belongs to the seven THUMB art (the picker's slot param IS the vec
  position the cell click stages into). Windowed members (8th+) now
  opens the grid at ITS position (staging remains add-only — the
  CastBtn path pushes a new member, the picker never restages;
  round 198 lights the well it stages into); before this, Enter on
  a windowed member opened slot 6's grid. One-line law fix, the
  round-182 window made it reachable.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 184 (LIVE WINDOW RESET ON DOC SWAP)

- SWAP RESETS (app.rs `open_play`/`new_play`, round 173's law): the
  strip's seven-slot WINDOW (`strip_base`, round 182) joins the
  swap-clear set — a doc swapped with the window slid past the first
  seven opened the NEW play framed on thumbs 8..14 (the frame index
  is window-relative; the new vec opens at its own head).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 185 (LIVE STRIP ART — the window's portraits)

- STRIP ART (app.rs): the seven thumbs are now the WINDOW's members'
  own portrait icons (the RF's finished cel +0, 80x48 — the picker
  slot's 1:1 art), not the fixed demo designs 11..17. The rebuild is
  STAMPED (`strip_stamp` = window base + the cast's design list) —
  the pose wells' live re-resolution law, paid only when the
  window/cast/design moves. Slots past the cast tail fall back to
  the golden seven (11..17), so the demo renders IDENTICALLY (its
  cast IS designs 11..17 in order). The window lane (182), a
  restage, and a doc swap all repaint the strip.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 186 (LIVE SCENE ART — the block's thumbnails)

- SCENE ART (app.rs, the round-185 twin): the six setting thumbs are
  the CURRENT BLOCK's rows (base..base+5 — select_setting's row law;
  the RF's finished thumbs, cel row*10+2, 94x48). AMENDMENT
  (pre-commit probe, throwsaway example): the demo's row is 20 (the
  doc_model pin, op-18 scene-space), and rows 20..25 ALL resolve
  thumbs — so the demo strip MEASURABLY repaints from the golden
  picker set (rows 35..40, `DEFAULT_SCENE_PICKER`) to the play's own
  six settings; measured, not tuned (the goldendiff law). Rows the
  RF has no art for keep the golden fallback.
  The rebuild stamp is now COMPOSITE — `base:designs|Srow` — one
  clear repaints BOTH strips (the ⇧block jump and the cast window
  each repaint their own strip, the restage rewrite repaints the
  scene art).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 187 (LIVE CLICK SELECTS — the strip's wells follow)

- CLICK SELECT (app.rs CharacterThumb consumer): a strip thumb click
  now STAGES THE MEMBER as the selection (the wells' mirror repaints
  role/hobby/voice/pose) and lights the clicked thumb's red frame,
  then opens the design grid as before (the picker-slot law, round
  183's windowed position). Before, the grid opened for the clicked
  slot while the wells kept the PREVIOUS member's data. The probe
  example `strip_art_probe` (round 186's amendment evidence) rides
  this commit.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 188 (LIVE POSE CYCLE — ⇧↑ / ⇧↓ walk the wells)

- POSE CYCLE (app.rs): ⇧↑ / ⇧↓ walk the selected member's pose
  through its design's pose LIST (`pose_ids` — the four wells' row,
  the well click's law on the keyboard: the stance stores the
  design's OWN pose id, the cel law keys (design, id)). Rides
  `apply_pose` (round 170's shared lane: stance + dirty + status,
  closing the Actions popup — the row's own Enter law). The wells'
  +57 red band follows (`selected_pose` mirrors the stance). The
  Actions popup reaches the full pose table; this key walks the well
  row itself. AMENDMENT (round 189): the key rides the full modal
  gate — strip focus guard (163) PLUS grid/menu/dialog/actions all
  closed (the round-174 set): the popup's plain ↑/↓ walk the same
  list, and ⇧-verticals with the popup open mutated the pose behind
  the modal and slammed it shut.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

## 2026-11-12 round 189 (LIVE POSE CYCLE GATE — the modal set)

- POSE GATE (app.rs, pre-freeze amendment to 188): ⇧↑/⇧↓ now ride
  the round-174 modal set (grid/menu/dialog/actions all closed) on
  top of the focus guard — the Actions popup's plain ↑/↓ walk the
  same list, so the ⇧-verticals were mutating the pose BEHIND the
  open popup (apply_pose then closed it). Census precedent: bare
  keys need the modal set (round 179's Tab gate).
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 190 (LIVE THEATER KEYS — SPACE holds the frame)

- THEATER KEYS (app.rs, Theater mode only, riding before the pump):
  SPACE pauses/resumes the walk — the pump is wall-clock-anchored,
  so the head FREEZES on the lit frame and RESUMES AT THE AUDIO
  CURSOR (the tape runs underneath: a long hold skips ahead; the
  port's pause law [INFERENCE: the C's theater key handling is
  unrendered]). ESCENDS the theater back to the editor — the Done
  button's keyboard twin. A fresh walk starts unpaused (entry
  reset). The pause rides `theater_paused`; the pump skips, the
  paint keeps repainting the frozen plane.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 191 (LIVE PREVIEW KEYS — the twin rides)

- PREVIEW KEYS (app.rs): the round-190 lane now matches
  `Theater | Preview` — ESCENDS the PREVIEW facade back to the
  editor (the silent wall-clock twin of the theater screen), and
  SPACE toggles the shared pause flag (a no-op on the frozen
  first-frame surface, honest under the shared law). The preview
  entry resets the flag — a fresh frame starts lit. The mode-axis
  gap this exposed (the mutating key lanes firing under the facade)
  is closed by round 192.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

## 2026-11-12 round 192 (LIVE MODE-AXIS GATE — keys belong to Edit)

- MODE GATE (app.rs): the three key-owning predicates —
  `cast_owns_arrows` (cast cycle + strip window), `strip_owns`
  (brackets, block jump, Del, type-ahead, scene Enter, Tab, pose
  cycle) and `pane_owns_keys` (pane arrows/pages + the ⌘X/⌘C/⌘V
  census) — now open with `matches!(self.mode, Mode::Edit)`. Under
  the Theater/Preview facades the chrome is HIDDEN (the facade
  paints over it), so the lanes were mutating unseen: a mid-play
  ⌘X deleted script rows the user could not see until exiting. The
  theater keys (190/191) ride the other axis; the modal set (174)
  rides within Edit. The census standard from rounds 179/188: bare
  keys need their axis gated.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 193 (LIVE MODAL MODE GATE — the four lanes close)

- MODAL MODE GATE (app.rs): the four modal key lanes — design picker
  (164), popup/menu keyboard (165), dialog keyboard (167), actions
  popup keyboard (170) — now open only in `Mode::Edit`. A modal left
  open at theater entry consumed keys under the facade (open the
  Actions popup, press Space, enter the theater, then arrows —
  before, the hidden popup walked). The state persists (the modal
  is still open on return, its law intact); only the KEY lane is
  mode-scoped, completing round 192's axis law to the full census.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 194 (KEY-LAW CENSUS DOC)

- DOC (`port/docs/readouts/KEY-LAW.md`): the editor keyboard census
  condensed from rounds 157–193 — one row per live lane (key, law,
  gate, origin round), the two-axis gate law stated once (focus
  guard 163; mode axis 192/193; modal set 174), and the status-law /
  well-light / modal-persistence footnotes. No behavior change.
- Gates: workspace 1257/0 (suite stands; docs-only commit).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 195 (LIVE BAR STEP — ←/→ walk the columns)

- BAR STEP (app.rs, System 7): with a popup open, ←/→ step the bar
  to the adjacent column (apple → File → Edit → Online, WRAPPING —
  the bar is a ring), opening its popup with the click's own law.
  The popup build/pen law moved from the MenuBar consumer into
  `bar_popup` (ONE builder for mouse and keyboard; the apple
  column's File-pen seam rides unchanged, 171), `bar_col` reads the
  open column. A non-bar popup (mood/voice wells) steps from File
  [INFERENCE: the well popups share the bar's key law]. The bar is
  now fully keyboard-operable: click/step to open, arrows walk,
  type-ahead seeks, Enter dispatches, Esc closes.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 196 (LIVE BAR OPENER — F10 opens the File column)

- BAR OPENER (app.rs): F10 — the port's zero-mouse bar entry (the
  period convention was F10's era; classic Mac menu access was
  mouse + ⌘-chords, Full Keyboard Access being an off-by-default
  OS 9 option) [INFERENCE: the key is the port's invention] —
  opens the File column through `bar_popup` (the
  click's law, round 195's builder). The step (195) walks from
  there: the ENTIRE bar — open, step, walk, type-ahead, dispatch,
  dismiss — runs keyboard-only with zero mouse. Rides the modal set
  in Edit mode. KEY-LAW doc row added.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) wiring the remaining ord12
forwarders (fwd_94/ad1/217/b78) into a pane-lane relay [VERIFY — slot
semantics inferred; the leaf forwarders' EXE-side callers are
unrendered].

## 2026-11-12 round 197 (LIVE CYCLE LIGHTS — the frame walks too)

- CYCLE FRAME (app.rs cast cycle, the audit pass): ←/→ now LIGHTS
  the walked member's strip frame (`chrome_char_sel = next % 7` —
  the round-182 window slot, the type-ahead's law) on top of the
  window scroll. Before, the keyboard walk moved the selection and
  the wells while the strip's red frame stayed where the mouse left
  it. The census audit (all 196 rows) found no other KEYBOARD
  lane/frame divergence — the staging-path writers (round 183's
  picker-slot law, the grid cell click) are carried in round 198.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

## 2026-11-12 round 198 (LIVE AMENDMENTS BUNDLE — frame spaces align)

- FRAME FOLLOWS THE WELL (app.rs `stage_design_cell`): staging from
  a WINDOWED picker scrolled the strip to the well it staged into
  (`strip_base = slot / 7`, frame `slot % 7`) — before, the raw vec
  position lit no cell for members 8+ (a `Some(9)` frame matched no
  cell 0..7). Staging itself remains ADD-only (the CastBtn push);
  the 183 row carries the reword.
- CLAMP HEALS THE FRAME (block jump, 181): at the row-90 boundary
  the clamp squashes the row's remainder; the lit slot re-derives
  from the landed row (`row % 10`, clamped to the six strip slots)
  — a no-op on normal jumps.
- PROVENANCE REWORDS: the 196 row + the lane comment lead with
  "the PORT's zero-mouse bar entry (the period convention; classic
  Mac menu access was mouse + ⌘-chords)"; the 197 clause scopes to
  KEYBOARD lanes (the staging writers carried here). KEY-LAW adds
  the ⌘W/⌘Q close-lane row (169) and the gate-column convention
  (rows naming `focus` ride the 192/193 mode axis through their
  shared predicate) + the table/ledger maintenance covenant.
- Gates: workspace 1257/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from round 172).

## 2026-11-12 round 199 (RE FACT — FUN_1110_19ca settles its identity)

- KEY-STATE UTILITY (decomp/hh16_raw.c:38650, the grep five rounds
  deferred): `FUN_1110_19ca` (annotated `HandleKeyDown`,
  decomp/src/engine/borland_runtime.cpp:772) RENDERS in full as the
  Mac key-state reader — GETASYNCKEYSTATE(0x1000), the
  swapped-buttons normalization (param 1↔2 through SWAPMOUSEBUTTON),
  the per-key state byte at `-0x73a9` with the bit-2 valid stamp,
  and the 0x8080 (shift-class) merge into the returned WORD. It is
  NOT a cast-strip dispatcher: the strip's one-row-list-control law
  (round 172) stays [INFERENCE] — unpinned by this function; only
  the census row `FUN_1098_04fb` keeps its [VERIFY]. The 172 lane
  comment carries the settled identity. No behavior change.
- Gates: GUI build clean; workspace 1257/0; clippy 0 (comment-only
  diff — logic crate untouched, first-shot PASS stands from 172).

## 2026-11-12 round 200 (LIVE FORWARDER RELAY — the ord12 leaves land)

- RELAY (paneops.rs, Next-(c) closed): the four NU05A9 leaf
  forwarders — fn13 0x0982 `Fwd94` → Ord12x0a2e, fn14 0x09a8 `FwdAd1`
  → Ord12x0ad1, fn16 0x09f7 `Fwd217` → Ord12x1217, fn18 0x0a40
  `FwdB78` → Ord12x0b78 — are now the pane lane's entry points
  (`PaneOps::fwd94/fwd_ad1/fwd_217/fwd_b78`): each forwards its
  words through `PaneHost::ord12_fwd*` (38 B / 38 B / 38 B / 35 B
  leaves, `add sp,6`/`add sp,4`), OpsHost records the (target, words)
  census (`fwd_calls()`, cleared with the per-op logs). The ord12
  TARGETS are pinned by the seg12 SOUND family (actor.rs:929-939:
  0x0a2e = Dur/SndSetDur, 0x0ad1 = Pan/SndSetPan, 0x1217 =
  Vol/SndSetVol, 0x0b78 = Stop — the KV174A SndClear hit arm; the
  NU05A9 fn10 one-arg heads 0x0942/0x09b8/0x091f are the same
  family's miss arms), so the relay is the sound lane's plumbing
  [the 0x1217 double-naming as ThingSetName's head (world.rs:629)
  rides [VERIFY], picked silently]; the words' slot mapping stays
  [VERIFY] — the EXE-side callers are unrendered; GUI lanes ride
  these entry points as the evidence pins them.
- Gates: workspace 1259/0 (the two relay gates: verbatim words +
  order; the one-event clear law); clippy --workspace --all-targets
  0; GUI live 45 s smoke (no panic; logic crate untouched —
  first-shot PASS stands from 172).

## 2026-11-12 round 201 (LIVE WALK SCROLLS — the keyboard pane rides the law)

- WALK SCROLL (app.rs `select_script_row`, the shared keyboard lane
  of round 163): the walked row now rides the click lane's ord45
  MAKE-VISIBLE op (round 152) — fit recomputed from the live
  line-metrics (the same `script_fit` the click lane and the
  scrollbar thumbs use), `refresh_scroll` + view/top sync, then the
  standing TOP-ALIGN delta moves the window (q1 − q2 = fit − 1 ≥ 0,
  the ladder's q1 arm wins every case, the fit = 1 tie falls to
  q3 = q1): r = idx − top — ANY walked row not already at the pane
  top lands AT the top (walk-up slides the window up with it);
  r = 0 (no-op) only at the top. Before, the keyboard walk (arrows,
  type-ahead, block-jump call sites) moved the selection + the edit
  buffer off-window with the pane frozen. The
  click lane keeps its own twin (2712) — one law, two entry points.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 202 (LIVE LANE FOLDS — one select lane, five doors)

- FIRST-VISIT FOLD (script_probe binding, facade-return pane click):
  para 0 binds through `select_script_row` (163) — the pair arm/
  apply (156/157/159) and the walk-scroll law (201) ride the first
  click like any walked row; a stale sel == 0 no-ops in the lane,
  the focus stays the probe's own binding. Before, first visit set
  sel/edit/focus raw — the pane's pair slots never armed on the
  click that opens the pane.
- PASTE-PICK FOLD (the paste line's visible-line pick, 161/171): the
  pick's inlined leaving-row INSERT RECORD (160) + sel/edit set +
  pair arm/apply (156) — the lane's own body verbatim — collapsed
  onto `select_script_row(idx)`; the focus stays the pick's binding
  (typing extends the last VISIBLE line). One lane, five doors:
  arrows, type-ahead, block-jump, first visit, paste pick.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 203 (CENSUS REFRESH + THE TRUE LADDER — doc law)

- AMENDMENT (all four carriers: the 201 row above, the app.rs lane
  comment, KEY-LAW row 21): the Make-Visible STANDING LAW is the
  TOP-ALIGN arm in every case — q1 − q2 = fit − 1 ≥ 0 so the ladder
  picks q1, and the fit = 1 tie falls to q3 = q1 (verified against
  the gated engine, paneops.rs make_visible: q1 = idx − top,
  q2 = idx + 1 − fit − top, q3 = q1 + q2). r = idx − top: ANY
  walked row not already at the pane top lands AT the top —
  walk-up slides the window UP with it; bottom-align never wins;
  r = 0 (no-op) only when the row sits at the top. The 201 row's
  "rides the tail" wording was the false ladder claim, now amended
  at the source.
- KEY-LAW: header range 157→202; cast-cycle row carries the 197
  frame light; pane-select row carries the 201 law (true wording);
  TWO MISSING LANES ADDED (163): Backspace = pane step-up (classic
  list-control law) and pane type-ahead (plain chars seek the next
  row whose head matches, FORWARD-CYCLING from sel + 1, wrapping).
- Gates: workspace 1259/0 (bg_92 green on the census refresh; the
  amendment carriers since are comment/doc-only).

## 2026-11-12 round 204 (LIVE LANE REPORTS — the status law at the choke point)

- STATUS (app.rs `select_script_row`, the one choke point): the pane
  select lane now reports through the status law (180) —
  `script row N → <head>`, the head riding the pane's OWN head law
  (163: a Speak row's head is the CAST NAME at its speaker slot —
  the same lookup `row_head_matches` uses, fallback the row text;
  every other row is its own text). Fitted through ALL SIX doors
  at once: arrows, Backspace, type-ahead, block jump, first visit,
  paste pick (the 202 folds made the lane the single binding).
  Before, the pane lanes were the last silent keyboard lanes in the
  census.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 205 (LIVE EDIT RELIGHTS — undo and clear ride the twins)

- RELIGHT + REPORT (app.rs `undo_toggle` 160/161 + `clear_sel_row`
  159, the pane's two text-swap lanes): a content edit now runs the
  Relink45 five-slot copy law through `relight_script_pane` (the
  872 restage precedent — C++ law: a text change re-lights the list
  control's row slots) and reports through the status law (180):
  `undo → row N` / `clear row N`. Before, the swap repainted the
  text via the dirty flag but the pane's slot census stayed dark —
  the only two content-edit lanes with no relink.
- KEY-LAW: the pane-select row carries the 204 report, the ⌘Z row
  the 205 relink (the census/doc maintenance covenant, 198).
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 206 (LIVE APPEND LAWS — paste and the + trio relight)

- PASTE RELIGHT (app.rs `paste_paras`, the ClipPaste45 lane): the
  appended rows now re-light the list control's slots (the 205
  twins' content-edit law) — the paste was the last content-edit
  lane whose slot census stayed dark.
- APPEND LAW (the scaffold's `+ Speak` / `+ Direction` / `+ Title`
  buttons, the pane's structure row): the three pushes were the
  only edit doors with NO laws at all — no dirty, no line-slot
  refresh, no relight, no status (the pane repainted them only
  because the frame draws from the doc). They now ride a new
  `append_row_laws(kind)` helper: dirty + `refresh_scroll` +
  `relight_script_pane` + `added <Kind> row N` — the paste tail's
  law sequence, one choke point.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 207 (LIVE STRUCTURE ROW LAWS — the scaffold reports)

- ROW LAWS (app.rs `script_row`, the Setup pane's scaffold widget):
  all SIX arms of the row — move-up swap, move-down swap, remove,
  speaker ComboBox, kind-badge cycle, and the text field — are
  content edits and now run the full law chain through a new
  `row_edit_laws(status)` choke (the 206 append law + arm-specific
  status): dirty + refresh_scroll + relight_script_pane + status
  (`row N moved up` / `row N moved down` / `removed row N` /
  `row N speaker → <cast name>` / `row N → Speak|Direction|Title` /
  `row N edited`). Before, structure edits NEVER SET DIRTY — the
  title bar's unsaved dot and the close guard (168/169, the UNSAVED
  law measured on the mutation frames) slept through scaffold
  edits, the relink census stayed dark, and the lanes were silent.
  The status string is collected inside the `get_mut` borrow and
  the laws run after it drops (the cast-name lookup needs `self`
  free); the poison-law reject keeps the old bytes, no laws.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 208 (LIVE SCRUB KEYS — paused ←/→ walk the frames)

- SCRUB (app.rs theater lane, 190/191 era): while PAUSED, ← / →
  step the head ONE BUFFERED FRAME per press across the frame
  stream (theater.rs keeps frames append-only "so scrub-back
  works" — the design named this lane; the port ships the keys
  [INFERENCE: the C's theater-screen key handling is unrendered,
  the Tab/F10 precedent]). The tape (audio cursor / silent wall
  clock) keeps running underneath; RESUME rides the standing
  re-sync (190: resume at the audio cursor) — the scrub is a
  VIEWING lane, not a seek. Reports `theater: frame i/N @ tick t`
  (the status law, 180). KEY-LAW row added.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 209 (LIVE TAPE FREEZE — the pause is a true freeze)

- TAPE STOP (playback.rs `Playing::set_paused` + app.rs space arm):
  the theater pause now stops the CPAL STREAM with the head (the
  Mac tape deck stops with the freeze). The cursor rides the
  stream, so the audio lane's display tick freezes with it;
  resume continues from the frozen position — 190's law made
  COHERENT (before: the head froze on the lit frame while the
  audio ran underneath, the 197-era [INFERENCE], now retired).
- SILENT LANE FREEZE (app.rs theater paint branch + space arm,
  209b): `sync_head` rides the pause gate so the head stops
  crawling during a pause, AND the space arm re-anchors the wall
  clock (`Theater::pause_pos` latches `wall.elapsed()` at pause;
  resume sets `wall = now − elapsed`) so the silent lane's
  `display_tick` CONTINUES from the frozen tick on resume — no
  forward jump. Both lanes now resume from the frozen position
  (audio: stream paused, cursor frozen; silent: wall re-anchored);
  190's named law made true for both. The cpal error rides the
  error cell.
- SCRUB IS A VIEWING LANE (KEY-LAW reworded): 208's scrub-back
  SHIPPED BROKEN — the ungated `sync_head` (live cursor) overran
  every back-step within one frame; the 209 pause gate is what
  makes the back-step real. The scrub moves the head, RESUME
  re-snaps it to the resumed tick's frame — the scrub does not
  seek the tape; a true tape-seek is a future round. The 208
  entry's "the tape keeps running underneath" is superseded: the
  tape now FREEZES (209).
- KEY-LAW: the Space row carries the true-freeze law (both lanes)
  and the scrub row the viewing-lane truth.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) RESOLVED round 200 — the ord12
forwarders ride the pane-lane relay; the four targets' slot semantics
stay [VERIFY] until the ord12 handlers render.

## 2026-11-12 round 210 (LIVE LANE-AWARE RESUME — the status names the clock)

- RESUME STATUS (app.rs space arm): the resume status line names the
  master clock it resumes at — `resuming at the audio cursor` when
  a cpal stream drives the display (playing.is_some()),
  `resuming at the wall clock` on the silent lane (the 209b
  re-anchored wall), `theater: resuming` in Preview (no Theater
  session). The status law (180) reporting the right clock for the
  right lane, closing the 190/191/209 theater-key line.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 211 (LIVE AMENDMENTS SWEEP — review-driven fixes)

- SCRUB PREDICATE (app.rs, the 208 lane): → pressed AT the frame
  tail rewrote the status without a step (the status guard lacked
  the step guard's `head + 1 < len`). One `stepped` predicate now
  gates step + report together; simultaneous ←/→ = no-op. The lane
  comment owns the 209 lesson (the gate is what makes the
  back-step real) and the Theater-only scope (Preview is a single
  frozen plane — no stream to scrub).
- MOVE-UP INDEX (207 lane): `row {idx} moved up` was 0-based while
  every sibling reports 1-based — first row said "row 0". Fixed.
- LEDGER/DOC AMENDMENTS: 202 heading+tail count the doors truth
  (FIVE: arrows, type-ahead, block jump, first visit, paste pick);
  204 ALL SIX doors (arrows, Backspace, type-ahead, block jump,
  first visit, paste pick); 207 SIX arms; 203 gate wording cites
  bg_92 + the doc-only tail; 209 owns that 208's scrub-back
  SHIPPED BROKEN (the ungated live-cursor sync overran every
  back-step); 200 UPGRADED — the four ord12 targets are the seg12
  SOUND family (actor.rs:929-939: 0x0a2e Dur/SndSetDur, 0x0ad1
  Pan/SndSetPan, 0x1217 Vol/SndSetVol, 0x0b78 Stop, the KV174A
  SndClear hit arm; fn10's one-arg heads = the family's miss
  arms), the 0x1217 ThingSetName double-naming (world.rs:629)
  rides [VERIFY]; CLAUDE.md's suite count 1177→1259.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

Next: (a) Script-Editor polish per owner's call; (b) RESOLVED-UNFOUNDED
— the .hhi carries no props (three surveys of HHI_FORMAT.md + doc.rs:
zero prop data); the only prop surface is the chrome model's TAG_PROP
census, gated in chrome_models; (c) RESOLVED round 200, UPGRADED 211 —
the ord12 forwarders ride the pane-lane relay as the seg12 SOUND
family's plumbing (Dur/Pan/Vol/Stop); the words' slot mapping and the
0x1217 double-naming ride [VERIFY] until the handlers render.

## 2026-11-12 round 212 (LIVE STRUCTURE INVALIDATION — the ⌘Z record rides the doc)


- THE RECORD RIDES THE SHIFT (app.rs `script_row` structural arms,
  207's lane): the ⌘Z insert record is INDEX-keyed `(idx, text)`
  (160), and the scaffold's remove/move-up/move-down arms shift
  row contents under those indices — edit row 5, scaffold-delete
  row 2, and ⌘Z writes row 5's stale text onto the now-shifted
  slot. The three arms clear `undo_slot` before the laws run; the
  doc-swap lanes (589/692: "the insert record rides the OLD doc")
  are the precedent. THE HEADLINE FIX; the status tails ride with
  it.
- WELL REPORTS (app.rs `EditorHit::PoseThumb`): the pose-well thumb
  click — the MOUSE twin of the 188 keyboard pose cycle — now
  reports the apply_pose status law (672): `pose N — <db row name>`
  (`pose N` when the design's row carries no name). Before, the
  stance moved with a silent status; only the apply_pose lane
  (button row / actions-Enter) spoke. The design id is hoisted
  into the arm's destructure (the name lookup borrows `self.db`
  after the stance write drops the cast borrow).
- CUT REPORTS THE CUT (the ⌘X arm): the copy + clear chain's last
  writer said `clear row N`, hiding the compound event; ⌘X now
  finishes with `cut row N` (the status law names the KEY's event,
  not its last sub-law).
- Gates: workspace 1259/0 (bg_103, the post-fix tree); clippy
  --workspace --all-targets 0; GUI live 45 s smoke (no panic;
  logic crate untouched — first-shot PASS stands from 172).

## 2026-11-12 round 213 (LIVE MIRROR REPORTS — the last silent well)

- THE MIRROR REPORTS (app.rs `EditorHit::FlipBtn`): the flip
  button's stance write set dirty with a silent status — the last
  cast-side click lane lacking a report. It now says
  `mirror on` / `mirror off` (the +50 arm law it applies, facing
  0⇄1), closing the 212 status doctrine across the cast wells:
  thumb (pose), flip (mirror), cast strip (slot), stage (staging)
  all speak.
- LEDGER: 212 retitled to its headline (Structure Invalidation —
  the ⌘Z record rides the doc), concrete failure mode in the
  bullet (edit row 5, scaffold-delete row 2, ⌘Z writes stale text
  onto the shifted slot), gates cite the post-fix run.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0; GUI
  live 45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-12 round 214 (LIVE CENSUS SYNC — KEY-LAW rides the lane changes)

- KEY-LAW.md CENSUS SYNC (the doc's own doctrine: a lane change
  updates the row and the round row together): header range
  157→212; the ⌘Z row now carries the 212 structure law (the
  index-keyed slot, invalidated by the three structural arms —
  the record rides the OLD doc, 589/692); the scrub row carries
  the 211 stepped predicate (one frame per press, tail/simul
  no-ops) and its true gate (paused, frames non-empty, Theater
  only). Space/pause and scrub rows already rode 208/209.
- Gates: workspace 1259/0; clippy --workspace --all-targets 0
  (doc-only diff; GUI smoke stands from 213).

## 2026-11-12 round 215 (LIVE TWINS SPEAK — the mouse lanes finish the status law)

- THE MOUSE TWINS REPORT (app.rs, closing the last gaps of the 180
  status law across the chrome): `select_setting` (the 175 lane's
  thumb click, twin of the `[`/`]` cycle) now says
  `setting strip → slot N` (2014's exact law, 1-based), and
  `EditorHit::EditSceneOval` — the scene-Enter twin (178) — says
  `setup pane up (setting strip)` (2139's law). The remaining
  silent-by-design lanes: the scroll arrows/trough (view-only,
  the selection stays) and the dialog/pane openers (the modal
  open lane, ActionBtn's precedent — the dialog's own keys speak).
  Full-arm sweep over every `EditorHit`: doc-mutating lanes all
  report now — pose thumb (212), mirror (213), setting strip +
  scene oval (215), cast/stage/pane/mood/name/dialog lanes
  (187/180/163/175-era).
- Gates: workspace 1259/0; clippy --workspace --all-targets 0
  (fresh explicit run confirms 211–215's clean chain); GUI live
  45 s smoke (no panic; logic crate untouched — first-shot PASS
  stands from 172).

## 2026-11-13 round 216 (THE CHROME-ONLY SHELL — the egui furniture stripped, the screen reproduced)

- THE SCREEN STRIP (hwh-host `editor_ui` + app `compose_screen`): the
  menu bar is the SCREEN's, never the canvas's — `draw_menu_bar`/
  `draw_popup_menu` are pub and the HOST renders them into a strip
  ABOVE the document window; `draw()` bakes the sidebar field from row
  0 unconditionally (the editor-09 fold's `bar_h` arm retired), and
  `MenuState::with_menu_bar` + the `EditorHit::MenuBar` canvas arm are
  deleted. The strip composes over the facade's top edge with the
  open bar popup dropping across it (the screen-bar drop law); the
  sentinel-vs-ink collision is dodged by construction (the chrome's
  black slot IS 255 — the fill sentinel picks a slot outside the
  bar/popup ink set). `--screen-probe OUT.ppm` (the facade-probe
  pattern) composes the whole screen headlessly: bar + MENU 129 File
  popup + OS9 facade + the chrome plane, verified pixel-level (the
  locked display blocked screencapture).
- THE SHELL (app.rs/main.rs): the viewport IS the screen slice —
  `shell_inner_size` = the strip + the 653×489 facade (golden zoom
  1.0); the OS title is "Hollywood High" (fixed; the round-168 dirty
  dot and `shown_title`/`last_unsaved` retire — the play file's name
  lives in the FACADE's title bar, `window_title` unchanged). THE
  STRIPS: the egui top toolbar (File menu_button, the path field,
  Open/Save/New/Preview/Theater buttons, the version/status line) and
  the 460-px side script pane (Title/Scene-row edits, the para rows'
  ComboBox/badge/reorder/remove, the + Speak/Direction/Title buttons)
  are DELETED with their helpers (`script_row`, `append_row_laws`,
  `row_edit_laws`, `speaker_entries`). The chrome's own Script pane is
  THE pane (Tab flips it); adding lines rides ⌘V (the ord45
  ClipPaste45 law); the Edit menu's Clear + Delete remove; the title
  edits through the Titles dialog; the scene rides the setting strip.
- THE ONLY ERROR SURFACE (BLTd 207): the port has no status strip (the
  original had none) — `fail()` opens the runtime-filled 207 alert
  (`alert_message`); every `self.error` site (open/parse/save/theater/
  stance/paste/probes) converted; the field + its egui render die.
  Status REPORTS stay written (the 180 doctrine) — log-only now.
- THE PICKERS (no invention): the Actions popup IS a `chrome_menu`
  (`ChromeMenu.poses` + `pose_target`; a row select applies the stance
  through `apply_pose`; the generic menu keyboard drives it — the
  round-170 keyboard block retires). The design grid (round 57's port-
  built 4×6 egui surface, no census) is RETIRED with its machinery
  (`design_*`, `thumbs`, `picker_gate`, `stage_design_cell`,
  `open_design_picker`, `stance_icon_rgba`, `HWH_EDITOR_PICKER_PROBE`,
  stage.rs's `CastThumb`); the staging surface is the CAPTURED name
  popup (editor-08's well law, the CAST_NAMES dispatch arm — every
  named design 11..22 + Narrator). Mode::Preview + preview.rs retire —
  the Theater oval and Play button enter THE THEATER (the original's
  behavior); the theater paint drops the egui ProgressBar/spinner/
  footer (the placeholder covers pre-Ready). The yellow selection
  outline retires (the 5-px green ring is the law, painted in-canvas).
- THE INVISIBLE ZONES: the script/Titles/NamePrompt edit zones are
  fully transparent (`frame(NONE)` + transparent ink) — the chrome's
  own face renders every committed byte (the commit runs per
  keystroke), so no egui font/dark slab ever shows over the chrome.
- Gates: workspace 1260/0 (the +1 = bar_strip_rows law test); clippy
  --workspace --all-targets 0; `--nogui` 6 PASS lines; `--theater-smoke
  demo.hhi` PASS (4823 frames cover 0..=4822, audio lane Ready);
  `--screen-probe` visual (bar/popup/facade/chrome all render; black
  text, ⌘ column, shadow, apple disc).

## 2026-11-13 round 217 (THE BOOT LANE — the program opens the way the original opens)

- THE INTRO AT BOOT (`intro.rs` + `Mode::Intro`): every launch now
  plays the main activity's startup sequence before the editor — the
  splash (MAIN.RF Im08 9 = scene 9 "nowhere"'s backdrop, INTRO-LANE
  §2) dwelling 72 ticks [VERIFY — unpinned; fixed by the owner's 352-
  tick total reading], then the 56-cel credits roll (cels 20..75 at
  5 ticks/cel, the owner's 6 fps ruling §7) — 352 ticks ≈ 11.7 s at
  the 30 Hz law. The rendering is `hwh-app --example intro`'s law
  verbatim (splash at (0,0); credits cards centered on the 640×464
  plane); the lane is SILENT (the boot's high `snd` preloads never
  shipped — §6); the wall clock anchors the tick (the theater pump's
  shape); done → `Mode::Edit`. The intro plane paints FULLSCREEN —
  the activity draws on the whole screen, no window chrome, no bar.
  `HWH_EDITOR_NO_INTRO=1` skips the lane (a port dev seam for the
  capture loop, documented as such — the original plays it on every
  launch). Law test `intro_ticks_cover_the_splash_and_the_roll`
  (352 ticks; the walk covers cel 9 + all 56 band ids, 5 ticks each).
- THE UNTITLED LAW (the 217 correctness fix): a fresh play's facade
  title read "play.hhi" — a file that doesn't exist. The default path
  is now empty and `window_title`'s Mac convention shows "untitled";
  Save/Open on an empty path ride the 207 alert (the 216 lanes).
- THE CLOSE BOX (the facade's captured widget, (635..646, 4..15)):
  clicking it rides the close lane — the 131 guard's Save / Cancel /
  Don't Save alert, the same law the File popup's Close row and ⌘W/⌘Q
  drive. [INFERENCE: the widget art is static in every captured
  session; the click law is the Mac close-box convention.]
- `--intro-probe TICK OUT.ppm` (the verification seam): composes the
  boot lane's plane at a tick through the REAL `intro::Intro` law —
  verified: tick 0 renders the HOLLYWOOD HIGH splash art, tick 100
  the "Project Manager / Fern Friedman" credits card, both 640×464.
  Live GUI smoke: boot → intro → (kill at 10 s, mid-roll), 0 panics.
- Gates: workspace 1261/0 (the +1 = the intro pacing law); clippy
  --workspace --all-targets 0; live intro boot smoke panic-free.

## 2026-11-13 round 218 (THE THEATER SCREEN CLOSES ON THE GOLDEN — the chrome placeholder + the EXIT sign's click)

- THE THEATER PRESENTATION CONFIRMED AGAINST THE GOLDEN (the
  theater-idle-capture frames, e.g. f00010): the original's theater is
  the golden-locked `compose` screen — black field, the movie
  letterboxed at the stage origin, the projector + reels + light cone
  bottom-left, the pink EXIT sign right — NOT the editor chrome. The
  port's WALK frames already render exactly this (`recompose` →
  `compose` carries `cels.chrome`); verified side-by-side (hwh-play
  shot00 vs f00010: same presentation, same surround). No change
  needed in the streamed lane.
- THE PLACEHOLDER CARRIES THE CHROME (app.rs `run_theater`): the
  pre-Ready frame used to show a BARE stage compose; the view is
  session-static (readout 000 §1/§3 — the surround is 100% static
  across the golden frames), so entering the theater now blits
  `TheaterChrome::load`'s five strips + the projector button (932,
  opaque — the strips' 241 fill IS the background) over the doc's
  stage compose. The placeholder is the theater screen from frame 0.
- THE EXIT SIGN'S CLICK (app.rs theater arm): the sign's pink census
  bbox in strip 961 — (581,15)–(636,63) cel at the (0,271) dest =
  the frame rect (581,286)–(636,334) — is the theater screen's own
  leave control; a click on it returns to the editor (the Esc key's
  lane, 190). [INFERENCE: the goldens show the sign but never a click
  on it; the leave law is the sign's label's own convention.]
- THE MENU CENSUS FINDINGS (new decode, recorded not wired):
  ENGINE.RF carries MENU 1290 (File with `Play −`/`Page Setup
  ⌘(dim)`/`Print ⌘P (dim)`/`Quit ⌘Q`) and MENU 1300 (Edit: every row
  dimmed — Undo/Cut/Copy/Paste/Clear) — dimmed VARIANTS of 129/130,
  the theater's (or the no-play state's) swapped menus [VERIFY which
  state swaps them; no golden shows a theater File menu OPEN]. MBAR
  128 = `[0,3, 128, 129, 131]` — the apple (128), File (129), and a
  MENU **131 that exists in NO RF** (the Online column's content law
  stays the port's single-row stub). The GOLDEN bar's fifth title
  (Help) + the right-side clock + the application menu are the MAC
  APP's own menu bar — that binary is not in this repo's Windows-only
  ISO, and the RF corpus carries no Help MENU; per the never-invent
  doctrine the bar stays the corpus's three menus and the gap rides
  this row (the Mac app binary would be the evidence source).
- Gates: workspace 1261/0; clippy --workspace --all-targets 0;
  `--nogui` OK; theater frame visual (hwh-play shot00: projector,
  cone, EXIT sign, letterboxed stage — the f00010 presentation).

## 2026-11-13 round 219 (THE THEATER'S CONTROL SPEAKS + THE BAR'S OPEN TITLE)

- THE PROJECTOR CONTROL IS LIVE (hwh-host compositor + app theater
  arm): the seg-13 control object's two arts (`11a8:03c0` — 931 PLAY,
  932 PAUSE) are now BOTH carried (`TheaterChrome.projector_play`);
  the drawn state follows the control — the walk frames carry 932
  (the compose's always-playing law), and while PAUSED the GUI
  overlays 931 at the same dest (113,427; verified: the gold oval +
  green triangle on the projector body). Clicking the button toggles
  play/pause — ONE law with the SPACE key (`toggle_theater_pause`,
  the 209 tape-freeze semantics extracted from the key lane; the
  button rect = the dest + 30×33). [INFERENCE: the goldens show the
  932 state only and never a click; the toggle law is the control
  object's own two-state design.]
- THE BAR'S OPEN TITLE (hwh-host `draw_menu_bar` + `ChromeMenu.
  bar_col`): the open popup's column inverts its title — black box,
  white ink; the apple's glyph box inverts with it (System 7's law).
  `bar_popup` records the column (0 = apple, 1..3 = File/Edit/Online
  — the apple popup opens at File's pen, the 171 seam, so the column
  must ride the state, not the x). Verified in `--screen-probe`:
  File reads inverted with the File popup open. [INFERENCE: System 7
  convention; no golden shows the app's bar with a menu open.]
- Gates: workspace tests green (the +0 law — the compositor test
  fixture carries the new field); clippy --workspace --all-targets 0;
  `--nogui` OK; `--screen-probe` bar visual (apple disc + inverted
  File + black Edit/Online); paused-frame visual (931's gold oval +
  green triangle at the projector dest).

## 2026-11-13 round 220 (THE LAST BLEED — the zones' selection band goes neutral)

- THE SELECTION BAND (`mac_selection`, the three invisible zones): the
  zones own the typing; the chrome paints the text. egui's theme-blue
  selection was the one visible Rust color left over the chrome — it
  painted through whenever a range was selected in the Titles /
  NamePrompt / script zones. The zones style their selection as a
  neutral translucent band (`from_black_alpha(70)`, no stroke — a
  highlight the eye reads as the Mac's). [INFERENCE: System 7's
  highlight color is uncaptured; the neutral band is the port's
  choice.]
- THE SFX PREVIEW STAYS A STUB (recorded): the sound decode
  (`hwh-assets::sfx` — the sndF 0 census carries the NAMES; the
  [u16be snd id] fields are recoverable at each name's −3 offset) and
  the playback lane (`hwh_app::playback`) both exist in-tree — but the
  dialog's decoded buttons are Silence/Cancel/OK only (BLTd 203): no
  decoded trigger plays a sound, and wiring row-click-to-play would
  invent one. The stub rides the dispatch row; the id-column decode is
  the recorded next step if an owner golden ever shows the trigger.
- THE TITLE FONT STAYS EGUI-DEFAULT (recorded): the repo carries no
  Chicago bytes (fonts/ = Marker Felt + Comic Sans + the carved
  atlases) — `os9.rs`'s law ("drawn by egui") stands; a Chicago TTF
  drop-in would be the fix.
- Gates: workspace suite green (bg run); clippy --workspace
  --all-targets 0; `--nogui` OK; live boot smoke panic-free (rc 124 =
  the timeout kill, the expected shape).

## 2026-11-13 round 221 (THE DIALOGS' WELLS SPEAK — the duration picker + the SFX rows)

- THE TITLES DURATION WELL IS LIVE (hwh-host `EditorHit::
  DialogTitlesDuration` + app arm): the well (TITLES_SECONDS_DROPDOWN)
  opens BLTd 208's kind-26 menu — the five authored rows verbatim
  (2/4/6/8/10 Seconds, the round-107 audit's census) — as a chrome
  popup lit on the current value (the mood menu's System 7 law); a row
  select sets `titles_duration` and the dropdown displays it
  (`draw_mac_dropdown`'s existing law). The op-17 token's duration arg
  stays [VERIFY] — no writer exists in doc.rs, and writing unverified
  bytes would breach the format law. Hit law pinned in
  `hit_test_routes_the_chrome`.
- THE SFX LIST'S ROWS SELECT (hwh-host `EditorHit::DialogSfxRow(usize)`
  + app arm): the six visible rows (the editor-04 row law — rows start
  3 px into the box, pitch 16); a click sets `sfx_selected`, which the
  draw already highlights (`selected_sound`'s law — the golden's row-3
  state). Hit law pinned. The Category dropdown stays dead (the other
  categories are undecoded — `SFX_CATEGORIES` is the Animals head's
  placeholder census).
- THE SFX LIST'S SCROLLER IS LIVE (the same round, the recorded open
  work closed): `EditorState.sfx_scroll` + the proportional-thumb laws
  (`sfx_thumb_rect` / `sfx_thumb_top_to_scroll` — the script pane's
  arithmetic over the dialog's census rect, the arrows' 2 × 13 band
  excluded from the travel) + the hit arms (the trough pages toward
  the click outside the thumb, ON the thumb the drag grabs it — the
  158 size-box law's twin, `DialogSfxScrollTrough` — and the arrows
  step ±1). The draw windows the rows at the scroll and rides the
  thumb law. THE CENSUS GOTCHA pinned in the hit law: the scrollbar
  sits INSIDE the list box's right edge (311..327 ⊂ 58..327), so the
  scroller's hit check comes FIRST. Verified visually (scroll 10:
  the window opens on `cat yowling #2`, row 13 `cow moo #1` rides the
  yellow band, the thumb mid-trough). Law test
  `the_sfx_scroller_rides_the_proportional_laws` (proportionality,
  the band, both pins, the inverse round-trip).
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  hwh-host's editor_ui suite 19/0 (the hit laws + the scroller law
  test).

## 2026-11-13 round 222 (THE THIRD TYPED FIELD + THE A/B RECHECK)

- THE PRONOUNCE FIELD'S ZONE (`pron_edit` + the invisible zone at
  PRON_INPUT's pen): the third typed field — the kind-18 well accepts
  typing, the chrome draws the committed bytes (`pron_text`'s draw
  law), the zone owns the cursor/selection invisibly (the mac_selection
  band, 220). The buffer clears at open (no persisted dictionary lane);
  OK/Change All/Speak stay the P3 lane. The chrome_state borrow hack
  dies (`pron_text` rode `title_edit`'s buffer).
- THE A/B RECHECK (the round-216 bake change's regression gate): the
  editor_ab harness re-rendered all eight states; editor-01.ab matches
  the golden-verified chrome plane (the black stage panel, the sidebar
  ovals + media buttons, the Narrator strip, the census picker pages —
  eyeball-verified against editor-01.png; the bake law tests green in
  the suite).
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  gui tests 12/0; live boot smoke panic-free.

## 2026-11-13 round 223 (THE SFX DIALOG'S REAL DATA MODEL — the fourteen categories)

- THE CATEGORY DECODE (hwh-assets `sfx::sfx_categories`): MAIN.RF
  sndF 0..13 — FOURTEEN category tables, each resource's first
  printable run the CATEGORY name, the rest its sounds. The probe
  census: Animals 58, Bells and Alarms 25, Cartoons and Sci-Fi 34,
  Cooking and Eating 24, Crashes and Explosions 14, Crowds 17, Doors
  13, Humans 44, Miscellaneous 54, Musical Themes 21, Musical Stings
  46, Setting Sounds 30, Transportation 18, Weather 6 — the whole
  dialog's data model, which the port read as Animals-only. Census
  gate `the_sfx_categories_are_the_sndf_tables` (the count, the first
  and last tables, the golden's row 1, four spot names).
- THE CATEGORY WELL IS LIVE (hwh-host `EditorHit::DialogSfxCategory` +
  app arm): the dropdown opens the categories popup lit on the current
  category (the mood menu's law); a row select switches the list — the
  scroll resets to the head, the selection clears (a new category's
  own state). The draw reads the model through `EditorState::sfx`
  (the selected category's name in the dropdown — the golden's
  "Animals" = category 0 — and its sounds windowed at `sfx_scroll`;
  the scroller's total is the category's own). The invented
  `SFX_CATEGORIES` placeholder is DELETED (clean cutover — the decode
  supersedes it).
- THE MENU PAYLOAD ENUM (`MenuPayload`, the flag creep retired):
  `Rows` (the length-ladder pickers) / `Durations` / `Categories` /
  `Poses { rows, target }` — one `payload` field replaces
  `poses` + `pose_target` + `is_durations`; the dispatch match reads
  it before the ladders.
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  hwh-host editor_ui 19/0 (the category-well hit law rides
  `hit_test_routes_the_chrome`); hwh-assets sfx_census 1/0; gui tests
  12/0; `--nogui` OK.

## 2026-11-13 round 224 (THE STRIPS' BAKED ARROWS SPEAK — the paging twins)

- THE STRIP PAGING ARROWS ARE LIVE (hwh-host `SettingStripUp/Down` +
  `CharacterStripUp/Down`, app `jump_setting_block` /
  `slide_strip_window`): cel 953's baked ↑/↓ boxes beside each strip —
  measured off the editor-01 A/B render (14×19 each at canvas
  x 603..616; setting ↑ (603,333), ↓ (603,365); character ↑ (603,400),
  ↓ (603,433); the bands match their strips' slots) — were DEAD
  PIXELS. Each pair is the mouse twin of an established keyboard law:
  the setting arrows run the BLOCK JUMP body verbatim (the ⇧[ / ⇧]
  lane, round 181 — the ±10 hop, the 0..=90 clamp, the relight, the
  frame's clamp-heal, the block status) and the character arrows run
  the STRIP WINDOW body verbatim (the ⇧← / ⇧→ lane, round 182 — the
  seven-slot window's clamp, the frame reset, the window status). Hit
  law pinned in `hit_test_routes_the_chrome` (all four boxes).
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  hwh-host editor_ui 19/0.

## 2026-11-13 round 225 (THE IDEA CORPUS LOCATED — the per-role STR# bands, recorded not decoded)

- THE IDEA MACHINE'S GENERATION CORPUS IS LOCATED (census, no code):
  MAIN.RF's STR# band is per-role BLOCKS OF TEN ids (base+0 empty,
  base+1 the role's ACTIVITIES — babysitter "make the children
  dinner", cheerleader "cheer at games", slacker "sleep in class" —
  base+2 the gerunds, base+3/+4 the prop singular/plural, base+5..9
  THE TEMPLATE SENTENCES). The sentences carry the SUBSTITUTION
  GRAMMAR: `Name1/Name2/Name3` (cast names), `HobbyPluralNoun1` /
  hobby forms (the ROLE/HBBY tables' singular/plural/gerund), `Mood1`
  + `MoodStatementIntro1` / `MoodQuestionIntro1` (mood intros —
  base+6's 26-string table), `Setting1` (the scene's own name).
  Examples: 1018 "Don't tell your parents I let you stay up past your
  bedtime…"; 1128 "Hey buddy, who said you could walk here in this
  Setting1?"; 1068 "MoodStatementIntro1 I'm feeling pretty Mood1
  today…".
- WHAT THIS OPENS (a proper decode session, owner-call sized): the
  Idea Machine's three buttons (Story Starter / Plot Twist / Dialogue)
  draw from these bands — which table feeds which button and the
  substitution rules are UNPINNED [VERIFY]. AND the mood-intro
  templates suggest the THEATER's character speech is generated from
  the same grammar (the captions lane's "demo-corpus data" limitation
  could dissolve) — the engine-speech decode rides the same ticket.
  The port's hardcoded "Suddenly, a story begins!" placeholder state
  stands until that session.
- No code this round — the finding is the record (the census probe
  was throwaway, deleted; the tree carries rounds 220-224 only).
- Gates: workspace 1263/0 (unchanged); clippy 0 (unchanged).

## 2026-11-13 round 226 (THE IDEA GENERATOR + THE MOOD SPEECH GRAMMAR — the two lanes land)

- THE CORPUS MODULE (`hwh_assets::idea`): the per-role bands decode
  (`role_bands` — roles 1..30, the live sub-tables 1/2/3/4/8), and the
  speech pool's SELF-CLASSIFICATION decoded: a LEADING
  `MoodStatementIntro{k}`/`MoodQuestionIntro{k}` marks a MOOD INTRO
  row, a TRAILING `MoodStatementTag{k}`/`MoodQuestionTag{k}` marks a
  MOOD STATEMENT row, and the unmarked rows are the Idea Machine's
  plain dialogue (`is_mood_intro`/`is_mood_statement`/`idea_rows`/
  `mood_speech_rows`). The census: 10 of the rock star's 26 rows are
  mood speech; the babysitter's 7 are all plain dialogue.
- THE GRAMMAR (`compose` + `IdeaSubs`): every token substitutes from
  in-tree tables — `Name1..4` (the staged cast in slot order),
  `RoleVerb/RoleVerbing/RoleAbility/RoleAbilitying/RoleSingularNoun/
  RolePluralNoun/RoleSingularObject{k}` (the band's own rows, the
  number suffix picking DISTINCT rows), `RoleTitle{}/RoleTitlePlural{}`
  (the ROLE table), `HobbyVerbing{}/HobbyPluralNoun{}` (the HBBY row),
  `Mood{}` (the mood word), `Setting{}` + the object forms (the
  scene's own name — the SCNE decode), `SheHe{}` (the caller's
  pronoun — the ACTR gender mapping stays [VERIFY]),
  `CharacterObject{}` → the scene name [VERIFY]. The classifier tokens
  strip (the row tags, never substitutions). Six law tests
  (names/hobby, the intro strip, the tag strip, the pool's cast
  filter, the distinct-row picks, the settings/pronouns) + the corpus
  gate `the_corpus_bands_decode_and_pool` (role 1's band, the rock
  star's 10-row mood pool, a real-row composition).
- LANE 1 — THE IDEA MACHINE'S BUTTONS ARE REAL (app
  `idea_generate`): Story Starter / Plot Twist / Dialogue each compose
  from the SELECTED member's role band (no member → role 1's band),
  the tokens from the staged cast + the SCNE name (`scene_name`, the
  id = the doc's row) + the member's mood/role/hobby tables; each
  button cycles its own pick (deterministic — no PRNG); the composed
  sentence rides the well's wrapped draw. The golden's captured seed
  line ("Suddenly, a story begins!") seeds the well at open. The
  button→table mapping rides [VERIFY] (the corpus pins the pools, not
  the stride per button).
- LANE 2 — THE MOOD SPEECH: the composition + the classified pools
  land (`mood_speech_rows` — role 6's 10 rows, gated); the THEATER
  wiring awaits the trigger/timing decode — every port playback walk
  carries a runtime oracle (theater.rs's baked+injected
  RuntimeWindows), so the caption surface is owned by the play's own
  para text, and wiring mood reactions without the original's
  trigger/duration law would desync the golden states. The
  composition is consumable the moment that evidence lands.
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  hwh-assets idea 6/0 + idea_census 1/0; gui tests 12/0; live boot
  smoke panic-free.

Next: (a) Script-Editor polish per owner's call; (b) the MOOD SPEECH
theater wiring (lane 2's playback half — needs the trigger/duration
decode); (c) RESOLVED round 200, UPGRADED 211 — the ord12 forwarders
ride the pane-lane relay as the seg12 SOUND family's plumbing
(Dur/Pan/Vol/Stop); the words' slot mapping and the 0x1217
double-naming ride [VERIFY] until the handlers render.

## 2026-11-13 round 228 (THE PALETTE LAWS HARDENED — the page-aware lit + the corpus resolution gates)

- THE LIT FRAME IS PAGE-AWARE (the round-227 follow-up bug): paging
  away from the doc's row kept the stored lit slot — the red frame
  would draw on a row the landed page doesn't hold (a lie about the
  doc's state). `page_setting_palette` re-derives: the lit shows ONLY
  when the landed page holds the doc row. The law rode a palette-pos
  fix: the carousel is TWO CONTIGUOUS RUNS (35..66, then 11..29 —
  pos = row−35 / row+21), NOT a rotation (the mod formula lied at the
  seam: row 11 read pos 27, its true pos is 32), and rows outside the
  runs (the fresh doc's row 0, the 30..34 gap, 67+) hold NO position —
  they never light a well (the honest state; the golden's empty
  editor shows no frame ✓).
- THE CORPUS RESOLUTION GATES (`hwh-logic tests/palette_gates.rs`):
  the round-227 claim "the palette rows all resolve" is now a LAW —
  every setting row 35..=66 resolves a thumb, all 22 designs resolve
  their portrait cels (the browser's full universe has real art; no
  blank wells in the browsable set).
- THE PAGE-LAW TEST (`the_palette_pages_law`): the arrows page with
  the clamps at both ends, the character page resets the lit frame,
  the setting page keeps the lit only page-aware, and both carousels
  round-trip over their full universes.
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  gui tests 13/0 (the page-law test); hwh-logic palette_gates 2/0;
  live boot smoke panic-free.

Next: (a) Script-Editor polish per owner's call; (b) the MOOD SPEECH
theater wiring (lane 2's playback half — needs the trigger/duration
decode); (c) RESOLVED round 200, UPGRADED 211 — the ord12 forwarders
ride the pane-lane relay as the seg12 SOUND family's plumbing
(Dur/Pan/Vol/Stop); the words' slot mapping and the 0x1217
double-naming ride [VERIFY] until the handlers render.

## 2026-11-13 round 227 (THE STRIPS ARE PALETTE BROWSERS — the arrows page everything, the owner's report)

- THE OWNER'S REPORT: the strips' ↑/↓ arrows didn't function — round
  224's wiring was laws that mostly no-op (the character arrows gated
  on cast > 7 — the demo ships exactly seven; the setting arrows
  jumped the DOC's row ±10, not the palette). THE ORIGINAL'S STRIPS
  ARE PALETTE BROWSERS (the user: "page through all the settings and
  all of the players") — rebuilt to that law:
  - THE SETTING CAROUSEL (51 rows: 35..66 then 11..29 —
    `(row − 35) mod 51`; every row with thumbs, page 0 = the golden's
    35..40): the arrows page the browser window (±6 rows, 9 pages,
    `page_setting_palette`), and a thumb click selects its palette row
    (`select_setting` remapped — the doc row = the page's base + the
    slot). The round-186 "current block" thumb law + the
    DEFAULT_SCENE_PICKER fallback die (the palette rows all resolve —
    the demo's page 0 is the golden's six EXACTLY, no fallback).
  - THE CHARACTER CAROUSEL (22 designs rotated to the golden's page 0
    — designs 11..17, Gus..Ruth; `(design − 11) mod 22`): the arrows
    page unconditionally (`slide_strip_window` — the cast>7 gate
    dead), and a thumb click SELECTS the staged member with that
    design or STAGES the unstaged design (the CastBtn path — the
    original's casting click).
  - THE KEYBOARD remaps: ⇧← / ⇧→ = the page keys (the arrows' twins);
    ← / → walk the staged cast with the palette page FOLLOWING the
    walked member's design (the 182 follow law); the type-ahead
    follows the same way; the ⇧[ / ⇧] keys keep the doc-row block
    jump AND the browser page follows the jumped row (the selection
    stays visible — the Mac browser law). The open/new resets land
    the doc on page 0.
  - The thumbs rebuild is stamped on the PAGES alone (the palette is
    doc-independent — GUI-2/3's constant-page law, now literal).
- Gates: gui tests 12/0; hwh-host editor_ui 19/0 (the hit laws
  unchanged — the rects are the art's); clippy --workspace
  --all-targets 0; live boot smoke panic-free.

Next: (a) Script-Editor polish per owner's call; (b) the MOOD SPEECH
theater wiring (lane 2's playback half — needs the trigger/duration
decode); (c) RESOLVED round 200, UPGRADED 211 — the ord12 forwarders
ride the pane-lane relay as the seg12 SOUND family's plumbing
(Dur/Pan/Vol/Stop); the words' slot mapping and the 0x1217
double-naming ride [VERIFY] until the handlers render.

## 2026-11-13 round 228 (THE PALETTE LAWS HARDENED — the page-aware lit + the corpus resolution gates)

- THE LIT FRAME IS PAGE-AWARE (the round-227 follow-up bug): paging
  away from the doc's row kept the stored lit slot — the red frame
  would draw on a row the landed page doesn't hold (a lie about the
  doc's state). `page_setting_palette` re-derives: the lit shows ONLY
  when the landed page holds the doc row. The law rode a palette-pos
  fix: the carousel is TWO CONTIGUOUS RUNS (35..66, then 11..29 —
  pos = row−35 / row+21), NOT a rotation (the mod formula lied at the
  seam: row 11 read pos 27, its true pos is 32), and rows outside the
  runs (the fresh doc's row 0, the 30..34 gap, 67+) hold NO position —
  they never light a well (the honest state; the golden's empty
  editor shows no frame ✓).
- THE CORPUS RESOLUTION GATES (`hwh-logic tests/palette_gates.rs`):
  the round-227 claim "the palette rows all resolve" is now a LAW —
  every setting row 35..=66 resolves a thumb, all 22 designs resolve
  their portrait cels (the browser's full universe has real art; no
  blank wells in the browsable set).
- THE PAGE-LAW TEST (`the_palette_pages_law`): the arrows page with
  the clamps at both ends, the character page resets the lit frame,
  the setting page keeps the lit only page-aware, and both carousels
  round-trip over their full universes.
- Gates: workspace suite green; clippy --workspace --all-targets 0;
  gui tests 13/0 (the page-law test); hwh-logic palette_gates 2/0;
  live boot smoke panic-free.

Next: (a) Script-Editor polish per owner's call; (b) the MOOD SPEECH
theater wiring (lane 2's playback half — needs the trigger/duration
decode); (c) RESOLVED round 200, UPGRADED 211 — the ord12 forwarders
ride the pane-lane relay as the seg12 SOUND family's plumbing
(Dur/Pan/Vol/Stop); the words' slot mapping and the 0x1217
double-naming ride [VERIFY] until the handlers render.


