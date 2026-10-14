//! ScenePlayer — the headless playback engine (tickets 010/011/014/018 core).
//!
//! Implements [`hwh_logic::dispatch::HostDispatch`] against a 640x320 indexed
//! stage: shot changes swap the background, actors composite by z-order, sound
//! cues schedule clips into an offline 22 kHz mixdown, speech records caption
//! events. Timing is a deterministic tick stepper (30 ticks/sec, the WM_TIMER
//! rate, `FUN_1098_015b`) — no wall clock anywhere.

use crate::framebuf::{DoubleBuffer, Frame};
use crate::layers::{Rect, SceneLayers};
use crate::text::FontAtlas;
use hwh_assets::{Im08Image, Palette256, Rgb, ResourceLibrary, SpotRegistry};
use hwh_hhi::CharDef;
use hwh_logic::state_ops::{
    PendingStateOp, StateOpKind, base_side_is_right, op_commit_frame, pose_list_family,
};

/// Theater canvas, measured from the original's playback: 640x455 guest px
/// (scene viewport ~502x252 at (69,21); caption band below).
pub const STAGE_W: u32 = 640;
pub const STAGE_H: u32 = 455;
/// Slice 33j LANDED (AMENDMENT 2): content-aligned v2 measurement — the
/// golden scene rect sits at (69,21), 502 wide (edge probe + viewport NCC
/// 0.416@(72,30) → 0.829@(−3,−9)); the v2 chain moved 29.79 → 12.90.
///
/// ASM ANCHOR (wave-27, 2026-10-14): (69,21) appears NOWHERE in HH16.EXE
/// as an immediate or data constant — exhaustive scans return zero hits
/// (word-pair `45 00`/`15 00` adjacency over all 41 code segments; LTRB
/// patterns `45 00 15 00 …` / `3b 02 11 01` file-wide; per-segment
/// immediate census of {69,21,500,502,250,252,455,571,273,640}). It is
/// RUNTIME port geometry, decoded: at draw time the stage-rect builder
/// `FUN_1020_1f10` (@1020:1f27-1f34) derefs the graphics-port object at
/// DGROUP `[0x62d2]` and reads its rect via `FUN_1098_0e39`
/// (hh16_raw.c:19676-19700). The stage port is WINDOW-BACKED — its ctor
/// `FUN_1098_0740` stores the type word 0 at obj[0] (@1098:0753-075c, the
/// 0 pushed @1098:0b3b) and the window handle at obj+0x14
/// (@1098:077a-077d) — so `FUN_1098_0e39`'s test @1098:0e4b-0e5c takes the
/// GetClientRect branch @0e5e-0e6a, then maps the client rect device→
/// logical twice (LT @0ea3, RB @0ebc) with `FUN_1098_1192`:
/// logical = device − GetViewportOrgEx + GetWindowOrgEx
/// (@1098:11ba-11ee; dc = port+2 via `FUN_1098_0c79`). The `+0x0c`
/// fallback branch (@0ec6-0ed9) memcpys the ctor's default-rect arg =
/// DGROUP:0x14a6 (`push ds; push 0x14a6` @1098:0b3e) — BSS-zero in the
/// file image, single code reference, never written — so it is dead for
/// the stage port. SCENE_AT is therefore the stage window's mapped client
/// origin inside the 640×455 canvas: established by runtime window
/// layout, not by any compile-time constant. The value stays MEASURED;
/// the anchor is this law chain. (Chain: FUN_10a0_10ce creates the main
/// window FUN_1088_00b9(obj, screen-port, name=STR 129 "Hollywood High",
/// 0, 0) → FUN_1088_188d → FUN_1088_12f7 → FUN_1098_0ae1 → 0b24 → 0a79 →
/// 0740; [0x62d2] = window_obj+0x14 @hh16_raw.c:23431.)
pub const SCENE_AT: (i32, i32) = (69, 21);
pub const TICKS_PER_SEC: u32 = 30;
pub const SAMPLES_PER_TICK: usize = 22050 / TICKS_PER_SEC as usize; // 735

/// Slice 33j LANDED (AMENDMENT 2, v2 goldendiff): verbatim-anchor law —
/// net top-left = record_xy + sprite_anchor + ACTOR_K. Engine callee
/// FUN_10f0_3e52 adds cache[0x14]/[0x16] verbatim; blit_masked subtracts
/// the anchor once, so the caller passes record + K + 2*anchor; the head
/// overlay follows the same law (passes 2*head.anchor). Axis pairing: the
/// callee's literal X←word@+0 is transposed by the y-first QD caller
/// (FUN_1020_01b0) — net ΔX=word@+2, ΔY=word@+0; record = {y@+0, x@+2}.
/// K=(59,14): v2 joint sweep [57..61]x[12..17] winner (12.90 @1689),
/// corroborating the instrument derivation (59.5,15.5); v1's aspect
/// stretch had dragged the sweep to (59,29).
///
/// ASM ANCHOR (wave-27, 2026-10-14): (59,14) appears NOWHERE in the
/// binary — the engine draw path adds NO base offset. `FUN_1020_01b0`
/// (hh16_raw.c:6411-6425, @1020:01b0-01d9) forwards the thing's cache ptr
/// (+0x14) and QD point (+0x18 dword) VERBATIM to `FUN_10f0_3e52`
/// (hh16_raw.c:33546-33571: dest = point + cache[0x14/0x16], dims =
/// cache[0xc/0x10] or subrect 0x18/0x1a — pure translation, no scaling);
/// the render pass `FUN_1020_0eb7` (@1020:0f95-0fb2, point = thing+0x18)
/// and the flush `FUN_1020_22e7` add nothing, and the MAIN16 placement
/// chain (FUN_10e8_11aa → FUN_1040_09ac → FUN_10a0_1884 → FUN_1190_14de)
/// passes the op xy untransformed into the record. K is therefore the
/// recomp's NET registration residual between the script scene space and
/// the engine's canvas record space (origin = the runtime port geometry
/// anchored at `SCENE_AT` above), not an engine constant; it stays the
/// corpus-fit (59,14) and there is no immediate to cite.
pub const ACTOR_K: (i32, i32) = (59, 14);

/// Engine scene-rect clip law (run 20261011-1306, readout
/// 001-task-clip-decode §1): every actor-layer thing blit is clipped to the
/// graphics-port scene rect — port object `[0x62d2]` bounds read via
/// `FUN_1098_0e39` (object `+0x0c..0x13` LTRB, or window GETCLIENTRECT when
/// window-backed) — applied as `FUN_1020_1f10`'s `FUN_1118_0de0` intersect
/// with `FUN_10f0_3ef8`'s reject-empty-else-per-edge-clamp semantics
/// (`framebuf::blit_masked`). = `SCENE_AT` + the 502x252 scene band, LTRB
/// with exclusive R/B. Background blits are NOT clipped by this law (the bg
/// IS the port extent — already cropped by construction at render); text/
/// captions legitimately render below the band.
pub const SCENE_CLIP: (i32, i32, i32, i32) = (69, 21, 571, 273);

pub struct StageActor {
    pub char_id: i32,
    pub body: u32,
    pub x: i32,
    pub y: i32,
    pub z: i32,
    pub visible: bool,
    /// op-1 pose value — RECORDED ONLY. Pixel-measured (slice 33c
    /// instrument, /tmp/s38_art_timeline.json verdict c): Gary's op-1
    /// pose-5 @~1038 does NOT change the drawn art, so this field never
    /// feeds sprite selection (see `shot_pose`).
    pub pose: i32,
    /// Pose family from the SHOT record tuple (cue 18 `(slot,x,y,pose,
    /// mood,z)`) — the art-driving pose. bioclass: Gary 2, Stella 1,
    /// Susan 1 (16252/20152/15152 pixel fits).
    pub shot_pose: i32,
    pub mood: i32,
    /// True while this actor's own speech span is active (slices 33c/33e:
    /// the art timeline keys on the speaker, not the caption).
    pub speaking: bool,
    /// Ever-spoke latch: set at the first own speak op, never reset.
    /// Feeds ONLY the post-speech family fallback (select_actor_art falls
    /// back to shot_pose once spoken). The facing/mirror law moved to
    /// `speaking` (2026-10-12 flip-back: FUN_1170_1b03 33045 +
    /// teardown FUN_11a8_085d 35953 un-flip token+0x14 at speech end).
    pub has_spoken: bool,
    /// First para latches the 33c talk-family heuristic; 33e RESETS it on
    /// every speak span (see `set_speak_state`).
    pub first_para: bool,
    /// Talk-art family while speaking, set by the fired pose-op (33e
    /// pose-list map), or None for the neutral talk idle (family 1).
    pub talk_family: Option<i32>,
    /// Op-commit art frame (wave-20 jjfood frame law): the measured
    /// unmirrored frame pinned by a fired pose op (`op_commit_frame`),
    /// drawn instead of the base frame 2 while the commit stands; the
    /// mirror window draws its +50 twin (51-99 pre-mirrored resources).
    /// None = the base idle/talk path — frame 2/52, byte-identical. Rides
    /// the `talk_family` lifecycle (set at the fired op's commit, cleared
    /// on the next speak span via `set_speak_state`). A pin SURVIVES an
    /// op-18 `shot()` restage (shot() rewrites pose/mood/etc but not
    /// `op_frame`) — unreachable in all five rendered plays today (arming
    /// disarmed, wave-20); pin/family persistence across shot/silent
    /// boundaries is an open op recorded in `recomp/target/jjcel/REPORT.md`
    /// §10.2.
    pub op_frame: Option<u32>,
    /// op-12 slot-state latch (wave-21 facing law, FacingMeasure REPORT §0:
    /// recomp/target/facing/REPORT.md) — `<< 12 slot payload >>` is an
    /// ABSOLUTE STAGE FACING: payload 1 → face RIGHT (`Some(true)`), payload
    /// 2 → face LEFT (`Some(false)`). Recorded at DISPATCH into `facing`
    /// (with the dispatch tick in `facing_at`); it renders only at the FIRST
    /// speech stop strictly after dispatch (the compositor refresh path —
    /// `speak_stop` promotes it into `facing_applied`), pinned by the three
    /// measured falsifiers (op@1140 applies in (1476,1551]; op@2685 NOT by
    /// 2691; Lucille op@2280 applies by 2510 on another char's stop). The
    /// latch persists across speeches until the slot's next op-12. The
    /// drawn FILE follows the latch: base family/frame when the applied
    /// side equals the body's authored base side (`base_side_is_right`),
    /// the +50 twin when it contradicts. v110 plays (demo/bioclass) carry
    /// ZERO op-12 records, so `facing_applied` stays None there and the
    /// pre-wave-21 expression stands verbatim. The old talk-overlay reading
    /// of op-12 (`slot_talk`) is falsified three ways (REPORT §5) and is
    /// gone. Corpus states are {1,2} only.
    pub facing: Option<bool>,
    /// Dispatch tick of the pending `facing` latch (strictly-before
    /// comparison against the stop tick = the "first stop strictly after
    /// dispatch" rule).
    pub facing_at: u64,
    /// The RENDERED facing: the latch promoted by the first later speech
    /// stop. This — not `facing` — drives sprite selection. OPEN OP: an
    /// op-18 `shot()`/op-8 restage rewrites `mirror_init` but NOT
    /// `facing`/`facing_at`/`facing_applied` — latch-vs-restage survival
    /// is unmodeled/unmeasured (mirrors the `op_frame` persistence
    /// convention, jjcel REPORT §10.2; unreachable in all five rendered
    /// plays today — no corpus play restages after an op-12).
    pub facing_applied: Option<bool>,
    /// Per-instance initial facing — the FUN_1170_1c97 membership law.
    /// true = the pre-mirrored idle twin (`..52`), false = facing right
    /// (`..02`). Defaults true (the corpus-constant projection: bioclass
    /// Gary 16152 / Susan 15152 whole-timeline pixel fits; demo Matt
    /// 13152). Rewritten per membership by the op-8 opening placements
    /// (in-list → false: row-36 "starts on-stage, facing right") and by
    /// post-opening shot restages (in-list → false, out-list → true).
    pub mirror_init: bool,
}


/// One timed caption page (TICKET-33d pagination): the golden capture
/// paginates captions PER SENTENCE, so a bound para displays a sequence of
/// pages, each during its absolute golden tick span
/// `[round(start·30)−396, round(end·30)−396]`. Gaps between pages (the
/// original's caption switches) display nothing. The heuristic fallback
/// path uses a single open-ended page (`end_tick = u64::MAX`) that displays
/// until `speak_stop` — the pre-33d lifecycle.
#[derive(Clone)]
pub struct CaptionPage {
    pub text: String,
    pub start_tick: u64,
    pub end_tick: u64,
    /// Visual flip override (Δ3 golden-flip LUT binding): when set, the
    /// page DISPLAYS during `[flip_window.0, flip_window.1)` — the golden
    /// capture's own measured page-flip ticks — while `start_tick`/
    /// `end_tick` stay the segment-window timing channel that speak
    /// windows, PCM gating, stop, state-fire drain, and events read (so
    /// events never move). Flips may sit outside the LUT window; the
    /// clamp law keeps them verbatim for paging only. `None` (no flips)
    /// displays `[start_tick, end_tick)` exactly as before.
    pub flip_window: Option<(u64, u64)>,
}

/// A caption currently displayed: one speak op's page sequence (speech text
/// placeholder band until the glyph atlas lands — ticket 013).
pub struct Caption {
    pub char_id: i32,
    pub pages: Vec<CaptionPage>,
}

