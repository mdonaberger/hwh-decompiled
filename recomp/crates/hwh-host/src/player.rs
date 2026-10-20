//! ScenePlayer — the headless playback engine (tickets 010/011/014/018 core).
//!
//! Implements [`hwh_logic::dispatch::HostDispatch`] against a 640x320 indexed
//! stage: shot changes swap the background, actors composite in the 0x5648
//! ring draw order (`ring_seq` — the w43-ring SPEC slot-ASC stack law), sound
//! cues schedule clips into an offline 22 kHz mixdown, speech records caption
//! events. Timing is a deterministic tick stepper (30 ticks/sec, the WM_TIMER
//! rate, `FUN_1098_015b`) — no wall clock anywhere.

use crate::framebuf::{DoubleBuffer, Frame};
use crate::layers::{Rect, SceneLayers};
use crate::text::FontAtlas;
// THE TITLE LANE (w56-title): the op-9/op-8 card state + the compositor
// stamp (census target/w55-title FINDINGS §1-§3).
use crate::title::{TITLE_BAND_PAD_UP, TITLE_PITCH, TITLE_TOP_Y, TitleAtlas, TitleCard};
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
    /// The actor's position in the engine's 0x5648 animation-thing ring
    /// (w43-ring SPEC): ascending seq = draw order (head-first walk = oldest
    /// BOTTOM, newest TOP). Stamped `++counter` at every stage entry (the
    /// ctor's tail-append, HH16 1020:06c4-071e) and re-stamped slot-ASC
    /// ONLY at boundary-crossing ENTRANCE completions (the whole-cast
    /// restage FUN_1170_1d5a; w46-ringprim — parks/places/shots never
    /// restamp). There is NO z in the engine draw path.
    pub ring_seq: u64,
    pub visible: bool,
    /// op-1 pose value — the ACT VERB payload. Wave-26: op-1 IS the act
    /// verb (the value also feeds the body4 idle-overlay predicate as
    /// before); the stored number rides along for that consumer while
    /// the payload arms ACTN `body*100 + payload` through `arm_act`.
    /// Pixel-measured (slice 33c instrument, /tmp/s38_art_timeline.json
    /// verdict c): Gary's demo op-1 pose-5 @~1038 does NOT change the
    /// drawn art — demo carries ZERO op-1 records, so nothing renders
    /// there (see `shot_pose`).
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
    /// ACTN action program (self-contained law — the 2026-10-15 findings
    /// doc is lost; §6 re-derived from the golden capture): a mood
    /// op whose (body, mood) has an ACTN record runs the authored op
    /// stream — op 0 SetCel swaps the WHOLE-BODY cel (the expression
    /// poses are baked in the body art: golden Stella 3150+ shows the
    /// hand-raised lipstick cels 20676+), op 1 = the face verb (the
    /// talk-family decade selector, already carried by `talk_family`),
    /// op 3 = Wait N ticks. One op per tick, per the seg-1178 runner
    /// (actn.rs: args 1-8 = wait ticks per program step). None = idle.
    pub action: Option<crate::actn_run::ActionRun>,
    /// The action's current authored cel (absolute Im08 id), overriding
    /// the family/frame selection while the program runs.
    pub action_cel: Option<i32>,
    /// The FIFO act lane (wave-26): act verbs append their decoded
    /// ActionRun here (`arm_act`); the runner starts the next program
    /// the tick after the current finishes. The queue is the thing-
    /// stream transcription law — a program's records APPEND after the
    /// in-flight ones (walk.rs RECORD BINDING). Golden jjfood: para 21
    /// carries `<<1 6 3>>` mid-text AND `<<1 6 4>>` at its end; the sip
    /// (603) visibly runs (q1_speech_cels 3156-3246) while the laugh's
    /// cels first show at 3501+ — replace semantics would erase 603.
    pub pending_acts: Vec<crate::actn_run::ActionRun>,
    /// The op-4 pose-slot commit, PERSISTENT form (wave-26): the
    /// immediate-path `face()` lands (family, unmirrored frame) here
    /// and select_actor_art consumes it with top precedence. The golden
    /// jjfood timeline pins the persistence: JJ's `face 8 3` @1140
    /// still draws family-3 art at 2151 — after Billie's AND Lucille's
    /// speeches — and Chuck's `face 6 2` park holds 6354 from 3771 to
    /// the capture end through every later speech. The FIRED path
    /// (bioclass measured_fire_page ops) keeps its `talk_family` +
    /// `op_frame` speech-scoped semantics verbatim (the frozen 33e
    /// contract; Gary's pointing reverts when the next para starts).
    /// Open op (mirrors `op_frame`/`facing_applied`): restage survival
    /// is unmodeled/unmeasured.
    pub slot_pose: Option<(i32, u32)>,
    /// The word-boundary flap parity (the 1007 open/close alternation —
    /// the golden flaps ≈2 flips/word). Toggled per SVSync mouth event;
    /// true = the viseme patch shows, false = the baked mouth.
    pub mouth_flip: bool,
    /// The mood-op pose-slot family (self-contained law: the mood op swaps the
    /// whole-body cel — the golden's surprised beat = family 3 held
    /// 3150→3691+). PERSISTENT, unlike talk_family (which set_speak_state
    /// clears per speak span — the two must not share a slot: the mood
    /// cel survives the speech). Consumed by select_actor_art as a family
    /// tier (below the talk record and slot_pose) — W44 census: a
    /// whole-body base family, never a head-close-up overlay
    /// (target/w44-overlay/CENSUS.md).
    pub pose_family: Option<i32>,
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
    /// Per-instance initial facing — the FUN_1170_1c97 membership law:
    /// true = the pre-mirrored idle twin (`..52`), false = facing right
    /// (`..02`). Defaults true (the corpus-constant projection: bioclass
    /// Gary 16152 / Susan 15152 whole-timeline pixel fits; demo Matt
    /// 13152). Rewritten per membership by the op-8 opening placements
    /// (in-list → false: row-36 "starts on-stage, facing right") and by
    /// post-opening shot restages (in-list → false, out-list → true).
    pub mirror_init: bool,
    /// Mouth viseme state (speech-sync slice, LaneD): `None` draws no
    /// mouth patch — every static path (the byte-identity gate included)
    /// leaves it None; `Some(v)` = the speaking actor's current viseme
    /// 0..=14, set by the SVSync consumer ([`crate::speech::SpeechSink::
    /// sync_event`] impl in play_hhi) from wparam-1007 events and the
    /// wparam-999 session done, cleared at speak_stop. Cel law: viseme v
    /// = Im08 `{body}{mood*100}{80+v}`, mirror twin `{30+v}` (RF census:
    /// v0 closed 10x1 line, v7 widest 11x11; twins fold 30+50=80, the
    /// same +50 rule as the bodies; asm cite: the SVSync dispatch HH16
    /// 1130:0850-0923, jump table @0x0973 — 1007 word → slot+0x6c
    /// 1130:08da-08f2, 999 done 1130:086d-08c8). Draw rides the
    /// per-sprite verbatim-anchor law — the cels carry real face anchors
    /// (body 20 fam 1: x 214-217, y 104-109).
    ///
    /// Census-profile plays (`Player::mouth_law`) do NOT consume this
    /// field: their patch state is the engine law below.
    pub mouth: Option<u16>,
    /// W42 mouth overlay (the w41-api selector law, census-play data):
    /// the per-utterance openness v20 (`(obj->0x55)->0x20`, 0..=2) —
    /// staged rest v20 per the authored per-body law (lawfit §3), then
    /// the data-carry's V20 events.
    pub mouth_v20: u8,
    /// The cached phoneme class (`cb2+0x99`, 0..=4; the change-cache
    /// 1050:07ab — never reset by the 999 close, so silent actors HOLD).
    /// `None` = not yet staged (no patch draws).
    pub mouth_class: Option<u8>,
    /// The op-4 mood write re-read per draw (w41-lawfit §4: fam = k+1).
    /// Written by the op-4 fire ([`Player::fire_state_op`]'s Facing arm);
    /// `None` = fam 1 (no op-4 seen). Sourced from the op-4 state-op
    /// timeline — never from the census fam column (twin-ambiguous).
    pub mouth_fam: Option<u8>,
    /// W43 talk-cel: the census FACING RECORD state (the golden K series
    /// — the same probe that picks the mouth decade; 355/355 joint-lock
    /// law with the body twin). `Some(_)` = this play/body carries a
    /// record (wired by [`crate::talkcel::TalkCelProfile::stage_all`],
    /// advanced per draw tick); while the actor SPEAKS it selects the
    /// base-vs-+50 twin in [`select_actor_art`]/[`actor_mirrored`], never
    /// `speaking`. `None` = the frozen path (every non-census play and
    /// uncovered body — the v110 + applied-latch laws run verbatim).
    pub facing_record: Option<bool>,
    /// W48 staged-stack law ([`crate::staged_stack`]): `true` = the
    /// covered body's PARKED draw is the census staged stack (the base cel
    /// override + the eye overlay piece). Armed ONLY at the walk-end
    /// restage whose record position equals the census park record
    /// ([`crate::staged_stack::StagedStackProfile::arm_at_restage`]);
    /// `false` = the frozen family path (every non-covered play/body —
    /// the byte gates).
    pub staged_stack: bool,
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
/// * **v110 plays** (`demo`/`bioclass`/`005`): family = the ACTR roster
///   record at `base(9) + slot + 1` — PURE SLOT ARITHMETIC (wave-35
///   CASTLAW; supersedes the wave-31 name-keyed reading). The record's
///   +8 field IS its own id — the streamable Read FUN_1068_0e9a stores
///   the `[bp+0xa]` fetch key at +0x8 and every id-composition `imul
///   ax,ax,0x64` multiplies it (hwh-assets::db) — so family == ACTR
///   resource id == key: slot 1 → ACTR 11 Gus … slot 12 → ACTR 22 Ed.
///   The Char line's NAME is never consulted (005 renames slots
///   1/3/6/12 to "Double O 4"/"Double O 5"/"John-Luke Pe air"/"Dr X"
///   and still draws Gus 11/Matt 13/Gary 16/Ed 22 — golden head cel
///   13104 zNCC 0.865, recomp/target/w34-cast/READOUT.md), and the
///   body_type column is designer picker junk in ALL plays (demo Matt
///   body 20, bioclass Gary body 23, 005 slot-3 body 19/slot-9 body 27
///   — values at or beyond the roster), never a family id. demo/
///   bioclass keep every stock name in its canonical slot, so the
///   name==slot coincidence made the name-keyed reading LOOK right
///   there. Out-of-range key (the FUN_1170_2101 count-1 < key guard):
///   the engine draws the raw constant sprite pair 7/8 (FUN_1170_1e55's
///   else arm, no ×1000 composition) — unreachable in the corpus (v110
///   slots top at 12 → key 22 = the roster top). Slot 0 is the
///   narrator: no stage sprite (the engine's sprite creator runs only
///   for staged cast members; ACTR 0 is the MAIN.RF voice record, and
///   the play_hhi cast loop skips body 0).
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
        match c.slot {
            // Narrator: no stage sprite (ACTR 0 is the voice roster).
            0 => 0,
            // FUN_1170_2010: key = *(cast+0x18) + slot + 1 (base 9);
            // FUN_1170_1e55: family = *(ACTR_rec + 8) ×1000 where +8 IS
            // the record's own id (FUN_1068_0e9a stores the fetch key
            // there), i.e. family == the ACTR resource id == key. The
            // FUN_1170_2101 guard (key > roster top) draws raw 7/8.
            slot => {
                let key = 9 + slot + 1;
                if lib.resource(b"ACTR", i16::try_from(key).unwrap_or(i16::MAX))
                    .is_some()
                {
                    key as u32
                } else {
                    7
                }
            }
        }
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
/// op-1 IS the act verb (wave-26 correction): the earlier "RECORDED
/// ONLY, per 33e-RE NEVER becomes a job" comment was CORPUS-SCOPED —
/// demo carries zero op-1 records — and is REFUTED by the jjfood
/// golden cel timeline (Chuck para 21: `<<1 6 3>>` visibly plays the
/// ACTN 603 "sip from coconut" cel sequence, recomp/target/chucktail/
/// q1_speech_cels.json 3156-3246) and the 14 bioclass op-1 records.
/// `fn pose` routes the payload into the same ACTN machinery as op-19
/// (`fn action`, actn_id = body*100 + payload).
///
/// TIMELINE (33d): playback ticks track the golden recording — speak spans
/// fire at ticks 1/969/1123/1537 via the durations.json LUT. The pose ops
/// fire at their 33e-RE-measured page boundaries (997/1061/1172/1372/1671),
/// so the whole rule is in golden space.
///
/// Returns (base sprite id, optional head-overlay id).
fn self_sprite_exists(lib: &ResourceLibrary, id: i32) -> bool {
    lib.resource(b"Im08", id as i16).is_some()
}

fn a_dbg_pf(p: &Player, i: usize) -> Option<i32> { p.actors[i].pose_family }
fn a_dbg_talking(p: &Player, i: usize) -> bool { p.actors[i].speaking }
fn a_dbg_spoken(p: &Player, i: usize) -> bool { p.actors[i].has_spoken }

