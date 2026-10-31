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
| headless playback driver (the walk: chunk order → stamps → dispatch → pump → frames) | — | readout 003 §1.2 seam; HHI_FORMAT.md "How the engine loads a play" step 6 | `hwh-logic::dispatch::{walk_play, WalkStats}` + bin `hwh-play` (`--first-shot-check`, `--frames`) | ported (P1 DISPATCH SELF-CHECK PASS; demo 69/69 commands) |

Count: 41 rows (10 new this ticket). Suite gates: `cargo test -p hwh-assets --release` 6/6 green;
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