impl Caption {
    /// The page text on screen at `tick`, if any (first span containing
    /// it; a page with a golden flip window displays on its flip ticks,
    /// which may reach outside its LUT timing window).
    pub fn page_at(&self, tick: u64) -> Option<&str> {
        self.pages
            .iter()
            .find(|p| match p.flip_window {
                Some((lo, hi)) => lo <= tick && tick < hi,
                None => p.start_tick <= tick && tick < p.end_tick,
            })
            .map(|p| p.text.as_str())
    }
}
/// The compositor-record kind — the word FUN_1188_0e6e writes into the
/// record's +0x14 slot (via FUN_1178_1d80, main16_raw.c:33564-33577: the
/// old kind shifts to +0x16 before the write — every call, no equality
/// guard).
///
/// TRIGGER LAW (relocation-xref-verified across all of MAIN16.DLL,
/// `tools/xref_0e6e.py`; NE segment table @ file 0xd0, target1 1-based,
/// calibrated on the decomp-visible 1098 block 15471-15474). The applier
/// FUN_1188_0e6e has exactly 8 far-call sites, kinds read off the `push`
/// immediates:
///   * 1098:0946 `push 1` — fresh play-open (the decomp-visible block:
///     FUN_1148_3502 narrator erase → applier → FUN_1160_02ca →
///     FUN_1028_15fe, 15471-15474);
///   * 1098:0c9f `push 2` / 1098:0e6d `push 2` — restart/resume
///     play-open variants (same 4-call block, kind 2);
///   * 10e0:0f33 `push 2` — guarded on the speech record
///     `DAT_11c0_2c8c != 0`, tears it down via FUN_1170_0a91 first;
///   * 10e0:136c `push 3` — theater-idle handler;
///   * 10e0:15f7 `push 1` / 10e0:1638 `push 1` — preceded by
///     FUN_1170_1aa7(DAT_11c0_2c8c, 1/0);
///   * 11a8:0bf6 `push 2` — the speech-start method: FUN_1060_0563
///     mirror set @0x0b95, FUN_1158:2046 @0x0bef, then the applier.
/// (The 10e0/11a8 sites sit in method ranges Ghidra did not emit into
/// main16_raw.c; the immediates above come from MAIN16.DLL directly.)
///
/// PAINTED ARMS (applier order, 33741-33767):
///   * 1078 face slot — show FUN_1078_08b1 (12545-12558) fires FUN_1078_0698
///     when kind != 2 (talk overlay ON, slot+0x3e = 1, art id 1 ×3,
///     12483-12508); hide FUN_1078_08e1 (12562-12576) fires FUN_1078_0758
///     when kind == 2 (idle ids 0x3bb/0x3bc/0x3bd, slot+0x3e = 0,
///     12515-12540).
///   * 1018 text slot — show FUN_1018_2790 (7909-7922) fires FUN_1018_1c8c
///     when kind == 3, the lobby hint ("Click on the Theater button and
///     t…", 7594-7605); hide FUN_1018_27c0 (7926-7949) treats 1/2.
///   * 11a8 slot — hide FUN_11a8_0c60 (35981-35992) fires the
///     FUN_11a8_085d speech teardown when kind == 3.
///   * (1120/10e0/1170 sprite families and slot object internals are not
///   modeled by this renderer; enumerated in PROGRESS row FUN_1188_0e6e.)
///
/// Kind labels are derived from those arms: kind 2 = a character token is
/// speaking (face overlay hides, +0x3e latches off); kind 1 =
/// narrator-side (face overlay talks, +0x3e latches on); kind 3 = theater
/// idle (lobby hint text shows).
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum CompositorKind {
    /// kind 1 — narrator-side mode: 1078 overlay ON via FUN_1078_0698.
    Narrator = 1,
    /// kind 2 — character speech: 1078 overlay OFF via FUN_1078_0758;
    /// fired by the speech-start method (11a8:0bf6) and the restart
    /// play-opens.
    CharacterSpeech = 2,
    /// kind 3 — theater idle: 1018 lobby hint via FUN_1018_1c8c; entering
    /// it runs the FUN_11a8_085d teardown (11a8:0c60).
    Idle = 3,
}

/// The ported compositor record's kind state (+0x14 kind, +0x16
/// prev-kind). `None` until the first apply — the play-open and seg-10e0
/// theater handlers have no recomp entry points yet.
#[derive(Clone, Copy, PartialEq, Eq, Debug, Default)]
pub struct CompositorState {
    pub kind: Option<CompositorKind>,
    pub prev_kind: Option<CompositorKind>,
}

/// The cast→sprite-family law (decomp MAIN16 FUN_1170_2010 @33278 +
/// FUN_1170_1e55 @33213: DB key = *(cast+0x18) + slot + 1, looked up
/// through FUN_1068_0dfc @12287, family = DB record +8 ×1000), split by
/// play header version:
///
/// * **v110 plays** (`demo`/`bioclass`/`005`): the cast DB is the ACTR
///   roster keyed by the character name — id IS the family (ACTR 11
///   "Gus", 15 "Susan", 16 "Gary", 20 "Stella"; the stock roster = 9 +
///   slot + 1 = slot+10, row 37). The Char-line body_type is a designer
///   picker, not the family (demo Susan body 6 vs family 15); names
///   without an ACTR fall back to it (Mr. Sternwell — never placed).
/// * **v100 plays** (`philned`/`jjfood`/…): the play's cast sheet
///   carries its own art body — the Char line's castId column IS the
///   sprite family (ACTR 0 "Narrator" + ACTR 1-10 ACTORS1 customs make
///   the v100 roster contiguous: philned Phil 4 → Alligator 4106, Sid 2
///   → 2106, Ned 1 → Hippie Rat 1106, golden-verified 2026-10-13).
///   [INFERENCE] the +0x18 base seeding site is stack-garbled in the
///   decomp C (constructor not emitted); the split is arbitrated by the
///   golden captures, which show the customs where the v110 roster law
///   renders humans.
pub fn cast_body(play_version: i32, c: &CharDef, lib: &ResourceLibrary) -> u32 {
    if play_version >= 110 {
        lib.actr_by_name(&c.name)
            .map(|f| f as u32)
            .unwrap_or(c.body_type)
    } else {
        c.cast_id
    }
}

/// SLICE 33e ART RULE (asm-proven driver mechanism, TICKET-33e-RE —
/// supersedes the 33c instrument heuristic and its mood-latch):
///
/// Family (the pending state-op jobs DRIVE the family; see
/// [`PendingStateOp`] / [`pose_list_family`]):
///   * listening, never spoken            -> family 1 (16152/15152/20102).
///   * own speech, before its pose op fires -> family 1 (the neutral talk
///     idle: golden 16152 until ~997, 15152 until ~1172, 20152+20154 until
///     ~1671 — all three kids sit on family 1 until their op drains).
///   * own speech, after an op fired      -> talk_family (pose-list map).
///   * after the speech span              -> shot_pose (Susan's later
///     paras and everything after keep the shot-record pose: 15152/16252).
///
/// The 33c "first-para latch" (talk_family = mood at first render) is
/// REMOVED: it fired ~52 ticks early for Susan (15352 from ~1124 vs golden
/// ~1176) and flipped Gary at his para start (golden waits for `<< 4 6 1 >>`
/// at ~997). Mood NEVER drives art directly — it rides along with the
/// op-2 fire only.
///
/// Mirror / frame: wave-21 SPLIT (full law comment in the fn body). v110
/// (demo/bioclass, zero op-12 records): FUN_1060_0563's token+0x14 byte —
/// own-speak window (1b03 33040/33045, teardown 085d 35953, fade 064a 18601)
/// keyed on `speaking`, plus the 13/15/16 `mirror_init` exception. v100
/// op-12 rosters: an APPLIED facing latch (`facing_applied`) selects
/// base-file vs +50 twin against the body's authored base side
/// (`base_side_is_right`); speaking does NOT mirror an op-12 actor.
/// Frames 51-99 are pre-mirrored resources — the runtime "flip" is
/// twin-id selection, matching 0563's +0xe/+0x10 repaint selector.
///
/// wave-20 jjfood frame law: an op-driven pose-family commit may pin the
/// measured unmirrored frame per (roster, family) — `op_commit_frame`
/// (hwh-logic/state_ops; JJCelId sweep_c cel locks) — into `a.op_frame`;
/// the mirror window selects its +50 twin. Without a pin (every base
/// idle/talk draw, every other play) the frozen 2/52 frames stand
/// byte-for-byte.
///
/// Head overlay: Stella (body 20) draws base_id+2 ({20}{1}{04} listening,
/// {20}{1}{54}/{20}{3}{54} mirrored) composited at the same top-left.
///
///
///
/// op-1 never appears here: it is RECORDED ONLY (`fn pose` stores a.pose)
/// and per 33e-RE NEVER becomes a job (op-1 is absent from every pending
/// route and from the seg52:0x16bb fire table).
///
/// TIMELINE (33d): playback ticks track the golden recording — speak spans
/// fire at ticks 1/969/1123/1537 via the durations.json LUT. The pose ops
/// fire at their 33e-RE-measured page boundaries (997/1061/1172/1372/1671),
/// so the whole rule is in golden space.
///
/// Returns (base sprite id, optional head-overlay id).
pub fn select_actor_art(
    lib: &ResourceLibrary,
    a: &mut StageActor,
) -> Option<(i16, Option<i16>)> {
    let talking = a.speaking; // 0563 window (op-12 is a facing latch, NOT talk art — REPORT §5)
    let family = if talking {
        a.talk_family.unwrap_or(1)
    } else if a.has_spoken {
        a.shot_pose
    } else {
        1 // listening, never spoken
    };
    // Mirror / frame: faces are FUN_1060_0563's token+0x14 byte, driven by the
    // speech poll chain FUN_1018_2150 (kind==1) → FUN_1170_18f9 slot loop →
    // FUN_1170_1b03: getter `FUN_1060_05f0`==0 → `0563(token,1)` at the own
    // speech start (main16_raw.c:33040), else param_4≠0 → `0563(token,0)`
    // flip-BACK at the own speech end (33045); the speech teardown
    // FUN_11a8_085d also resets `0563(+0x9a,0)` (35953), and the fade-out sweep
    // FUN_10f8_064a clears +0x14 scene-wide (18601). The mirrored window is
    // therefore exactly the own-speak span — recomp keys it on `speaking`
    // (set by `set_speak_state`, cleared by `speak_stop`). Bodies 13/15/16
    // (Matt/Susan/Gary) stay the instrument-derived exception: they render
    // the pre-mirrored twins (frame 52) the whole timeline because their
    // initial-facing values are stack-garbled in the decomp (1060:1c97).
    // Bodies 15/16 come from the bioclass pixel instrument (16152/15152
    // whole-timeline fits); body 13 from the demo school-scene VM capture
    // (masked-NCC template match, L2 lever 2026-10-13): silent Matt fits
    // 13152 at 0.87 while 13102 fits 0.29, across six confident windows
    // (ticks 3660-4830, caption band excluded) — Matt never renders 13102
    // anywhere in the demo VM.
    //
    // wave-21 SPLIT (FacingMeasure): an APPLIED op-12 facing latch overrides
    // the 0563 window on the measured rosters — the twin-vs-base FILE
    // selection keys on the applied side vs the body's authored base side
    // (`base_side_is_right`); speaking no longer mirrors an op-12 actor
    // (golden: JJ speaks 7x unmirrored, Billie 7x never mirrored). Before
    // the first applied latch — and for every unmeasured body (all of
    // demo/bioclass; zero op-12 records there) — the expression above stands
    // VERBATIM: VM-true on v110 (0563 own-speak window + mirror_init), and
    // on v100 the pre-latch default = walk-in facing = base side, with the
    // pre-latch own-speak span still drawing the mirrored talk art (golden
    // Phil @1055 / Ned @2955-3225 / Charlotte @5840 — PhilnedCel §5).
    let v110_mirrored =
        a.speaking || (matches!(a.body, 13 | 15 | 16) && a.mirror_init);
    let mirrored = match a.facing_applied.zip(base_side_is_right(a.body)) {
        Some((right, base_right)) => right != base_right,
        None => v110_mirrored,
    };
    // wave-20 jjfood frame law: an op-driven pose-family commit pins the
    // measured unmirrored frame (`op_commit_frame` → a.op_frame); the
    // mirror window draws its +50 twin. Without a pin this collapses to
    // the frozen 2/52 base law byte-for-byte.
    let base_frame: u32 = a.op_frame.unwrap_or(2);
    let frame: u32 = if mirrored { base_frame + 50 } else { base_frame };
    let base = Player::sprite_id(lib, a.body, family, frame)
        .or_else(|| Player::sprite_id(lib, a.body, 1, frame)) // family missing: listening art, same mirror
        .or_else(|| Player::sprite_id(lib, a.body, family, base_frame)) // mirror frame missing: unmirrored
        .or_else(|| Player::sprite_id(lib, a.body, 1, 2))?; // plain idle
    let overlay = if a.body == 20 {
        Player::sprite_id(lib, a.body, family, frame + 2)
    } else {
        None
    };
    Some((base, overlay))
}

pub struct Player<'a> {
    pub lib: &'a ResourceLibrary,
    pub pal: Palette256,
    pub font: Option<FontAtlas>,
    pub caption_color: u8,
    pub black_idx: u8,
    /// Stage-port bottom chrome (readout 001 §3, run 20261011-1519): the
    /// pane's own 3-row band over the port — flat indices for rows 271/272
    /// and the row-270 blend LUT, all precomputed once at construction.
    pub chrome_idx_271: u8,
    pub chrome_idx_272: u8,
    pub lut270: [u8; 256],
    pub viewport_rows: (u32, u32),
    pub camera_rect: Option<(u32, u32, u32, u32)>,
    pub buffers: DoubleBuffer,
    pub layers: SceneLayers,
    pub spots: Option<SpotRegistry>,
    pub bg_id: Option<i16>,
    pub bg_override: bool,
    pub fg_overlay: Option<i16>,
    pub fg_scene_pos: Option<(i16, i16)>,
    pub bg: Option<Im08Image>,
    /// Missing-backdrop placeholder fill (the absent-SCNE stage law):
    /// armed by `shot()` when a REAL feature's SCNE record is absent from
    /// the RF corpus. The engine's stage-set (FUN_10f0_04c1,
    /// main16_raw.c:18491-18492) acquires SCNE + Im08(scene*10) and the
    /// sprite loader's miss path (LoadSpritePtr FUN_10f0_1ca9,
    /// hh16_raw.c:32228-32270) zeroes the cache record (+0x40/+0xc/+0x10/
    /// +0x50) and posts `sprite id %d, hd ResError on load` — NO fallback
    /// sprite — so the stage port shows the engine's flat placeholder
    /// fill. Measured on the 005 VM capture (feature 67 → absent SCNE 91,
    /// ticks 2781..3921): one flat color, dominant-bucket mean
    /// (113.0,111.0,111.0) through the frozen sips BMP chain → nearest
    /// realized palette entry 127 (111,110,113), Manhattan d=5 (runner-up
    /// 123 at d=20). `None` = backdrop present, or the EXPLICIT stage
    /// clear (the `<<18 68 …>>` token, SCNE 92-never-exists by design:
    /// the VM renders BLACK for it — demo 3135..3227; 005 ticks
    /// 1845/2430/3930 all at the metric floor).
    pub stage_fill: Option<u8>,
    /// The palette index realizing the measured placeholder gray (see
    /// `stage_fill`); computed once in `new` like `black_idx`.
    pub missing_fill_idx: u8,
    /// Theater-backdrop mosaic (run 20261011-1630, decode readout 001 §2):
    /// MAIN.RF Im08 961+962 — projector, light beam, EXIT sign — the
    /// engine's SetImage slot content for the below-port well (canvas rows
    /// 273-455). Static for the whole timeline; painted every frame right
    /// after the black fill, UNDER the port layers and captions.
    pub backdrop: Vec<Im08Image>,
    pub actors: Vec<StageActor>,
    pub caption: Option<Caption>,
    pub tick: u64,
    pub mix: Vec<i16>,
    pub events: Vec<(u64, String)>,
    /// Pending state ops (SLICE 33e) awaiting their measured fire tick.
    pub pending_state_ops: Vec<PendingStateOp>,
    /// Opening-staging latch (the 1c97 membership law's phase gate): the
    /// play's FIRST staging event — the op-8 opening for v100 plays, or
    /// the first op-18 shot for v110 plays (their pre-Speak para plays at
    /// the opening) — only SETS the cast; per-instance facing rewrites
    /// start with the first RESTAGE. Measured guard: bioclass's single
    /// tick-0 shot `[10,6,5]` must NOT flip Susan (326,30 stays 15152) or
    /// Gary (-102 offstage stays 16152); demo Matt re-takes 13152 at the
    /// school shot `[6]` while Gary takes 16102 from it (f00114 G.02 NCC
    /// ≈ 0.62 vs G.52 ≈ 0.06, tools/l2_cel_timeline.py).
    pub opening_staged: bool,
    /// FUN_1188_0e6e compositor record (ported): kind +0x14 / prev-kind
    /// +0x16 (FUN_1178_1d80 shift, 33564-33577). Driven at
    /// character-speech onset via `set_speak_state` (the 11a8:0b95→0bfe
    /// method order); `kind` stays None until the first apply because the
    /// play-open and seg-10e0 theater handlers have no recomp entry points.
    pub compositor: CompositorState,
}