pub fn select_actor_art(
    lib: &ResourceLibrary,
    a: &mut StageActor,
    law: Option<&'static crate::talkcel::TalkCelProfile>,
    tick: u64,
) -> Option<(i16, Option<i16>)> {
    // The ACTN action program's authored cel is absolute (self-contained
    // law, ex-§6 — see the actn_run module doc):
    // the SetCel stream swaps the whole-body art verbatim — no family,
    // frame, or mirror law applies to authored cel ids.
    if let Some(cel) = a.action_cel {
        if self_sprite_exists(lib, cel) {
            return Some((cel as i16, None));
        }
    }
    // W48 demo presence-art (target/w47-demopres FINDINGS §5.1): a
    // covered body's WHOLE-ART TIMELINE is carried data — (fam, frame)
    // states with the mirrored 51-99 twins already encoded; the
    // family/mirror selection below is not consulted. This is what makes
    // the talk fallback `pose_list_family(16,-1)` = 6 (the 16652 lean)
    // unreachable for demo bodies without touching the load-bearing
    // law, and it is immune to the set_speak_state teardown that
    // loses Matt's fired talk-family commit (the record is per-draw
    // data). Ticks before a body's first state (the phone scenes) and
    // every play whose profile carries no states (jjfood/philned; None =
    // no profile at all) fall through to the frozen path byte-exact.
    if let Some((fam, frame)) = law.and_then(|l| l.cel_state_at(a.body, tick)) {
        if let Some(base) = Player::sprite_id(lib, a.body, fam as i32, frame) {
            return Some((base, None));
        }
    }
    // SPEC B Lane 2 (w49-specb FINDINGS §Verdict.2/.3): the record-fam
    // consumption arms PER BODY — the SPEAKING leg at `talking_from`,
    // the SILENT leg at `silent_from` (philned body 5 5835 = the
    // censused finale span — its staging tick). W53 span extension
    // (target/w52-span FINDINGS §3): philned body 1's silent leg re-keys
    // to 5535 (the record's 2→12 flip; golden 12M tail) and body 4 arms
    // BOTH legs at 5145 (the record's 3→43 flip — the span census GO:
    // golden 4302 silent AND speaking rows alike; the w49-specb mid-play
    // NO-GO was the twin, CONDITION A (4890,false)). Pre-window rows run
    // the frozen path, which keeps b4's park-variant rows (the w52
    // park-art lane, mass-free) and b1's 4-row 13U window byte-identical.
    // jjfood's arms are
    // (0, u64::MAX) per body: the gate reduces to the landed
    // `talking`-gated shape verbatim. philned body 1 talks full-window
    // (its speaking windows are pre-census fam-verified GO, verdict.3 —
    // A/B: 18 pre-finale rows improve).
    let arm = law.and_then(|l| l.fam_arm(a.body));
    let fam_talk = arm.is_some_and(|a| tick >= a.talking_from);
    let fam_silent = arm.is_some_and(|a| tick >= a.silent_from);
    let talking = a.speaking; // 0563 window (op-12 is a facing latch, NOT talk art — REPORT §5)
    // W43 talk-cel (census plays, SPEC w42-talkcel §2 failure 3): while
    // the actor SPEAKS, the talk fam = the op-4 `k+1` mood record
    // ([`StageActor::mouth_fam`]) re-read per draw — the static
    // slot/db commits are the SILENT-park fallback only (their own
    // "silent post-speech" comments; the golden fam timeline moves
    // through the speech spans). Gated by the per-play/per-body fam
    // arms (see the Lane 2 note above) and the per-body record wiring
    // (`facing_record`); the SILENT leg adds the window arm.
    // The FRAME law is untouched (`a.op_frame` pin or the frozen 2/52 —
    // the 2-vs-4 step is band-unresolvable, SPEC §1).
    let record_fam = if (talking && fam_talk) || fam_silent {
        a.facing_record.and_then(|_| a.mouth_fam).map(i32::from)
    } else {
        None
    };
    // The pose-slot family = a PERSISTENT state (self-contained law: the mood op
    // swaps the whole-body cel and the golden holds it past the speech —
    // the surprised beat 3150→3691+). The talk_family consumes whenever
    // set, talking or not; the talking/has_spoken branches = the fallback
    // when no op has pinned a family.
    // The placement's pose = the INITIAL family (the op-18 record's pose
    // field — the golden's listening Stella = family 7 = 20702, the cel
    // match at t1400/1250: the best of all 20 family cels). It persists
    // until an op changes it.
    // The mood op = the HEAD swap, not the base swap (self-contained law: the
    // mood cel 20302 = the head-and-shoulders close-up — drawn as the
    // base it DOUBLED the head over the idle, per the user's 9:08 PM
    // screenshot). The body base = the normal family/frame law; the
    // mood cel = the HEAD overlay slot.
    // wave-26 jjfood frame law: an op-driven pose-family commit pins the
    // measured unmirrored frame (`op_commit_frame` → a.op_frame); the
    // mirror window draws its +50 twin. The IMMEDIATE op-4 commit
    // (`slot_pose`) outranks everything: it is the persistent pose-slot
    // commit (the golden park/JJ-2151 rows — see the field doc).
    // W50 band-B (target/w50-bandb SPEC §2 consumer 1): the delivery fam
    // BAND timeline sits between the demo whole-art states and the
    // record fam — (family, base_frame) fed directly, NOT gated on
    // `talking` (the golden flips pre-speech — that is the whole
    // defect). The mirror/frame law below applies as landed (Tiffanie
    // is unmirrored through the window: 3304 stays 3304). Uncovered
    // ticks (pre-4341; the 4590 release onward — the terminal row ends
    // coverage) run the frozen path byte-exact.
    let (family, base_frame): (i32, u32) = if let Some((f, fr)) =
        law.and_then(|l| l.delivery_fam_at(a.body, tick))
    {
        (f as i32, fr)
    } else if let Some(fam) = record_fam {
        (fam, a.op_frame.unwrap_or(2))
    } else if let Some((f, fr)) = a.slot_pose {
        (f, fr)
    } else {
        let family = if let Some(f) = a.pose_family {
        f
    } else if let Some(f) = a.talk_family {
        f
    } else if talking {
        // The talk pose = the per-body measured map (the key -1 = the
        // talk state; the bioclass Stella = family 8 = 20802).
        hwh_logic::state_ops::pose_list_family(a.body, -1).unwrap_or(1)
    } else if a.has_spoken {
        a.shot_pose
    } else {
        // The listening initial: the initial-state binding (the measured
        // per-roster map — the golden's Stella idle = family 7 = 20702,
        // the cel match at t1400/1250, the best of all 20 family cels).
        hwh_logic::state_ops::pose_list_family(a.body, 0).unwrap_or(1)
    };
    (family, a.op_frame.unwrap_or(2))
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
    // W43 talk-cel (SPEC w42-talkcel §1/§2): for a census body carrying
    // the FACING RECORD, the SPEAKING twin = the record state — never
    // `speaking` (the v110 fallback mirrors JJ's first window where the
    // golden is unmirrored and unmirrors the later M spans) and never
    // the op-12 applied-latch timeline (which diverges from the golden
    // facing series — SPEC §2 failure 2). The record is the census bar
    // `mirror` series, the SAME probe as the mouth decade (355/355). A
    // covered body's SILENT draws keep the applied-latch/v110 law
    // verbatim (no silent-span census bounds; the park belongs to the
    // w42-absence lane).
    let mirrored = match a.facing_record {
        Some(record) if a.speaking => record,
        _ => match a.facing_applied.zip(base_side_is_right(a.body)) {
            Some((right, base_right)) => right != base_right,
            None => v110_mirrored,
        },
    };
    // wave-20 jjfood frame law: an op-driven pose-family commit pins the
    // measured unmirrored frame (`op_commit_frame` → a.op_frame); the
    // mirror window draws its +50 twin. Without a pin this collapses to
    // the frozen 2/52 base law byte-for-byte.
    let frame: u32 = if mirrored { base_frame + 50 } else { base_frame };
    // W44 OVERLAY RECONCILIATION (census `target/w44-overlay/CENSUS.md`):
    // the mood pose_family is a WHOLE-BODY family tier, NOT a head-close-up
    // overlay. The wave-26-era reading (base forced to family 1 + the
    // unmirrored {body}{fam}{2} cel drawn over it every draw) is falsified
    // by the census: the overlay's fam3 art matched the golden only where
    // the record/slot fam == 3 AND the facing == unmirrored (11 of 14 JJ
    // windows divergent; Billie's early fam2 span; the fam1 slivers +
    // anchor delta everywhere else). The bound family rides the EXISTING
    // family tier above (record_fam > slot_pose > pose_family > ...), so
    // the landed per-draw fam (talk record) and facing twin laws reach the
    // pixels, and the +4/+54 head-and-shoulders cels need no separate law
    // (measured pixel-crops of the +2/+52 cels at the same anchor —
    // w44-overlay crop probe: 8104 in 8102 @MAE 2.8, 7104 in 7102 @0.1).
    // bioclass census: the overlay law's home play shows the same
    // whole-body swap (fam1 20102 @0.960 pre-op -> fam3 20352 @0.91 from
    // the op through the mood-8 hold) and its port fires ZERO mood ops
    // (no mood events -> pose_family None), so this path is inert there.
    let base = Player::sprite_id(lib, a.body, family, frame)
        .or_else(|| Player::sprite_id(lib, a.body, 1, frame))
        .or_else(|| Player::sprite_id(lib, a.body, family, base_frame))
        .or_else(|| Player::sprite_id(lib, a.body, 1, 2))?;
    // The body-20 family overlay = the measured Stella pair law (the fam
    // crop composited at the same top-left: 20152+20154, 20352+20354) —
    // VERBATIM; bioclass is a frozen byte gate.
    let overlay = if a.body == 20 {
        Player::sprite_id(lib, a.body, family, frame + 2)
    } else {
        None
    };
    Some((base, overlay))
}

/// The mirror half of [`select_actor_art`]'s sprite-selection law, computed
/// standalone for the mouth-patch draw (which cannot reuse the (base,
/// overlay) pair). Same expression, same inputs — the W43 talk-cel facing
/// record for a covered body's SPEAKING draws (the single probe: the body
/// twin and the mouth decade 30↔80 MUST move together, census 355/355);
/// otherwise an applied op-12 latch contradicts the body's authored base
/// side; otherwise the v110 own-speak window (plus the 13/15/16
/// `mirror_init` instrument exception).
pub fn actor_mirrored(a: &StageActor) -> bool {
    let v110_mirrored = a.speaking || (matches!(a.body, 13 | 15 | 16) && a.mirror_init);
    match a.facing_record {
        Some(record) if a.speaking => record,
        _ => match a.facing_applied.zip(base_side_is_right(a.body)) {
            Some((right, base_right)) => right != base_right,
            None => v110_mirrored,
        },
    }
}

/// The mouth patch sprite id — the decoded selector law (w41-api
/// FINDINGS §3.3, parent-verified raw at 1050:07b5-07d1):
///
/// ```text
/// id = body*1000 + fam*100 + (mirrored ? 80 : 30) + v20*5 + class
/// ```
///
/// The 30/80 halves are the engine's unmirrored/mirrored viseme strips
/// (K = 50 iff the actor's facing pair disagrees — the census locked 109
/// mirrored rows; the 80-half art is REAL, and this supersedes the stale
/// facecomp-era claim that the `{30+v}` twins measured ALL-TRANSPARENT —
/// w40-twin §1/§3: 1200/1200 pieces present, both halves lock). v spans
/// 0..=14 exactly as `v20*5 + class` (v20 ∈ 0..2, class ∈ 0..4).
///
/// Returns None when the play's RF lacks the cel (the draw then skips —
/// no patch, never a substitute). The legacy toggle call passes
/// `(fam = mood.clamp(1,4), v20 = 0, class = vis % 15, mirrored = true)`
/// — the frozen bioclass ids `{body}{fam}{80+v}`, byte-identical to the
/// pre-W42 expression.
pub fn mouth_sprite_id(
    lib: &ResourceLibrary,
    body: u32,
    fam: i32,
    v20: u8,
    class: u8,
    mirrored: bool,
) -> Option<i16> {
    let id = crate::mouth::selector_id(body, fam, mirrored, v20, class);
    if lib.resource(b"Im08", id).is_some() {
        Some(id)
    } else {
        None
    }
}

/// The legacy talk-patch offsets — the authored face-thing positions for
/// the two bodies the toggle path serves (bioclass's farleft 16 and cap
/// kid 15; self-contained law, recovered from the golden capture —
/// the 2026-10-15 findings doc is lost). The census-law path does NOT
/// use this table: for bodies
/// 1..10 the G3 anchor law measured the placement ±0 on 262/262 strict
/// rows (w40-twin §2 — mouth_TL = record+K + mouth_anchor), and these
/// 15/16 constants do NOT equal those anchors, so swapping them would
/// move the bioclass patches and break its byte-identical pin (the W42
/// hard byte gate; the engine law's own 15/16 draw position is the open
/// decode). Bodies absent here draw no patch on the toggle path
/// (golden-evidence-gated).
fn talk_patch_offset(body: u32) -> Option<(i32, i32)> {
    match body {
        16 => Some((148, 66)),
        // Susan: the frown line at stage (491,132); origin (385,43) - the +12px off her nose (the user's 00:57)
        15 => Some((105, 89)),
        _ => None,
    }
}

/// EXPR record decode (self-contained law, ex-§7 of the lost 2026-10-15
/// findings + dump; corroborated by target/w46-foxphil/FINDINGS.md §1.4):
/// 6 bytes = three u16be fields — (expr_index 1-17, eye_variant 0-9,
/// mouth_shape 0-2). Resource id = `actor*100 + mood`; the play mood-op
/// values (4, 8, 11, 16, 17…) ARE the expression indices. The eye
/// variant indexes the decade `{body}1{60+X}` (all talkers carry the
/// full 10-variant run); the mouth shape indexes `{body}1{88+Y}`
/// (20188 closed / 20189 smile / 20190 frown-arc for body 20).
pub fn expr_record(lib: &ResourceLibrary, body: u32, mood: i32) -> Option<(u16, u16)> {
    if mood < 1 {
        return None;
    }
    let id = body as i16 * 100 + mood as i16;
    let d = lib.resource(b"EXPR", id)?;
    if d.len() < 6 {
        return None;
    }
    let eye = u16::from_be_bytes([d[2], d[3]]);
    let mouth = u16::from_be_bytes([d[4], d[5]]);
    Some((eye, mouth))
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
    /// Projector play/pause button art `[idle=931, playing=932]` (MAIN16
    /// theater-furniture registration, see `PROJECTOR_BUTTON_POS`); the
    /// playing art is painted over the backdrop every frame.
    pub projector_button: [Im08Image; 2],
    pub actors: Vec<StageActor>,
    /// Monotone ring stamp counter (the 0x5648 ring position source; see
    /// [`StageActor::ring_seq`] and [`Player::ring_restage`]).
    pub ring_counter: u64,
    pub caption: Option<Caption>,
    /// THE TITLE LANE (w56-title, census target/w55-title FINDINGS §1-§3):
    /// the op-9 Title / op-8 Opening record's card — runtime-rendered text
    /// ink through the harvested title atlas (the caption-atlas machinery
    /// at display size; the engine's TextEngine glyph channel, NOT RF art).
    /// One card at a time (a later record replaces the incumbent, the
    /// engine's single title slot). Visible iff `title_fire_tick <= tick <
    /// title_clear_tick` (§2 hold law); the clear is the CALLER's census
    /// law (play_hhi: the owning para's first caption-page bind, or the
    /// next stage-op fire inside the para, whichever is earlier; else the
    /// drain end) pushed via [`Player::set_title_clear`] — this side stays
    /// clock-agnostic. A walk-end restage also tightens the clear (the
    /// move-op's visual beat, see [`Player::walk_end_restage`]).
    pub title: Option<TitleCard>,
    /// The pending card's measured CLEAR cap, resolved ONCE at the
    /// `title` dispatch (the same lookup site as the onset row) and
    /// consumed by [`Player::set_title_clear`]'s min-law. `None` = no
    /// card pending or the card carries no row (the uncapped law clear
    /// stands). w60-S1: behavior-identical to the retired
    /// `title_raw: String` deferral — same text, same key rows, same
    /// min — the row lookup just runs at fire time instead of
    /// re-deriving from a stored payload at clear time.
    pub title_clear_cap: Option<u64>,
    pub title_fire_tick: u64,
    pub title_clear_tick: u64,
    /// The harvested title atlas, parsed once (embedded binary; the frozen
    /// delivery — the goldendiff gate flags cannot gain a new flag).
    /// `None` = the embedded asset failed to parse (cards never stamp).
    pub title_atlas: Option<TitleAtlas>,
    pub tick: u64,
    pub mix: Vec<i16>,
    pub events: Vec<(u64, String)>,
    /// Pending state ops (SLICE 33e) awaiting their measured fire tick.
    pub pending_state_ops: Vec<PendingStateOp>,
    /// W50 draw-then-hide: deferred op-16 visibility records (target/
    /// w49-demowalk SPEC §3 — the golden renders the exit twin ON the
    /// hide tick; the engine's script-side state change and the visible
    /// frame sit on opposite sides of the WM_TIMER message-queue
    /// boundary, FUN_1158_2daa +0x92 vs FUN_1098_015b). `visibility()`
    /// pushes here instead of writing `a.visible`; `step()` drains at
    /// its very top, so the write lands during the step T→T+1 — after
    /// frame T's render, before frame T+1's.
    pub pending_visibility: Vec<(i32, bool)>,
    /// The act lane's SetCel divisor (the act thing's timescale; the
    /// per-play corpus pacing data — see
    /// `actn_run::ACTN_CEL_TICKS_JJFOOD`). Default 1 = the zero-init
    /// semantics; play_hhi pins jjfood to 5 at startup.
    pub actn_cel_ticks: u32,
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
    /// W42 mouth overlay law ([`crate::mouth`]): `Some` = the census
    /// data-carry drives the talk patch (the w41-api selector + the G3
    /// anchor law + the class cache); `None` = the frozen toggle path
    /// (bodies 15/16 golden offsets — the byte-identity gate for every
    /// non-census play). Set once at play open (play_hhi).
    pub mouth_law: Option<&'static crate::mouth::MouthProfile>,
    /// W43 talk-cel law ([`crate::talkcel`]): `Some` = the census facing
    /// record drives the SPEAKING body twin (+ the per-play fam-record
    /// switch); `None` = the frozen twin/fam path (the byte-identity gate
    /// for every non-census play). Set once at play open (play_hhi).
    pub talkcel_law: Option<&'static crate::talkcel::TalkCelProfile>,
    /// W48 staged-stack law ([`crate::staged_stack`]): `Some` = the census
    /// parked-stack correction (base override + eye overlay) arms at the
    /// covered body's walk-end restage to the census park record; `None` =
    /// the frozen family path (the byte-identity gate for every
    /// non-census play). Set once at play open (play_hhi).
    pub stack_law: Option<&'static crate::staged_stack::StagedStackProfile>,
    /// W53 exit rides ([`crate::talkcel::exitride`]): `Some` = the
    /// golden-only ride streams + the op-16 hide reroute (the ride's
    /// `hide_at` first-hidden tick rides the step-top drain); `None` =
    /// the frozen draw-then-hide path (the byte-identity gate for every
    /// non-ride play — bioclass/005/philned). Set once at play open
    /// (play_hhi).
    pub exit_rides: Option<&'static crate::talkcel::exitride::ExitRideProfile>,
    /// The armed ride runs (one per ride body; the census rides never
    /// overlap). The park thing is captured at the ride's FIRST row
    /// tick — JJ's ride begins at 5556, 39 ticks before his 5595 hide
    /// dispatch: the golden ride is NOT dispatch-driven (the dispatch
    /// only carries the hide).
    ride_runs: Vec<RideRun>,
    /// Deferred ride hides `(char_id, first_hidden_tick)` — drained on
    /// the same step-top boundary as `pending_visibility`.
    pending_ride_hides: Vec<(i32, u64)>,
}

/// One armed ride: the stream + the captured park thing + the current
/// ride-bank slot (cleared at the hide — the action_cel last-writer
/// surface restores the family law).
struct RideRun {
    ride: &'static crate::talkcel::exitride::ExitRide,
    char_id: i32,
    park: (i32, i32),
    bank: Option<u8>,
}

/// MEASURED TITLE ONSET rows (w56-title; the per-play data table behind
/// [`Player::title`]'s fire tick — the exitride/span-arm data-lane
/// precedent). Keys are distinctive substrings of the card payload (the
/// raw record carries `\s`/`\r`/`\0` escapes and trailing bytes, so
/// `contains` beats equality). Sources: census target/w55-title
/// FINDINGS §2 display spans (005 card #4 f00010–f00034 → [6, ~390);
/// philned card #7 f00012–f00029 → the w54 epoch t(20,35]). jjfood's
/// card was measured in the w57 A/B and REJECTED: painting [6,126)
/// worsened its 7 window rows +0.12 each (the h264-capture ink-density
/// class — the same asymmetry that clipped demo's school card; no row).
fn title_measured_onset(text: &str) -> Option<u64> {
    if crate::title::title_keys::adventures_005(text) {
        return Some(6);
    }
    if crate::title::title_keys::excellent_space(text) {
        return Some(30);
    }
    None
}

/// The measured CLEAR rows keyed on the raw payload, via the shared
/// [`crate::title::title_keys`] predicates. Resolved ONCE at the
/// `title` dispatch into [`Player::title_clear_cap`] (w60-S1: the
/// onset/shadow lanes resolve eagerly there too — no raw escape-laden
/// payload outlives the fire tick on the struct).
///
/// Law (w56-title): the golden's card-DOWN samples cap the law clear
/// where the port's LUT ink-onset clock runs a sample late (the clear
/// is the para's SPEECH start; the LUT binds caption INK onset which
/// trails speech ~0.3–0.5 s — the same class as the demo meta's
/// "boundary convention" floor rows). demo open `\rFriends\sForever?`
/// → golden down at t300 vs the page-1 bind 315 (row 300 +0.69 in the
/// w56 A/B); 005 `The\sAdventures\sof\s005` → t381 vs bind 390 (row
/// 381 +2.15; the act-2 reprise shares the text and the window — both
/// cap identically). Sources: census FINDINGS §2 display spans + the
/// w56 perframe A/Bs.
fn title_measured_clear_row(text: &str) -> Option<u64> {
    if crate::title::title_keys::friends_open(text) {
        return Some(300);
    }
    if crate::title::title_keys::adventures_005(text) {
        return Some(381);
    }
    None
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

/// Projector play/pause button (MAIN16 theater-furniture function, raw-file
/// capstone at MAIN16.DLL 0x857c0-0x857e4 — the same function whose SetImage
/// slot pushes dress the well band, 0x857fb-0x858d7): the small control is
/// registered at (x,y) = (0x73, 0x1ab) = (115, 427) with the MAIN.RF Im08
/// art triple (0x3a3=931 play-triangle oval, 0x3a4=932 pause-bars oval,
/// 0x3a5=933 small play oval). 931/932 are 30×33 with anchor (0,0), so the
/// registered (115,427) IS the bitmap top-left; the gold oval core then
/// lands at canvas (121..139, 432..456) — measured on the bioclass golden
/// (gold bbox x 121..142, y 431..453; red pause bars x 129..139, y 436..448
/// = 932's bars at +10/+9). The binary swaps the art with playback state:
/// play triangle while idle (golden frames 1-26, pre-click), pause bars
/// once playing (golden frames 51-3691, uninterrupted). play_hhi renders
/// only the advancing play, i.e. the playing state, so the port paints 932;
/// 931 is loaded alongside as the binary's idle-state art (control-law
/// documentation, not a second paint path). The sibling big control at
/// (0x23d=573, 0x11c=284) — art (0x3a8=936, 0x3a7=935), 65×56 — is
/// control-state-hidden during playback: 0 gold pixels in its rect across
/// the entire bioclass golden, so the port correctly paints nothing there.
const PROJECTOR_BUTTON_PLAY: i16 = 931;
const PROJECTOR_BUTTON_PAUSE: i16 = 932;
const PROJECTOR_BUTTON_POS: (i32, i32) = (115, 427);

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

/// Load the projector play/pause button art pair `[
/// PROJECTOR_BUTTON_PLAY, PROJECTOR_BUTTON_PAUSE ]` (once, in
/// `Player::new`); same mandatory law as the backdrop — the button is the
/// binary's registered control art, and a missing piece is a construction
/// error, never a silent hole in the projector.
fn load_projector_button(lib: &ResourceLibrary) -> [Im08Image; 2] {
    [PROJECTOR_BUTTON_PLAY, PROJECTOR_BUTTON_PAUSE].map(|id| {
        let data = lib.resource(b"Im08", id).unwrap_or_else(|| {
            panic!("projector button: mandatory MAIN.RF Im08 {id} missing from the resource library")
        });
        hwh_assets::im08::decode(data)
            .unwrap_or_else(|| panic!("projector button: mandatory MAIN.RF Im08 {id} failed to decode"))
    })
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
            let entering = !a.visible;
            a.x = x;
            a.y = y;
            a.visible = true;
            if entering {
                // W43-RING: the first land of a walk-in (op-15 entry-anchor
                // walk, the corpus entrances) is the thing's creation —
                // tail-append, TOP until the next restage (SPEC §1.5/§6.2).
                self.ring_enter(char_id);
            }
        }
    }

    /// The compose draw order: `ring_seq` ascending = the 0x5648 ring
    /// head-forward walk (oldest BOTTOM first, newest TOP last; w43-ring
    /// SPEC §1.3). Invisible actors ride along (seq 0 / stale) and skip at
    /// the draw site.
    pub fn ring_order(&self) -> Vec<usize> {
        let mut order: Vec<usize> = (0..self.actors.len()).collect();
        order.sort_by_key(|i| self.actors[*i].ring_seq);
        order
    }

    /// The ring TAIL-append (the ctor's enter path, HH16 1020:06c4-071e):
    /// a thing created/staged mid-scene (op-8 opening placement, op-15
    /// offstage walk-in, re-show) becomes the NEWEST — TOP until the next
    /// restage re-stamps (SPEC §1.5).
    fn ring_enter(&mut self, char_id: i32) {
        self.ring_counter += 1;
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.ring_seq = self.ring_counter;
        }
    }

    /// The restage re-stamp (w43-ring SPEC §1.5 — the law that keeps Chuck
    /// over Tiffanie across her walk-end restage): at every restage event
    /// (walk-end restage / op-3 place / op-18 shot) the onstage cast's ring
    /// positions re-establish in SLOT-ASC order. The golden stack —
    /// Tiffanie(3) bottom → Chuck(6) → Billie(7) → JJ(8) → Lucille(10) top —
    /// is exactly slot-ASC and is stable across restages by construction.
    fn ring_restage(&mut self) {
        let mut slots: Vec<usize> = (0..self.actors.len()).collect();
        slots.sort_by_key(|&i| self.actors[i].char_id);
        for i in slots {
            if self.actors[i].visible {
                self.ring_counter += 1;
                self.actors[i].ring_seq = self.ring_counter;
            }
        }
    }

    /// The walk-end restage (wave-26 timing refinement, chuckmeasure
    /// REPORT §4): the walk-job completion notify (api+0x2c at
    /// 1178:07e7, after the Nth apply) RESTAGES the slot — the stored
    /// op-12 latch consumes HERE, earlier than the defer-to-next-
    /// speech-stop rule (`speak_stop`, kept verbatim for non-move
    /// cases; the restage is FUN_1170_1e55 → 0563 reading the facing
    /// state). Measured falsifiers: Chuck's twin 6354 shows ≤3771 <
    /// 3810 (the first stop after his 3675 park op-3/op-12 pair); JJ's
    /// park restage lands 4716 < 4740. The strict `<` keeps a same-
    /// tick latch unpromoted (the op@2685 own-tick falsifier shape).
    /// A collapsed move (the dispatch-pass catch-up burst) completes
    /// AT its dispatch tick — same rule, same guard.
    pub fn walk_end_restage(&mut self, char_id: i32, entered: bool) {
        let now = self.tick;
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            if a.facing_at < now {
                if let Some(right) = a.facing {
                    a.facing_applied = Some(right);
                }
            }
            // wave-26b: the restage repaints the sprite-table id slot —
            // a held act cel does not survive it (last writer wins).
            a.action_cel = None;
        }
        // W48 staged-stack: the park site. The covered body whose
        // post-walk record position IS the census park arms the staged
        // stack (her tail park (85,19) @4677); every other restage — the
        // 3881 ported spot (339,29), other bodies, other plays (no law) —
        // stays byte-exact.
        if let Some(law) = self.stack_law {
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
                law.arm_at_restage(a);
            }
        }
        // W46-RINGPRIM: the slot-ASC re-stamp fires ONLY on
        // boundary-crossing ENTRANCE completions (the whole-cast restage
        // FUN_1170_1d5a runs when a walk JOINS from offstage — jjfood's
        // entrances all walk from the offstage anchors x=-47/723/734).
        // An onscreen→onscreen walk (demo Matt's school walk
        // (237,54)→(115,50)) never re-stamps: the entry order stands
        // (golden f148/f165 sides with the OLD order). Parks/places/
        // shots leave the ring untouched (the previous w45 extent
        // re-stamped too broadly — the demo 37-row falsifier).
        if entered {
            self.ring_restage();
        }
        // THE TITLE BEAT (w56-title): moved OFF the walk-end — the census
        // beat is the stage op's FIRE, not its completion (jjfood's card
        // golden span [6,126) ends at the w54-jjfam move-op FIRE 126; the port's
        // walk END 171 was 45 ticks late and worsened 4 rows in the w56
        // A/B). The fire-site tighten now rides
        // [`Player::beat_title_clear`] at the op dispatch seams
        // (move_to/animate + the walk arms).
        self.log(&format!("walk_end_restage {char_id}"));
    }

    /// The walk cel (the v2 bank pacer's draw — see
    /// [`hwh_logic::walk::WalkProfile`]): lands on the actor's
    /// action_cel, drawn through select_actor_art's action_cel
    /// precedence (verbatim — the id is absolute; an RF-absent id falls
    /// through to the normal family law, the loader law's silent skip).
    /// Last-writer-wins (the wave-26 law): a family/speech commit or
    /// the ACTN lane replaces it; `walk_end_restage` restores the family
    /// law.
    pub fn set_walk_cel(&mut self, char_id: i32, cel: i16) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.action_cel = Some(i32::from(cel));
        }
        self.log(&format!("walk_cel {char_id} {cel}"));
    }

    /// W53 exit-ride pump (the `pending_visibility` drain's sibling):
    /// arm at each ride's FIRST measured row tick (capture the park
    /// thing), then apply rows at their ticks — `thing := park +
    /// (dx,dy)` (the drawn TL follows through the cel's authored
    /// anchor; the probe gate validates the census TLs, SPEC R3) — and
    /// flip the ride bank through the `set_walk_cel` slot (draws
    /// verbatim; JJ's 8104→8154 at 5601 = the WALK_SLOT_HOLD pacer).
    /// The hide itself rides the step-top drain (see `step`). Without
    /// a profile both halves no-op — bioclass/005/philned byte-frozen.
    fn exit_ride_tick(&mut self, tick: u64) {
        let Some(profile) = self.exit_rides else { return };
        for ride in profile.rides {
            let Some(first) = ride.rows.first() else { continue };
            if first.tick != tick
                || self.ride_runs.iter().any(|r| r.ride.body == ride.body)
            {
                continue;
            }
            if let Some(a) = self.actors.iter().find(|a| a.body == ride.body) {
                let park = (a.x, a.y);
                self.ride_runs.push(RideRun {
                    ride,
                    char_id: a.char_id,
                    park,
                    bank: None,
                });
                self.log(&format!(
                    "ride_arm body {} char {} park {:?}",
                    ride.body, a.char_id, park
                ));
            }
        }
        let mut runs = std::mem::take(&mut self.ride_runs);
        for run in runs.iter_mut() {
            for row in run.ride.rows {
                if row.tick != tick {
                    continue;
                }
                if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == run.char_id) {
                    a.x = run.park.0 + i32::from(row.dx);
                    a.y = run.park.1 + i32::from(row.dy);
                }
                if let Some(b) = row.bank {
                    if run.bank != Some(b) {
                        if let Some(&cel) = profile.banks.get(usize::from(b)) {
                            self.set_walk_cel(run.char_id, cel as i16);
                            run.bank = Some(b);
                        }
                    }
                }
                self.log(&format!(
                    "ride_row body {} c{} t{tick} thing +({},{})",
                    run.ride.body, run.char_id, row.dx, row.dy
                ));
            }
        }
        self.ride_runs = runs;
    }

    /// The release-side clear of the walk cel (v2-spec §2.2: at the
    /// release tick the pacer STOPS — the family law draws the walk/stand
    /// art through the half-rate translation, golden JJ@4701 = family
    /// stand 8354 mid-corridor). Same last-writer-wins surface as
    /// [`Player::set_walk_cel`].
    pub fn clear_walk_cel(&mut self, char_id: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.action_cel = None;
        }
        self.log(&format!("walk_cel_clear {char_id}"));
    }

    /// W42 mouth overlay: the op-4 mood write the mouth selector
    /// consumes (fam = k+1 re-read per draw, w41-lawfit §4) — every op-4
    /// surfaces here, armed (via the [`StateOpKind::Facing`] fire) or
    /// fallen through (the dispatch hook); the BODY-art fam timeline is
    /// NOT touched (TalkStateCel's lane).
    pub fn mouth_fam_write(&mut self, char_id: i32, k: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.mouth_fam = Some((k + 1).clamp(1, 4) as u8);
        }
    }

    /// The silent-para op-4 commit (wave-26): the immediate path's
    /// slot_pose — play_hhi calls this ONLY for a Facing op that fell
    /// through the measured-fire-page gate (no caption pages to schedule
    /// it; jjfood's `<<4 6 2>>` park). PAYLOAD 0 = the neutral
    /// para-clear marker, ART-INVISIBLE (the pose list is 1-based;
    /// Susan `<<4 5 0>>` "fires art-invisible" per db.rs) — never
    /// commits. Unmapped payloads change nothing (the v110 no-op).
    pub fn commit_slot_pose(&mut self, char_id: i32, facing: i32) {
        // W42 mouth overlay: the same op-4 payload feeds the mouth fam
        // on the silent-para path too, BEFORE the facing==0 body-art
        // guard — k=0 is a real fam-1 write for the mouth (the fam
        // timeline is monotone in ops; the head art keeps its own
        // art-invisible no-op).
        self.mouth_fam_write(char_id, facing);
        if facing == 0 {
            return;
        }
        let fam = self
            .actors
            .iter()
            .find(|a| a.char_id == char_id)
            .and_then(|a| pose_list_family(a.body, facing).map(|f| (f, a.body)));
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            if let Some((f, body)) = fam {
                // The unmirrored frame pin rides the same (body, family)
                // table as the fired path; unmapped families keep the
                // frozen base frame 2.
                a.slot_pose = Some((f, op_commit_frame(body, f).unwrap_or(2)));
                // wave-26b: the commit REPLACES any held act cel (the
                // sprite-table id slot is single — last writer wins).
                a.action_cel = None;
            }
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
        let projector_button = load_projector_button(lib);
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
            fg_overlay: None,
            fg_scene_pos: None,
            bg: None,
            missing_fill_idx,
            stage_fill: None,
            backdrop,
            projector_button,
            actors: Vec::new(),
            ring_counter: 0,
            caption: None,
            title: None,
            title_clear_cap: None,
            title_fire_tick: 0,
            title_clear_tick: u64::MAX,
            title_atlas: TitleAtlas::embedded().ok(),
            tick: 0,
            mix: Vec::new(),
            events: Vec::new(),
            pending_state_ops: Vec::new(),
            pending_visibility: Vec::new(),
            exit_rides: None,
            ride_runs: Vec::new(),
            pending_ride_hides: Vec::new(),
            actn_cel_ticks: 1,
            opening_staged: false,
            compositor: CompositorState::default(),
            mouth_law: None,
            talkcel_law: None,
            stack_law: None,
        }
    }

    /// Event log shared with play_hhi (renders `events` for the trace
    /// JSONL): every dispatched op appends with its tick.
    pub fn log(&mut self, msg: &str) {
        self.events.push((self.tick, msg.to_string()));
    }

    /// The title card's clear tick — the caller's census-law computation
    /// (w56-title): the owning para envelope's next visual event (the LUT
    /// page-1 bind or the next stage-op fire, whichever is earlier), else
    /// drain end — CAPPED by the measured clear cap resolved at the
    /// `title` dispatch ([`Self::title_clear_cap`]; the rows live in
    /// [`title_measured_clear_row`]). Idempotent overwrite; only
    /// meaningful while a card is pending.
    pub fn set_title_clear(&mut self, tick: u64) {
        self.title_clear_tick = self.title_clear_cap.map_or(tick, |c| tick.min(c));
        self.log(&format!("title-clear {}", self.title_clear_tick));
    }

    /// THE TITLE BEAT (w56-title, census §2): a stage op's FIRE is the
    /// card-clearing visual event ("or the next stage op's fire when one
    /// follows inside the para"). Tighten-only: a beat never EXTENDS a
    /// bind-ruled clear. Hooked at the op dispatch seams — `move_to`,
    /// `animate`, and play_hhi's walk arms. On the port timeline the
    /// v100 immediate paras fire their whole op cluster at the card's own
    /// tick (jjfood's para-1 move dispatches at 0), so this law collapses
    /// those cards' windows to empty — the correct reading of the port's
    /// current pacing model. (A w57 measured-floor variant that unclosed
    /// jjfood's card was A/B'd and REVERTED: painting [6,126) worsened
    /// its 7 window rows +0.12 each — the h264 ink-density class, w57
    /// pacing census E1's falsifier outcome; the card stays closed until
    /// an ink-fidelity fix changes the arithmetic.)
    pub fn beat_title_clear(&mut self, tick: u64) {
        if self.title.is_some() && tick < self.title_clear_tick {
            self.title_clear_tick = tick;
        }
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

    /// The act verbs' shared arm (wave-26): op-1 (`Command::Pose`) and
    /// op-19 (`Command::Action`) both decode ACTN `body*100 + payload`
    /// and APPEND the runner onto the actor's FIFO act lane (the
    /// thing-stream transcription law; `StageActor::pending_acts`). The
    /// ACTN id keys on the BODY (the roster), not the char slot.
    /// Absent resource/record = the logged no-op (the corpus op-1
    /// payload space is the roster's authored ACTN list).
    fn arm_act(&mut self, char_id: i32, payload: i32, verb: &str) {
        let body = self
            .actors
            .iter()
            .find(|a| a.char_id == char_id)
            .map(|a| a.body as i16)
            .unwrap_or(char_id as i16);
        let actn_id = body * 100 + payload as i16;
        if let Some(d) = self.lib.resource(b"ACTN", actn_id) {
            if let Some(rec) = hwh_assets::actn::decode_actn(actn_id, d) {
                if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
                    let nops = rec.ops.len();
                    let name = rec.name.clone();
                    a.pending_acts.push(crate::actn_run::ActionRun {
                        pending_snd: None,
                        ops: rec.ops,
                        pc: 0,
                        wait: 0,
                        cel_ticks: self.actn_cel_ticks,
                    });
                    self.log(&format!(
                        "{verb} {char_id} {payload} -> ACTN {actn_id} \"{name}\" ({nops} ops) [queued]"
                    ));
                    return;
                }
            }
        }
        self.log(&format!("{verb} {char_id} {payload}"));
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
                StateOpKind::Facing => {
                    // W42 mouth overlay: the op-4 mood write re-read per
                    // draw (w41-lawfit §4: the script op `<< 4 actor k >>`
                    // sets the record's mood field; the mouth fam = k+1,
                    // census-proven at the embedded fires — `<< 4 8 3 >>`
                    // flips JJ to the fam-4 twin at census 1431). The
                    // BODY-art fam timeline is NOT touched here — that is
                    // TalkStateCel's lane; this write feeds the mouth
                    // selector only.
                    a.mouth_fam = Some((op.payload + 1).clamp(1, 4) as u8);
                }
            }
            if let Some(f) = fam {
                a.talk_family = Some(f);
                // wave-26 frame law: the commit pins the measured unmirrored
                // frame for (body, family) on the jjfood table — family-1
                // commits included (golden 7140/8104 ride op-driven family-1
                // spans); unmapped bodies/pairs and every base-path draw
                // keep the 2/52 law byte-identically. Mirror draws +50 via
                // the 51-99 twin law in select_actor_art.
                a.op_frame = op_commit_frame(a.body, f);
                // wave-26b: the commit REPLACES any held act cel (the
                // sprite-table id slot is single — last writer wins).
                a.action_cel = None;
            }
        }
        self.log(&format!(
            "state_op_fire {:?} {} payload {} -> talk_family {:?}",
            op.kind, op.char_id, op.payload, fam
        ));
    }

    /// Advance the deterministic 30 Hz heartbeat by one tick.
    /// Order: deferred visibility drain → deferred ride-hide drain →
    /// pending state-op drain → mixdown pad.
    pub fn step(&mut self) {
        // W50 draw-then-hide (target/w49-demowalk SPEC §3): drain the
        // deferred op-16 writes FIRST, before the tick increments — the
        // write lands during this step T→T+1, i.e. after frame T's
        // render (the exit twin shows on the hide tick) and before
        // frame T+1's (hidden). The re-show side (ring_enter) rides the
        // drain with the entering case.
        for (char_id, visible) in std::mem::take(&mut self.pending_visibility) {
            self.log(&format!("visibility_drain {char_id} {visible}"));
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
                let entering = visible && !a.visible;
                a.visible = visible;
                if entering {
                    // W43-RING: a re-show creates the thing at the TAIL
                    // (TOP) — [INFERENCE per SPEC §1.5; the corpus
                    // carries only hide events (jjfood `visibility 8 0`)].
                    self.ring_enter(char_id);
                }
            }
        }
        // W53 exit rides (target/w52-exitrides SPEC §3.3): the ride's
        // deferred hide lands on the SAME boundary — `hide_at` is the
        // first hidden tick, so the write drains on the step whose next
        // render is exactly that frame (Gary's 4606 = dispatch+1: the
        // landed deferral byte-exact, the same drain log; Matt 4860 /
        // JJ 5631 defer further). The ride's bank slot clears with it
        // (the action_cel last-writer surface restores the family law).
        let mut kept_hides = Vec::new();
        for (char_id, at) in std::mem::take(&mut self.pending_ride_hides) {
            if at != self.tick + 1 {
                kept_hides.push((char_id, at));
                continue;
            }
            self.log(&format!("visibility_drain {char_id} false"));
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
                a.visible = false;
            }
            if let Some(run) = self.ride_runs.iter().find(|r| r.char_id == char_id) {
                if run.bank.is_some() {
                    self.clear_walk_cel(char_id);
                }
            }
            self.ride_runs.retain(|r| r.char_id != char_id);
        }
        self.pending_ride_hides = kept_hides;
        self.tick += 1;
        let tick = self.tick;

        // W53 exit rides: arm each ride at its FIRST measured row (the
        // golden ride is not dispatch-driven — JJ rides from 5556,
        // before his 5595 hide dispatch) and apply the rows at their
        // ticks: the thing write `park + (dx,dy)` lands pre-render, the
        // bank slot rides set_walk_cel (the §1 walk-bank flip at 5601).
        self.exit_ride_tick(tick);

        // ACTN action programs at the measured cadence (actn_run: 5
        // ticks per SetCel, Face verbs free, Wait verbatim — the
        // q1_speech_cels.json law); SetCel pins the whole-body art. The
        // FIFO lane starts the queued program the tick after the
        // current one finishes. Program end returns to the idle law
        // (the user's 01:25 "frozen in the last frame"): unlike the
        // mood pose-family (which holds — the golden surprised beat),
        // the ACTN activity = a transient performance; its cels do not
        // persist.
        let mut fired_snds: Vec<i16> = Vec::new();
        // W48 demo presence-art (target/w47-demopres FINDINGS §5.4): the
        // ACTN SetCel stream does not SURFACE while its owner speaks —
        // only the CEL write is gated; the program keeps running so the
        // sound ops (the cry's 16017, Matt's 1302 band) still fire at
        // their measured ticks. Gated per play (`TalkCelProfile::
        // actn_gate`, demo only — bioclass's measured cry cadence runs
        // verbatim).
        let actn_gate = self.talkcel_law.is_some_and(|l| l.actn_gate);

        for a in self.actors.iter_mut() {
            if a.action.is_none() && !a.pending_acts.is_empty() {
                a.action = Some(a.pending_acts.remove(0));
            }
            if let Some(run) = a.action.as_mut() {
                if let Some(cel) = run.tick() {
                    if !(actn_gate && a.speaking) {
                        a.action_cel = Some(cel);
                    }
                }
                if let Some(s) = run.pending_snd.take() {
                    fired_snds.push(s);
                }
                if run.finished() {
                    // The program end = RETURN to the idle law (the
                    // user's 01:25 "frozen in the last frame"): unlike
                    // the mood pose-family (which holds — the golden
                    // surprised beat), the ACTN activity = a transient
                    // performance; its cels do not persist.
                    a.action = None;
                    a.action_cel = None;
                }
            }
        }
        for s in fired_snds {
            self.play_snd(s);
        }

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
        let target = self.tick as usize * SAMPLES_PER_TICK;
        self.play_snd_at(id, target);
    }

    /// [`Player::play_snd`] anchored at an explicit sample position — the
    /// serialized sidecar timeline's cue anchor (wave 36 law: every cue
    /// mixes at `max(its dispatch anchor, the mix cursor)`, never at the
    /// pump tick). Everything else is the `play_snd` law verbatim: the
    /// MISSING log, saturating add of the LE sample pairs (no clip
    /// stacking), the `sound_play {id}` log. Returns the number of samples
    /// written (0 when the resource is missing — nothing to hold).
    ///
    /// Wave-36 sfx decode (recomp/target/w36-sfx/FINDINGS.md): the
    /// engine's sound path plays `snd {id}` VERBATIM with zero stage
    /// side effects — ACTN Face op -> api+0x30 -> thing-VM op4 ->
    /// LoadResource('snd ', id) (HH16 10e0:039d); an exhaustive scan
    /// found NO >=1500 band compare in either binary's code. Wave-38:
    /// the op-5 cue lane is ALSO stage-clean — the engine has no op-5
    /// handler at all (w37-op5/FINDINGS.md); every sound is this law.
    pub fn play_snd_at(&mut self, id: i16, sample_pos: usize) -> usize {
        let Some(pcm) = self.lib.snd(id) else {
            self.log(&format!("sound {id} MISSING"));
            return 0;
        };
        let target = sample_pos;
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
        n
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
    /// actors in ring order → caption), flatten onto gDressed, promote to
    /// gFinal — the original's two-surface flow with per-layer offscreen
    /// buffers (tickets 010/011).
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
        // Projector play/pause button (MAIN16 theater-furniture function,
        // raw-file capstone 0x857c0-0x857e4: control registered at (115,427)
        // with Im08 931/932; the well SetImage pushes 0x857fb-0x858d7 are
        // the same function). Painted OVER the backdrop like the binary's
        // control layer; the render path's only state is the advancing play
        // → the pause-bars art 932 every frame (golden law: bars
        // uninterrupted across frames 51-3691; the idle play-triangle 931
        // is carried for the control law, never painted here). Anchors are
        // (0,0), so the registered (115,427) is the bitmap top-left; the
        // canvas clip (0,0,640,455) trims the art's last 5 rows exactly as
        // the stage clip does for 962.
        let btn = &self.projector_button[1];
        self.buffers.dressed.blit_masked(
            btn,
            (PROJECTOR_BUTTON_POS.0, PROJECTOR_BUTTON_POS.1),
            btn.width,
            btn.height,
            (0, 0, STAGE_W as i32, STAGE_H as i32),
        );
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
        // Actors: the engine's 0x5648 ring draw order emulated by
        // `ring_seq` (the w43-ring SPEC: head-forward pump = oldest BOTTOM,
        // newest TOP; slot-ASC stack re-stamped at every restage — the
        // golden-measured law, w43-ring/SPEC.md §1-§2). NO SCALING, ever:
        // the original blit is pure translation — dest dims = sprite dims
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
        let order = self.ring_order();
        for (i, &ai) in order.iter().enumerate() {
            let debug_actors = std::env::var("HWH_DEBUG_ACTORS").is_ok();
            let (sel, acx, acy, char_id, body, idle_overlay, mouth, mood, speaking, mirrored, acting, slot_override, mouth_v20, mouth_class, mouth_fam, staged) = {
                let a = &mut self.actors[ai];
                if !a.visible {
                    continue;
                }
                // W43 talk-cel profile + the W48 demo art timeline: the
                // per-play law (the fam-record switch and the demo cel
                // states both key on it inside select_actor_art).
                let sel = select_actor_art(self.lib, a, self.talkcel_law, self.tick);
                if sel.is_none() && debug_actors {
                    eprintln!("tick {}: actor {} body {}: no idle sprite", self.tick, a.char_id, a.body);
                }
                // SPEC B Lane 2 (w46-foxphil FINDINGS §2.2/§4): inside the
                // armed record-fam window the finale base draws the
                // baked-face blocks 43/44 (4119's ink overlaps the 4302
                // face only 71%) — the 4119/4130 patches must not
                // double-face that art: suppress unless the drawn family
                // is the idle 41. Outside the armed window (every other
                // play; philned pre-5145) the predicate is verbatim — and
                // in-span the gate never fires anyway (Phil's mood is
                // non-zero from the line-19 mood @3840, w52-span §5).
                let idle_overlay = a.body == 4
                    && body4_idle_overlay_active(a.speaking, a.mood, a.pose)
                    && !(self
                        .talkcel_law
                        .and_then(|l| l.fam_arm(4))
                        .is_some_and(|arm| {
                            self.tick >= arm.talking_from || self.tick >= arm.silent_from
                        })
                        && !matches!(sel, Some((id, _)) if id / 100 % 10 == 1));
                // W42 mouth overlay: ONE facing probe feeds BOTH the body
                // twin (+50 frame above) and the mouth half (K=50) — the
                // census's 355/355 joint locks; a second derivation here
                // is the half-flip defect class to avoid.
                let mirrored = actor_mirrored(a);
                (sel, a.x, a.y, a.char_id, a.body, idle_overlay, a.mouth, a.mood, a.speaking, mirrored, a.action_cel.is_some(), a.pose_family.is_some(), a.mouth_v20, a.mouth_class, a.mouth_fam, a.staged_stack)
            };
            let Some((mut id, head_id)) = sel else { continue };
            // W48 staged-stack (census target/w47-tiffart §5 A2): the
            // PARKED body draws the census stack base (3352), not the
            // family law's block-1 twin (3152). The ACT lane keeps
            // precedence — an in-flight program's cel is absolute (the
            // twirl, once its clock lands), so the override rides the
            // idle path only.
            let stack = if staged && !acting {
                self.stack_law.and_then(|l| l.stack(body))
            } else {
                None
            };
            if let Some(st) = stack {
                // W52: `base: None` keeps the current draw as the base
                // (the philned park stacks composite the piece over the
                // record-fam/family block the census confirms); `Some`
                // overrides (the jjfood 3352 row verbatim).
                if let Some(base) = st.base {
                    id = base;
                }
            }
    if std::env::var("HWH_SEL_TRACE").is_ok() && char_id == 10 {
        eprintln!("selt: tick {} char {} body {} pose_fam {:?} talking {} has_spoken {} family-dbg -> id {} at ({},{})",
            self.tick, char_id, body, a_dbg_pf(self, ai), a_dbg_talking(self, ai), a_dbg_spoken(self, ai), id, acx, acy);
    }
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
            // Slot-TL law (self-contained, the position compensation): the
            // mood/activity override cels draw at the IDLE slot's bitmap
            // TL — the engine's SetSprite keeps the thing xy, and the
            // golden keeps the head planted across the cel swaps (the
            // measured idle anchor (177,62): 20102's law-B TL (286,84)).
            // Without it the override cel shifts by its own anchor delta
            // (~40px left for 20302).
            let (bx, by) = if slot_override && body == 20 {
                (ax + 177 + spr.anchor_x as i32, ay + 62 + spr.anchor_y as i32)
            } else {
                (ax + 2 * spr.anchor_x as i32, ay + 2 * spr.anchor_y as i32)
            };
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
            // W48 staged-stack eye overlay: the census piece 3365 at
            // origin+(82,29) (the measured lock (226,62) = (144,33)+(82,29);
            // SPEC §7.1 pins the measured TL over the disagreeing anchor
            // tables). Same verbatim-anchor blit law as the mouth patch:
            // blit_masked cancels the piece anchor once, so dest =
            // TL + anchor. The overlay rides the idle path only (same
            // precedence as the base override above — an in-flight act
            // program owns the whole-body art).
            if let Some(st) = stack {
                let (pid, (ox, oy)) = st.eye;
                if let Some(pdata) = self.lib.resource(b"Im08", pid) {
                    if let Some(p) = hwh_assets::im08::decode(pdata) {
                        self.layers.actor.buffer.blit_masked(
                            &p,
                            (
                                ax + ox + p.anchor_x as i32,
                                ay + oy + p.anchor_y as i32,
                            ),
                            p.width.max(1),
                            p.height.max(1),
                            SCENE_CLIP,
                        );
                    }
                }
            }
            // Mouth patch (speech-sync slice): only when a viseme is set —
            // the SVSync consumer in play_hhi sets it from wparam-1007/999
            // events (HH16 1130:0850-0923 dispatch) while the actor
            // speaks; the viseme draw lives in the golden-measured
            // Stella-family face patch below (the provisional
            // verbatim-anchor placement measured 55px off the golden —
            // facecomp FINDINGS.md — and is superseded by it). Static
            // paths leave `mouth` None, so the gate stays byte-identical.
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
            // Stella-family (body 20) face patch — the eyes + mouth the
            // engine draws over the composed head. Placements from the
            // S4 golden measurement (face-stella/S4-MEASURE/REPORT.md:
            // golden eye whites at head_top+30..35, canvas y 113.75-119.25
            // x 310.75-335.25; smile at canvas (320-334, 131-137)) plus
            // the piece-by-piece visual lock at those boxes (eye decade
            // 20160-72 at head_top+30: 20166 matches the golden's open
            // almond + lid state; smile 20190 masked-MAE 5.19). The piece
            // TLs are INDEPENDENT of the base record's anchor law (the
            // body-4 precedent). MIRRORING: the v110 own-speak window
            // flips the actor; the face offsets mirror within the base
            // sprite's width (the decades' mirrored twins are empty in
            // the RF — the engine reuses the same cels at mirrored
            // positions). The EXPR state law that selects among the
            // 13-shape decades (S2: MAIN16 1080:0x3ee state 3, phase
            // piece = field*10 + {1008,2008,3008}, member-name
            // resolution via api 307 = 1100:0xb11) is the documented
            // follow-up; 20166 is the golden's rest state.
            if body == 20 && !acting && !slot_override {
                let base_tl = (ax + spr.anchor_x as i32, ay + spr.anchor_y as i32);
                let bw = spr.width.max(1) as i32;
                const EYE: (i32, i32) = (24, 30);   // the decade spot, 21x8 nominal
                const MOUTH: (i32, i32) = (35, 47); // visemes / rest shapes, 10x7-ish
                // EXPR state law (self-contained, ex-§7 — see expr_record): a mood op
                // selects the EXPR record (body*100+mood) — 6 bytes =
                // (expr, eye_variant 0-9, mouth_shape 0-2). The eye
                // variant indexes the decade {body}1{60+X}; the mouth
                // rest shape indexes {body}1{88+Y} (20188 closed /
                // 20189 smile / 20190 frown-arc). No mood (0) = the
                // baked face shows, no patches — the golden rest state.
                // During speech the viseme run overrides the mouth rest.
                let expr = expr_record(self.lib, body, mood);
                let mut face: Vec<(i16, i32, i32)> = Vec::new();
                match expr {
                    Some((eye, mshape)) => {
                        let w_eye = 21i32; // the decade's nominal width for mirroring
                        let eye_x = if mirrored { bw - EYE.0 - w_eye } else { EYE.0 };
                        face.push((
                            (1000 * 20 + 100 + 60 + eye as i32) as i16,
                            base_tl.0 + eye_x,
                            base_tl.1 + EYE.1,
                        ));
                        if !(speaking && mouth.is_some()) {
                            let m_id = 1000 * 20 + 100 + 88 + mshape as i32;
                            let m_w = 10i32;
                            let m_x = if mirrored { bw - MOUTH.0 - m_w } else { MOUTH.0 };
                            face.push((m_id as i16, base_tl.0 + m_x, base_tl.1 + MOUTH.1));
                        }
                    }
                    None => {
                        // No expression: the REST patches (20166 eyes +
                        // 20188 mood mouth + 20190 arc) — the user's
                        // 01:19/01:44: removing them = the faceless
                        // frames (the face was NOT baked in the family
                        // cel). RESTORED to the assembly.
                        let mxo = if mirrored { bw - MOUTH.0 - 10 } else { MOUTH.0 };
                        face.push((20166, base_tl.0 + 24, base_tl.1 + 30));
                        face.push((20188, base_tl.0 + mxo, base_tl.1 + MOUTH.1));
                        face.push((20190, base_tl.0 + mxo, base_tl.1 + MOUTH.1));
                    }
                }
                for (pid, fx, fy) in face {
                    self.log(&format!("facedraw body {body} piece {pid} tl ({fx},{fy}) tick {}", self.tick));
                    if let Some(pdata) = self.lib.resource(b"Im08", pid) {
                        if let Some(p) = hwh_assets::im08::decode(pdata) {
                            self.layers.actor.buffer.blit_masked(
                                &p,
                                (fx + p.anchor_x as i32, fy + p.anchor_y as i32),
                                p.width.max(1),
                                p.height.max(1),
                                SCENE_CLIP,
                            );
                        }
                    }
                }
            } else if let Some(law) = self.mouth_law {
                // W48 demo face-thing draw (target/w47-demopres FINDINGS
                // §5.2/§5.3): the covered body's eye overlay + mouth patch
                // draw straight from the census stream — piece id + the
                // per-piece face-thing TL (record+K space). Placement is
                // the base blit's own law (net TL = thing + the piece's
                // own anchor — blit_masked cancels the anchor once, so
                // dest = thing + 2*anchor), with the thing point mapped
                // through the camera exactly like (ax, ay) above. The
                // branch precedes the W42 selector path AND the legacy
                // `talk_patch_offset` toggle: that table and its bioclass
                // ids stay frozen — demo never reaches them. Ticks before
                // the stream's first event draw nothing (the pre-hallway
                // phone frames lock no overlay). jjfood/philned carry no
                // face streams and fall to the selector path verbatim.
                if let Some(ev) = law.face_at(body, self.tick) {
                    // The face thing lives in the same record+K space the
                    // base blit maps (ax, ay) from — same camera law.
                    let map_pt = |px: i32, py: i32| -> (i32, i32) {
                        match cam {
                            Some((cx0, cy0, cw, ch)) => {
                                let sx = scene_at.0 as f32 + (px as f32 - cx0) * 502.0 / cw;
                                let sy = scene_at.1 as f32 + ((250.0 - py as f32) - cy0) * 252.0 / ch;
                                (sx.round() as i32, sy.round() as i32)
                            }
                            None => (px, py),
                        }
                    };
                    let mut pieces: [Option<(u16, i32, i32)>; 2] = [None, None];
                    if let Some(eye) = ev.eye {
                        let (fx, fy) = map_pt(ev.eye_thing.0, ev.eye_thing.1);
                        pieces[0] = Some((eye, fx, fy));
                    }
                    if let Some(mouth) = ev.mouth {
                        let (fx, fy) = map_pt(ev.mouth_thing.0, ev.mouth_thing.1);
                        pieces[1] = Some((mouth, fx, fy));
                    }
                    for piece in pieces.into_iter().flatten() {
                        let (pid, fx, fy) = piece;
                        if let Some(pdata) = self.lib.resource(b"Im08", pid as i16) {
                            if let Some(p) = hwh_assets::im08::decode(pdata) {
                                self.log(&format!(
                                    "facething body {body} piece {pid} tl ({fx},{fy}) tick {}",
                                    self.tick
                                ));
                                self.layers.actor.buffer.blit_masked(
                                    &p,
                                    (
                                        fx + 2 * p.anchor_x as i32,
                                        fy + 2 * p.anchor_y as i32,
                                    ),
                                    p.width.max(1),
                                    p.height.max(1),
                                    SCENE_CLIP,
                                );
                            }
                        }
                    }
                } else if law.draws_for(body, mouth_class.is_some()) {
                // W42 mouth overlay — the decoded engine law (w41-api
                // §3.3, timing w41-lawfit §0/§3, position w40-twin G3):
                // the face patch is its own thing at the BODY thing's
                // record+K (ax, ay); its bitmap TL = record+K + its own
                // anchor (= body_TL − body_anchor + mouth_anchor, ±0 on
                // 262/262 strict census rows). The id assembles per draw
                // (fam and K re-read — the fam rides a.mouth_fam from the
                // op-4 timeline, K the same facing probe the body twin
                // uses above). The class cache lives in the data state
                // (mouth_class); silent actors HOLD (never reset by the
                // 999 close). blit_masked cancels the piece anchor once,
                // so dest = TL + anchor.
                let class = mouth_class.unwrap_or(0);
                // W50 band-B (target/w50-bandb SPEC §2 consumer 2): the
                // delivery timeline fam overrides the op-4 record at
                // covered ticks — read-side/stateless, so the 4488
                // `face 3 2` op write is never fought (fam 3 both
                // sides). Coverage ends at the 4590 release row, so the
                // tail keeps its fam-3 op-record feed byte-today.
                let fam = self
                    .talkcel_law
                    .and_then(|l| l.delivery_fam_at(body, self.tick))
                    .map(|(f, _)| f as i32)
                    .or_else(|| mouth_fam.map(i32::from))
                    .unwrap_or(1);
                // W55 PHILMOUTH — the Phil double-snout guard (target/
                // w54-philopen FINDINGS §2–§3 row 3): while the body-4
                // idle overlay draws its own snout 4130 at base_tl+(14,19)
                // — the same `idle_overlay` flag the overlay draw above
                // consumed, fam-arm exception included — the mouth-law
                // face patch at the record+K position is a 12px-misaligned
                // duplicate (4130 @ (186,131) over the overlay's (198,132);
                // the census priced the overlap +3.3 Phil-block ≈ +0.054
                // full-frame/row on the philned opening B-rows). The
                // overlay owns the snout; this draw yields. Draw-only: the
                // stream state (v20/class cache) keeps advancing, and the
                // flag is body-4-only by construction — Ned (body 1) and
                // the fox (body 5) are untouched.
                if let Some(mid) = (!idle_overlay)
                    .then(|| mouth_sprite_id(self.lib, body, fam, mouth_v20, class, mirrored))
                    .flatten()
                {
                    if let Some(pdata) = self.lib.resource(b"Im08", mid) {
                        if let Some(p) = hwh_assets::im08::decode(pdata) {
                            // draw_tl returns the BLIT ARG (TL + anchor —
                            // blit_masked cancels the piece anchor once),
                            // so the net bitmap TL = record+K + anchor.
                            let arg = crate::mouth::draw_tl(ax, ay, p.anchor_x, p.anchor_y);
                            self.log(&format!(
                                "mouthlaw body {body} id {mid} v20 {mouth_v20} class {class} fam {fam} mir {mirrored} tl ({},{}) tick {}",
                                arg.0 - p.anchor_x as i32,
                                arg.1 - p.anchor_y as i32,
                                self.tick
                            ));
                            self.layers.actor.buffer.blit_masked(
                                &p,
                                arg,
                                p.width.max(1),
                                p.height.max(1),
                                SCENE_CLIP,
                            );
                        }
                    }
                }
                // W47-FOXLAND SPEC A — body 5's talking-eyes/cap overlay
                // (target/w46-foxphil FINDINGS §1.4; census G1 locks on
                // 116/117 span rows): the eye patch is its own thing at
                // the BODY thing's record+K under the strip's own G3
                // anchor law (`draw_tl`; ±0 measured on every locked
                // row), drawn at the mouth law's own staging — the fox's
                // stream arms at 5840 and holds through capture end, so
                // the patch covers exactly the span rows and never fires
                // pre-join. id = body*1000 + fam*100 + (mirrored?60:10)
                // + class with the strip's own fam (no op-4 ever fires
                // for char 5 → fam 1) and the STATIC class 0 (the drawn
                // eye class never leaves 0 — speech, gap or tail):
                // exactly 5160 M / 5110 U, the M/U twin riding the
                // landed body-5 facing record via `mirrored` — zero new
                // data. The near-twins (5171/5121) and the base
                // byte-crops (5155/5105) are census-proven zero-draw
                // (FINDINGS §1.2/§1.3) and stay undrawn. Gate: body 5
                // under the mouth law is philned-only by construction
                // (bioclass legacy toggle path, demo face-thing
                // streams, jjfood's body set — structurally unreachable).
                if body == 5 {
                    let eye_id =
                        (1000 * body as i32 + 100 * fam + if mirrored { 60 } else { 10 }) as i16;
                    if let Some(pdata) = self.lib.resource(b"Im08", eye_id) {
                        if let Some(p) = hwh_assets::im08::decode(pdata) {
                            let arg = crate::mouth::draw_tl(ax, ay, p.anchor_x, p.anchor_y);
                            self.log(&format!(
                                "foxeye body {body} id {eye_id} mir {mirrored} tl ({},{}) tick {}",
                                arg.0 - p.anchor_x as i32,
                                arg.1 - p.anchor_y as i32,
                                self.tick
                            ));
                            self.layers.actor.buffer.blit_masked(
                                &p,
                                arg,
                                p.width.max(1),
                                p.height.max(1),
                                SCENE_CLIP,
                            );
                        }
                    }
                }
                }
            } else if let Some((ox, oy)) = (!acting).then(|| talk_patch_offset(body)).flatten() {
                // Legacy talk-family viseme patch (bodies 15/16 — the
                // non-census plays' byte-frozen path): the face piece is
                // its own thing drawn at dest = thing_xy + authored_
                // position + header anchor (FUN_10f0_3e52 — pure
                // translation, no mirror/scale). blit_masked subtracts
                // the piece's own anchor once, so dest = TL + anchor
                // lands the bitmap at TL.
                if let Some(vis) = mouth {
                    // Frozen bioclass ids: {body}{fam}{80 + vis%15} — the
                    // law fn reproduces them byte-exactly at v20=0 with
                    // the forced mirrored half (80).
                    if let Some(mid) =
                        mouth_sprite_id(self.lib, body, mood.clamp(1, 4), 0, (vis % 15) as u8, true)
                    {
                        if let Some(pdata) = self.lib.resource(b"Im08", mid) {
                            if let Some(p) = hwh_assets::im08::decode(pdata) {
                                let tl = (ax + ox, ay + oy);
                                self.log(&format!(
                                    "talkdraw body {body} id {mid} tl ({},{}) tick {}",
                                    tl.0, tl.1, self.tick
                                ));
                                if std::env::var("HWH_TALK_MARKER").is_ok() {
                                    for yy in 0..8 {
                                        for xx in 0..8 {
                                            self.layers.actor.buffer.set(tl.0 + xx, tl.1 + yy, 63);
                                        }
                                    }
                                } else {
                                    self.layers.actor.buffer.blit_masked(
                                        &p,
                                        (tl.0 + p.anchor_x as i32, tl.1 + p.anchor_y as i32),
                                        p.width.max(1),
                                        p.height.max(1),
                                        SCENE_CLIP,
                                    );
                                }
                            }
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
                                    // W46-PAL PR-A verdict (2026-10-17):
                                    // the +1 improves bioclass/005/jjfood
                                    // probes but REGRESSES demo +0.203
                                    // whole-render — the fg_scene_pos px
                                    // derivation differs per scene (some
                                    // authored px already carry the offset).
                                    // REVERTED pending that decode; the
                                    // probe evidence lives in
                                    // target/w46-pal/ + w47-pragate2.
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
        // THE TITLE STAMP (w56-title, census §2 z-law): the card draws
        // OVER the actor ring pass (philned's ink crosses both actor
        // faces — w54-philopen) and UNDER the caption layer ("captions
        // never co-exist with a card in the corpus — no z data above
        // captions; draw cards under the caption layer"). Stamped into
        // the text layer AHEAD of the caption draw below, so a
        // coexisting caption would win the same layer. Visible iff
        // fire <= tick < clear (§2 hold law; the clear arrives from
        // play_hhi via set_title_clear, walk beats tighten it).
        if let (Some(card), Some(atlas)) = (&self.title, self.title_atlas.as_ref()) {
            if self.tick >= self.title_fire_tick && self.tick < self.title_clear_tick {
                card.stamp(atlas, &mut self.layers.text.buffer);
                // The stamp's repaint band (dirty ids < 2000 stay clear of
                // the caption page ids): bitmap top = ink top − the baked
                // pad, height = every authored line's pitch plus the glyph
                // band and the +3/+3 shadow.
                let lines = card.lines().len() as i32;
                let _ = self.layers.text.dirty.add(
                    1999,
                    Rect {
                        x: 0,
                        y: (TITLE_TOP_Y - TITLE_BAND_PAD_UP) as u32,
                        w: STAGE_W,
                        h: (lines * TITLE_PITCH + 64) as u32,
                    },
                );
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
            // wave-26b: the held act cel loses the sprite-table id slot
            // to the speak's talk-family commit (boring last-writer-
            // wins: every cel-commit source writes the SAME id slot —
            // the act SetCel 1020:083c → 10f0:28db, the pose commit
            // 10d0:1ae2 → :33139, the restage 0186). The golden band:
            // Gary's held ACTN-1605 laugh cel under his 1383-1429 talk
            // window — golden shows the talk-family base.
            a.action_cel = None;
            if mine {
                a.first_para = !a.has_spoken;
                a.has_spoken = true;
            }
        }
        // The compositor kind fires here, in engine order: the speech-start
        // method runs the 0563 mirror set (11a8:0b95 = this loop's
        // `speaking` leg) before the applier (11a8:0bf6, kind 2).
        self.apply_compositor_kind(CompositorKind::CharacterSpeech);
        // SPEC B Lane 3 (w49-specb FINDINGS §2/§3): the compositor refresh
        // FUN_1138_1f09 fires at BOTH speech legs; the port modeled only
        // the stop. Promote every pending op-12 latch from the speech
        // START too — the SAME strict `facing_at < now` guard as
        // speak_stop, so within-tick order still falls out of the event
        // loop (jjfood's op@1140 start logs BEFORE the op and stays
        // skipped; op@2685 has no refresh by 2691). This is the FUNNEL
        // both dispatch paths share — the para pacer's `speak_pages`
        // (the render path: a philned render logs ZERO speak_start
        // events) and `speak_start` — which is where the golden's
        // refresh actually fires. Idempotent on already-applied values;
        // inert on plays with no op-12 (`facing` stays None → no write).
        // Pins: philned fox op@6495 promotes at the 6510 start (golden
        // census row 6515, not the 6675 stop); jjfood Lucille op@2280
        // promotes at Billie's 2400 start (the golden 2406 row — the
        // w43 "applies on Billie's stop" attribution corrected).
        let now = self.tick;
        for a in &mut self.actors {
            if a.facing_at < now {
                if let Some(right) = a.facing {
                    a.facing_applied = Some(right);
                }
            }
        }
    }
}

impl<'a> hwh_logic::dispatch::HostDispatch for Player<'a> {
    fn pose(&mut self, char_id: i32, pose: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.pose = pose;
        }
        // op-1 = the act verb (wave-26): the payload composes the ACTN
        // id exactly like op-19's count — golden-proven on jjfood
        // (`1 6 3` plays ACTN 603 "sip from coconut", q1_speech_cels
        // 3156-3246; philned `1 4 4` → ACTN 404).
        self.arm_act(char_id, pose, "pose");
    }
    fn mood(&mut self, char_id: i32, mood: i32) {
        // The mood op does NOT run the ACTN activity programs (A/B-proven
        // 2026-10-15: the golden's surprised beat swaps to the surprised
        // POSE cel, not the "put on lipstick" stream — the ACTN records
        // = the act-op activities). The mood value = the EXPR index
        // (MOOD/EXPR tables); the pose slot = the family binding
        // (db::family_binding — the measured applier law), consumed by
        // select_actor_art through talk_family exactly like the armed
        // state-op path (fire_state_op).
        let fam = self
            .actors
            .iter()
            .find(|a| a.char_id == char_id)
            .and_then(|a| hwh_logic::state_ops::pose_list_family(a.body, mood));
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            a.mood = mood;
            if let Some(f) = fam {
                a.pose_family = Some(f);
                // The mood = the newer command: clear the stale ACTN
                // activity's held cel AND its queue (the cry hold
                // shadowed the surprised pose — the selector consumes
                // action_cel first). The pose family = the draw source
                // now.
                a.action = None;
                a.action_cel = None;
                a.pending_acts.clear();
            }
        }
        self.log(&format!("mood {char_id} {mood}"));
    }
    fn move_to(&mut self, char_id: i32, x: i32, y: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            let entering = !a.visible;
            a.x = x;
            a.y = y;
            a.visible = true;
            if entering {
                // W43-RING: an op-3 place of an offstage actor creates
                // the thing (demo school: "Matt enters by explicit
                // move") — tail-append TOP first.
                self.ring_enter(char_id);
            }
        }
        // THE TITLE BEAT (w56-title): the op-3 fire clears a pending card
        // (census §2 — jjfood's para-1 move is the beat; see
        // [`Player::beat_title_clear`] for the pacing note).
        self.beat_title_clear(self.tick);
        // W46-RINGPRIM: the op-3 place is NOT a restage event — the ring
        // order only changes at boundary-crossing entrance completions
        // (walk_end_restage; FUN_1170_1d5a's join trigger).
        self.log(&format!("move {char_id} {x} {y}"));
    }
    fn face(&mut self, char_id: i32, facing: i32) {
        // Face-calibration dump: the draw block's exact placement inputs
        // for every staged actor (law-B record+K, body, mood) at each
        // face op — the golden mouth-box fit needs these verbatim.
        let dump: Vec<String> = self
            .actors
            .iter()
            .filter(|a| a.visible)
            .map(|a| {
                format!(
                    "actordbg char {} body {} rec ({},{}) k ({},{}) mood {} mirror {}",
                    a.char_id, a.body, a.x, a.y, ACTOR_K.0, ACTOR_K.1, a.mood, a.mirror_init
                )
            })
            .collect();
        for m in dump {
            self.log(&m);
        }
        // HEAD semantics verbatim (wave-26d revert): face() NEVER
        // commits here. The armed path (play_hhi's SlotDrain) fires the
        // family commit through the state-op machinery (talk_family,
        // speech-scoped, measured page) and its host.face call is the
        // calibration dump ONLY — an immediate slot_pose commit here
        // broke demo (+33 bands: Susan/Gary op-4s committed at para
        // ticks, the slot_pose tier then blocking the fired path) and
        // bioclass (Stella face-0 @1537). The SILENT-PARA commit (the
        // jjfood park: sched = None, the pending machinery structurally
        // cannot fire) lives in [`Player::commit_slot_pose`], called by
        // play_hhi's immediate hook — the only caller that knows the op
        // fell through the gate.
        self.log(&format!("face {char_id} {facing}"));
    }
    fn animate(&mut self, char_id: i32, dx: i32, dy: i32, mode: i32) {
        if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == char_id) {
            let entering = !a.visible;
            a.x += dx;
            a.y -= dy;
            a.visible = true;
            if entering {
                // W43-RING: a collapsed op-15 walk-in (the charge-law
                // instant drain — bioclass/demo/005) creates the thing at
                // the ring TAIL (TOP). NO restage here: the port's frozen
                // collapsed path fires no completion notify, and the engine
                // job drains with its notify in the same arming pass — the
                // next restage event re-stamps (SPEC §1.5/§6.2).
                self.ring_enter(char_id);
            }
        }
        // THE TITLE BEAT (w56-title): the op-15 fire clears a pending
        // card (census §2; [`Player::beat_title_clear`]).
        self.beat_title_clear(self.tick);
        self.log(&format!("animate {char_id} {dx} {dy} {mode}"));
    }
    fn visibility(&mut self, char_id: i32, state: i32) {
        // W53 exit rides (target/w52-exitrides SPEC §3.3): a matching
        // ride reroutes the hide through its stream — `hide_at` (the
        // first hidden tick) rides the step-top drain instead of
        // dispatch+1 (Gary's 4606 IS dispatch+1: the landed deferral
        // byte-exact; Matt 4860 / JJ 5631 defer further). The dispatch
        // log stays HERE at the dispatch tick — the record's tick is
        // the page-clock datum, only the pixel write moves.
        if state == 0 && self.exit_rides.is_some() {
            let body = self
                .actors
                .iter()
                .find(|a| a.char_id == char_id)
                .map(|a| a.body);
            if let Some(ride) =
                body.and_then(|b| self.exit_rides.and_then(|p| p.ride_for_body(b)))
            {
                self.pending_ride_hides.push((char_id, ride.hide_at));
                self.log(&format!("visibility {char_id} {state}"));
                return;
            }
        }
        // W50 draw-then-hide (target/w49-demowalk SPEC §3): the write
        // defers to step()'s top drain — the boundary frame (the hide
        // tick itself) renders BEFORE the record's visibility surfaces
        // (demo's 4605/4830 exit twins; the show side defers
        // identically). The log stays HERE at the dispatch tick — the
        // record's tick is the page-clock datum, only the pixel write
        // moves.
        self.pending_visibility.push((char_id, state != 0));
        self.log(&format!("visibility {char_id} {state}"));
    }
    fn action(&mut self, char_id: i32, count: i32) {
        // The act op = the ACTN activity program (self-contained law, ex-§6): the
        // payload indexes the roster's ACTN list (roster*100 + count —
        // e.g. "action 10 2" = ACTN 2002 "cry"). The runner plays the
        // authored cel stream at the measured cadence (actn_run), and
        // the program QUEUES behind any in-flight act (the thing-stream
        // transcription is FIFO; golden jjfood para 21 plays the sip
        // 603 through before the para-end laugh 604 — the queue doc on
        // `StageActor::pending_acts`).
        // The ACTN id keys on the BODY (the roster), not the char slot:
        // "action 10 2" = char 10 = body 20 -> ACTN 2002 "cry".
        self.arm_act(char_id, count, "action");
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
        for (slot, x, y, pose, mood, _record_z) in placed.iter().copied() {
            if let Some(a) = self.actors.iter_mut().find(|a| a.char_id == slot) {
                a.x = x;
                a.y = y;
                a.shot_pose = pose;
                a.mood = mood;
                a.pose = pose;
                a.visible = true;
                self.log(&format!("place slot {slot} at scene ({x},{y})"));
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
        // W46-RINGPRIM: the shot op is NOT a restage event — the ring
        // order only changes at boundary-crossing entrance completions
        // (walk_end_restage). The placement list re-stages the CAST, not
        // the ring; the record z is never read by the engine draw path.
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
        // hwh_logic::shot module docs. Wave-38: the --bg pin is a plain
        // set_bg_id (the SCNE stage block is gone — no engine op-5
        // handler); a shot cut to the pinned scene re-sets the same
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
        // THE TITLE LANE (w56-title, census target/w55-title FINDINGS
        // §1-§3): the record's card is runtime-rendered display-face ink
        // (the engine's TextEngine glyph channel — no font resource and no
        // title art exists in any RF). TitleCard::new carries the census
        // escape law (leading `\r` = one blank first line — demo's two
        // cards; embedded `\r` = the authored wrap — philned's two lines;
        // `\s` → space; the `\0` tail stripped). FIRE = the dispatch tick:
        // immediate paras dispatch at the walk tick, deferred stage ops
        // apply after advance_capped lands on the law fire tick — both
        // reach this seam at `self.tick`. The CLEAR is the caller's census
        // law (the owning para's LUT page-1 bind / next stage-op fire /
        // drain end; play_hhi pushes it via [`Player::set_title_clear`]),
        // so the sentinel here never paints past the law.
        //
        // The op-9 `style` is the HOLD in seconds pacing the STREAM
        // (trailing_fire_ticks' `cursor += style·TICKS_PER_SEC`), not the
        // paint — the style and the clear coincide only where the hold
        // ends the para (demo school; census §2). The op-8 `open` byte
        // does NOT gate the card (jjfood open=0 and philned open=1 both
        // display; census §1) — play_hhi passes it as `style` cosmetically.
        let mut card = TitleCard::new(text);
        // set_palette_indices is the card's finalize step: ink indices plus
        // the wrapped layout, computed ONCE here (stamp runs every frame
        // while the card is up). No atlas (embedded parse failed) = cards
        // never stamp (see render's gate), so the unwired card is never
        // observable.
        if let Some(atlas) = self.title_atlas.as_ref() {
            card.set_palette_indices(&self.pal, atlas);
        }
        self.title = Some(card);
        // MEASURED TITLE ONSET (w56-title; census target/w55-title
        // FINDINGS §2 display spans): the golden's first card-up SAMPLE
        // trails the port's dispatch tick on the v100 plays — the VM's
        // click→paint latency (~0.2 s; philned's t5/t20 capture-floor
        // class). The port fires at its para tick 0, which painted
        // pre-onset ink the golden lacks (005 row 0 +1.57, philned rows
        // 5/20 +2.28 each in the w56 A/B). Per-play MEASURED DATA rows
        // (the exitride/span-arm precedent): 005 "The Adventures of 005"
        // first up f00010 → tick 6; philned "Phil and Ned's …" first up
        // f00012 → the w54 epoch t(20,35] → 30. demo/bioclass fire at
        // their golden's first sample (t0 / pre-diff_start) — no row.
        // The measured CLEAR cap resolves HERE, once, next to the onset
        // row (w60-S1): all three measured lanes are fire-time now —
        // the cap rides [`Player::title_clear_cap`] until
        // set_title_clear consumes it (min-law preserved verbatim).
        self.title_clear_cap = title_measured_clear_row(text);
        let onset = title_measured_onset(text).unwrap_or(self.tick);
        self.title_fire_tick = onset.max(self.tick);
        self.title_clear_tick = u64::MAX;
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
        // W43-RING: the opening placement CREATES the thing — tail-append
        // in op-8 list order, TOP until the first restage (SPEC §1.5).
        self.ring_enter(slot);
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
    fn projector_button_arts_load_with_registered_shape() {
        let p = test_player();
        let [play, pause] = &p.projector_button;
        // MAIN16 registration art triple (0x3a3, 0x3a4, 0x3a5): the pair
        // carried here is 931 (idle play-triangle oval) and 932 (pause-bars
        // oval), both 30x33, anchor (0,0) — so the registered (115,427) is
        // the bitmap top-left (raw-file capstone MAIN16.DLL 0x857c0-0x857e4).
        for art in [play, pause] {
            assert_eq!((art.width, art.height), (30, 33), "button art dims");
            assert_eq!((art.anchor_x, art.anchor_y), (0, 0), "button anchor");
        }
        let count = |art: &hwh_assets::Im08Image, pred: &dyn Fn(hwh_assets::palette::Rgb) -> bool| {
            art.pixels
                .iter()
                .filter(|&&i| i != 255 && pred(p.pal[i as usize]))
                .count()
        };
        let green = |c: hwh_assets::palette::Rgb| c.g > 110 && c.r < 130 && c.g > c.r + 20;
        let red = |c: hwh_assets::palette::Rgb| c.r > 110 && c.g < 80 && c.b < 80;
        // Art identity: the green play triangle lives in 931's glyph core
        // (rows 15-22, cols 15-21); 932's core is the red bars — the same
        // rect carries no green (both arts share only the outer sparkle
        // noise, which the core rect excludes).
        let core_green = |art: &hwh_assets::Im08Image| {
            (15..23usize)
                .map(|sy| {
                    (15..22usize)
                        .filter(|&sx| {
                            let i = art.pixels[sy * 30 + sx];
                            i != 255 && green(p.pal[i as usize])
                        })
                        .count()
                })
                .sum::<usize>()
        };
        let core_red = |art: &hwh_assets::Im08Image| {
            (15..23usize)
                .map(|sy| {
                    (15..22usize)
                        .filter(|&sx| {
                            let i = art.pixels[sy * 30 + sx];
                            i != 255 && red(p.pal[i as usize])
                        })
                        .count()
                })
                .sum::<usize>()
        };
        assert!(count(play, &green) > 20, "931 must carry the green play triangle");
        assert!(count(pause, &red) > 20, "932 must carry the red pause bars");
        assert!(core_green(play) > 15, "931 core must be the green triangle");
        assert_eq!(core_green(pause), 0, "932 core must have no green");
        assert!(core_red(pause) > 15, "932 core must be the red bars");
    }

    #[test]
    fn projector_pause_button_paints_at_registered_rect() {
        // The playing-state art 932 lands at (115,427): transplant-check a
        // bar pixel and a gold pixel — the dressed frame must equal the
        // sprite's own palette indices at the registered offset, and the
        // idle art must NOT be what's on the canvas there.
        let mut p = test_player();
        p.render();
        let stride = p.buffers.dressed.width as usize;
        let px = &p.buffers.dressed.pixels;
        let (bx, by) = super::PROJECTOR_BUTTON_POS;
        let pause = &p.projector_button[1];
        // A bar pixel: 932 row 12 col 12 is inside the red bars (ASCII
        // map: RR@ at rows 10-21, cols 10-24); a gold pixel: row 16 col 4
        // is the oval's left rim.
        for (sx, sy) in [(12, 12), (4, 16), (20, 20)] {
            let want = pause.pixels[sy * 30 + sx];
            assert_ne!(want, 255, "sample ({sx},{sy}) must be opaque");
            let got = px[(by as usize + sy) * stride + bx as usize + sx];
            assert_eq!(got, want, "button pixel ({sx},{sy}) at canvas ({},{})", bx + sx as i32, by + sy as i32);
        }
        // The idle art differs at the same samples (state law: the canvas
        // shows the pause art, not the play triangle). Only pixels that
        // land inside the canvas count (the art's last 5 rows are clipped
        // at row 455).
        let play = &p.projector_button[0];
        let visible_h = (STAGE_H as usize - by as usize).min(33);
        let differing = (0..visible_h)
            .map(|sy| {
                (0..30)
                    .filter(|&sx| {
                        let w = play.pixels[sy * 30 + sx];
                        w != 255 && px[(by as usize + sy) * stride + bx as usize + sx] != w
                    })
                    .count()
            })
            .sum::<usize>();
        assert!(differing > 20, "canvas must show the pause art ({differing} px differ from idle)");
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
    use hwh_logic::state_ops::StateOpKind;

    fn actor(char_id: i32) -> StageActor {
        StageActor {
            char_id,
            body: 15,
            x: 0,
            y: 0,
            ring_seq: 0,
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
            mouth: None,
            mouth_v20: 0,
            mouth_class: None,
            mouth_fam: None,
            facing_record: None,
            action: None,
            action_cel: None,
            pending_acts: Vec::new(),
            slot_pose: None,
            mouth_flip: false,
            pose_family: None,
            staged_stack: false,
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

    /// SPEC B Lane 3 (target/w50-foxspecb/SPEC.md; w49-specb FINDINGS
    /// §2/§3): the compositor refresh fires at BOTH speech legs — the
    /// start leg promotes every strictly-older pending op-12 latch, the
    /// same strict `facing_at < now` guard as the stop leg. Pins: the
    /// philned fox's op@6495 (face RIGHT, dispatched after his line-35
    /// stop) must render by Phil's 6510 START (the golden census row
    /// 6515), and jjfood's op@1140 dispatched at its own-tick start stays
    /// skipped (in-log order; the measured (1476,1551] apply stands).
    #[test]
    fn speak_start_promotes_the_pending_latch_on_the_same_stop_guard() {
        let mut p = test_player();
        for slot in [4, 5] {
            let mut a = actor(slot);
            a.body = slot as u32; // v100 philned: slot == art body
            p.actors.push(a);
        }
        // The fox's line-36 latch dispatches @6495 (payload 1 = face RIGHT).
        p.tick = 6495;
        p.slot_state(5, 1);
        assert_eq!(
            p.actors.iter().find(|a| a.body == 5).unwrap().facing_applied,
            None,
            "dispatch only records the latch"
        );
        // Phil's line-36 speech START @6510 — the compositor refresh leg.
        p.tick = 6510;
        p.speak_start(4, "phone home");
        assert_eq!(
            p.actors.iter().find(|a| a.body == 5).unwrap().facing_applied,
            Some(true),
            "the start-leg promotion: golden applies by the 6515 census row"
        );
        // Same-tick skip: a start AT the op tick must not see the op
        // (the in-log start precedes the dispatch).
        let mut q = test_player();
        let mut a = actor(8);
        a.body = 8; // J.J.
        q.actors.push(a);
        q.tick = 1140;
        q.speak_start(7, "Billie's line");
        q.slot_state(8, 1); // the op dispatches AFTER the start in-log
        assert_eq!(
            q.actors.iter().find(|a| a.body == 8).unwrap().facing_applied,
            None,
            "op@1140 skipped by the 1140 start (the measured falsifier)"
        );
        // A LATER refresh (the 1515 stop) renders it — the measured window.
        q.tick = 1515;
        q.speak_stop(7);
        assert_eq!(
            q.actors.iter().find(|a| a.body == 8).unwrap().facing_applied,
            Some(true),
            "applies in (1476,1551] as measured"
        );
        // Idempotence: a second promotion rewrites the same value.
        q.tick = 1590;
        q.speak_start(7, "again");
        assert_eq!(
            q.actors.iter().find(|a| a.body == 8).unwrap().facing_applied,
            Some(true),
            "idempotent on the applied value"
        );
        // The RENDER dispatch path: the para pacer's speak_pages routes
        // through the same set_speak_state funnel — a philned render logs
        // ZERO speak_start events, so the start leg must live in the
        // funnel. Phil's 6510 start via speak_pages promotes the fox's
        // @6495 latch identically.
        let mut r = test_player();
        for slot in [4, 5] {
            let mut a = actor(slot);
            a.body = slot as u32;
            r.actors.push(a);
        }
        r.tick = 6495;
        r.slot_state(5, 1);
        r.tick = 6510;
        r.speak_pages(
            4,
            &[super::CaptionPage {
                text: "phone home".into(),
                start_tick: 6510,
                end_tick: 6674,
                flip_window: None,
            }],
        );
        assert_eq!(
            r.actors.iter().find(|a| a.body == 5).unwrap().facing_applied,
            Some(true),
            "the speak_pages path promotes on the same guard"
        );
    }
    // ---- op-12 absolute stage facing (wave-21 law,
    // ---- recomp/target/facing/REPORT.md) + per-instance
    // ---- facing (1170:1c97 membership law)

    fn art_of(p: &mut Player<'_>, slot: i32) -> (i16, Option<i16>) {
        let lib = p.lib;
        let idx = p.actors.iter().position(|a| a.char_id == slot).unwrap();
        let a = &mut p.actors[idx];
        super::select_actor_art(lib, a, None, 0).expect("art resolves")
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

    // ---- W43 talk-cel: the census facing record + the op-4 k+1 talk fam
    // (recomp/target/w43-talkcel; the SPEC w42-talkcel §1 law landed)

    /// The record selects the SPEAKING twin for a covered body: JJ's
    /// first window (675-750) is golden-UNMIRRORED while the v110
    /// `speaking⇒mirror` fallback drew it mirrored (SPEC §2 failure 1),
    /// and band E (1710-1905) is golden-MIRRORED while the applied-latch
    /// timeline drew it unmirrored (failure 2).
    #[test]
    fn facing_record_selects_the_speaking_twin() {
        let mut p = test_player();
        p.actors.push(actor(8));
        p.actors[0].body = 8; // J.J., base LEFT (the helper defaults body 15)
        let a = &mut p.actors[0];
        a.speaking = true;
        a.facing_record = Some(false);
        let lib = p.lib;
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base % 100, 2, "record U: the base file (the 675-750 fix)");
        let a = &mut p.actors[0];
        a.facing_record = Some(true);
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base % 100, 52, "record M: the +50 twin (the band-E fix)");
    }

    /// The record never touches a SILENT draw (no silent-span census
    /// bounds; the park path belongs to the w42-absence lane): the
    /// applied-latch/v110 laws stand verbatim off-speech.
    #[test]
    fn facing_record_holds_only_while_speaking() {
        let mut p = test_player();
        p.actors.push(actor(8));
        p.actors[0].body = 8; // J.J. (the helper defaults body 15)
        let a = &mut p.actors[0];
        a.facing_record = Some(true); // the record says M (e.g. post-4590 hold)
        let lib = p.lib;
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base % 100, 2, "silent + no latch: the base file stands");
        // Uncovered body (demo Matt): speaking still rides v110 verbatim.
        p.actors.push(actor(13));
        let a = &mut p.actors[1];
        a.body = 13;
        a.speaking = true;
        a.facing_record = None;
        a.mirror_init = false;
        let (base, _) = super::select_actor_art(lib, a, None, 0).expect("art");
        assert_eq!(base % 100, 52, "v110 speaking⇒mirror for uncovered bodies");
    }

    /// The talk fam re-reads the op-4 k+1 mood record per draw and
    /// outranks the static slot commit WHILE SPEAKING; the slot/db
    /// commits stay the silent-park fallback (their own "silent
    /// post-speech" comments). Gated by the per-play/per-body fam arms.
    #[test]
    fn talk_fam_record_outranks_the_slot_commit_while_speaking() {
        let mut p = test_player();
        p.actors.push(actor(8));
        p.actors[0].body = 8; // J.J. (the helper defaults body 15)
        let a = &mut p.actors[0];
        a.speaking = true;
        a.facing_record = Some(false); // the per-body record wiring (jjfood)
        a.slot_pose = Some((3, 4)); // the JJ @1140 db commit (silent-park state)
        a.mouth_fam = Some(2); // `<< 4 8 1 >>` → fam 2 (the 1140-1515 lever)
        let lib = p.lib;
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base / 100 % 10, 2, "record fam 2 beats the pinned slot 3");
        let a = &mut p.actors[0];
        let (base, _) = super::select_actor_art(lib, a, None, 0).expect("art");
        assert_eq!(base / 100 % 10, 3, "no profile: the frozen slot path");
        let a = &mut p.actors[0];
        a.speaking = false;
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base / 100 % 10, 3, "silent: the slot/db park fallback stands");
    }

    /// No op-4 seen yet (`mouth_fam` None): the talk fam falls through to
    /// the frozen chain (JJ's 675-750 head draws fam 1/3 per the old
    /// path — the census head rows 1131-1176 show the same fam-3 hold).
    #[test]
    fn talk_fam_record_none_falls_through_to_the_frozen_chain() {
        let mut p = test_player();
        p.actors.push(actor(8));
        p.actors[0].body = 8; // J.J. (the helper defaults body 15)
        let a = &mut p.actors[0];
        a.speaking = true;
        a.talk_family = Some(3);
        let lib = p.lib;
        let (base, _) = super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 0).expect("art");
        assert_eq!(base / 100 % 10, 3, "None record: the frozen talk_family");
    }

    /// SPEC B Lane 2 (target/w50-foxspecb/SPEC.md; w49-specb FINDINGS
    /// §Verdict.2/.3) as extended by the W53 span census (target/
    /// w52-span FINDINGS §3): the record-fam arms are PER BODY — body 4
    /// arms both legs at 5145 (the record's 3→43 flip; golden 4302
    /// silent AND speaking rows alike once CONDITION A landed the twin
    /// (4890,false) — the w49-specb mid-play NO-GO was twin-harm, not
    /// block-harm), body 1 talks full-window (his pre-census fam GO)
    /// with the silent arm re-keyed to 5535; before the arms the frozen
    /// path runs byte-exact (the pre-5145 idle 41); jjfood's silent
    /// draws keep the landed park fallback at EVERY tick (no silent
    /// arm).
    #[test]
    fn philned_fam_arms_are_per_body_and_jjfood_never_arms_silently() {
        let mut p = test_player();
        p.actors.push(actor(4));
        p.actors[0].body = 4;
        let a = &mut p.actors[0];
        a.facing_record = Some(false); // the per-body record wiring
        a.mouth_fam = Some(3); // Phil's finale op-4 record (the 43 blocks)
        a.pose = 1;
        let lib = p.lib;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::PHILNED_PROFILE), 5000)
                .expect("art");
        assert_eq!(base / 100 % 10, 1, "pre-5145 silent: the frozen idle 41");
        let a = &mut p.actors[0];
        a.speaking = true; // his line-28 speech: record U (the (4890,false) row)
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::PHILNED_PROFILE), 5600)
                .expect("art");
        assert_eq!(base / 100 % 10, 3, "span-armed speaking: the record 43 (w52-span GO)");
        let a = &mut p.actors[0];
        a.speaking = false;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::PHILNED_PROFILE), 5835)
                .expect("art");
        assert_eq!(base / 100 % 10, 3, "armed since 5145: silent Phil draws the record 43");
        // Ned: the talking arm IS full-window (his fam GO).
        let mut n = test_player();
        n.actors.push(actor(1));
        n.actors[0].body = 1;
        let a = &mut n.actors[0];
        a.facing_record = Some(false);
        a.mouth_fam = Some(3); // `<< 4 1 2 >>` → fam 3 (the 975-1049 arm)
        a.speaking = true;
        let lib = n.lib;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::PHILNED_PROFILE), 1000)
                .expect("art");
        assert_eq!(base / 100 % 10, 3, "Ned's speaking arm is full-window (the fam-3 window)");
        // jjfood: no silent arm at any tick (the landed shape).
        let mut q = test_player();
        q.actors.push(actor(8));
        q.actors[0].body = 8; // J.J.
        let a = &mut q.actors[0];
        a.facing_record = Some(false);
        a.slot_pose = Some((3, 4)); // the JJ @1140 db commit (silent-park state)
        a.mouth_fam = Some(2);
        let lib = q.lib;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 6000)
                .expect("art");
        assert_eq!(base / 100 % 10, 3, "jjfood silent: the park fallback stands (no arm)");
    }

    /// W50 band-B Fix A (target/w50-bandb SPEC §2 consumer 1): the
    /// delivery band tier feeds (family, base_frame) directly, NOT
    /// talking-gated — the golden flips pre-speech (4341, her speech
    /// starts 4365) — and outranks the talking record fam; the release
    /// (4590, terminal row) returns the frozen path. Tiffanie is
    /// unmirrored through the window (record (3876,false)): 3304 stays
    /// 3304 (no +50 twin).
    #[test]
    fn delivery_band_tier_feeds_3304_and_releases_at_4590() {
        let mut p = test_player();
        p.actors.push(actor(3));
        p.actors[0].body = 3; // Tiffanie (the helper defaults body 15)
        let a = &mut p.actors[0];
        a.facing_record = Some(false); // the census record (3876,false)
        a.mouth_fam = Some(1);
        let lib = p.lib;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 4400)
                .expect("art");
        assert_eq!(base, 3304, "the delivery band at a covered silent tick");
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 4200)
                .expect("art");
        assert_ne!(base, 3304, "pre-window: the frozen path");
        let a = &mut p.actors[0];
        a.speaking = true; // her 4365 speech: the band outranks the record fam
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 4400)
                .expect("art");
        assert_eq!(base, 3304, "the band tier outranks the talking record fam");
        let a = &mut p.actors[0];
        a.speaking = false;
        let (base, _) =
            super::select_actor_art(lib, a, Some(&crate::talkcel::JJFOOD_PROFILE), 4590)
                .expect("art");
        assert_ne!(base, 3304, "the release returns the frozen path");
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

    // ---- wave-26 jjfood Chuck/ACT lane (chuckmeasure REPORT; the
    // ---- park composition, the op-1 act verb, the walk-end restage)

    /// The park composition: the op-4 `<<4 6 2>>` commit (immediate
    /// path, para 23 is silent) + the op-12 `<<12 6 1>>` latch consumed
    /// by the walk-end restage draw the +50 twin 6354 at the EXACT
    /// golden TL. Golden anchors (chuckmeasure REPORT §0/§2/§3): park
    /// rec (25,13) = the op-3 target reproduced to the pixel; 6354
    /// anchor (15,17); K = (59,14); golden TL (99,44), NCC 0.992 ×11
    /// windows (ticks 4641-6471).
    #[test]
    fn chuck_park_composes_family_frame_and_twin_into_6354_at_the_golden_tl() {
        let mut p = test_player();
        let mut a = actor(6);
        a.body = 6;
        a.x = 25;
        a.y = 13;
        p.actors.push(a);
        // `<<4 6 2>>` @3675 (the para-23 dispatch): family 3, frame 4
        // into the PERSISTENT slot (it must survive every later speak
        // start — golden 6354 holds through 6501).
        p.tick = 3674;
        p.commit_slot_pose(6, 2);
        {
            let a = p.actors.iter().find(|a| a.char_id == 6).unwrap();
            assert_eq!(a.slot_pose, Some((3, 4)), "family_binding(6,2) + op_frame_binding(6,3)");
            assert_eq!(a.talk_family, None, "the immediate path keeps the fired-path slots untouched");
        }
        // Pre-latch draw = the UNMIRRORED park file 6304 (the base
        // decade Chuck wears through 3675 — 41/41 clean golden rows).
        {
            let lib = p.lib;
            let idx = p.actors.iter().position(|a| a.char_id == 6).unwrap();
            let a = &mut p.actors[idx];
            assert_eq!(super::select_actor_art(lib, a, None, 0).expect("art").0, 6304);
        }
        // `<<12 6 1>>` @3675 → RIGHT latch; the walk-out (37 steps,
        // 3676-3712 in the replay trace) completes at 3712 → the
        // restage consumes the latch (twin ≤3771 < stop 3810).
        p.slot_state(6, 1);
        assert_eq!(p.actors[0].facing_applied, None, "recorded, not rendered");
        p.tick = 3712;
        p.walk_end_restage(6, false);
        assert_eq!(p.actors[0].facing_applied, Some(true));
        // The persistence law: another actor's speak start must NOT
        // clear the park commit (golden keeps 6354 through every later
        // speech, 3771 → capture end).
        p.set_speak_state(8);
        {
            let a = p.actors.iter().find(|a| a.char_id == 6).unwrap();
            assert_eq!(a.slot_pose, Some((3, 4)), "the park survives other actors' speak spans");
            assert_eq!(a.talk_family, None, "the fired-path slots still clear scene-wide");
        }
        {
            let lib = p.lib;
            let idx = p.actors.iter().position(|a| a.char_id == 6).unwrap();
            let a = &mut p.actors[idx];
            let (base_id, overlay) = super::select_actor_art(lib, a, None, 0).expect("art");
            assert_eq!(base_id, 6354, "mirrored (RIGHT vs base LEFT) + frame 4+50");
            assert_eq!(overlay, None);
        }
        // The golden TL: rec + sprite anchor + ACTOR_K, verbatim-anchor
        // law (net TL = record_xy + sprite_anchor + K; K=(59,14)).
        let d = p.lib.resource(b"Im08", 6354).expect("6354 in ACTORS1");
        let img = hwh_assets::im08::decode(&d).expect("6354 decodes");
        assert_eq!((img.anchor_x, img.anchor_y), (15, 17), "the measured park anchor");
        assert_eq!(
            (25 + img.anchor_x as i32 + super::ACTOR_K.0, 13 + img.anchor_y as i32 + super::ACTOR_K.1),
            (99, 44),
            "the golden parked-left TL (chuckmeasure §2)"
        );
    }

    /// W53 exit rides: the pump arms at the FIRST measured row (not the
    /// hide dispatch — JJ rides from 5556, 39 ticks before his 5595
    /// dispatch), applies the thing rows verbatim, rides the bank
    /// through the action_cel slot, and the `hide_at` drain hides with
    /// the first hidden tick (Gary's 4606 = dispatch+1, the landed
    /// deferral byte-exact; JJ's 5631 defers past the whole ride).
    #[test]
    fn exit_ride_pump_arms_at_first_row_and_defers_the_hide() {
        // JJ: arm at 5556, the ride, the deferred hide at 5631.
        let mut p = test_player();
        p.exit_rides = Some(&crate::talkcel::exitride::JJFOOD);
        let mut jj = actor(8);
        jj.body = 8;
        jj.x = 262;
        jj.y = 39;
        p.actors.push(jj);
        while p.tick < 5600 {
            p.step();
        }
        let a = &p.actors[0];
        assert_eq!((a.x, a.y), (262, 39), "the park — the family law owns 5541–5600");
        assert_eq!(a.action_cel, None, "no slot write before the ride");
        // The 5595 hide dispatch reroutes to 5631 — the landed deferral
        // would have hidden at 5596, before the ride.
        p.visibility(8, 0);
        assert!(p.pending_visibility.is_empty(), "the reroute suppresses the dispatch push");
        assert_eq!(p.pending_ride_hides, vec![(8, 5631)]);
        p.step(); // into 5601: arm (park captured) + the first ride row
        let a = &p.actors[0];
        assert_eq!((a.x, a.y), (283, 39), "the 5601 mirror row (+21: TL 414)");
        assert_eq!(a.action_cel, Some(8354), "the +50 mirror pose carries the ride");
        assert!(a.visible, "still riding at the flip");
        while p.tick < 5616 {
            p.step();
        }
        assert_eq!(
            (p.actors[0].x, p.actors[0].y),
            (346, 39),
            "the 5616 stride row (+84: TL 477 through the 8354 anchor)"
        );
        assert!(p.actors[0].visible, "still riding");
        while p.tick < 5631 {
            p.step();
        }
        let a = &p.actors[0];
        assert!(!a.visible, "hidden from 5631 (the drain at step-top 5630)");
        assert_eq!(a.action_cel, None, "the bank slot clears with the hide");
        assert!(p.ride_runs.is_empty(), "the run retires");

        // Gary: the 4606 hide = dispatch+1 — the landed deferral's exact
        // boundary, plus the one +21/+1 step ON the hide tick.
        let mut g = test_player();
        g.exit_rides = Some(&crate::talkcel::exitride::DEMO);
        let mut gary = actor(6);
        gary.body = 16;
        gary.x = 116;
        gary.y = 59;
        g.actors.push(gary);
        while g.tick < 4604 {
            g.step();
        }
        g.visibility(6, 0);
        assert_eq!(g.pending_ride_hides, vec![(6, 4606)]);
        assert_eq!((g.actors[0].x, g.actors[0].y), (116, 59), "the park");
        g.step(); // into 4605: the ride row applies, still visible
        let a = &g.actors[0];
        assert_eq!((a.x, a.y), (137, 59), "the +21 ride step (TL (328,85))");
        assert!(a.visible, "the twin shows ON the hide tick (004606)");
        g.step(); // into 4606: the drain hides
        assert!(!g.actors[0].visible, "hidden from 4606 — the landed deferral");
        assert!(g.ride_runs.is_empty(), "Gary's run retires at the hide");

        // Frozen law: without a profile the dispatch keeps the landed
        // push/drain verbatim.
        let mut f = test_player();
        f.actors.push(actor(9));
        f.visibility(9, 0);
        assert_eq!(f.pending_visibility, vec![(9, false)]);
        assert!(f.pending_ride_hides.is_empty());
        f.step();
        assert!(!f.actors[0].visible, "the landed draw-then-hide stands");
    }

    /// The walk-end restage guard rails: a latch promotes at a LATER
    /// walk completion (Chuck 3675→3712), a same-tick latch does NOT
    /// (JJ's `12 8 1`,`3 8 262 39`,`12 8 2` all dispatch @4590 — the
    /// own-tick falsifier shape), and the first-speech-stop rule stays
    /// verbatim for the non-move case.
    #[test]
    fn walk_end_restage_promotes_later_latches_only_and_stop_rule_stands() {
        let mut p = test_player();
        let mut chuck = actor(6);
        chuck.body = 6;
        p.actors.push(chuck);
        let mut jj = actor(8);
        jj.body = 8;
        p.actors.push(jj);
        // Chuck: latch @3675, walk completes @3712 → applied.
        p.tick = 3675;
        p.slot_state(6, 1);
        p.tick = 3712;
        p.walk_end_restage(6, false);
        assert_eq!(
            p.actors.iter().find(|a| a.char_id == 6).unwrap().facing_applied,
            Some(true),
            "facing_at 3675 < 3712: the restage consumes the latch"
        );
        // JJ: same-tick latch + collapsed move @4590 → NOT promoted.
        p.tick = 4590;
        p.slot_state(8, 2);
        p.walk_end_restage(8, false);
        assert_eq!(
            p.actors.iter().find(|a| a.char_id == 8).unwrap().facing_applied,
            None,
            "strict <: the own-tick restage must not promote (op@2685 falsifier shape)"
        );
        // …and the verbatim stop rule promotes it at the first later
        // stop (4740-class), art-invisible for JJ (base LEFT) but the
        // LATCH state is the pinned surface.
        p.tick = 4740;
        p.speak_stop(8);
        assert_eq!(
            p.actors.iter().find(|a| a.char_id == 8).unwrap().facing_applied,
            Some(false)
        );
    }

    /// The v2 walk-cel seam: `set_walk_cel` lands the measured bank id on
    /// the action_cel slot and draws it VERBATIM through
    /// select_actor_art's precedence (the q2 JJ locks 8519 @4596, 8104
    /// @4656); an RF-absent id silently skips to the family law (the
    /// loader law); `clear_walk_cel` (the release crossing) and
    /// `walk_end_restage` both restore the family law (last-writer-wins,
    /// wave-26).
    #[test]
    fn walk_cel_draws_verbatim_and_release_restores_family() {
        let mut p = test_player();
        let mut a = actor(8);
        a.body = 8; // JJ
        a.x = 192;
        a.y = 41;
        p.actors.push(a);
        let pre = art_of(&mut p, 8).0;
        // The bank ids draw verbatim — the authored cel id is absolute.
        p.set_walk_cel(8, 8519);
        assert_eq!(art_of(&mut p, 8).0, 8519, "the bank cel draws verbatim");
        p.set_walk_cel(8, 8104);
        assert_eq!(art_of(&mut p, 8).0, 8104, "the 8104 slot (4656-4686)");
        // The release crossing clears the held cel → the family law
        // resumes (the translation walks on standing art, golden 4701
        // = 8354 family stand).
        p.clear_walk_cel(8);
        assert_eq!(p.actors[0].action_cel, None);
        assert_eq!(art_of(&mut p, 8).0, pre, "the release restores the family law");
        // The RF-absent id (the census's +510 gap) skips to the family
        // law (the loader's silent skip).
        let mut c = actor(6);
        c.body = 6;
        c.x = 25;
        c.y = 13;
        p.actors.push(c);
        let cpre = art_of(&mut p, 6).0;
        p.set_walk_cel(6, 6510);
        assert_eq!(p.actors[1].action_cel, Some(6510), "the slot holds the absent id");
        assert_eq!(art_of(&mut p, 6).0, cpre, "6510 is RF-absent: the family law draws");
        // The walk-end restage also clears a held bank cel.
        p.set_walk_cel(6, 6537);
        assert_eq!(art_of(&mut p, 6).0, 6537, "6537 draws verbatim");
        p.walk_end_restage(6, false);
        assert_eq!(p.actors[1].action_cel, None);
        assert_eq!(art_of(&mut p, 6).0, cpre, "the restage restores the pre-walk draw");
    }

    /// op-1 = the act verb: `pose 6 3` arms ACTN 603 onto the FIFO lane
    /// and the measured cadence draws the sip (5 ticks per SetCel,
    /// Faces free — q1_speech_cels.json locks #1/#4/#7/#10 at 3156/
    /// 3171/3186/3201). The store still rides for the body4 overlay
    /// predicate. The para-end `pose 6 4` (the laugh) QUEUES behind.
    #[test]
    fn op1_pose_arms_actn603_on_the_queue_at_the_measured_cadence() {
        let mut p = test_player();
        let mut a = actor(6);
        a.body = 6;
        p.actors.push(a);
        p.actn_cel_ticks = 5; // the jjfood pin (the q1_speech_cels law)
        p.tick = 3105; // the para-21 dispatch tick (jjfood-A events)
        p.pose(6, 3);
        assert_eq!(p.actors[0].pose, 3, "the store rides along");
        assert!(p.actors[0].action.is_none(), "armed to the lane, not started");
        assert_eq!(p.actors[0].pending_acts.len(), 1, "the sip is queued");
        assert!(
            p.events.iter().any(|(_, m)| m
                .contains("pose 6 3 -> ACTN 603 \"sip from coconut\" (25 ops) [queued]")),
            "the arm log names the decoded program"
        );
        // Para-end laugh queues behind (the golden never lets it erase
        // the sip — replace semantics would).
        p.pose(6, 4);
        assert_eq!(p.actors[0].pending_acts.len(), 2);
        // The first drain tick draws the walk rest 6516 (@3106); the
        // cadence then steps one cel per 5 ticks.
        p.step(); // tick 3106
        assert_eq!(p.actors[0].action_cel, Some(6516), "SetCel #0 at arm+1");
        for _ in 0..4 {
            p.step(); // 3107-3110 hold
        }
        assert_eq!(p.actors[0].action_cel, Some(6516), "the 5-tick hold");
        p.step(); // 3111: Face 6005 (free) + SetCel #1
        assert_eq!(p.actors[0].action_cel, Some(6517), "golden 3156 lock = #1 (5 ticks/cel)");
        for _ in 0..4 {
            p.step();
        }
        assert_eq!(p.actors[0].action_cel, Some(6517));
        p.step(); // 3116
        assert_eq!(p.actors[0].action_cel, Some(6518), "SetCel #2");
        // The Face verbs never DRAW (the 60xx face-piece ids are
        // RF-absent as Im08 — the silent skip) and each fires its snd
        // verbatim: tag 1 = PlaySnd, the landed 01:18 cry law (33901970
        // — ACTN 2002's Face op plays snd 20005).
        assert!(
            p.events.iter().any(|(_, m)| m == "sound_play 6005"),
            "the Face verb's snd drains (the 01:18 law)"
        );
        assert!(p.actors[0].action_cel != Some(6005), "no face id ever draws");
    }

    /// The FIFO lane runs the queued program AFTER the current one
    /// finishes (the thing-stream transcription law): the laugh's first
    /// cel 6529 draws the tick after the sip's last hold.
    #[test]
    fn queued_act_starts_after_the_running_program_finishes() {
        let mut p = test_player();
        let mut a = actor(6);
        a.body = 6;
        p.actors.push(a);
        p.actn_cel_ticks = 5; // the jjfood pin (the q1_speech_cels law)
        p.tick = 3105;
        p.pose(6, 3);
        p.pose(6, 4);
        // The sip: 20 SetCels × 5 ticks, drawn arm+1..arm+96; the last
        // hold ends at arm+100 (tick 3205) and the lane advances.
        for _ in 0..100 {
            p.step();
        }
        assert_eq!(p.tick, 3205);
        assert_eq!(p.actors[0].action_cel, None, "the sip finished: idle law");
        assert!(p.actors[0].action.is_none());
        p.step(); // 3206: the laugh pops; Face 6019 (free) + SetCel
        assert_eq!(p.actors[0].action_cel, Some(6529), "the laugh starts (golden 3501+ 6530 CAND window)");
        assert_eq!(p.actors[0].pending_acts.len(), 0);
    }

    /// wave-26b (parent review): the held act cel occupies the SAME
    /// sprite-table id slot every cel-commit source writes (act SetCel
    /// 1020:083c → 10f0:28db; pose commit 10d0:1ae2 → :33139; restage
    /// 0186) — boring last-writer-wins. A laugh's last cel must NOT
    /// hold under a later commit: the speak's talk-family reset, the
    /// fired-op commit, the immediate slot_pose, and the walk-end
    /// restage all replace the base draw.
    #[test]
    fn held_act_cel_is_replaced_by_any_later_commit() {
        let mut p = test_player();
        let mut gary = actor(6);
        gary.body = 16;
        gary.x = -102;
        gary.y = 43;
        p.actors.push(gary);
        // A finished ACTN 1605 "laugh" holds its last cel (16591).
        p.actors[0].action_cel = Some(16591);
        let held = art_of(&mut p, 6).0;
        assert_eq!(held, 16591, "the act cel draws while it holds");
        // (1) the speak's talk-family reset replaces it.
        p.set_speak_state(6);
        assert_eq!(p.actors[0].action_cel, None, "speak_start replaces the hold");
        assert_ne!(art_of(&mut p, 6).0, 16591, "the family law draws after the speak");
        // (2) the fired-op commit replaces it (re-hold first).
        p.actors[0].action_cel = Some(16591);
        p.tick = 3675;
        p.schedule_state_op(3675, StateOpKind::Facing, 6, 2);
        p.step(); // drains at 3676; (16,2) is unmapped → no commit → hold stands
        assert_eq!(p.actors[0].action_cel, Some(16591), "an unmapped fire is not a commit");
        p.actors[0].action_cel = Some(16591);
        p.schedule_state_op(3676, StateOpKind::Facing, 6, 1);
        p.step(); // (16,1) → family 2 — the commit lands
        assert_eq!(p.actors[0].action_cel, None, "the fired commit replaces the hold");
        // (3) the immediate slot_pose commit replaces it.
        p.actors[0].action_cel = Some(16591);
        p.commit_slot_pose(6, 1);
        assert_eq!(p.actors[0].action_cel, None);
        assert_eq!(p.actors[0].slot_pose, Some((2, 2)), "family_binding(16,1)=2, unmapped frame → base 2");
        // (4) the walk-end restage replaces it.
        p.actors[0].action_cel = Some(16591);
        p.walk_end_restage(6, false);
        assert_eq!(p.actors[0].action_cel, None);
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

    /// W43-RING: the draw order is `ring_seq` ASC — enter at the TOP
    /// (tail-append), slot-ASC re-stamp at every restage (SPEC §1.5).
    #[test]
    fn ring_order_enters_top_and_restamps_slot_asc() {
        let mut p = test_player();
        // The jjfood wall cast, spawned INVISIBLE in roster order (the
        // play_hhi cast spawn).
        for slot in [7, 8, 10, 6, 3] {
            let mut a = actor(slot);
            a.visible = false;
            p.actors.push(a);
        }
        let order = |p: &Player| {
            let seqs = p.ring_order();
            seqs.iter()
                .filter(|&&i| p.actors[i].visible)
                .map(|&i| p.actors[i].char_id)
                .collect::<Vec<i32>>()
        };
        // Opening places: creation order = list order (JJ then Billie) —
        // Billie (placed last) draws on top of JJ pre-restage.
        p.opening_place(8, 379, 13);
        p.opening_place(7, -67, 56);
        assert_eq!(order(&p), vec![8, 7], "JJ (older) then Billie (newest = top)");
        // W46-RINGPRIM extent law: only a boundary-crossing ENTRANCE
        // completion re-stamps. An onsite-source walk completion (false)
        // leaves the ring untouched…
        p.walk_end_restage(7, false);
        assert_eq!(order(&p), vec![8, 7], "onsite walk-end: no re-stamp");
        // …while an entrance completion (source offstage) re-stamps the
        // onstage cast SLOT-ASC: Billie(7) under JJ(8).
        p.walk_end_restage(7, true);
        assert_eq!(order(&p), vec![7, 8], "entrance restage: slot-ASC (Billie bottom, JJ top)");
        // A mid-scene walk-in (Lucille, first abspos land) enters at TOP.
        p.abspos(10, 395, 5);
        assert_eq!(order(&p), vec![7, 8, 10], "walk-in enters at the top");
        // Her entrance completion re-stamps slot-ASC; she STAYS top (slot 10).
        p.walk_end_restage(10, true);
        assert_eq!(order(&p), vec![7, 8, 10], "post-restage slot-ASC");
        // A LOWER-slot walk-in (Chuck 6) starts TOP, then his entrance
        // completion re-stamps him BOTTOM — the SPEC §2 row-7 flip.
        p.abspos(6, 395, 5);
        assert_eq!(order(&p), vec![7, 8, 10, 6], "Chuck newest: top during the walk");
        p.walk_end_restage(6, true);
        assert_eq!(
            order(&p),
            vec![6, 7, 8, 10],
            "post-restage: Chuck(6) bottom, Billie(7), JJ(8), Lucille(10) top"
        );
    }

    /// W46-RINGPRIM: an op-18 shot does NOT restage the ring — the
    /// placement list re-stages the CAST (visibility), and the ring order
    /// only changes at boundary-crossing entrance completions.
    #[test]
    fn shot_does_not_restage_the_ring() {
        let mut p = test_player();
        for slot in [6, 2] {
            p.actors.push(actor(slot));
        }
        // Demo bath shot: ONLY Lilly (slot 2) placed; Gary (6) goes offstage.
        p.shot(&[12, 1, 2, 156, 50, 1, 3, 4]);
        assert_eq!(
            p.ring_order().len(),
            2,
            "all actors listed in the order (invisible ones skip at draw)"
        );
        assert_eq!(p.actors[0].ring_seq, 0, "offstage Gary keeps seq 0");
        assert_eq!(p.actors[1].ring_seq, 0, "Lilly placed but NOT ring-stamped (no restage)");
        // The school shot stages both — still no ring write; their seqs
        // arrive at their entrance completions (walk_end_restage true).
        p.shot(&[14, 2, 6, 116, 59, 1, 3, 2, 2, 115, 50, 1, 3, 4]);
        assert_eq!(
            p.actors.iter().find(|a| a.char_id == 2).unwrap().ring_seq,
            0,
            "the shot never writes ring_seq (w46-ringprim extent law)"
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

// ============================================================================
// MAIN16 seg-10f0 — the resource preload / per-type cache subsystem
// (wave-28 Seg10f0Port). Appended infrastructure; zero render delta
// (nothing in the playback surface consumes it — same unwired status as
// maint.rs / win16shell_hh16.rs).
//
// # Sources
//   * Decomp: `FUN_10f0_025c` @ decomp/main16_raw.c:18434-18475 and
//     `FUN_10f0_04c1` @ :18481-18495 — the only two `FUN_10f0_*`
//     definitions Ghidra emitted for this segment (the other 10f0 names in
//     the corpus — LoadSpritePtr `FUN_10f0_1ca9`, blit `FUN_10f0_3e52`/
//     `3ef8`, … — are HH16.EXE's own seg 10f0, already ported; see
//     framebuf.rs / player.rs `sprite_id`).
//   * Asm: capstone 16-bit over `iso_extract/MAIN16.DLL` seg 10f0
//     (ordinal 31, file 0x4ba00, len 0xeb3). Segment-label law (verified
//     against six independent anchors): Ghidra label = 0x1000 + 8·(NE
//     segment row − 1); NE row 31 → file 0x4ba00 (10f0), row 57 → the
//     11c0 string segment at file 0x8c000. NE relocations live after the
//     segment data (109 8-byte records at file 0x4c8b5); every relocated
//     `lcall 0,0xffff` below is resolved through them (fixup offset = the
//     call's offset word), maint.rs precedent.
//
// # The five functions (all code in the segment is accounted for below)
//   * `FUN_10f0_025c` (0x25c-0x38c) — per-type cache request: scan the
//     7-entry fourcc table @0x38d, pick the DGROUP cache-object slot,
//     call the api-object verb `DAT_11c0_4f0c` vtbl+0x4a8, store the
//     returned handle into a 4-byte heap slot, register the slot with the
//     cache object via `FUN_1020_095b` when the type has one.
//   * `FUN_10f0_03b7` (0x3b7-0x4c0, ASM-only — Ghidra never emitted it;
//     it sits inside the region blinded by the "Could not recover
//     jumptable at 0x10f002c4" warning and its 0x3a9..0x3b5 handler-word
//     table) — cast-family preload: expands one (family, lo, hi, file)
//     into SIX cache requests: ACTR [lo..hi], ACTN/EXPR/POSE
//     [lo*100..hi*100+99], Im08 [lo*1000..hi*1000+999], STR#
//     [lo*10+5000..hi*10+5009].
//   * `FUN_10f0_04c1` (0x4c1-0x520) — scene preload: SCNE [lo..hi] +
//     Im08 [lo*10..hi*10+9] (the shot.rs `scne_bg_family` law's origin).
//   * `FUN_10f0_05f9` (0x5f9-0x8bc, ASM-only) — flush the seven cache
//     objects: vtbl+4(obj), then FUN_11b0_030b(obj,0) (return added to
//     the ss:0x10 allocation counter), then vtbl+0(obj,3).
//   * `FUN_10f0_0995` (0x995-0xe8a, ASM-only) — construct the seven
//     0x10-byte cache objects (alloc → `FUN_1068_02d3` ctor) and run the
//     hardcoded 19-site resource manifest, then the 0x27e version
//     probe `FUN_1190_0f4b`: ≠0xd776 → DGROUP:0x2106 = 0x2c + the 3-site
//     old-manifest tail; ==0xd776 → 0x3f + the 10-site new-manifest tail.
//
// # Region map (byte-complete for ordinal 31)
//   * 0x000-0x047, 0x0de-0x119, 0x19d-0x1d8 — Borland
//     `Array<RResPathEntry *>` instance/VMT tables (PTR32 fixups to
//     1018:0x2908/0x294a array-runtime thunks, words back into 0x0/0xe/
//     0x1c); 0x521-0x5f8 and 0x8bd-0x994 mirror the same seven 14-byte
//     records (fixups to the 0x0e8b "DynRef"/"Array<RResPathEntry *> *"
//     RTTI strings) with word tables pointing at them. Data, not code.
//   * 0x048-0x0dd, 0x11a-0x19c, 0x1d9-0x25b — the three compiler-generated
//     template methods for that container (registry call `FUN_11b0_0000`
//     (0, desc) then copy/assign thunks FUN_1108_0e42/0f3c/0fa8/1486 with
//     an `ss:[bp-0x12]` temp). NOT ported: the bodies have malformed
//     Borland arg cleanup (5 words pushed / `add sp,8` at 0x14d; the
//     0x15e `call 0x48` cleans 0xc for 8 pushed — its 3rd argument is
//     STALE STACK, unmodelable and meaningless), Ghidra classifies the
//     whole head as data, and no game path routes through them. Ranges
//     cited here so the coverage audit sees the decision.
//   * 0x0e8b-0xeb3 — RTTI strings ("DynRef", "Array<RResPathEntry *> *").
//
// # Modeling notes / deviations
//   * Far pointers are `crate::maint::Far` (off, seg); NULL = 0:0.
//   * The Borland prologues (`mov ax,DGROUP; inc bp; push bp; …; mov
//     ax,<frame>; lcall FUN_1000_4106`) are stack checks, not trace calls
//     (maint.rs correction) — omitted, no modeled state. 03b7's check
//     runs with ax=0 (`xor ax,ax`, asm 0x3c1) — byte-exact but inert.
//   * fault-guard (win16shell_hh16 policy): 025c stores the verb handle
//     through the heap slot BEFORE its null test (asm 0x33a-0x343) — with
//     a failed alloc the binary writes 0000:0000; the port skips the
//     store and the 095b call. 05f9's vtbl+4 call is unconditional — with
//     a NULL slot the binary reads its vtable through 0:0 and faults; the
//     port skips. Both marked inline.
//   * 05f9/0995 tails read the never-written local [bp-0x3c] into
//     ss:[0x14] (Borland bookkeeping noise) — no modeled state.
//   * The manifest name words are DGROUP offsets into the string segment
//     (0x212d "Sound1" … 0x21f8 "Actors1", verified byte-wise at file
//     0x8c000+off); `push ds` passes the DGROUP segment value, modeled as
//     [`SEG_DGROUP`]. 0x2106 is the variant-count dword, not a string.
// ============================================================================

/// MAIN16 seg-10f0 preload/cache subsystem (this is a sibling namespace of
/// the scene player, not a part of it — see the block comment above).
#[allow(non_snake_case)]
pub mod seg10f0_preload {
    use crate::maint::Far;

    /// Ghidra label of the NE auto-data segment (row 57, file 0x8c000):
    /// the `push ds` segment value for every manifest name pointer.
    pub const SEG_DGROUP: u16 = 0x11c0;

    // ---- data tables @10f0:0x38d (cited 1:1 from the binary) ----

    /// The seven dispatch fourccs @0x38d, scan order (dword reads
    /// `mov eax,cs:[bx]`, `add bx,4`, cx 7..1).
    pub const FOURCC_TABLE: [u32; 7] = [
        0x454c_4f52, // 0x38d "ROLE"
        0x454e_4353, // 0x391 "SCNE"
        0x4553_4f50, // 0x395 "POSE"
        0x4e54_4341, // 0x399 "ACTN"
        0x5250_5845, // 0x39d "EXPR"
        0x5254_4341, // 0x3a1 "ACTR"
        0x5942_4248, // 0x3a5 "HBBY"
    ];

    /// The handler words @0x3a9 (one per fourcc, `jmp cs:[bx+0xe]` with
    /// cx = 7−match_index): each lands on a `mov eax,dword [0x50xx]` stub
    /// (0x2c8..0x304) that loads that type's cache-object slot.
    pub const HANDLER_WORDS: [u16; 7] = [
        0x2fa, // ROLE → [0x507c]
        0x2f0, // SCNE → [0x5078]
        0x2e6, // POSE → [0x5074]
        0x2d2, // ACTN → [0x506c]
        0x2dc, // EXPR → [0x5070]
        0x2c8, // ACTR → [0x5068]
        0x304, // HBBY → [0x5080]
    ];

    /// DGROUP slot addresses behind the handler stubs, in table order —
    /// index into [`PreloadTables::cache_slots`].
    pub const CACHE_SLOT_INDEX: [usize; 7] = [5, 4, 3, 1, 2, 0, 6];

    /// DGROUP addresses of the seven slots (stub dword operands):
    /// ACTR 0x5068, ACTN 0x506c, EXPR 0x5070, POSE 0x5074, SCNE 0x5078,
    /// ROLE 0x507c, HBBY 0x5080 (address order, NOT table order).
    pub const CACHE_SLOT_ADDR: [u16; 7] = [
        0x5068, 0x506c, 0x5070, 0x5074, 0x5078, 0x507c, 0x5080,
    ];

    // ---- fourcc immediates used by the preload bodies ----

    pub const FOURCC_SND: u32 = 0x2064_6e73; // "snd "  (asm 0x20646e73)
    pub const FOURCC_SNDF: u32 = 0x4664_6e73; // "sndF" (asm 0x46646e73)
    pub const FOURCC_SCNE: u32 = 0x454e_4353; // "SCNE" (0x25c callers)
    pub const FOURCC_IM08: u32 = 0x3830_6d49; // "Im08"
    pub const FOURCC_ACTR: u32 = 0x5254_4341; // "ACTR" (03b7 body 0x3db)
    pub const FOURCC_ACTN: u32 = 0x4e54_4341; // "ACTN" (0x404)
    pub const FOURCC_EXPR: u32 = 0x5250_5845; // "EXPR" (0x42d)
    pub const FOURCC_POSE: u32 = 0x4553_4f50; // "POSE" (0x456)
    pub const FOURCC_STRN: u32 = 0x2352_5453; // "STR#" (0x4ae)

    /// DGROUP offsets of the manifest filename strings (byte-verified at
    /// file 0x8c000+off). Each manifest site cites its own copy — the
    /// engine never dedups them, so neither does the port.
    pub mod names {
        pub const SOUND1: u16 = 0x212d;
        pub const SOUND2: u16 = 0x2134;
        pub const SOUND3: u16 = 0x213b;
        pub const SOUND4: u16 = 0x2142;
        pub const SOUND5: u16 = 0x2149;
        pub const ACTORS2: u16 = 0x2150; // snd band copy @0x2158
        pub const ACTORS2_SND: u16 = 0x2158;
        pub const ACTORS3: u16 = 0x2160; // snd band copy @0x2168
        pub const ACTORS3_SND: u16 = 0x2168;
        pub const ACTORS4: u16 = 0x2170; // snd band copy @0x2178
        pub const ACTORS4_SND: u16 = 0x2178;
        pub const SCENES2: u16 = 0x2180; // snd band copy @0x2188
        pub const SCENES2_SND: u16 = 0x2188;
        pub const SCENES3: u16 = 0x2190; // snd band copy @0x2198
        pub const SCENES3_SND: u16 = 0x2198;
        // "Actors1" repeats at seven offsets, one per 0xd57..0xe66 site:
        pub const ACTORS1_A: u16 = 0x21a0; // old-build 04c1 @0xd57
        pub const ACTORS1_B: u16 = 0x21a8; // old-build snd @0xd68
        pub const ACTORS1_C: u16 = 0x21b0; // new-build 03b7 @0xd9d
        pub const ACTORS1_D: u16 = 0x21b8; // new-build snd @0xdae
        pub const ACTORS1_E: u16 = 0x21c0; // new-build snd @0xdc8
        pub const SCENES1: u16 = 0x21c8; // new-build 04c1 @0xde2
        pub const SCENES1_SND: u16 = 0x21d0; // new-build snd @0xdf3
        pub const ACTORS1_F: u16 = 0x21d8; // new-build 04c1 @0xe0d
        pub const ACTORS1_G: u16 = 0x21e0; // new-build snd @0xe1e
        pub const ACTORS1_H: u16 = 0x21e8; // new-build sndF @0xe38
        pub const ACTORS1_ROLE: u16 = 0x21f0; // new-build ROLE @0xe4f
        pub const ACTORS1_HBBY: u16 = 0x21f8; // new-build HBBY @0xe66
    }

    /// The modeled DGROUP/ss globals the five bodies own.
    #[derive(Clone, Debug, Default)]
    pub struct PreloadTables {
        /// DGROUP:0x5068..0x5083 — the seven per-type cache objects, in
        /// [`CACHE_SLOT_ADDR`] order (ACTR, ACTN, EXPR, POSE, SCNE, ROLE,
        /// HBBY). Written by [`FUN_10f0_0995`], read by 025c/05f9.
        pub cache_slots: [Far; 7],
        /// DGROUP:0x2106 dword — the manifest variant count stamped by
        /// [`FUN_10f0_0995`] (0x2c old build / 0x3f 0xd776 build).
        pub path_entry_count: u32,
        /// ss:0x10 — Borland allocation accounting: `sub dword [0x10],6`
        /// per cache ctor in 0995 (asm 0x9d9 et al); `+= movzx ax` of
        /// `FUN_11b0_030b`'s return in 05f9 (asm 0x64b et al).
        pub alloc_counter: i32,
    }

    /// Every external effect of the five bodies, one method per callee,
    /// exact pushed-argument shapes (callee view: bp+6 = last push).
    /// Unwired by design; tests drive a recording impl.
    pub trait PreloadHost {
        /// `FUN_1000_402a(bytes) -> dx:ax` — the far allocator
        /// (relocs → 1:0x402a; `push 4` @0x27e / `push 0x10` @0x9b2…).
        /// `None` models the `cmp dword [bp-0xa],0` zero return.
        fn alloc_1000_402a(&mut self, bytes: u16) -> Option<Far>;

        /// `FUN_1190_06a4(msg: far)` — the 4-byte-alloc failure report
        /// (reloc 0x29a → 51:0x06a4; `push ds; push 0x210a`, asm
        /// 0x295-0x29f — DGROUP:0x210a
        /// "scriptAppendResSearchPathEntry() 1").
        fn report_1190_06a4(&mut self, msg: Far);

        /// api object `DAT_11c0_4f0c` vtable slot +0x4a8:
        /// `les bx,[0x4f0c]; lcall es:[bx+0x4a8]` with (fourcc dword,
        /// id_lo, id_hi, name off, name seg, tag) — 14 bytes, `add
        /// sp,0xe` (asm 0x31f-0x337 / 0x369-0x382). Returns dx:ax.
        fn cache_verb_4a8(&mut self, fourcc: u32, id_lo: u16, id_hi: u16, name: Far, tag: u16) -> Far;

        /// The asm 0x33a-0x343 store of the verb's dx:ax through the
        /// 4-byte heap slot (`les bx,[bp-0xa]; mov es:[bx+2],dx; mov
        /// es:[bx],ax`). The port has no far memory; the host records it.
        fn far_store_4(&mut self, ptr: Far, value: Far);

        /// `FUN_1020_095b(slot: far, cache: far)` — register the filled
        /// slot with the type's cache object (reloc 0x360 → 5:0x095b;
        /// `push [bp-0xc],[bp-0xe],[bp-4],[bp-6]`, asm 0x353-0x364).
        fn cache_register_1020_095b(&mut self, slot: Far, cache: Far);

        /// `FUN_11b0_0000(ax, bx)` — the Borland instance-table
        /// registration every body performs first (relocs 0x61/0x612/0x9ae
        /// → 55:0x0000). ax = 0 (`mov ax, offset 31:0`); bx = the body's
        /// instance-descriptor offset in seg 31 (0x2a/0x104/0x1c3 for the
        /// template heads, 0x0 for 05f9, 0x91f for 0995).
        fn registry_11b0_0000(&mut self, ax: u16, bx: u16);

        /// `FUN_11b0_030b(obj: far, 0) -> u16` — cache-release step in
        /// 05f9 (relocs 0x644..0x7c0 → 55:0x030b); the returned word is
        /// added to ss:0x10 (`movzx eax,ax; add dword ss:[0x10],eax`).
        fn registry_release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16;

        /// `FUN_1068_02d3(obj: far)` — the 0x10-byte cache-object ctor
        /// (relocs 0x9d2..0xb5e → 14:0x02d3, seven sites in 0995).
        fn cache_ctor_1068_02d3(&mut self, obj: Far);

        /// Cache-object vtable slot +4, one far arg:
        /// `les bx,[slot]; les bx,es:[bx]; lcall es:[bx+4]` (asm
        /// 0x61e-0x629 et al — unconditional, pre-null-test).
        fn cache_vtbl_4(&mut self, obj: Far);

        /// Cache-object vtable slot +0 with (obj, 3) — the post-release
        /// call (asm 0x662-0x66b et al: `push 3; …; lcall es:[bx]`).
        fn cache_vtbl_0(&mut self, obj: Far, mode: u16);

        /// `FUN_1190_0f4b(0x27e) -> dword` — the dx:ax version probe
        /// (reloc 0xd36 → 51:0x0f4b; `shl eax,16; shrd eax,edx,16`;
        /// compared against 0xd776 at asm 0xd46).
        fn version_probe_1190_0f4b(&mut self, tag: u16) -> u32;
    }

    /// `FUN_10f0_025c(fourcc, id_lo, id_hi, name, tag)` — the per-type
    /// cache request (decomp main16_raw.c:18434-18475; asm 0x25c-0x38c).
    ///
    /// Flow (byte-exact): alloc a 4-byte slot (0x27e-0x28d); on failure
    /// report DGROUP:0x210a and CONTINUE (no exit — asm 0x295 falls
    /// through to 0x2a1). Scan [`FOURCC_TABLE`] for `fourcc`
    /// (0x2a9-0x2bc); hit → the matching stub loads that type's cache
    /// object, miss → 0 (0x30e). The api verb runs on EVERY path
    /// (0x31f/0x369). With a cache object: store the handle through the
    /// slot, then `FUN_1020_095b(slot, cache)` when the slot is non-null.
    pub fn FUN_10f0_025c<H: PreloadHost>(
        h: &mut H,
        st: &mut PreloadTables,
        fourcc: u32,
        id_lo: u16,
        id_hi: u16,
        name: Far,
        tag: u16,
    ) {
        let slot = h.alloc_1000_402a(4);
        if slot.is_none() {
            // asm 0x295-0x29f — then falls through; [bp-0xa] stays 0.
            h.report_1190_06a4(Far { off: 0x210a, seg: SEG_DGROUP });
        }
        let cache = match FOURCC_TABLE.iter().position(|&t| t == fourcc) {
            Some(i) => st.cache_slots[CACHE_SLOT_INDEX[i]],
            None => Far::NULL, // asm 0x30e: dword [bp-6] = 0
        };
        // asm 0x318: both the 0x31f and 0x369 arms make this exact call.
        let handle = h.cache_verb_4a8(fourcc, id_lo, id_hi, name, tag);
        if cache != Far::NULL {
            match slot {
                Some(s) => {
                    // asm 0x33a-0x343 (store), 0x344-0x349 (null test
                    // guards only the register call), 0x34b-0x364.
                    h.far_store_4(s, handle);
                    h.cache_register_1020_095b(s, cache);
                }
                None => {
                    // fault-guard: the binary stores through 0000:0000
                    // here (store precedes the slot null test).
                }
            }
        }
    }

    /// `FUN_10f0_03b7(family, lo, hi, name)` — the cast-family preload
    /// (ASM-only; body 0x3b7-0x4c0, si=[bp+6], di=[bp+8]). Expands one
    /// request into six `FUN_10f0_025c` calls with 16-bit truncating
    /// arithmetic (`imul ax,ax,0x64` / `0x3e8` / `0xa`):
    /// ACTR [lo..hi]; ACTN/EXPR/POSE [lo*100..hi*100+99]; Im08
    /// [lo*1000..hi*1000+999]; STR# [lo*10+5000..hi*10+5009] with NULL
    /// name and tag `family*10+5000` (asm 0x48f-0x4b5, the `666a00`
    /// dword-zero push fills the STR# name pair).
    pub fn FUN_10f0_03b7<H: PreloadHost>(
        h: &mut H,
        st: &mut PreloadTables,
        family: u16,
        lo: u16,
        hi: u16,
        name: Far,
    ) {
        FUN_10f0_025c(h, st, FOURCC_ACTR, lo, hi, name, family);
        FUN_10f0_025c(
            h,
            st,
            FOURCC_ACTN,
            lo.wrapping_mul(100),
            hi.wrapping_mul(100).wrapping_add(0x63),
            name,
            family.wrapping_mul(100),
        );
        FUN_10f0_025c(
            h,
            st,
            FOURCC_EXPR,
            lo.wrapping_mul(100),
            hi.wrapping_mul(100).wrapping_add(0x63),
            name,
            family.wrapping_mul(100),
        );
        FUN_10f0_025c(
            h,
            st,
            FOURCC_POSE,
            lo.wrapping_mul(100),
            hi.wrapping_mul(100).wrapping_add(0x63),
            name,
            family.wrapping_mul(100),
        );
        FUN_10f0_025c(
            h,
            st,
            FOURCC_IM08,
            lo.wrapping_mul(1000),
            hi.wrapping_mul(1000).wrapping_add(0x3e7),
            name,
            family.wrapping_mul(1000),
        );
        FUN_10f0_025c(
            h,
            st,
            FOURCC_STRN,
            lo.wrapping_mul(10).wrapping_add(0x1388),
            hi.wrapping_mul(10).wrapping_add(0x1391),
            Far::NULL,
            family.wrapping_mul(10).wrapping_add(0x1388),
        );
    }

    /// `FUN_10f0_04c1(tag, lo, hi, name)` — the scene preload
    /// (decomp main16_raw.c:18481-18495; asm 0x4c1-0x520). Two requests:
    /// SCNE [lo..hi] and Im08 [lo*10..hi*10+9] (asm 0x501-0x507
    /// `imul ax,ax,0xa; add ax,9`), both tagged `tag`/`tag*10`. This is
    /// the origin of the shot.rs scene→`scene*10` backdrop law.
    pub fn FUN_10f0_04c1<H: PreloadHost>(
        h: &mut H,
        st: &mut PreloadTables,
        tag: u16,
        lo: u16,
        hi: u16,
        name: Far,
    ) {
        FUN_10f0_025c(h, st, FOURCC_SCNE, lo, hi, name, tag);
        FUN_10f0_025c(
            h,
            st,
            FOURCC_IM08,
            lo.wrapping_mul(10),
            hi.wrapping_mul(10).wrapping_add(9),
            name,
            tag.wrapping_mul(10),
        );
    }

    /// `FUN_10f0_05f9()` — flush the seven cache objects (ASM-only; body
    /// 0x5f9-0x8bc). Registry call first (0, 0), then for each slot in
    /// address order: vtbl+4(obj) unconditionally (fault-guard: a NULL
    /// slot faults the binary at `les bx,es:[bx]` 0x622), then when
    /// non-null `FUN_11b0_030b(obj, 0)` — its word added to ss:0x10 —
    /// and vtbl+0(obj, 3).
    pub fn FUN_10f0_05f9<H: PreloadHost>(h: &mut H, st: &mut PreloadTables) {
        h.registry_11b0_0000(0, 0);
        for i in 0..7 {
            let obj = st.cache_slots[i];
            if obj == Far::NULL {
                // fault-guard: asm 0x61e-0x629 runs before any null test.
                continue;
            }
            h.cache_vtbl_4(obj);
            st.alloc_counter += h.registry_release_11b0_030b(obj, 0) as i32;
            h.cache_vtbl_0(obj, 3);
        }
    }

    /// `FUN_10f0_0995()` — construct the cache table and run the resource
    /// manifest (ASM-only; body 0x995-0xe8a). Registry call (0, 0x91f);
    /// seven × (alloc 0x10 → `FUN_1068_02d3(obj)` → `ss:0x10 -= 6` →
    /// store the slot, storing 0:0 when the alloc failed, asm 0x9e7);
    /// then the 22 hardcoded requests; then the version gate.
    pub fn FUN_10f0_0995<H: PreloadHost>(h: &mut H, st: &mut PreloadTables) {
        h.registry_11b0_0000(0, 0x91f);
        for i in 0..7 {
            match h.alloc_1000_402a(0x10) {
                Some(obj) => {
                    // asm 0x9c6-0x9e5: ctor, `sub dword ss:[0x10],6`.
                    h.cache_ctor_1068_02d3(obj);
                    st.alloc_counter -= 6;
                    st.cache_slots[i] = obj;
                }
                None => {
                    // asm `je 0x9e7` skips ctor/counter; the slot store
                    // runs anyway with dx:ax = 0:0.
                    st.cache_slots[i] = Far::NULL;
                }
            }
        }

        // ---- the manifest (asm 0xb80-0xd29); names are DGROUP words ----
        let n = |off: u16| Far { off, seg: SEG_DGROUP };
        FUN_10f0_025c(h, st, FOURCC_SND, 0x64, 0x257, n(names::SOUND1), 0x64); // 0xb80
        FUN_10f0_025c(h, st, FOURCC_SND, 0x259, 0x36b, n(names::SOUND2), 0x259); // 0xb98
        FUN_10f0_025c(h, st, FOURCC_SND, 0x385, 0x3f9, n(names::SOUND3), 0x385); // 0xbb2
        FUN_10f0_025c(h, st, FOURCC_SND, 0x3fa, 0x46a, n(names::SOUND4), 0x3fa); // 0xbcc
        FUN_10f0_025c(h, st, FOURCC_SND, 0x46b, 0x5b9, n(names::SOUND5), 0x46b); // 0xbe6
        FUN_10f0_025c(h, st, FOURCC_ACTR, 0, 0, Far::NULL, 0); // 0xc00
        FUN_10f0_03b7(h, st, 0xb, 1, 5, n(names::ACTORS2)); // 0xc16
        FUN_10f0_025c(h, st, FOURCC_SND, 0x2af8, 0x3e7f, n(names::ACTORS2), 0x2af8); // 0xc27
        FUN_10f0_03b7(h, st, 0x10, 6, 8, n(names::ACTORS3)); // 0xc41
        FUN_10f0_025c(h, st, FOURCC_SND, 0x3e80, 0x4a37, n(names::ACTORS3), 0x3e80); // 0xc52
        FUN_10f0_03b7(h, st, 0x13, 9, 0xc, n(names::ACTORS4)); // 0xc6c
        FUN_10f0_025c(h, st, FOURCC_SND, 0x4a38, 0x59d7, n(names::ACTORS4), 0x4a38); // 0xc7d
        FUN_10f0_025c(h, st, FOURCC_SCNE, 9, 9, Far::NULL, 9); // 0xc97
        FUN_10f0_04c1(h, st, 0x23, 0xb, 0x1c, n(names::SCENES2)); // 0xcad
        FUN_10f0_025c(h, st, FOURCC_SND, 0x5ff, 0x610, n(names::SCENES2), 0x5ff); // 0xcbe
        FUN_10f0_04c1(h, st, 0x35, 0x1d, 0x2a, n(names::SCENES3)); // 0xcd8
        FUN_10f0_025c(h, st, FOURCC_SND, 0x611, 0x61e, n(names::SCENES3), 0x611); // 0xce9
        FUN_10f0_025c(h, st, 0x454c_4f52, 1, 0x1b, Far::NULL, 1); // 0xd03 ROLE
        FUN_10f0_025c(h, st, 0x5942_4248, 1, 0x1d, Far::NULL, 1); // 0xd19 HBBY

        // ---- version gate (asm 0xd2f-0xd4c: cmp dx:ax, 0xd776) ----
        if h.version_probe_1190_0f4b(0x27e) != 0xd776 {
            st.path_entry_count = 0x2c; // asm 0xd4e: mov dword [0x2106],0x2c
            FUN_10f0_04c1(h, st, 0x1e, 0x2b, 0x2f, n(names::ACTORS1_A)); // 0xd57
            FUN_10f0_025c(h, st, FOURCC_SND, 0x5fa, 0x5fe, n(names::ACTORS1_B), 0x5fa); // 0xd68
            FUN_10f0_025c(h, st, FOURCC_SNDF, 0, 0xd, Far::NULL, 0); // 0xd82
        } else {
            st.path_entry_count = 0x3f; // asm 0xd94: mov dword [0x2106],0x3f
            FUN_10f0_03b7(h, st, 1, 0xd, 0x16, n(names::ACTORS1_C)); // 0xd9d
            FUN_10f0_025c(h, st, FOURCC_SND, 0x59d8, 0x5dbf, n(names::ACTORS1_D), 0x59d8); // 0xdae
            FUN_10f0_025c(h, st, FOURCC_SND, 0x7d0, 0x2af7, n(names::ACTORS1_E), 0x7d0); // 0xdc8
            FUN_10f0_04c1(h, st, 0xb, 0x2b, 0x3d, n(names::SCENES1)); // 0xde2
            FUN_10f0_025c(h, st, FOURCC_SND, 0x5e7, 0x5f9, n(names::SCENES1_SND), 0x5e7); // 0xdf3
            FUN_10f0_04c1(h, st, 0x1e, 0x3e, 0x42, n(names::ACTORS1_F)); // 0xe0d
            FUN_10f0_025c(h, st, FOURCC_SND, 0x5fa, 0x5fe, n(names::ACTORS1_G), 0x5fa); // 0xe1e
            FUN_10f0_025c(h, st, FOURCC_SNDF, 0, 0xd, n(names::ACTORS1_H), 0); // 0xe38
            FUN_10f0_025c(h, st, 0x454c_4f52, 0x1c, 0x30, n(names::ACTORS1_ROLE), 0x1c); // 0xe4f
            FUN_10f0_025c(h, st, 0x5942_4248, 0x1e, 0x37, n(names::ACTORS1_HBBY), 0x1e); // 0xe66
        }
        // asm tails 0x8af-0x8b6 / 0xe7d-0xe84 read the never-written
        // [bp-0x3c] into ss:[0x14] — bookkeeping noise, no modeled state.
    }

    #[cfg(test)]
    mod tests {
        use super::*;

        /// Recording host — asserts run against exact call shapes.
        #[derive(Default)]
        struct Rec {
            alloc_fail: bool,
            next_handle: Far,
            probe: u32,
            log: Vec<String>,
            verbs: Vec<(u32, u16, u16, Far, u16)>,
            stores: Vec<(Far, Far)>,
            registrations: Vec<(Far, Far)>,
            ctors: Vec<Far>,
            vtbl4: Vec<Far>,
            vtbl0: Vec<(Far, u16)>,
            releases: Vec<(Far, u16)>,
            release_ret: u16,
            reports: Vec<Far>,
            registry: Vec<(u16, u16)>,
            probes: Vec<u16>,
        }
        impl PreloadHost for Rec {
            fn alloc_1000_402a(&mut self, bytes: u16) -> Option<Far> {
                self.log.push(format!("alloc {bytes:#x}"));
                if self.alloc_fail {
                    None
                } else {
                    Some(self.next_handle)
                }
            }
            fn report_1190_06a4(&mut self, msg: Far) {
                self.log.push(format!("report {:?}", msg));
                self.reports.push(msg);
            }
            fn cache_verb_4a8(&mut self, fourcc: u32, id_lo: u16, id_hi: u16, name: Far, tag: u16) -> Far {
                self.verbs.push((fourcc, id_lo, id_hi, name, tag));
                self.log.push(format!(
                    "verb {fourcc:#010x} [{id_lo}..{id_hi}] name {:?} tag {tag}",
                    (name.off, name.seg)
                ));
                self.next_handle
            }
            fn far_store_4(&mut self, ptr: Far, value: Far) {
                self.stores.push((ptr, value));
            }
            fn cache_register_1020_095b(&mut self, slot: Far, cache: Far) {
                self.registrations.push((slot, cache));
            }
            fn registry_11b0_0000(&mut self, ax: u16, bx: u16) {
                self.registry.push((ax, bx));
            }
            fn registry_release_11b0_030b(&mut self, obj: Far, mode: u16) -> u16 {
                self.releases.push((obj, mode));
                self.release_ret
            }
            fn cache_ctor_1068_02d3(&mut self, obj: Far) {
                self.ctors.push(obj);
            }
            fn cache_vtbl_4(&mut self, obj: Far) {
                self.vtbl4.push(obj);
            }
            fn cache_vtbl_0(&mut self, obj: Far, mode: u16) {
                self.vtbl0.push((obj, mode));
            }
            fn version_probe_1190_0f4b(&mut self, tag: u16) -> u32 {
                self.probes.push(tag);
                self.probe
            }
        }

        fn slots() -> [Far; 7] {
            // Distinct per-slot tags so tests can identify which DGROUP
            // slot a dispatch hit read (CACHE_SLOT_ADDR order).
            let mut s = [Far::NULL; 7];
            for (i, a) in CACHE_SLOT_ADDR.iter().enumerate() {
                s[i] = Far {
                    off: *a,
                    seg: 0x1100 + i as u16,
                };
            }
            s
        }

        /// The 025c dispatch table: scan order ROLE SCNE POSE ACTN EXPR
        /// ACTR HBBY → slot addresses 0x507c/0x5078/0x5074/0x506c/0x5070/
        /// 0x5068/0x5080 (HANDLER_WORDS → stub operands), unknown fourcc
        /// → NULL → verb still called, no registration. Hand-derived from
        /// the handler words @0x3a9 and stubs @0x2c8..0x304.
        #[test]
        fn dispatch_025c_maps_fourccs_to_dgroup_slots() {
            let cases: [(u32, u16); 7] = [
                (0x454c_4f52, 0x507c), // "ROLE"
                (0x454e_4353, 0x5078), // "SCNE"
                (0x4553_4f50, 0x5074), // "POSE"
                (0x4e54_4341, 0x506c), // "ACTN"
                (0x5250_5845, 0x5070), // "EXPR"
                (0x5254_4341, 0x5068), // "ACTR"
                (0x5942_4248, 0x5080), // "HBBY"
            ];
            for (fourcc, slot_addr) in cases {
                let mut h = Rec { next_handle: Far { off: 0xbeef, seg: 0x77 }, ..Default::default() };
                let mut st = PreloadTables { cache_slots: slots(), ..Default::default() };
                FUN_10f0_025c(&mut h, &mut st, fourcc, 3, 9, Far { off: 0x2150, seg: SEG_DGROUP }, 42);
                assert_eq!(h.verbs.len(), 1, "verb runs on every path");
                assert_eq!(
                    h.verbs[0],
                    (fourcc, 3, 9, Far { off: 0x2150, seg: SEG_DGROUP }, 42),
                    "verb args forwarded verbatim for {fourcc:#x}"
                );
                assert_eq!(h.stores.len(), 1);
                assert_eq!(h.stores[0].1, Far { off: 0xbeef, seg: 0x77 }, "handle stored");
                assert_eq!(h.registrations.len(), 1);
                assert_eq!(h.registrations[0].1.off, slot_addr, "hit reads the stub's DGROUP slot");
                assert_eq!(h.registrations[0].0, Far { off: 0xbeef, seg: 0x77 }, "slot ptr = alloc");
            }
            // Unknown fourcc ('AMBT' is deliberately absent from the
            // 7-entry table — resproxy.rs's 12-fourcc registry is a
            // different dispatch): family = 0, no store, no register.
            let mut h = Rec::default();
            let mut st = PreloadTables { cache_slots: slots(), ..Default::default() };
            FUN_10f0_025c(&mut h, &mut st, 0x544d_4241, 1, 2, Far::NULL, 3);
            assert_eq!(h.verbs.len(), 1, "0x369 arm still calls the verb");
            assert!(h.stores.is_empty() && h.registrations.is_empty());
        }

        /// Alloc failure: report DGROUP:0x210a, fall through (no exit),
        /// verb runs, no store/register (fault-guard deviation noted).
        #[test]
        fn alloc_failure_reports_then_continues() {
            let mut h = Rec { alloc_fail: true, ..Default::default() };
            let mut st = PreloadTables { cache_slots: slots(), ..Default::default() };
            FUN_10f0_025c(&mut h, &mut st, 0x454e_4353, 9, 9, Far::NULL, 9);
            assert_eq!(h.reports, vec![Far { off: 0x210a, seg: SEG_DGROUP }]);
            assert_eq!(h.verbs.len(), 1, "asm 0x295 falls through to 0x2a1");
            assert!(h.stores.is_empty() && h.registrations.is_empty());
        }

        /// 03b7 expansion, hand-computed from the init call 03b7(0xb, 1,
        /// 5, "Actors2") (asm 0xc16): the six requests and their 16-bit
        /// truncating arithmetic.
        #[test]
        fn cast_family_03b7_expands_six_requests() {
            let name = Far { off: 0x2150, seg: SEG_DGROUP };
            let mut h = Rec::default();
            let mut st = PreloadTables::default();
            FUN_10f0_03b7(&mut h, &mut st, 0xb, 1, 5, name);
            let got: Vec<(u32, u16, u16, Far, u16)> = h.verbs.clone();
            let null = Far::NULL;
            assert_eq!(
                got,
                vec![
                    (0x5254_4341, 1, 5, name, 0xb),            // ACTR  [lo..hi]
                    (0x4e54_4341, 100, 599, name, 1100),        // ACTN  *100, +99
                    (0x5250_5845, 100, 599, name, 1100),        // EXPR
                    (0x4553_4f50, 100, 599, name, 1100),        // POSE
                    (0x3830_6d49, 1000, 5999, name, 11000),     // Im08  *1000, +999
                    (0x2352_5453, 5010, 5059, null, 5110),      // STR#  *10+5000…
                ],
                "STR# name pair = the dword-zero push @0x498; tag = family*10+5000"
            );
        }

        /// 04c1 (35, 11, 28, "Scenes2") — the asm 0xcad manifest call:
        /// SCNE [11..28] tag 35, Im08 [110..289] tag 350 (28*10+9=289).
        #[test]
        fn scene_preload_04c1_scene_and_im08_family() {
            let name = Far { off: 0x2180, seg: SEG_DGROUP };
            let mut h = Rec::default();
            let mut st = PreloadTables::default();
            FUN_10f0_04c1(&mut h, &mut st, 0x23, 0xb, 0x1c, name);
            assert_eq!(
                h.verbs,
                vec![
                    (0x454e_4353, 11, 28, name, 35),
                    (0x3830_6d49, 110, 289, name, 350),
                ]
            );
        }

        /// 05f9 flush: registry (0,0); vtbl+4 for every non-null slot
        /// (NULL slot fault-guarded); release returns feed ss:0x10;
        /// vtbl+0(obj,3) after each release.
        #[test]
        fn flush_05f9_walks_seven_slots_in_address_order() {
            let mut h = Rec { release_ret: 7, ..Default::default() };
            let mut st = PreloadTables { cache_slots: slots(), ..Default::default() };
            st.cache_slots[2] = Far::NULL; // POSE slot failed at init
            FUN_10f0_05f9(&mut h, &mut st);
            assert_eq!(h.registry, vec![(0, 0)]);
            assert_eq!(h.vtbl4.len(), 6, "NULL POSE slot skipped (fault-guard)");
            assert_eq!(h.vtbl4[0], Far { off: 0x5068, seg: 0x1100 }, "ACTR first");
            assert_eq!(h.vtbl4[1], Far { off: 0x506c, seg: 0x1101 }, "ACTN second");
            assert_eq!(h.releases.len(), 6);
            assert!(h.releases.iter().all(|(_, m)| *m == 0));
            assert_eq!(h.vtbl0.len(), 6);
            assert!(h.vtbl0.iter().all(|(_, m)| *m == 3));
            assert_eq!(st.alloc_counter, 42, "6 releases × 7 added to ss:0x10");
        }

        /// 0995, old-build branch (probe ≠ 0xd776): seven 0x10 allocs +
        /// ctors (ss:0x10 −42), the 19-request pre-gate manifest in exact
        /// order, count 0x2c, and the 3-entry old tail (sndF nameless).
        #[test]
        fn init_0995_old_build_manifest() {
            let mut h = Rec {
                probe: 0x1234,
                next_handle: Far { off: 0x9000, seg: 0x22 },
                ..Default::default()
            };
            let mut st = PreloadTables::default();
            FUN_10f0_0995(&mut h, &mut st);
            assert_eq!(h.registry, vec![(0, 0x91f)]);
            // 7 × alloc(0x10) in 0995 itself, plus every 025c request's
            // own alloc(4): 40 old-build requests → 47 total.
            assert_eq!(h.log.iter().filter(|l| l.starts_with("alloc")).count(), 47);
            assert_eq!(h.log.iter().filter(|l| *l == "alloc 0x10").count(), 7);
            assert_eq!(h.ctors.len(), 7);
            assert_eq!(st.alloc_counter, -42);
            assert_eq!(st.cache_slots.iter().filter(|s| **s != Far::NULL).count(), 7);
            assert_eq!(h.probes, vec![0x27e]);
            // Pre-gate: 14 direct 025c + 3×03b7 (6 each) + 2×04c1 (2 each)
            // = 36 requests; old tail: 04c1 (2) + 2×025c = 4 → 40.
            assert_eq!(h.verbs.len(), 14 + 18 + 4 + 4);
            assert_eq!(st.path_entry_count, 0x2c);
            // Spot-check the exact sequence anchors:
            let nm = |o| Far { off: o, seg: SEG_DGROUP };
            assert_eq!(h.verbs[0], (0x2064_6e73, 0x64, 0x257, nm(0x212d), 0x64), "Sound1 100..599");
            assert_eq!(h.verbs[5], (0x5254_4341, 0, 0, Far::NULL, 0), "the ACTR zero marker");
            assert_eq!(
                h.verbs[h.verbs.len() - 1],
                (0x4664_6e73, 0, 0xd, Far::NULL, 0),
                "old tail: nameless sndF 0..13"
            );
            assert_eq!(h.verbs[h.verbs.len() - 2], (0x2064_6e73, 0x5fa, 0x5fe, nm(0x21a8), 0x5fa));
            // Old tail 04c1 lands at verbs[36..38]: SCNE 43..47 + Im08
            // 430..479 (47*10+9), both tagged 30*10=300.
            assert_eq!(h.verbs[36], (0x454e_4353, 0x2b, 0x2f, nm(0x21a0), 0x1e));
            assert_eq!(h.verbs[37], (0x3830_6d49, 430, 479, nm(0x21a0), 300));
            assert_eq!(h.reports, Vec::<Far>::new());
        }

        /// 0995, 0xd776 branch: count 0x3f and the 10-entry tail —
        /// 03b7(1, 13, 22, "Actors1") expands with the same arithmetic
        /// (ACTR 13..22, ACTN/EXPR/POSE 1300..2299, Im08 13000..22999,
        /// STR# 5130..5229 tag 5010), sndF now carries the name.
        #[test]
        fn init_0995_new_build_manifest() {
            let mut h = Rec {
                probe: 0xd776,
                next_handle: Far { off: 0x9000, seg: 0x22 },
                ..Default::default()
            };
            let mut st = PreloadTables::default();
            FUN_10f0_0995(&mut h, &mut st);
            assert_eq!(st.path_entry_count, 0x3f);
            assert_eq!(h.probes, vec![0x27e]);
            // 36 pre-gate + tail: 03b7 (6) + 7×025c + 2×04c1 (4) = 17 → 53.
            assert_eq!(h.verbs.len(), 36 + 6 + 7 + 4);
            let nm = |o| Far { off: o, seg: SEG_DGROUP };
            let actors1 = nm(0x21b0);
            let tail = &h.verbs[36..];
            assert_eq!(tail[0], (0x5254_4341, 13, 22, actors1, 1));
            assert_eq!(tail[1], (0x4e54_4341, 1300, 2299, actors1, 100));
            assert_eq!(tail[4], (0x3830_6d49, 13000, 22999, actors1, 1000));
            assert_eq!(tail[5], (0x2352_5453, 5130, 5229, Far::NULL, 5010));
            assert_eq!(
                tail[tail.len() - 2],
                (0x454c_4f52, 28, 48, nm(0x21f0), 28),
                "new tail ROLE carries the Actors1 name"
            );
            assert_eq!(tail[tail.len() - 1], (0x5942_4248, 30, 55, nm(0x21f8), 30));
            let sndf = h.verbs.iter().find(|v| v.0 == 0x4664_6e73).unwrap();
            assert_eq!(sndf.3, nm(0x21e8), "new-build sndF is named");
        }
    }
}