/// Nearest palette entry to `target` by Manhattan distance — the engine's
/// nearest-match law (`FUN_10f8_0371`; first entry wins ties), same rule as
/// the `black_idx`/`caption_color` searches in `Player::new`.
fn nearest_palette_index(pal: &Palette256, target: Rgb) -> u8 {
    let mut best = 0u8;
    let mut best_d = i32::MAX;
    for (i, c) in pal.iter().enumerate() {
        let d = (c.r as i32 - target.r as i32).abs()
            + (c.g as i32 - target.g as i32).abs()
            + (c.b as i32 - target.b as i32).abs();
        if d < best_d {
            best_d = d;
            best = i as u8;
        }
    }
    best
}

/// Row-270 blend LUT (readout 001 §3): the pane's yellow line (117,128,30)
/// straddles the port's last content boundary, so canvas row 270 renders as
/// a ~50% blend of whatever composited beneath with that yellow. Precompute
/// `lut[i] = nearest_palette_index(round(0.5·pal[i] + 0.5·(117,128,30)))`.
fn build_blend_lut270(pal: &Palette256) -> [u8; 256] {
    const LINE: Rgb = Rgb::new(117, 128, 30);
    let mut lut = [0u8; 256];
    for (i, c) in pal.iter().enumerate() {
        let blend = Rgb::new(
            ((c.r as u16 + LINE.r as u16 + 1) / 2) as u8,
            ((c.g as u16 + LINE.g as u16 + 1) / 2) as u8,
            ((c.b as u16 + LINE.b as u16 + 1) / 2) as u8,
        );
        lut[i] = nearest_palette_index(pal, blend);
    }
    lut
}

/// Theater-backdrop mosaic ids (run 20261011-1630, decode readout 001 §2):
/// MAIN.RF Im08 961 (anchor (0,273), 640×72 — beam + projector top) and 962
/// (anchor (0,344), 640×117 — projector body + EXIT sign), the engine
/// SetImage slot content for the below-port well. `rsrc` lookup order makes
/// both unique to MAIN.RF (verified across all 16 RF forks).
const BACKDROP_IDS: [i16; 2] = [961, 962];

/// Load the theater-backdrop mosaic (once, in `Player::new`). Both pieces
/// are mandatory: the backdrop carries the byte-match of the entire
/// below-port band, so a missing/undecodable piece is a hard construction
/// error — never a silent black well.
fn load_theater_backdrop(lib: &ResourceLibrary) -> Vec<Im08Image> {
    BACKDROP_IDS
        .iter()
        .map(|&id| {
            let data = lib.resource(b"Im08", id).unwrap_or_else(|| {
                panic!("theater backdrop: mandatory MAIN.RF Im08 {id} missing from the resource library")
            });
            hwh_assets::im08::decode(data)
                .unwrap_or_else(|| panic!("theater backdrop: mandatory MAIN.RF Im08 {id} failed to decode"))
        })
        .collect()
}

/// Paint the stage-port bottom chrome band (readout 001 §3, run
/// 20261011-1519) onto the dressed canvas: the landed 502×252 port rect
/// (`SCENE_CLIP` = (69,21,571,273)) is 249 content rows (21..269) + a
/// 3-row pane chrome band (270..272) spanning the full port width. The
/// pane draws its chrome OVER anything composited underneath (actor pixels
/// overdrawn here is the Event A fix), so this is a plain unconditional
/// overdraw: row 270 through the blend LUT, rows 271/272 flat.
fn paint_chrome_band(dressed: &mut crate::framebuf::Frame, lut270: &[u8; 256], idx_271: u8, idx_272: u8) {
    let (x0, _, x1, y1) = SCENE_CLIP;
    let stride = dressed.width as usize;
    let y270 = (y1 - 3) as usize;
    for px in &mut dressed.pixels[y270 * stride + x0 as usize..y270 * stride + x1 as usize] {
        *px = lut270[*px as usize];
    }
    for (y, idx) in [(y270 + 1, idx_271), (y270 + 2, idx_272)] {
        dressed.pixels[y * stride + x0 as usize..y * stride + x1 as usize].fill(idx);
    }
}

impl<'a> Player<'a> {
    /// The 1020:1b03 property-write seam (prop 6) — `obj, 6,
    /// (y<<16)|x`: the ABSPOS land the walk pump applies per drained
    /// record (api+0x1c = 1020:1c7f packs (y shl 16)|x and writes prop 6
    /// through this writer; the walk pump's per-step call is its
    /// playback equivalent). Position write ONLY: the facing latch
    /// fields are untouched (wave-21 surface).
    pub fn abspos(&mut self, char_id: i32, x: i32, y: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x = x;
            a.y = y;
            a.visible = true;
        }
    }
    pub fn new(lib: &'a ResourceLibrary, pal: Palette256) -> Self {
        // Palette indices: band = darkest entry; caption yellow = nearest to
        // the measured caption RGB.
        let mut black_idx = 0u8;
        let mut best_lum = i32::MAX;
        for (i, c) in pal.iter().enumerate() {
            let lum = c.r as i32 * 2 + c.g as i32 * 3 + c.b as i32;
            if lum < best_lum {
                best_lum = lum;
                black_idx = i as u8;
            }
        }
        let mut caption_color = 0u8;
        let mut best_d = i32::MAX;
        // caption yellow, measured off the original recording's bright
        // caption pixels (p01394): ~(184,193,80) post-h264 — less blue
        // than the old (205,205,110) target.
        for (i, c) in pal.iter().enumerate() {
            let d = (c.r as i32 - 190).abs() * 2
                + (c.g as i32 - 195).abs() * 3
                + (c.b as i32 - 80).abs();
            if d < best_d {
                best_d = d;
                caption_color = i as u8;
            }
        }
        // Stage-port chrome (readout 001 §3): rows 271/272 measured dark
        // olive (46,47,25) and near-black (20,20,19); row 270 is a ~50/50
        // blend of the composited pixel with the pane's yellow line
        // (117,128,30). Nearest entries + per-entry blend LUT, computed once.
        let chrome_idx_271 = nearest_palette_index(&pal, Rgb::new(46, 47, 25));
        let chrome_idx_272 = nearest_palette_index(&pal, Rgb::new(20, 20, 19));
        let lut270 = build_blend_lut270(&pal);
        // Missing-backdrop placeholder gray (see `stage_fill`): nearest
        // realized entry to the 005-VM-measured fill (113,111,111).
        let missing_fill_idx = nearest_palette_index(&pal, Rgb::new(113, 111, 111));
        let backdrop = load_theater_backdrop(lib);
        Player {
            lib,
            pal,
            font: None,
            caption_color,
            black_idx,
            chrome_idx_271,
            chrome_idx_272,
            lut270,
            viewport_rows: (0, 250),
            camera_rect: None,
            buffers: DoubleBuffer::new(STAGE_W, STAGE_H, black_idx),
            layers: SceneLayers::new(STAGE_W, STAGE_H, 255),
            spots: None,
            bg_id: None,
            bg_override: false,
            fg_overlay: None,
            fg_scene_pos: None,
            bg: None,
            missing_fill_idx,
            stage_fill: None,
            backdrop,
            actors: Vec::new(),
            caption: None,
            tick: 0,
            mix: Vec::new(),
            events: Vec::new(),
            pending_state_ops: Vec::new(),
            opening_staged: false,
            compositor: CompositorState::default(),
        }
    }

    /// Event log shared with play_hhi (renders `events` for the trace
    /// JSONL): every dispatched op appends with its tick.
    pub fn log(&mut self, msg: &str) {
        self.events.push((self.tick, msg.to_string()));
    }

    /// Im08 id for `{body}{pose}{frame}` = body×1000 + pose×100 + frame,
    /// present only when the resource exists (slice 33a grammar; frames
    /// 51-99 are the pre-mirrored twins of 01-49).
    fn sprite_id(lib: &ResourceLibrary, body: u32, pose: i32, frame: u32) -> Option<i16> {
        let pose = pose.clamp(0, 9) as u32;
        let frame = frame.clamp(1, 99) as u32;
        let id = body * 1000 + pose * 100 + frame;
        if lib.resource(b"Im08", id as i16).is_some() {
            Some(id as i16)
        } else {
            None
        }
    }

    /// Schedule a state op to fire at `fire_tick` (SLICE 33e): the golden
    /// walk computes the tick as the caption-page boundary measured for
    /// this op (play_hhi `measured_fire_page`); the drain in `step()`
    /// applies it once, mirroring the engine's armed-slot fire-once.
    pub fn schedule_state_op(&mut self, fire_tick: u64, kind: StateOpKind, char_id: i32, payload: i32) {
        self.pending_state_ops.push(PendingStateOp { fire_tick, kind, char_id, payload });
        self.log(&format!("state_op_arm {:?} {char_id} payload {payload} @ tick {fire_tick}", kind));
    }

    /// Apply one drained state op (33e-RE fire method seg52:0x16bb): the
    /// payload goes through the per-roster pose-list map; op-2 additionally
    /// records the mood. An unmapped payload changes nothing (the observed
    /// lists are the five measured pairs; see `pose_list_family`).
    fn fire_state_op(&mut self, op: PendingStateOp) {
        let fam = self
            .actors
            .iter()
            .find(|a| a.char_id == op.char_id)
            .and_then(|a| pose_list_family(a.body, op.payload));
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == op.char_id) {
            match op.kind {
                StateOpKind::Mood => {
                    a.mood = op.payload;
                }
                StateOpKind::Facing => {}
            }
            if let Some(f) = fam {
                a.talk_family = Some(f);
                // wave-20 frame law: the commit pins the measured unmirrored
                // frame for (body, family) on the jjfood table — family-1
                // commits included (golden 7140/8104 ride op-driven family-1
                // spans); unmapped bodies/pairs and every base-path draw
                // keep the 2/52 law byte-identically. Mirror draws +50 via
                // the 51-99 twin law in select_actor_art.
                a.op_frame = op_commit_frame(a.body, f);
            }
        }
        self.log(&format!(
            "state_op_fire {:?} {} payload {} -> talk_family {:?}",
            op.kind, op.char_id, op.payload, fam
        ));
    }

    /// Advance the deterministic 30 Hz heartbeat by one tick.
    /// Order: pending state-op drain → mixdown pad.
    pub fn step(&mut self) {
        self.tick += 1;
        let tick = self.tick;

        // 1. Seg 1120 is the far-heap manager (hwh-host::heap), not a timer queue — no per-tick heartbeat (33r).

        // 2. Behavioral state ops: drain everything due at or before this
        // tick (33e armed-slot fire-once at the measured page boundary).
        let mut due: Vec<PendingStateOp> = Vec::new();
        self.pending_state_ops.retain(|p| {
            if p.fire_tick <= tick {
                due.push(*p);
                false
            } else {
                true
            }
        });
        for op in due {
            self.fire_state_op(op);
        }

        // 3. Pad the mixdown to the current tick's sample position.
        let target = self.tick as usize * SAMPLES_PER_TICK;
        if self.mix.len() < target {
            self.mix.resize(target, 0);
        }
    }

    /// Extend the mix with a decoded `snd ` clip at the current position.
    pub fn play_snd(&mut self, id: i16) {
        let Some(pcm) = self.lib.snd(id) else {
            self.log(&format!("sound {id} MISSING"));
            return;
        };
        let target = self.tick as usize * SAMPLES_PER_TICK;
        if self.mix.len() < target {
            self.mix.resize(target, 0);
        }
        // snd resources are big-endian 16-bit; snd::decode already byte-swapped
        // to LE pairs — reinterpret.
        let n = pcm.samples.len() / 2;
        for i in 0..n {
            let s = i16::from_le_bytes([pcm.samples[2 * i], pcm.samples[2 * i + 1]]);
            let pos = target + i;
            if pos < self.mix.len() {
                // saturating add (no clip stacking distortion)
                self.mix[pos] = self.mix[pos].saturating_add(s);
            } else {
                self.mix.push(s);
            }
        }
        self.log(&format!("sound_play {id}"));
        // Stage-backdrop law (hwh_logic::shot module docs): a scene
        // ambience sound (SCNE band, id = 1500+scene) switches the
        // backdrop to the scene's Im08 family (FUN_10f0_04c1,
        // main16_raw.c:18492). Plain sfx (<1500) never touches the stage.
        if let Some(scene_id) = hwh_logic::shot::scene_sound_scene(i32::from(id)) {
            if self.bg_id.is_some() && self.bg_override {
                self.log(&format!("scene sound {id} (bg override active)"));
                return;
            }
            let base = hwh_logic::shot::scne_bg_family(scene_id) as i16;
            if self.lib.resource(b"Im08", base).is_some() {
                self.set_bg_id(base);
                self.log(&format!("bg Im08 {base} (scene sound {id})"));
            } else {
                self.log(&format!("scene sound {id}: no Im08 family {base}"));
            }
        }
    }

    /// Set the scene background by Im08 id, refresh the spot registry and
    /// the fg overlay candidate (family+1).
    ///
    /// Wave-5 variant sweep (all 51 SCENES families, byte-proven via
    /// `scne_decode.py --dump`): +0 is the only play backdrop; +1 is a
    /// bottom-anchored fg overlay (441 is a full-frame second framing);
    /// +2/+3 are picker thumbnails. VM close-up discrimination shows the
    /// stage matches the +0 backdrop at scale 1.0 offset (0,0) in every
    /// demo window — no variant or zoom selection exists in playback.
    pub fn set_bg_id(&mut self, id: i16) {
        self.bg_id = Some(id);
        // A successful stage-set disarms the missing-backdrop placeholder
        // (the fill only shows while the backdrop failed to load).
        self.stage_fill = None;
        self.bg = self.lib.im08(b"Im08", id);
        // LoadSpotList: the background's spt# resource drives the spot registry.
        self.spots = self.lib.spots(id);
        // Foreground overlay = family+1 (601 for classroom 600) when present.
        // Its draw position = fg.anchor − bg.anchor (see fg_scene_pos doc).
        let fg = id + 1;
        self.fg_overlay = if self.lib.resource(b"Im08", fg).is_some() {
            Some(fg)
        } else {
            None
        };
        self.fg_scene_pos = match (&self.bg, self.fg_overlay) {
            (Some(bg), Some(_)) => self
                .lib
                .resource(b"Im08", fg)
                .and_then(|d| hwh_assets::im08::decode(d))
                .map(|spr| (spr.anchor_x - bg.anchor_x, spr.anchor_y - bg.anchor_y)),
            _ => None,
        };
    }

    /// FindSpot_1: look up a spot by name on the current background.
    pub fn find_spot(&self, name: &str) -> Option<&hwh_assets::Spot> {
        self.spots.as_ref()?.find(name)
    }

    /// Stage-port bottom chrome (see `paint_chrome_band`): applied after the
    /// layer flatten, before promote — the pane chrome is the topmost draw
    /// and is scene-independent, so it runs unconditionally every render.
    fn paint_stage_chrome(&mut self) {
        paint_chrome_band(
            &mut self.buffers.dressed,
            &self.lut270,
            self.chrome_idx_271,
            self.chrome_idx_272,
        );
    }

    /// Render the current state: dress the three layers (background →
    /// actors by z → caption), flatten onto gDressed, promote to gFinal —
    /// the original's two-surface flow with per-layer offscreen buffers
    /// (tickets 010/011).
    pub fn render(&mut self) {
        // gDressed starts as the stage background (black); the transparent
        // layers above it. Each layer starts fully transparent (index 255
        // = skip in blit).
        self.buffers.dressed.fill(self.black_idx);
        // Missing-backdrop placeholder (see `stage_fill`): the engine's
        // port shows the flat fill when the stage-set's backdrop failed
        // to load. Port rect only; actors composite over it and the
        // chrome band repaints rows 270-272 after the flatten.
        if let Some(fill) = self.stage_fill {
            let (x0, y0, x1, y1) = SCENE_CLIP;
            let stride = self.buffers.dressed.width as usize;
            for y in y0..y1 {
                self.buffers.dressed.pixels
                    [y as usize * stride + x0 as usize..y as usize * stride + x1 as usize]
                    .fill(fill);
            }
        }
        // Theater backdrop (run 20261011-1630, decode readout 001 §2/§4):
        // the engine's SetImage slot paints Im08 961+962 into the
        // below-port well EVERY frame, under the port layers and captions
        // (the recomposite order). Slot law: the sprite's header anchor IS
        // the canvas top-left of its bitmap — 961 → rows 273-344, 962 →
        // rows 344-460 with the canvas clip (0,0,640,455) clamping the
        // last 6 rows. `blit_masked`'s dest is where the sprite's own
        // anchor point lands, so dest = slot top-left + anchor. Index 255
        // stays transparent → the black fill shows through, matching the
        // original's black canvas in the sprite holes.
        for spr in &self.backdrop {
            let top_left = (spr.anchor_x as i32, spr.anchor_y as i32);
            self.buffers.dressed.blit_masked(
                spr,
                (top_left.0 + spr.anchor_x as i32, top_left.1 + spr.anchor_y as i32),
                spr.width,
                spr.height,
                (0, 0, STAGE_W as i32, STAGE_H as i32),
            );
        }
        self.layers.background.buffer.fill(255);
        self.layers.actor.buffer.fill(255);
        self.layers.text.buffer.fill(255);
        let scene_at = SCENE_AT;

        if let Some(bg) = &self.bg {
            // Camera: crop the camera_rect when set (the original's zoomed
            // framing), else the full-width viewport_rows band.
            let cropped = if let Some((cx0, cy0, cx1, cy1)) = self.camera_rect {
                let cx0 = (cx0 as usize).min(bg.width as usize - 1);
                let cx1 = (cx1 as usize).clamp(cx0 + 1, bg.width as usize);
                let cy0 = (cy0 as usize).min(bg.height as usize - 1);
                let cy1 = (cy1 as usize).clamp(cy0 + 1, bg.height as usize);
                let cw = cx1 - cx0;
                let mut px = Vec::with_capacity(cw * (cy1 - cy0));
                for y in cy0..cy1 {
                    let start = y * bg.width as usize + cx0;
                    px.extend_from_slice(&bg.pixels[start..start + cw]);
                }
                Frame { width: cw as u32, height: (cy1 - cy0) as u32, pixels: px }
            } else {
                let (y0, y1) = self.viewport_rows;
                let y0 = (y0 as usize).min(bg.height as usize);
                let y1 = (y1 as usize).clamp(y0 + 1, bg.height as usize);
                Frame {
                    width: bg.width,
                    height: (y1 - y0) as u32,
                    pixels: bg.pixels[y0 * bg.width as usize..y1 * bg.width as usize].to_vec(),
                }
            };
            // Port-geometry law (readout 001 §3; x-law RE-LANDED
            // 2026-10-13 corpus-resid3): the pane content area is 249
            // visible rows (21..269) — the engine draws the scene bg
            // 1:1 tall (250 rows; bg row 249 falls under the chrome
            // band that paint_stage_chrome lays over rows 270-272), NOT
            // stretched to the full 252-row port rect. X IS 1:1 TOO:
            // the port interior is the 500 bg columns at canvas x=70
            // (frame cols 69/570 stay chrome). The prior 500→502 fill
            // at x=69 (wave-9-era "x-fill 500→502 stays") put bg col 0
            // on frame col 69 and lagged 1 source col from canvas col
            // 321 rightward — floor((c−69)·500/502) == c−70 only while
            // the 500/502 lag stays under 1 col, then our bg sat +1px
            // right of the VM on every right-half feature. VM evidence
            // (corpus-resid3): subpixel column registration philned
            // t2510 + 11 statics / jjfood 4 statics — Δ0 left half,
            // Δ+1.00 right half, boundary col 321 exact; port-frame
            // landmarks 385/886 → canvas 69/570 (identity); camera
            // mapping and actor law B unaffected (independent draws).
            // CEO ruling 2026-10-13: LAND + re-freeze all five
            // baselines on the law-backed improvement.
            self.layers.background.buffer.blit_frame(&cropped, (70, 21), 500, 250);
            let _ = self.layers.background.dirty.add(
                0,
                Rect {
                    x: 70,
                    y: 21,
                    w: 500,
                    h: 252,
                },
            );
        }
        // Actors: recomp-side painter order (stable ascending by shot z;
        // the engine itself draws in 0x5648 ring insertion order — no
        // z-sort exists in the binary). NO SCALING, ever: the original
        // blit is pure translation — dest dims = sprite dims
        // (FUN_10f0_3e52, hh16_raw.c:33546-33571) and no StretchBlt exists
        // anywhere in the recovered draw path. User-verified against the
        // original software: actors are never resized; they move in 2D only.
        //
        // Camera transform: actors live in SCENE coordinates; when the
        // camera rect is set, map scene → viewport (POSITION only — the
        // engine has no actor scaling):
        //   stage_x = SCENE_AT.x + (x - cam.x0) * 502 / cam.w
        //   stage_y = SCENE_AT.y + (y - cam.y0) * 252 / cam.h
        // The sprite itself NEVER scales — engine law: dest dims = sprite
        // dims (FUN_10f0_3e52, pure translation) — so scale stays 1.0; the
        // 502/cam.w ratio moves the mapped point only.
        let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
            (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
        });
        // SLICE 33c sprite selection: select_actor_art (above) — the
        // instrument-derived art rule, replacing the 33a probe knobs
        // (HWH_ACT_FR / HWH_ACT_SHOTPOSE, deleted).
        let mut order: Vec<usize> = (0..self.actors.len()).collect();
        order.sort_by_key(|i| self.actors[*i].z); // recomp-side painter model (stable ascending); the engine has NO z-sort — its draw order is the 0x5648 ring insertion order (hh16_raw.c:6820-6906)
        for (i, &ai) in order.iter().enumerate() {
            let debug_actors = std::env::var("HWH_DEBUG_ACTORS").is_ok();
            let (sel, acx, acy, char_id, body, idle_overlay) = {
                let a = &mut self.actors[ai];
                if !a.visible {
                    continue;
                }
                let sel = select_actor_art(self.lib, a);
                if sel.is_none() && debug_actors {
                    eprintln!("tick {}: actor {} body {}: no idle sprite", self.tick, a.char_id, a.body);
                }
                let idle_overlay = a.body == 4
                    && body4_idle_overlay_active(a.speaking, a.mood, a.pose);
                (sel, a.x, a.y, a.char_id, a.body, idle_overlay)
            };
            let Some((id, head_id)) = sel else { continue };
            if debug_actors && self.tick % 30 == 0 {
                eprintln!("tick {}: draw actor {} body {} art {} head {:?} at scene ({},{})", self.tick, char_id, body, id, head_id, acx, acy);
            }
            let Some(data) = self.lib.resource(b"Im08", id as i16) else { continue };
            let Some(spr) = hwh_assets::im08::decode(data) else { continue };
            // Masked draw (FUN_10f0_3e52): anchor = feet point; the anchor
            // is in scene coords, transformed by the camera when active.
            let k = ACTOR_K;
            let (ax, ay, scale) = match cam {
                Some((cx0, cy0, cw, ch)) => {
                    // Actor coords are SCENE coords (the PlaceAt chain
                    // FUN_10e8_11aa → FUN_1040_09ac → FUN_10a0_1884 passes
                    // x/y to the sprite layer untransformed — op fields =
                    // engine world = scene space, x from left, y from
                    // bottom). Map through the camera like the fg overlay:
                    //   stage = SCENE_AT + (scene - cam) * 502|252 / cam.w|h
                    // The mapped scene point is the PLACEMENT-law point
                    // record + K (law B below) — K rides the record
                    // through the same transform as in the None arm, it
                    // is not dropped when the camera is active. The
                    // sprite itself NEVER scales (see the block comment
                    // above — dest dims = sprite dims in FUN_10f0_3e52);
                    // scale stays 1.0.
                    let (px, py) = (acx + k.0, acy + k.1);
                    let sx = scene_at.0 as f32 + (px as f32 - cx0) * 502.0 / cw;
                    let scene_top = 250.0 - py as f32; // scene y from top
                    let sy = scene_at.1 as f32 + (scene_top - cy0) * 252.0 / ch;
                    (sx.round() as i32, sy.round() as i32, 1.0)
                }
                // SLICE 33f PLACEMENT LAW — SUPERSEDED by 33g (verbatim
                // anchor; K re-swept to (59,14) by 33j on v2). History: 33f
                // read the chain below as an anchor-CANCEL law and pinned K
                // to the sweep residual K=(−9,−5), later swept to K=(56,29),
                // then (59,29); 33g showed the engine consumes the anchor
                // VERBATIM (34.97 vs the 33f-era 35.06 — see law B below).
                // The asm chain itself remains true, every
                // link read from raw NE asm (ne3.py, fixup-resolved;
                // HH16.EXE seg 10f0/10c8):
                //   * loader FUN_10f0_1ca9 @1e6f: raw-anchor mode copies the
                //     header dword @+0 to cache[0x14..0x17] (cache[0x14]=w@+0,
                //     cache[0x16]=w@+2; zero/zero keeps the previous sprite's
                //     cache words); centered mode (flag 0x53&2, @1e3d) writes
                //     -w@+4/2 / -w@+6/2 instead. cache[0x0c]=w@+4, [0x10]=w@+6.
                //   * header fixup 10c8:164c: pure byteswap of the four BE
                //     words @+0/+2/+4/+6 — no reorder.
                //   * dest builder FUN_10f0_3e52: field@rect+0 = thing.x +
                //     cache[0x14], field@rect+2 = thing.y + cache[0x16];
                //     extents = cache[0xc]/[0x10] (or subrect 0x18/0x1a).
                //   * QD-Point y-first pairing (FUN_1110_0beb:
                //     rec+2=x=token+0x3b, rec+0=y; QD rect field order
                //     {top,left,bottom,right}): the NET ΔX=word@+2,
                //     ΔY=word@+0 — record memory = {y@+0, x@+2}.
                // blit_masked subtracts each sprite's own anchor internally,
                // so (ax,ay) below = record + K; the base blit and the head
                // overlay each re-add their OWN anchor (bx/by + head block),
                // which is exactly the per-sprite law (law B comment below).
                None => (acx + k.0, acy + k.1, 1.0)
            };
            let dw = ((spr.width as f32) * scale).round() as u32;
            let dh = ((spr.height as f32) * scale).round() as u32;
            // Placement law B (slice 33g, landed): the engine blit
            // (FUN_10f0_3e52) consumes the sprite anchor VERBATIM —
            // dest = viewobj_xy + cache[0x14]/[0x16] — so the net
            // top-left = record + K + per-sprite anchor. blit_masked
            // subtracts the anchor once internally, hence the 2*anchor
            // point; the head overlay below already follows the same
            // law (passes 2*head.anchor). Frozen goldendiff (v1-procedure):
            // 36.74 (anchor-cancel) → 35.06 MAE; v2 re-baseline 12.90.
            let (bx, by) = (ax + 2 * spr.anchor_x as i32, ay + 2 * spr.anchor_y as i32);
            self.layers.actor.buffer.blit_masked(&spr, (bx, by), dw.max(1), dh.max(1), SCENE_CLIP);
            // Head overlay (verdict d, Stella only): follows the same
            // per-sprite placement law as the base — net top-left =
            // record + K + head's OWN anchor (ax/ay below are record +
            // K, so pass ax + 2*head.anchor to cancel blit_masked's
            // internal subtraction at head.anchor). It coincides with
            // the base bitmap's top-left exactly when head.anchor ==
            // base.anchor — NOT generally. Measured on ACTORS4.RF
            // (/tmp/s37_anchor_table.json): 20154 (175,62) == 20152
            // (175,62) exactly, but 20104 (183,62) sits +6px right of
            // base 20102 (177,62) and 20354 (189,61) +9px right of base
            // 20352 (180,61); ΔY = 0 in all three pairs. So only the
            // 20152/20154 pair lands exactly on the base — the others
            // are offset by their anchor delta, per this law.
            if let Some(hid) = head_id {
                if let Some(hdata) = self.lib.resource(b"Im08", hid) {
                    if let Some(head) = hwh_assets::im08::decode(hdata) {
                        self.layers.actor.buffer.blit_masked(
                            &head,
                            (ax + 2 * head.anchor_x as i32, ay + 2 * head.anchor_y as i32),
                            head.width.max(1),
                            head.height.max(1),
                            SCENE_CLIP,
                        );
                    }
                }
            }
            // Phil (body 4) idle-state face overlay — CelBlink wave 18.
            // Measured on golden f00055 (tick 680, canvas coords): the VM
            // draws the red glasses/eyes piece 4119 with its top-left at
            // (222,114) and the snout piece 4130 at (198,132), both as
            // RGB-MAE locks (22.97 / 20.0) that no record+K+anchor law
            // produces — element TLs are independent of the base record
            // (mouth record+K would land (253,161), 55px off). Expressed
            // relative to the base sprite's net top-left (record+K+base
            // anchor = (184,113) here): eyes +(38,+1), snout +(14,+19).
            // Guard keeps every other body/state byte-identical.
            if idle_overlay {
                let base_tl = (ax + spr.anchor_x as i32, ay + spr.anchor_y as i32);
                for (pid, (ox, oy)) in body4_idle_overlay_pieces() {
                    if let Some(pdata) = self.lib.resource(b"Im08", pid) {
                        if let Some(p) = hwh_assets::im08::decode(pdata) {
                            // blit_masked subtracts p.anchor internally, so
                            // pass TL + anchor to land the piece at TL.
                            self.layers.actor.buffer.blit_masked(
                                &p,
                                (
                                    base_tl.0 + ox + p.anchor_x as i32,
                                    base_tl.1 + oy + p.anchor_y as i32,
                                ),
                                p.width.max(1),
                                p.height.max(1),
                                SCENE_CLIP,
                            );
                        }
                    }
                }
            }
            // Dirty rect = the sprite's stage footprint (top-left (bx,by)
            // — slice 29e: the blit writes top-left now; no consumer of
            // dirty rects exists yet, so this is bookkeeping-only).
            let dx = bx.max(0);
            let dy = by.max(0);
            let _ = self.layers.actor.dirty.add(
                1000 + i as i32,
                Rect {
                    x: dx as u32,
                    y: dy as u32,
                    w: dw,
                    h: dh,
                },
            );
        }
        // Foreground overlay (family+1, e.g. 601 front desk): draws OVER the
        // actors, so it lives on its own pass AFTER the actor loop — but it
        // belongs to the SCENE, so its anchor is transformed by the camera
        // and its pixels scale with the same ratio.
        if let Some(fg_id) = self.fg_overlay {
            // HWH_FG_OFF=1 (slice 32c probe): skip the overlay entirely.
            if std::env::var("HWH_FG_OFF").is_err() {
                if let Some(data) = self.lib.resource(b"Im08", fg_id) {
                    if let Some(spr) = hwh_assets::im08::decode(data) {
                        let cam = self.camera_rect.map(|(cx0, cy0, cx1, cy1)| {
                            (cx0 as f32, cy0 as f32, (cx1 - cx0) as f32, (cy1 - cy0) as f32)
                        });
                        let (ax, ay, scale) = match cam {
                            Some((cx0, cy0, cw, ch)) => {
                                let sx = scene_at.0 as f32
                                    + (spr.anchor_x as f32 - cx0) * 502.0 / cw;
                                let sy = scene_at.1 as f32
                                    + (spr.anchor_y as f32 - cy0) * 252.0 / ch;
                                (sx.round() as i32, sy.round() as i32, 502.0 / cw)
                            }
                            // 1:1 like the actors (slice 13c: no camera exists;
                            // scene coords map straight into the viewport).
                            // Default = bg-relative gworld position (slice 32c,
                            // MAE 36.17 vs 40.74 anchor-as-position / 37.04 off).
                            None => match self.fg_scene_pos {
                                Some((px, py)) => (
                                    scene_at.0 + px as i32,
                                    scene_at.1 + py as i32,
                                    1.0,
                                ),
                                None => (
                                    scene_at.0 + spr.anchor_x as i32,
                                    scene_at.1 + spr.anchor_y as i32,
                                    1.0,
                                ),
                            },
                        };
                        let dw = ((spr.width as f32) * scale).round() as u32;
                        let dh = ((spr.height as f32) * scale).round() as u32;
                        // blit_masked's `anchor` arg is the registration point;
                        // the fg's Im08 anchor IS its top-left marker, but the
                        // blit subtracts (anchor_x, anchor_y) internally — so
                        // pass the transformed anchor plus the sprite anchor to
                        // land the bitmap exactly at the transformed position.
                        self.layers.actor.buffer.blit_masked(
                            &spr,
                            (ax + spr.anchor_x as i32, ay + spr.anchor_y as i32),
                            dw.max(1),
                            dh.max(1),
                            SCENE_CLIP,
                        );
                    }
                }
            }
        }
        if let Some(cap) = &self.caption {
            if let Some(font) = &self.font {
                // 33d pagination: the page whose golden tick span contains
                // the CURRENT tick (a gap between pages draws nothing; the
                // fallback page's end = u64::MAX displays until speak_stop).
                if let Some(text) = cap.page_at(self.tick) {
                    // DECODED (slice 25, measured on the recording): captions
                    // are SINGLE CENTERED LINES — every caption's center sits
                    // at stage x=320 for its whole duration (widths 415-817
                    // video px, all one line; no marquee — the earlier
                    // 'scrolling' observation was caption-switch artifacts).
                    // Wrap only as an overflow guard past the stage margins.
                    let max_w = STAGE_W as i32 - 48;
                    let mut lines: Vec<String> = Vec::new();
                    let mut cur = String::new();
                    for word in text.split_whitespace() {
                        let word_w = font.text_width(word);
                        let space_w = font.text_width(" ");
                        if !cur.is_empty() && font.text_width(&cur) + space_w + word_w > max_w {
                            lines.push(std::mem::take(&mut cur));
                        }
                        if !cur.is_empty() {
                            cur.push(' ');
                        }
                        cur.push_str(word);
                    }
                    if !cur.is_empty() {
                        lines.push(cur);
                    }
                    // Slice 33j LANDED (AMENDMENT 2): y0=311 puts the 10px
                    // font's caps ink at 314..326.5 — the s38 caption
                    // oracle band (caps 10 / desc 3, band 15 ⇒ y0≈311).
                    // v2 sweep 290..314 trough (12.90 @1689); the 33b
                    // y0=290 was fit on the v1 metric's aspect-stretched
                    // crop.
                    let y0: i32 = 311;
                    for (i, line) in lines.iter().enumerate() {
                        let w = font.text_width(line);
                        let x = (STAGE_W as i32 - w) / 2;
                        font.draw_text(&mut self.layers.text.buffer, x, y0 + i as i32 * 20, line, self.caption_color, 128);
                        let _ = self.layers.text.dirty.add(
                            2000 + i as i32,
                            Rect { x: x.max(0) as u32, y: (y0 + i as i32 * 20) as u32, w: w.max(0) as u32, h: 20 },
                        );
                    }
                }
            }
        }
        // Flatten layers onto gDressed (background → actor → text), paint
        // the pane's own bottom chrome band over the composite (readout
        // 001 §3), then promote to gFinal.
        self.layers.flatten_into(&mut self.buffers.dressed);
        self.paint_stage_chrome();
        self.buffers.promote();
    }

    /// Write the mixdown as a canonical 22 kHz mono s16 WAV.
    pub fn write_wav(&self, path: &std::path::Path) -> std::io::Result<()> {
        use std::io::Write;
        let data = &self.mix;
        let byte_len = (data.len() * 2) as u32;
        let mut f = std::fs::File::create(path)?;
        f.write_all(b"RIFF")?;
        f.write_all(&(36 + byte_len).to_le_bytes())?;
        f.write_all(b"WAVEfmt ")?;
        f.write_all(&16u32.to_le_bytes())?;
        f.write_all(&1u16.to_le_bytes())?; // PCM
        f.write_all(&1u16.to_le_bytes())?; // mono
        f.write_all(&22050u32.to_le_bytes())?;
        f.write_all(&44100u32.to_le_bytes())?; // byte rate
        f.write_all(&2u16.to_le_bytes())?; // block align
        f.write_all(&16u16.to_le_bytes())?;
        f.write_all(b"data")?;
        f.write_all(&byte_len.to_le_bytes())?;
        for s in data {
            f.write_all(&s.to_le_bytes())?;
        }
        Ok(())
    }

    /// Golden-paginated caption (TICKET-33d): a bound para's timed segment
    /// sequence. `pages` carry ABSOLUTE golden ticks; the first page's start
    /// is the para's speak onset and the last page's end is its stop — i.e.
    /// the per-actor speak state set here spans exactly first-segment start
    /// → last-segment end, which is what `select_actor_art` keys on.
    pub fn speak_pages(&mut self, char_id: i32, pages: &[CaptionPage]) {
        self.log(&format!(
            "speak_pages {char_id} {} page(s) [{:?}..{:?}]",
            pages.len(),
            pages.first().map(|p| p.start_tick),
            pages.last().map(|p| p.end_tick)
        ));
        self.caption = Some(Caption {
            char_id,
            pages: pages.to_vec(),
        });
        self.set_speak_state(char_id);
    }

    /// Apply a compositor kind — FUN_1188_0e6e (main16_raw.c:33733-33770),
    /// verbatim order:
    ///   1. FUN_1178_1d80(rec, kind): prev(+0x16) ← kind(+0x14);
    ///      kind(+0x14) ← kind (33564-33577; unconditional — the shift
    ///      runs even when the kind repeats).
    ///   2. FUN_1190_03fc() — END-batch tick API (33740).
    ///   3. Six show painters (33741-33752) then six hide painters
    ///      (33753-33764), each (slot_lo, slot_hi, kind). Recomp-visible
    ///      arms: 1078 face (kind 2 hides the talk overlay, +0x3e=0, via
    ///      0758/08e1; any other kind shows it, +0x3e=1, via 0698/08b1),
    ///      1018 text (kind 3 shows the lobby hint via 1c8c/2790), 11a8
    ///      slot (kind 3 runs the 085d teardown via 0c60). The recomp has
    ///      no narrator-face object and no lobby state, so those arms are
    ///      carried by the already-landed per-token law instead:
    ///      `set_speak_state`/`speak_stop` own the 0563 mirror window and
    ///      the caption band stays tick-gated by `Caption::page_at`
    ///      (rendered from the speech record's text, the engine's
    ///      FUN_1018_1eb6 path — NOT the 2790 hint arm).
    ///   4. prev(+0x16) == 1 → FUN_1148_3502(rec+8) — the narrator-erase
    ///      leg (33765-33767; erases the narrator token's text). The
    ///      recomp caption is replaced wholesale at each speak op, so
    ///      this leg is logged only.
    ///   5. FUN_1138_1f09(rec+8) — unconditional (33768); logged only.
    ///
    /// Caller law: the engine fires the applier at 8 sites (see
    /// `CompositorKind`); the one this port reaches from playback ops is
    /// 11a8:0bf6 — the speech-start method, whose 0563 mirror leg is
    /// `set_speak_state`'s actor loop, so the applier runs AFTER it
    /// (`set_speak_state` ends with this call). Play-open (1098:0946
    /// kind 1, 15472) and the seg-10e0 theater handlers (kinds 1/2/3)
    /// have no recomp entry points yet — `apply_compositor_kind` is the
    /// public hook they will route through.
    pub fn apply_compositor_kind(&mut self, kind: CompositorKind) {
        // FUN_1178_1d80 (33564-33577): the +0x16/+0x14 shift, always.
        self.compositor.prev_kind = self.compositor.kind;
        self.compositor.kind = Some(kind);
        // 1190_03fc (33740) + the 12 painter calls (33741-33764) have no
        // recomp-side slot objects; the observable arms are carried by the
        // paths documented above.
        self.log(&format!("compositor_apply {kind:?} prev {:?}", self.compositor.prev_kind));
        // prev == 1 → FUN_1148_3502 narrator erase (33765-33767).
        if self.compositor.prev_kind == Some(CompositorKind::Narrator) {
            self.log("compositor_narrator_erase (FUN_1148_3502, 33765-33767)");
        }
        // FUN_1138_1f09 — unconditional (33768).
        self.log("compositor_refresh (FUN_1138_1f09, 33768)");
    }

    /// Per-actor speak state (slices 33c/33e): the art timeline keys on
    /// "this actor's own speech" — the mirror rule and the op-driven talk
    /// family. Mirrors the caption lifecycle: set on the speak op's
    /// charId, cleared when the caption clears (speak_stop) or when the
    /// NEXT speak op fires.
    ///
    /// SLICE 33e: each new speak span also RESETS every actor's
    /// talk_family — the engine's scene-wide pose state is per-para (the
    /// fired op effect does not survive into the next para: golden reverts
    /// Gary's pointing 16352 to 16252 exactly when Susan's para starts at
    /// 1123).
    ///
    /// MIRROR LAW (2026-10-12): `speaking` IS the FUN_1060_0563 facing
    /// window. Flip-to-mirrored happens HERE, at the own speech start —
    /// FUN_1170_1b03: getter FUN_1060_05f0(token+0x14)==0 → 0563(token,1)
    /// (main16_raw.c:33040; Stella's 02→52 at ~1537, the op-7 focus
    /// analog, before any pose op). The flip-BACK lands in speak_stop
    /// (33045 param_4≠0 → 0563(token,0); teardown 11a8_085d 35953).
    /// `has_spoken` stays a never-reset latch feeding only the
    /// post-speech family fallback (shot_pose).
    fn set_speak_state(&mut self, char_id: i32) {
        for a in &mut self.actors {
            let mine = a.char_id == char_id;
            a.speaking = mine; // 0563(+0x14, 1) for the speaker — mirror window opens (1b03 33040)
            a.talk_family = None;
            a.op_frame = None; // wave-20: the frame pin rides the family reset
            if mine {
                a.first_para = !a.has_spoken;
                a.has_spoken = true;
            }
        }
        // The compositor kind fires here, in engine order: the speech-start
        // method runs the 0563 mirror set (11a8:0b95 = this loop's
        // `speaking` leg) before the applier (11a8:0bf6, kind 2).
        self.apply_compositor_kind(CompositorKind::CharacterSpeech);
    }
}

impl<'a> hwh_logic::dispatch::HostDispatch for Player<'a> {
    fn pose(&mut self, char_id: i32, pose: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.pose = pose;
        }
        self.log(&format!("pose {char_id} {pose}"));
    }
    fn mood(&mut self, char_id: i32, mood: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.mood = mood;
        }
        self.log(&format!("mood {char_id} {mood}"));
    }
    fn move_to(&mut self, char_id: i32, x: i32, y: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x = x;
            a.y = y;
            a.visible = true;
        }
        self.log(&format!("move {char_id} {x} {y}"));
    }
    fn face(&mut self, char_id: i32, facing: i32) {
        self.log(&format!("face {char_id} {facing}"));
    }
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.x += dx;
            a.y -= dy;
            a.visible = true;
        }
        self.log(&format!("animate {char_id} {dx} {dy} {mode}"));
    }
    fn visibility(&mut self, char_id: i32, state: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.visible = state != 0;
        }
        self.log(&format!("visibility {char_id} {state}"));
    }
    fn action(&mut self, char_id: i32, count: i32) {
        self.log(&format!("action {char_id} {count}"));
    }
    fn sound_play(&mut self, resource_id: i32) {
        self.play_snd(resource_id as i16);
    }
    fn sound_stop(&mut self, _resource_id: i32) {
        self.log("sound_stop");
    }
    fn sound_volume(&mut self, resource_id: i32, volume: i32) {
        self.log(&format!("sound_volume {resource_id} {volume}"));
    }
    fn shot(&mut self, fields: &[i32]) {
        let placed = hwh_logic::shot::shot_placements(fields);
        for (slot, x, y, pose, mood, z) in placed.iter().copied() {
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
                a.x = x;
                a.y = y;
                a.shot_pose = pose;
                a.mood = mood;
                a.pose = pose;
                a.z = z;
                a.visible = true;
                self.log(&format!("place slot {slot} at scene ({x},{y}) z={z}"));
            }
        }
        // THE SHOT RESTAGES THE STAGE. The record's placement list is
        // the COMPLETE onstage cast: every actor it does not list goes
        // offstage (engine validator: "No. positions does not match no.
        // onstage chartacters" [sic] / "More active characters than the
        // stage can handle.", MAIN16.DLL string pool; applier
        // FUN_1158_24f1 main16_raw.c:29506). VM-proven: demo bath tick
        // 1200 shows ONLY Lilly — before this port the tick-315 living
        // shot's Gary (z=7) stayed visible over her (z=4). Zero
        // placements (demo `<<18 68 0>>` at tick 3135) rests the whole
        // cast with the backdrop: the VM's black stage 3135..3227. The
        // later walk/move ops put actors back on (school shot 9 stages
        // Gary, Matt enters by explicit move, then explicit visibility-0
        // ops close the play) — no restage there to undo.
        let placed_slots: Vec<i32> = placed.iter().map(|p| p.0).collect();
        for a in self.actors.iter_mut() {
            if !placed_slots.contains(&a.char_id) {
                a.visible = false;
            }
        }
        // PER-INSTANCE FACING (the 1170:1c97 membership law, restage
        // form): the placement list IS the membership — listed actors
        // face right (0563 param 0 → the +0x10 idle twin), everyone else
        // re-takes the mirrored initial (1c97 false → +0xe). The play's
        // FIRST staging (the v110 pre-Speak shot; v100 uses op-8) only
        // sets the cast: in the decomp the play-open 0563(token, 1c97)
        // runs off the opening token's +0x54 list (main16_raw.c:33261),
        // which v110 plays have no source for — so their first shot
        // stages without a facing rewrite and the mirrored initial
        // stands.
        if self.opening_staged {
            for a in self.actors.iter_mut() {
                a.mirror_init = !placed_slots.contains(&a.char_id);
            }
        }
        self.opening_staged = true;
        // FIELD 0 IS THE SHOT'S SCENE KEY: the stage cuts to SCNE
        // feature+24 (Im08 family scene*10); a feature with no scene
        // (68 -> 92) CLEARS the stage — VM-proven, see
        // hwh_logic::shot module docs. The bg_override pin (--bg) rides
        // play_snd only; a shot cut to the pinned scene re-sets the same
        // backdrop, so pinned renders stay byte-identical. Wave 5: no
        // camera/case law — the SCNE body (name/long blocks, [A,X,A,Y]
        // trailer) has no reader in the recovered decomp; the close-up
        // look is actors + the family+1 overlay (scne_decode.py --dump).
        if let Some(id) = hwh_logic::shot::shot_feature_id(fields) {
            let scene = hwh_logic::shot::shot_scene(id);
            let scene = i16::try_from(scene).unwrap_or(i16::MAX);
            // The SCNE table is the scene inventory: a feature with no
            // SCNE (68 -> 92) clears the stage. MAIN.RF's Im08 9xx are
            // prop sprites — never test the backdrop family for scene
            // existence (that bug loaded a 25x35 prop as the backdrop).
            if self.lib.resource(b"SCNE", scene).is_some() {
                let base = hwh_logic::shot::scne_bg_family(i32::from(scene));
                let base = i16::try_from(base).unwrap_or(i16::MAX);
                self.set_bg_id(base);
                self.log(&format!(
                    "shot feature {id} ({} placed): bg Im08 {base}",
                    placed.len()
                ));
            } else {
                self.bg_id = None;
                self.bg = None;
                self.spots = None;
                self.fg_overlay = None;
                self.fg_scene_pos = None;
                // THE 68 TOKEN IS THE EXPLICIT CLEAR (black): feature 68
                // addresses SCNE 92, which never exists by design, and
                // the VM renders BLACK for it (demo 3135..3227; 005
                // ticks 1845/2430/3930 all at the metric floor). Any
                // OTHER feature whose SCNE record is absent from the RF
                // corpus is a LOAD FAILURE: the port shows the engine's
                // flat placeholder fill instead (see `stage_fill` — 005
                // feature 67 → absent SCNE 91: VM ticks 2781..3921 flat
                // (113,111,111) → realized palette 127).
                if id == 68 {
                    self.stage_fill = None;
                } else {
                    self.stage_fill = Some(self.missing_fill_idx);
                }
                self.log(&format!(
                    "shot feature {id} ({} placed): no SCNE {scene} — stage {}",
                    placed.len(),
                    if id == 68 { "cleared" } else { "filled (missing backdrop)" },
                ));
            }
        } else {
            self.log("shot <no fields>");
        }
    }
    fn opening_scene(&mut self, scene_key: i32) {
        // THE V100 OPENING TOKEN SETS THE STAGE. Field A IS the scene
        // key: it addresses the SCNE table DIRECTLY (no +24 — that law
        // is the op-18 feature field's). VM-proven 2026-10-13 over the
        // user corpus: philned A=11 → SCNE 11 'spaceship' → Im08 110
        // (NCC 0.66-0.82 across all 515 capture frames), jjfood A=17 →
        // SCNE 17 'cafeteria / at the food counter' → Im08 170 (NCC
        // 0.53-0.67 across all 443; the (A+24) candidates 350/410 score
        // ≈ 0 and the scene names match the play titles). One scene-set
        // per play: the corpus carries no other op-8, no op-18, and no
        // scene ambience sound (every op-5 id < 1500), and the VM shows
        // no backdrop change across the act loop and the op-14 fades —
        // the opening stage persists. Like shot(), the cut re-sets the
        // same backdrop under a --bg pin (pinned renders stay
        // byte-identical); there is no guard here.
        let scene = i16::try_from(scene_key).unwrap_or(i16::MAX);
        if self.lib.resource(b"SCNE", scene).is_some() {
            let base = hwh_logic::shot::scne_bg_family(i32::from(scene));
            let base = i16::try_from(base).unwrap_or(i16::MAX);
            self.set_bg_id(base);
            self.log(&format!("opening scene_key {scene_key}: bg Im08 {base}"));
        } else {
            // Mirror the shot's missing-SCNE handling (LOAD FAILURE →
            // the placeholder fill): no corpus key reaches this arm —
            // the v100 keys 11/17/19/26 all have SCNE records.
            self.bg_id = None;
            self.bg = None;
            self.spots = None;
            self.fg_overlay = None;
            self.fg_scene_pos = None;
            self.stage_fill = Some(self.missing_fill_idx);
            self.log(&format!(
                "opening scene_key {scene_key}: no SCNE {scene} — filled (missing backdrop)"
            ));
        }
    }
    fn title(&mut self, style: i32, text: &str) {
        self.log(&format!("title {style} {text:?}"));
    }
    fn opening_place(&mut self, slot: i32, x: i32, y: i32) {
        // The op-8 opening token's placement records: stage the listed
        // actor on-stage at (x,y) — the 1170:1c97 membership law's
        // on-stage start, applied through the same actor write the shot
        // placements use (no pose/mood/z fields on op-8 records; the
        // shot's full restage is NOT implied — the opening list is a
        // membership, not the complete onstage cast).
        self.opening_staged = true;
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
            a.x = x;
            a.y = y;
            a.visible = true;
            // The 1c97 membership boolean: in-list = facing-right initial
            // (play-open 0563(token, 1c97), main16_raw.c:33261; the
            // row-36 law "a cast-DB record in the opening token's
            // actor-ref list starts ON-stage, facing right").
            a.mirror_init = false;
        }
        self.log(&format!("place slot {slot} at scene ({x},{y}) (opening)"));
    }
    fn slot_state(&mut self, slot: i32, state: i32) {
        // wave-21 facing law (recomp/target/facing/REPORT.md §0): `<< 12
        // slot state >>` is an ABSOLUTE STAGE FACING — state 1 → face
        // RIGHT, state 2 → face LEFT. The latch is RECORDED here at
        // dispatch (`facing` + `facing_at`); it renders at the first
        // speech stop strictly after this tick (`speak_stop` promotes it
        // into `facing_applied`) — pinned by the three measured falsifiers
        // (op@1140 → applies in (1476,1551]; op@2685 → NOT by 2691;
        // Lucille op@2280 → applies by 2510 on Billie's stop). No
        // immediate art effect. The old talk-overlay reading
        // (`slot_talk`: 0698/0758 id swap, weasel f363→f364) is falsified
        // three ways (REPORT §5) — the weasel's "faces right→left" IS the
        // facing law, verbatim. Corpus states are {1,2} only.
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
            a.facing = Some(state == 1);
            a.facing_at = self.tick;
        }
        self.log(&format!("slot-state {slot} {state}"));
    }
    fn beat(&mut self, beat: i32) {
        self.log(&format!("beat {beat}"));
    }
    fn speak_start(&mut self, char_id: i32, text: &str) {
        self.log(&format!("speak_start {char_id} {text:?}"));
        self.caption = Some(Caption {
            char_id,
            pages: vec![CaptionPage {
                text: text.to_string(),
                start_tick: self.tick,
                end_tick: u64::MAX,
                flip_window: None,
            }],
        });
        self.set_speak_state(char_id);
    }
    /// Speech end — the FLIP-BACK law (2026-10-12): the speech poll chain
    /// FUN_1018_2150 → FUN_1170_18f9 → FUN_1170_1b03 un-mirrors the
    /// ended speaker when the end-flag is set (getter != 0 → 0563(token,0),
    /// main16_raw.c:33045), and the teardown FUN_11a8_085d resets
    /// 0563(+0x9a,0) (35953). Clearing `speaking` here closes the 0563
    /// facing window that select_actor_art keys on; `has_spoken` (family
    /// latch) survives — a different token field.
    ///
    /// COMPOSITOR (wave-4): deliberately no `apply_compositor_kind` here —
    /// the relocation table has NO applier firing at speech end. The
    /// engine's post-speech teardown legs (FUN_1018_2150 poll kind arms,
    /// FUN_11a8_085d 35953) act on the per-token mirror state this method
    /// already clears, and the seg-10e0 kind-2 site (10e0:0f33) fires only
    /// from theater handlers with no recomp entry point.
    fn speak_stop(&mut self, char_id: i32) {
        self.caption = None;
        // wave-21 facing law: a speech stop (ANY char's — the compositor
        // refresh path) renders every op-12 latch dispatched strictly
        // before this tick. Measured timing (FacingMeasure REPORT §2):
        // op@1140 applies at the 1515 stop, Lucille op@2280 at Billie's
        // 2490 stop, op@2685 not by 2691 (its own-tick stop precedes the
        // dispatch and must not promote it).
        let now = self.tick;
        for a in &mut self.actors {
            a.speaking = false; // 0563(+0x14, 0) flip-back for the ended speaker (1b03 33045 / 085d 35953)
            a.first_para = false;
            if a.facing_at < now {
                if let Some(right) = a.facing {
                    a.facing_applied = Some(right);
                }
            }
        }
        self.log(&format!("speak_stop {char_id}"));
    }
}

    // ---- CelBlink wave 18: body-4 (Phil) idle face overlay ----

    /// Overlay pieces for body 4 in the pristine idle state, as
    /// (Im08 id, offset from the base sprite's net top-left). Both TLs are
    /// RGB-MAE locks on golden f00055: 4119 (red glasses/eyes) 22.97,
    /// 4130 (snout) 20.0 — element TLs independent of record+K+anchor.
    fn body4_idle_overlay_pieces() -> [(i16, (i32, i32)); 2] {
        [(4119, (38, 1)), (4130, (14, 19))]
    }

    /// Pristine-idle predicate: no own speech, neutral mood, initial pose
    /// family (pose inits to 1 — the 4102 idle family — not 0). The old
    /// `!slot_talk` term is GONE with the falsified op-12 talk reading
    /// (wave-21 facing law): byte-identical on v110 (zero op-12 records);
    /// on v100 the falsified suppression term is removed (covered by the
    /// philned gate 6.5518→6.1700).
    fn body4_idle_overlay_active(speaking: bool, mood: i32, pose: i32) -> bool {
        !speaking && mood == 0 && pose == 1
    }
#[cfg(test)]
mod tests {
    use super::{Caption, CaptionPage};

    fn page(text: &str, start: u64, end: u64) -> CaptionPage {
        CaptionPage { text: text.to_string(), start_tick: start, end_tick: end, flip_window: None }
    }

    #[test]
    fn caption_pages_show_only_inside_their_span() {
        let c = Caption { char_id: 5, pages: vec![page("a", 10, 20), page("b", 58, 91)] };
        assert_eq!(c.page_at(9), None, "before the first page: no caption");
        assert_eq!(c.page_at(10), Some("a"), "start tick inclusive");
        assert_eq!(c.page_at(19), Some("a"));
        assert_eq!(c.page_at(20), None, "end tick exclusive — inter-page gap draws nothing");
        assert_eq!(c.page_at(57), None);
        assert_eq!(c.page_at(90), Some("b"));
        assert_eq!(c.page_at(91), None);
    }

    #[test]
    fn open_ended_fallback_page_shows_until_speak_stop() {
        // The heuristic (unbound) path: one page with end = u64::MAX — the
        // pre-33d caption lifecycle.
        let c = Caption { char_id: 6, pages: vec![page("So Susan,", 969, u64::MAX)] };
        assert_eq!(c.page_at(969), Some("So Susan,"));
        assert_eq!(c.page_at(5000), Some("So Susan,"));
    }

    #[test]
    fn golden_spans_pick_the_right_page() {
        // Stella's para (durations.json segs 12–13, golden ticks): a real
        // caption switch gap between seg 12 and seg 13.
        let c = Caption {
            char_id: 10,
            pages: vec![
                page("I hate to say I told you so, but....", 1537, 1633),
                page("if you had worked a little harder in this class up until now,", 1671, 1781),
            ],
        };
        assert_eq!(c.page_at(1536), None);
        assert_eq!(c.page_at(1632), Some("I hate to say I told you so, but...."));
        assert_eq!(c.page_at(1670), None);
        assert_eq!(c.page_at(1671), Some("if you had worked a little harder in this class up until now,"));
    }

    // ---- stage-port bottom chrome band (run 20261011-1519, readout 001 §3)
    // ---- port rect (69,21,571,273) = 249 content rows + chrome rows
    // 270..272; the paint overdraws everything composited underneath.

    use super::{build_blend_lut270, nearest_palette_index, paint_chrome_band};
    use crate::framebuf::Frame;
    use hwh_assets::palette::Rgb;

    /// Deterministic test palette: grayscale fallback (pal[i] = (i,i,i)).
    fn gray_pal() -> hwh_assets::Palette256 {
        hwh_assets::palette::grayscale_fallback()
    }

    #[test]
    fn nearest_palette_index_is_manhattan_first_wins() {
        let pal = gray_pal();
        // (46,47,25): k=46 gives 0+1+21=22; k=25 gives 43; k=33 gives 35.
        assert_eq!(nearest_palette_index(&pal, Rgb::new(46, 47, 25)), 46);
        // (20,20,19): k=20 gives 1; k=19 gives 2.
        assert_eq!(nearest_palette_index(&pal, Rgb::new(20, 20, 19)), 20);
        // Exact entry wins at distance 0.
        assert_eq!(nearest_palette_index(&pal, Rgb::new(90, 90, 90)), 90);
    }

    #[test]
    fn blend_lut270_endpoints_match_nearest_index_math() {
        let pal = gray_pal();
        let lut = build_blend_lut270(&pal);
        // Black entry: blend(0,0,0) = ((0+117+1)/2, (0+128+1)/2, (0+30+1)/2)
        // = (59,64,15); in grayscale the Manhattan minimizer is k=59
        // (49), beating k=64 (54) and k=15 (88+).
        assert_eq!(lut[0], 59);
        // Yellow-neighborhood entry: an entry exactly ON the line color
        // (117,128,30) blends to itself → its own index.
        let mut pal2 = gray_pal();
        pal2[77] = Rgb::new(117, 128, 30);
        let lut2 = build_blend_lut270(&pal2);
        assert_eq!(lut2[77], 77, "blend of the line color with itself is itself");
        // …and the LUT entry for every other index is unchanged by adding
        // that entry only where it becomes the nearer match.
        assert_eq!(lut2[0], lut[0]);
    }

    #[test]
    fn body4_idle_overlay_tables_match_golden_f55_locks() {
        let pieces = super::body4_idle_overlay_pieces();
        assert_eq!(pieces[0], (4119, (38, 1)), "glasses TL (222,114) - base TL (184,113)");
        assert_eq!(pieces[1], (4130, (14, 19)), "snout TL (198,132) - base TL (184,113)");
    }

    #[test]
    fn body4_idle_overlay_guard_is_pristine_idle_only() {
        // pristine idle: pose family inits to 1 (the 4102 family), mood 0
        assert!(super::body4_idle_overlay_active(false, 0, 1));
        // a mood op, a pose op, or own speech suppresses the overlay
        assert!(!super::body4_idle_overlay_active(true, 0, 1), "speaking");
        assert!(!super::body4_idle_overlay_active(false, 11, 1), "mood 11 @tick 1050");
        assert!(!super::body4_idle_overlay_active(false, 0, 4), "pose 4 @tick 3480");
        assert!(!super::body4_idle_overlay_active(false, 0, 0), "pose 0 is not the idle family");
    }

    #[test]
    fn chrome_band_paints_rows_270_272_over_port_width() {
        let pal = gray_pal();
        let lut = build_blend_lut270(&pal);
        let idx271 = nearest_palette_index(&pal, Rgb::new(46, 47, 25));
        let idx272 = nearest_palette_index(&pal, Rgb::new(20, 20, 19));
        let mut f = Frame::new(640, 455, 255);
        // Arbitrary prior content in the band (as actors/overlay would leave).
        for x in 69..571 {
            f.pixels[270 * 640 + x] = (x % 250) as u8;
            f.pixels[271 * 640 + x] = 77;
            f.pixels[272 * 640 + x] = 13;
        }
        // Sentinels just outside the band on all three rows.
        for y in 270..273 {
            f.pixels[y * 640 + 68] = 42;
            f.pixels[y * 640 + 571] = 42;
        }
        paint_chrome_band(&mut f, &lut, idx271, idx272);
        for x in 69..571 {
            let orig = (x % 250) as u8;
            assert_eq!(f.pixels[270 * 640 + x], lut[orig as usize], "row 270 x={x}");
            assert_eq!(f.pixels[271 * 640 + x], idx271, "row 271 x={x}");
            assert_eq!(f.pixels[272 * 640 + x], idx272, "row 272 x={x}");
        }
        // Band edges and neighbors untouched.
        for y in 270..273 {
            assert_eq!(f.pixels[y * 640 + 68], 42, "col 68 untouched");
            assert_eq!(f.pixels[y * 640 + 571], 42, "col 571 outside [69,571)");
        }
        assert_eq!(f.pixels[269 * 640 + 300], 255, "content row 269 untouched");
        assert_eq!(f.pixels[273 * 640 + 300], 255, "below the port untouched");
    }

    #[test]
    fn chrome_band_overdraws_actor_pixels_everywhere() {
        // The load-bearing Event A property: chrome wins over EVERYTHING in
        // the band — rows 271/272 end flat regardless of prior content.
        let pal = gray_pal();
        let lut = build_blend_lut270(&pal);
        let idx271 = nearest_palette_index(&pal, Rgb::new(46, 47, 25));
        let idx272 = nearest_palette_index(&pal, Rgb::new(20, 20, 19));
        let mut f = Frame::new(640, 455, 255);
        for y in 270..273 {
            for x in 69..571 {
                f.pixels[y * 640 + x] = ((x + y) % 200 + 1) as u8; // never 255
            }
        }
        paint_chrome_band(&mut f, &lut, idx271, idx272);
        for x in 69..571 {
            assert_eq!(f.pixels[271 * 640 + x], idx271);
            assert_eq!(f.pixels[272 * 640 + x], idx272);
        }
        // Row 270 is a per-pixel blend of the prior content (not flat) —
        // two distinct prior indices map through the LUT.
        let a = f.pixels[270 * 640 + 69];
        let b = f.pixels[270 * 640 + 70];
        assert_eq!(a, lut[(69 + 270) % 200 + 1]);
        assert_eq!(b, lut[(70 + 270) % 200 + 1]);
    }

    // ---- theater backdrop (run 20261011-1630, decode readout 001 §2/§4):
    // ---- MAIN.RF Im08 961+962 painted every frame after the black fill,
    // ---- under the port layers and captions, at canvas rows 273+.

    use super::{Player, STAGE_H, STAGE_W};
    use crate::framebuf::Frame as FreshFrame;
    use hwh_assets::{palette as pal_mod, ResourceLibrary};

    fn repo_root() -> std::path::PathBuf {
        std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .unwrap()
    }

    /// One fork load per test binary (leaked; the process exits after).
    fn lib() -> &'static ResourceLibrary {
        static LIB: std::sync::LazyLock<ResourceLibrary> = std::sync::LazyLock::new(|| {
            ResourceLibrary::load_dir(&repo_root().join("iso_extract")).expect("load forks")
        });
        &LIB
    }

    fn test_player() -> Player<'static> {
        let pal = pal_mod::realize(&lib().clut999().expect("clut 999"));
        Player::new(lib(), pal)
    }

    #[test]
    fn backdrop_loads_with_exact_dims_and_anchors() {
        let p = test_player();
        assert_eq!(p.backdrop.len(), 2, "961+962");
        let (a, b) = (&p.backdrop[0], &p.backdrop[1]);
        assert_eq!((a.width, a.height), (640, 72), "961 dims");
        assert_eq!((a.anchor_x, a.anchor_y), (0, 273), "961 anchor");
        assert_eq!((b.width, b.height), (640, 117), "962 dims");
        assert_eq!((b.anchor_x, b.anchor_y), (0, 344), "962 anchor");
    }

    #[test]
    fn backdrop_paints_projector_beam_and_exit_sign() {
        let mut p = test_player();
        p.render();
        let stride = p.buffers.final_frame.width as usize;
        let px = &p.buffers.final_frame.pixels;
        // Rows 0-270 stay the black fill: the backdrop never writes above
        // the well band (rows 270-272 are the unconditional pane chrome).
        assert!(
            px[..270 * stride].iter().all(|&i| i == p.black_idx),
            "backdrop bled above canvas row 273"
        );
        // EXIT sign (window x 574-639, y 287-339; 246 pinkish pixels in the
        // raw 961 region): read through the realized palette so the check
        // is independent of the reserved-slot swap cascade.
        let pal = p.pal;
        let exit_pink = (287..340).any(|y| (574..640usize).any(|x| {
            let c = pal[px[y * stride + x] as usize];
            c.r >= 120 && c.r > c.g + 40 && c.r > c.b + 40
        }));
        assert!(exit_pink, "EXIT-sign region must contain pink/red ink");
        // Projector body (rows 373-454, x 1-147): the raw 962 region is
        // fully opaque — the majority of it may not remain the black fill.
        let lit = (373..455)
            .map(|y| (1..148usize).filter(|&x| px[y * stride + x] != p.black_idx).count())
            .sum::<usize>();
        assert!(lit > 82 * 147 / 2, "projector body mostly black ({lit} lit)");
        // Beam gradient on the first backdrop row: 961's row 0 is fully
        // opaque, and its wedge is brighter than the fill.
        assert!(
            px[273 * stride..273 * stride + 640].iter().any(|&i| i != p.black_idx),
            "beam row 273 is all black"
        );
    }

    #[test]
    fn backdrop_leaves_rows_0_272_byte_identical_to_backdropless_pipeline() {
        // Full pipeline WITH content (bg + caption) vs the identical
        // pipeline minus the backdrop paint: not one byte above row 273
        // may move, and the well band must change (the test is load-bearing).
        let mut p = test_player();
        p.set_bg_id(600);
        p.caption = Some(Caption {
            char_id: 5,
            pages: vec![page("So Susan,", 969, u64::MAX)],
        });
        p.tick = 1000;
        p.render();
        let mut without = FreshFrame::new(STAGE_W, STAGE_H, p.black_idx);
        p.layers.flatten_into(&mut without);
        paint_chrome_band(&mut without, &p.lut270, p.chrome_idx_271, p.chrome_idx_272);
        let stride = STAGE_W as usize;
        for y in 0..273 {
            assert_eq!(
                &p.buffers.dressed.pixels[y * stride..y * stride + stride],
                &without.pixels[y * stride..y * stride + stride],
                "row {y} changed when the backdrop was added"
            );
        }
        assert_ne!(
            &p.buffers.dressed.pixels[273 * stride..455 * stride],
            &without.pixels[273 * stride..455 * stride],
            "well band must differ from the backdropless pipeline"
        );
    }

    #[test]
    fn caption_ink_renders_over_backdrop_beam() {
        let mut p = test_player();
        let font_path = repo_root()
            .join("golden/macos9/sessions/original-bioclass/font/font-times14-carvedadv.bin");
        if !font_path.exists() {
            eprintln!("skipping: golden atlas not present");
            return;
        }
        p.font = Some(crate::text::FontAtlas::load(&font_path).expect("atlas loads"));
        p.caption = Some(Caption {
            char_id: 5,
            pages: vec![page("So Susan,", 969, u64::MAX)],
        });
        p.tick = 1000;
        p.render();
        let stride = p.buffers.final_frame.width as usize;
        let px = &p.buffers.final_frame.pixels;
        let band_has = |pred: &dyn Fn(u8) -> bool| {
            (300..340).any(|y| (0..640usize).any(|x| pred(px[y * stride + x])))
        };
        assert!(
            band_has(&|i| i == p.caption_color),
            "caption ink must render in the caption band"
        );
        assert!(
            band_has(&|i| i != p.caption_color && i != p.black_idx),
            "backdrop beam must show around the caption ink (band not black)"
        );
    }

    // ---- FUN_1188_0e6e compositor kind machine (wave-4 Compositor lane)

    use super::{CompositorKind, CompositorState, StageActor};
    use hwh_logic::dispatch::HostDispatch as _;

    fn actor(char_id: i32) -> StageActor {
        StageActor {
            char_id,
            body: 15,
            x: 0,
            y: 0,
            z: 0,
            visible: true,
            pose: 0,
            shot_pose: 1,
            mood: 0,
            speaking: false,
            has_spoken: false,
            first_para: false,
            talk_family: None,
            op_frame: None,
            facing: None,
            facing_at: 0,
            facing_applied: None,
            mirror_init: true,
        }
    }

    #[test]
    fn compositor_shift_matches_fun_1178_1d80() {
        let mut p = test_player();
        assert_eq!(p.compositor, CompositorState::default());
        p.apply_compositor_kind(CompositorKind::Idle);
        assert_eq!(p.compositor.kind, Some(CompositorKind::Idle));
        assert_eq!(p.compositor.prev_kind, None);
        // FUN_1178_1d80 (33564-33577) runs on EVERY applier call — 33739
        // calls it with no equality guard, so a repeated kind still moves
        // +0x14 → +0x16.
        p.apply_compositor_kind(CompositorKind::Idle);
        assert_eq!(p.compositor.prev_kind, Some(CompositorKind::Idle));
        p.apply_compositor_kind(CompositorKind::Narrator);
        assert_eq!(p.compositor.kind, Some(CompositorKind::Narrator));
        assert_eq!(p.compositor.prev_kind, Some(CompositorKind::Idle));
    }

    #[test]
    fn compositor_prev_narrator_runs_the_33765_erase_leg() {
        let mut p = test_player();
        p.apply_compositor_kind(CompositorKind::Narrator);
        p.apply_compositor_kind(CompositorKind::CharacterSpeech);
        assert!(
            p.events.iter().any(|(_, m)| m.starts_with("compositor_narrator_erase")),
            "prev == 1 must run the FUN_1148_3502 leg (33765-33767)"
        );
        // Fresh record / prev != 1: the 33765 guard skips the erase leg.
        let mut q = test_player();
        q.apply_compositor_kind(CompositorKind::Idle);
        q.apply_compositor_kind(CompositorKind::CharacterSpeech);
        assert!(!q.events.iter().any(|(_, m)| m.contains("narrator_erase")));
    }

    #[test]
    fn speak_onset_applies_kind_2_after_the_mirror_leg() {
        let mut p = test_player();
        p.actors.push(actor(7));
        p.speak_start(7, "Testing, testing.");
        assert_eq!(p.compositor.kind, Some(CompositorKind::CharacterSpeech));
        assert!(p.actors[0].speaking, "0563 mirror leg opens with the speech");
        // Engine order (11a8:0b95 → 0bfe): the 0563/speaking leg first,
        // the applier after.
        let idx_speak = p.events.iter().position(|(_, m)| m.starts_with("speak_start")).unwrap();
        let idx_apply = p.events.iter().position(|(_, m)| m.starts_with("compositor_apply")).unwrap();
        assert!(idx_speak < idx_apply);
        // speak_pages routes through the same set_speak_state funnel.
        let mut q = test_player();
        q.actors.push(actor(9));
        q.speak_pages(9, &[super::CaptionPage {
            text: "a".into(),
            start_tick: 10,
            end_tick: 20,
            flip_window: None,
        }]);
        assert_eq!(q.compositor.kind, Some(CompositorKind::CharacterSpeech));
    }

    #[test]
    fn speak_stop_touches_no_compositor_state() {
        // No applier firing exists at speech end in the relocation table;
        // the compositor record keeps its kind while the per-token law
        // (speaking/first_para) clears.
        let mut p = test_player();
        p.actors.push(actor(7));
        p.speak_start(7, "Testing.");
        let applies_before = p.events.iter().filter(|(_, m)| m.starts_with("compositor_apply")).count();
        p.speak_stop(7);
        assert_eq!(p.compositor.kind, Some(CompositorKind::CharacterSpeech));
        assert!(!p.actors[0].speaking);
        assert_eq!(
            p.events.iter().filter(|(_, m)| m.starts_with("compositor_apply")).count(),
            applies_before,
            "speak_stop must not fire the applier"
        );
    }
    // ---- op-12 absolute stage facing (wave-21 law,
    // ---- recomp/target/facing/REPORT.md) + per-instance
    // ---- facing (1170:1c97 membership law)

    fn art_of(p: &mut Player<'_>, slot: i32) -> (i16, Option<i16>) {
        let lib = p.lib;
        let idx = p.actors.iter().position(|a| a.char_id == slot).unwrap();
        let a = &mut p.actors[idx];
        super::select_actor_art(lib, a).expect("art resolves")
    }

    #[test]
    fn slot_state_one_faces_right_two_faces_left() {
        let mut p = test_player();
        p.actors.push(actor(8)); // body 8 (J.J.) — measured base LEFT
        let before = art_of(&mut p, 8);
        p.tick = 1140;
        p.slot_state(8, 1);
        assert_eq!(p.actors[0].facing, Some(true), "payload 1 = face RIGHT");
        assert_eq!(p.actors[0].facing_at, 1140, "dispatch tick recorded");
        assert_eq!(p.actors[0].facing_applied, None, "not rendered at dispatch");
        assert_eq!(art_of(&mut p, 8), before, "no immediate art effect");
        p.slot_state(8, 2);
        assert_eq!(p.actors[0].facing, Some(false), "payload 2 = face LEFT");
        // Last write wins at the first stop strictly after dispatch.
        p.tick = 1515;
        p.speak_stop(8);
        assert_eq!(p.actors[0].facing_applied, Some(false));
    }

    #[test]
    fn slot_state_targets_only_the_named_slot() {
        let mut p = test_player();
        p.actors.push(actor(4));
        p.actors.push(actor(1));
        p.slot_state(4, 2);
        assert_eq!(p.actors.iter().find(|a| a.char_id == 4).unwrap().facing, Some(false));
        assert_eq!(p.actors.iter().find(|a| a.char_id == 1).unwrap().facing, None);
    }

    #[test]
    fn jjfood_op12_facing_projects_the_measured_jj_table() {
        // The 14/14 J.J. projection (FacingMeasure REPORT §1/§2), driven
        // over the REAL jjfood.hhi op stream at the measured replay ticks:
        // the parsed SlotState records must BE the measured stream,
        // dispatched at the measured ticks between the measured speech
        // stops. (17 records: the REPORT's §1 table omits Chuck's
        // `12 6 1` @3675 — its saved opstream.txt is truncated; the replay
        // event log jjfood-A/events.jsonl dispatches it, and it touches no
        // JJ state.) J.J. (body 8) is base-LEFT: applied RIGHT draws the
        // +50 twin, applied LEFT (and pre-latch) draws base.
        let path = repo_root().join("example hhi/jjfood.hhi");
        let raw = std::fs::read(&path).unwrap();
        let scene = hwh_logic::tokens::SceneToken::compile(hwh_hhi::parse(&raw).unwrap(), &raw)
            .expect("jjfood compiles");
        let stream: Vec<(i32, i32)> = scene.acts[0]
            .paras
            .iter()
            .flat_map(|para| para.actions.iter())
            .filter_map(|a| match a {
                hwh_hhi::Command::SlotState { slot, state } => Some((*slot, *state)),
                _ => None,
            })
            .collect();
        assert_eq!(
            stream,
            [
                (7, 2), (7, 1), (7, 2), (7, 1), // Billie's entrance fidget @0
                (8, 1),   // @1140 → RIGHT at the 1515 stop
                (8, 2),   // @2175 → LEFT at the 2280 stop
                (10, 1),  // Lucille @2280 → RIGHT at Billie's 2490 stop
                (8, 1),   // @2685 → RIGHT at 2955/3105 (NOT by 2691)
                (6, 1),   // Chuck @3675 (unmeasured body → v110 fallback)
                (8, 2),   // @3870 → LEFT at the 3915 stop
                (8, 1),   // @4065 → RIGHT at the 4185 stop
                (8, 2),   // @4470 → LEFT at the 4590 stop
                (3, 1), (3, 1), (8, 1), (8, 2), // para 031/032 @4590 → JJ LEFT at 4740
                (8, 1),   // @4935 → RIGHT at 5595 (invisible: exit)
            ],
            "parsed stream drifted from the measured FacingMeasure §1 table"
        );
        let dispatch: [(u64, i32, i32); 17] = [
            (0, 7, 2), (0, 7, 1), (0, 7, 2), (0, 7, 1),
            (1140, 8, 1), (2175, 8, 2), (2280, 10, 1), (2685, 8, 1),
            (3675, 6, 1), (3870, 8, 2), (4065, 8, 1), (4470, 8, 2),
            (4590, 3, 1), (4590, 3, 1), (4590, 8, 1), (4590, 8, 2),
            (4935, 8, 1),
        ];
        let stops: [u64; 29] = [
            750, 960, 1095, 1125, 1515, 1590, 1710, 1905, 1995, 2175, 2280, 2490, 2625, 2685,
            2955, 3030, 3105, 3495, 3675, 3810, 3915, 4065, 4185, 4365, 4470, 4590, 4740, 4935,
            5595,
        ];
        let mut p = test_player();
        for slot in [3, 7, 8, 10] {
            let mut a = actor(slot);
            a.body = slot as u32; // v100 cast: slot == art body for these
            p.actors.push(a);
        }
        let base = Player::sprite_id(p.lib, 8, 1, 2).unwrap(); // 8102
        let twin = Player::sprite_id(p.lib, 8, 1, 52).unwrap(); // 8152
        assert_ne!(base, twin);
        // Engine order at a shared boundary tick: the ending para's stop
        // fires, THEN the next para's actions dispatch (op@2685 must not
        // be promoted by the 2685 stop — the NOT-by-2691 falsifier).
        let mut seen: Vec<(u64, i16)> = Vec::new();
        let mut di = 0;
        for &s in &stops {
            while di < dispatch.len() && dispatch[di].0 < s {
                let (t, slot, state) = dispatch[di];
                p.tick = t;
                p.slot_state(slot, state);
                di += 1;
            }
            p.tick = s;
            p.speak_stop(8); // ANY char's stop renders due latches
            while di < dispatch.len() && dispatch[di].0 == s {
                let (t, slot, state) = dispatch[di];
                p.tick = t;
                p.slot_state(slot, state);
                di += 1;
            }
            seen.push((p.tick, art_of(&mut p, 8).0));
        }
        let art_at = |t: u64| seen.iter().rev().find(|(tt, _)| *tt <= t).unwrap().1;
        // The 14/14 clean-row projection (goal anchors: base @1311/1476/
        // 2511/2691/3981, twin @1551/3126/4341):
        assert_eq!(art_at(1311), base, "pre-latch: walk-in default = base (§2 row 936/1311/1476)");
        assert_eq!(art_at(1476), base, "op@1140 not yet rendered (immediate would be twin)");
        assert_eq!(art_at(1551), twin, "applied RIGHT at the 1515 stop → +50 twin");
        assert_eq!(art_at(2511), base, "applied LEFT at the 2280 stop (p2) → base side");
        assert_eq!(art_at(2691), base, "op@2685 must NOT apply by 2691 (pinned falsifier)");
        assert_eq!(art_at(3126), twin, "applied RIGHT after 2691 → twin (the 3831-class rows)");
        assert_eq!(art_at(3981), base, "applied LEFT at the 3915 stop (the un-mirror)");
        assert_eq!(art_at(4341), twin, "applied RIGHT at the 4185 stop");
    }

    #[test]
    fn first_shot_stages_without_a_facing_rewrite() {
        let mut p = test_player();
        p.actors.push(actor(6));
        p.actors.push(actor(3));
        assert!(!p.opening_staged);
        // The v110 pre-Speak shot: stages the cast, rewrites NO facing
        // (bioclass's tick-0 `[10,6,5]` must leave Susan/Gary mirrored).
        p.shot(&[14, 1, 6, 57, 42, 1, 3, 7]);
        assert!(p.opening_staged, "the first shot consumed the opening slot");
        assert!(p.actors.iter().all(|a| a.mirror_init), "opening: mirrored initial stands");
    }

    #[test]
    fn restage_facing_follows_the_placement_membership() {
        let mut p = test_player();
        p.actors.push(actor(6));
        p.actors.push(actor(3));
        p.shot(&[14, 1, 6, 57, 42, 1, 3, 7]); // opening: lists Gary only
        // Restage lists Matt only: Matt takes facing right, Gary re-takes
        // the mirrored initial (demo feat-12 @1236 era).
        p.shot(&[12, 1, 3, 156, 50, 1, 3, 4]);
        let gary = p.actors.iter().find(|a| a.char_id == 6).unwrap();
        let matt = p.actors.iter().find(|a| a.char_id == 3).unwrap();
        assert!(!matt.mirror_init, "listed restage slot faces right");
        assert!(gary.mirror_init, "unlisted restage slot re-takes the mirrored initial");
        // School restage back to `[6]`: Gary 16102, Matt 13152 (measured).
        p.shot(&[20, 1, 6, 116, 59, 1, 0, 2]);
        let gary = p.actors.iter().find(|a| a.char_id == 6).unwrap();
        let matt = p.actors.iter().find(|a| a.char_id == 3).unwrap();
        assert!(!gary.mirror_init && matt.mirror_init);
    }

    #[test]
    fn opening_place_membership_faces_right() {
        let mut p = test_player();
        p.actors.push(actor(4));
        p.actors.push(actor(1));
        p.opening_place(4, 72, 88);
        p.opening_place(1, 213, 65);
        assert!(p.opening_staged, "op-8 is the opening staging");
        assert!(
            p.actors.iter().all(|a| !a.mirror_init),
            "in-list slots start facing right (row-36 1c97 law)"
        );
    }

    #[test]
    fn opening_scene_sets_the_corpus_backdrops() {
        // The v100 law, A = the SCNE id directly: philned 11 → family
        // 110 (spaceship), jjfood 17 → 170 (cafeteria). The +24 shift
        // is the op-18 feature field's law and must NOT apply here.
        let mut p = test_player();
        p.opening_scene(11);
        assert_eq!(p.bg_id, Some(110), "philned scene key 11 → Im08 110");
        assert!(p.bg.is_some() && p.stage_fill.is_none());
        p.opening_scene(17);
        assert_eq!(p.bg_id, Some(170), "jjfood scene key 17 → Im08 170");
        // Brndead 26 → 260 and hippie 19 → 190 exist as families too.
        p.opening_scene(26);
        assert_eq!(p.bg_id, Some(260));
        p.opening_scene(19);
        assert_eq!(p.bg_id, Some(190));
        assert!(p.events.iter().any(|(_, l)| l.contains("opening scene_key 11: bg Im08 110")));
    }

    #[test]
    fn opening_scene_missing_scne_fills_like_a_failed_shot_load() {
        // A scene key with no SCNE record is a load failure: the
        // placeholder fill, mirroring shot()'s missing-SCNE arm. No
        // corpus key reaches this path (11/17/19/26 all exist).
        let mut p = test_player();
        p.opening_scene(92);
        assert_eq!(p.bg_id, None);
        assert!(p.bg.is_none());
        assert_eq!(p.stage_fill, Some(p.missing_fill_idx));
    }
}