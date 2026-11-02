// law: character→cel + scene→backdrop resolution. Frame-verified
// (readout 006, 2026-10-31) against golden/macos9/sessions/demo-vm-capture
// frames with the corner/MAE method; the load-bearing constants are now
// asm-pinned by readout 009 (placement/anchor: HH16 `10f0:3e52`/`1e8a`;
// id formula: MAIN16 `1050:1e3b`/`1058:02e1`; pin (11,7) = the SCENES
// backdrop anchor convention, corpus-universal). Laws stay [VERIFY] where
// readout 009 keeps them demo-scoped (design=10+slot, the +24 row
// conversion); the playback applier is located (ActionSequence::runStage @
// MAIN16 `1178:03c8`, readout 009 §7) — the cast DB is engine-side —
// ActorTokenInit FUN_1058_025c pulls per-character fields from a DB.
// `FUN_1118_0691` (MAIN16) is a display-record POSITION-SETTER, not a
// scale — refuted at asm level (readout-1653/000 §3): body `1118:06a6–0715`
// stores ⟨A,B⟩ at obj+0xe/+0xc and swaps the display record — api+0xac =
// HH16 `10f0:6182` (read record id), api+0xb4 = `10f0:6056` (unlink+erase),
// api+0xb0 = `10f0:5f6a` (new 29-byte record whose +0x14 dword IS
// BlitDest's point; the art is re-fetched UNCHANGED by id through
// `10f0:2a0f` → `28db(id,1,1)`). Sole caller `1120:0c34` passes an
// accumulated drag position. THE ENGINE HAS NO PLAY-PATH SCALE
// (BlitDest `10f0:3e52` = pure translation; census: NO scaling anywhere in
// seg 10f0's blit family). Readout-009 §6's "ScaledDraw" label is dead;
// there is no scaling law to port.
//
// MEASURED LAWS (each with its evidence):
//
//  1. ACTORS id space = {design}000 + {X}00 + {YZ}, tiled over four .RF
//     stems by design: ACTORS1 = designs 1-10 (ids 1000-10999, named
//     "Character 1..10 profile" + btn art), ACTORS2 = 11-15 (11000-15999),
//     ACTORS3 = 16-18 (16000-18999), ACTORS4 = 19+ (19000-…).
//
//  2. design = 10 + slot for the demo kid cast — NOT the .hhi bodyType.
//     Evidence: demo slot 6 (Gary) renders design-16 art (frame-exact:
//     ACTORS3#16402 vs f00002/f00080/f00098 — see MEASURED_CELS); demo
//     slot 2 (Lilly) is design-12 art (ACTORS2 12xxx family: blue skin /
//     teal ponytail / striped shirt match; her bathroom body cel = the
//     plain 1:1 12402, law 5 — readout-1653/000 §2 fit 15.62 vs 27.25
//     runner-up). The doc's
//     `{characterIndex}{poseGroup}{frame}` scheme (HHI_FORMAT.md:90-95)
//     therefore reads characterIndex = 10+slot for this cast, and bodyType
//     selects something else (voice/cast-DB row — asm ticket).
//
//  3. Placement: cel top-left (window) = authored stage position +
//     STAGE_ORIGIN + (anchor_x − PIN_X, anchor_y − PIN_Y). The Im08 header
//     anchor (BE i16 pair at offset 0: anchor_y, anchor_x) minus the pin
//     constant is the cel's window offset. Evidence: design 16, cel 16402
//     (anchor (129,21), 105×221): authored (57,42) → measured (245,77)
//     [= prediction exact, step-1 scan], (64,40) → (252,75) [= exact,
//     step-1, two frames], (58,50) → (247,86) [= pred (246,85), step-3
//     scan]. Pin (11,7) is the SCENES backdrop Im08 anchor convention —
//     corpus-universal (readout 009 §5: every 500×250 SCENES backdrop cel
//     carries anchor_x=11, anchor_y=7; the engine blit adds the header
//     anchor VERBATIM @ HH16 `10f0:3e52`, filled @ `10f0:1e8a`).
//
//  4. pose → X band: the POSE-variant table (readout 002 §2, RF-decoded —
//     POSE 1300-1303/1600-1603: pose 0→X1, 1→X2, 2→X3, 3→X4 for designs
//     13/16; design 12 = POSE 1200-1203, same shape — POSE 1203 = (facing
//     2, X=4, "phone") @ ACTORS2, readout-1653/000), frame/position-exact
//     on the staged rows (scene-14/12 pose 3 → 16402/13402; scene-20 Gary
//     pose 0 → 16102, golden-fit 19.82; scene-11 Lilly pose 3 → 12402,
//     golden-fit 15.62 with the scale sweep bottoming at exactly 1.00×).
//     X for other designs is UNMEASURED — no invented rows; the resolver
//     misses and the walk records the gap. YZ
//     (frame-in-band) is animation state; the port pins whole cel ids, no
//     frame law. The +50 arm (`+50 ⇔ field37≠field35`, `1050:1fd7` —
//     facing ≠ materialization facing, readout 002 §2) appends 50 to the
//     base: Matt walk-in → 13152, Gary op-4 6|2 → 16152; Lilly's demo rows
//     never arm (her op-18 mat facing 0 = facing 0 → 12402, arm OFF — the
//     +50 twin 12452 golden-loses 33.06 vs 15.62).
//
//  5. Lilly's bathroom law (readout-1653/000 §1-§3): scene 11's bathroom
//     draws her as the PLAIN 1:1 X=4 cel 12402 (107×222, anchor (72,21))
//     at the standard anchor-law dest — staging + (59,14) + anchor. NO
//     SCALE EXISTS: `FUN_1118_0691` is a position-setter (header note,
//     §3 seg:off cites), the +50 arm is OFF for slot 2 (no demo op-4), and
//     the scale sweep on 12402 bottoms at exactly 1.00× (0.90→29.30,
//     1.00→15.62, 1.10→33.23 MAE). The run-1627 "proportionally larger"
//     observation was occlusion: the vanity-counter dressing (SCENES2#351)
//     covers her lowest ~86 rows and the shower curtain veils her right
//     side. Her eye/brow band 12410-22 and mouth band 12430-44 are live in
//     golden with big margins, selected by the EXPR table (law 9).
//
//  6. Actor cel palettes render through realized clut 999 — frame-exact
//     on Gary; the per-file `clut` 999 resources inside ACTORS*.RF (16-bit
//     Mac RGB) produce DIFFERENT art (e.g. 16402 → yellow-sweater
//     sunglasses variant) and are NOT the playback palette. Silhouette-
//     shaped Im08s (solid-index fills under 999) exist in the bands —
//     their role is unpinned (asm ticket).
//
//  7. SCENES stems by backdrop cel id: SCENES1 = 110-293, SCENES2 =
//     350-523, SCENES3 = 530-663 (corpus census; partition [VERIFY]).
//
//  8. op-1 ACTION cels (readout 000 §2/§4/§5, ticket 001): the ACTN table
//     loads ONCE at resolver construction (all four ACTORS RFs); the
//     design's action list = its ACTN ids ascending, arg n = 1-based index
//     [VERIFY — readout §7 #1]; the played action's op-0 cels (remap
//     `1070:1b5b`) are the body's CYCLING frames at 6 ticks each
//     (`action_script` → `state::ActiveAction`, drawn by dispatch.rs's
//     recompose via `state::action_frame_cel`); the legs underlay is
//     {design}003/004 by the +50 arm (`1050:12af-12d7`). DRAW-LAW
//     CORRECTION (L4 2026-11-01, readout): the engine CYCLES the script's
//     frames at 6 ticks each — golden 005 2fps f50-53 alternates two
//     'get angry and scream' torso poses (readout 000 §3.3's "static, no
//     cycling" scanned f36-45, stopping BEFORE the action drew; its
//     "f34-36 swap" was the materialization, and its inline-fire reading
//     rode the same truncation — the no-audio capture's action starts at
//     f50, the para END). The PORT cycles since ticket A2 (run
//     20261102-1424): the static hold was the frozen-handler interim law.
//     The END/RESTORE law (state.rs module header) carries the engine's
//     own end — fire + total_ticks(6) — and restores the fire-time stance.
//
//  9. EXPR overlay selectors (readout-1653/000 §4, RF-decoded — the
//     `{design}01..{design}20` EXPR rows are (exprId, w1∈0..10, w2∈0..2)):
//     EYE cel = base + 10 + EXPR.w1(mood); MOUTH SET = EXPR.w2(mood) —
//     cel = base + set×5 + 30 + shape (`1050:21f5-2229` band-30 law; the
//     base carries the +50 arm). 5/5 measured golden windows agree
//     (Lilly moods 1/4/14; Gary mood 7 → eye 16419 independently
//     golden-fit 9.80 vs 13.44 NONE). The rows ship as measured data —
//     the engine's EXPR→cast-DB relay (SetSpeedTable st20/st22,
//     `1110:172b`) is not asm-traced end-to-end [VERIFY] — and no rows
//     beyond the demo moods are invented (unmapped mood → no eye overlay,
//     mouth set 0 = the corpus default).
#![allow(dead_code)]

use std::collections::BTreeMap;

use hwh_assets::{actn, Assets, Im08Image};

/// The placement pin (law 3): anchor − pin = the cel's window offset.
/// (11,7) = the SCENES backdrop Im08 anchor convention — a corpus-universal
/// constant, not a one-design measurement (readout 009 §5: every 500×250
/// SCENES backdrop cel carries anchor_x=11, anchor_y=7; the engine blit
/// adds the header anchor VERBATIM @ HH16 `10f0:3e52`, filled from the
/// Im08 header dword 0 @ `10f0:1e8a`).
pub const PIN_X: i32 = 11;
pub const PIN_Y: i32 = 7;

/// design = 10 + slot (law 2). [VERIFY] demo-scoped: the engine's id law
/// is `charId×1000 + variant×100 + pose(+50 talking)` (MAIN16 `1050:1e3b`,
/// preload family `1058:02e1` — readout 009 §4); the `+10` slot→charId
/// conversion site was not isolated (vtable/api-dispatched) and stays a
/// demo-cast regularity (ids 1..12 → designs 11..22, slots == displayIds).
pub const DESIGN_SLOT_OFFSET: i32 = 10;

/// The POSE-variant table (readout 002 §2, RF-decoded): each (design, pose)
/// query selects the variant X digit through SelectEntry — the pose state is
/// the SelectEntry INDEX and the selected entry's `+0x1e` word is the
/// variant X (`1050:1fd7`/`1110:1646`). Rows are the decoded POSE
/// resources, straight from the RFs + frame evidence — never invented:
///   * design 13 (Matt, ACTORS2): POSE 1300 (0, 1, "with his hands in his
///     pockets"), 1301 (0, 2, "points"), 1302 (0, 3, "with his arms
///     crossed"), 1303 (2, 4, "on the phone");
///   * design 16 (Gary, ACTORS3): POSE 1600-1603 = the same shape (pose 0
///     → X=1 … pose 3 → X=4). Golden-proven re-key (readout 002 §2):
///     scene-20 Gary pose 0 → 16102 fits 19.82 vs 39.89 for the port's
///     former 16402 (the old parse read field 4 as pose); the pre-school
///     stagings re-derive the SAME cels (scene-14/12 pose 3 → 16402/13402).
///   * design 12 (Lilly, ACTORS2): POSE 1200-1203 = the same shape (readout
///     1653/000 — the "deliberately ABSENT" note was a false premise):
///     pose 0→X1 … 3→X4, POSE 1203 = (facing 2, X=4, "phone") @ ACTORS2.
///     Golden: her scene-11 bathroom body = the X=4 cel 12402 (pose 3),
///     fit 15.62 vs 27.25 runner-up, scale sweep bottoming at 1.00×
///     (law 5).
///   * YZ (frame-in-band) is animation state; the port pins whole cel ids.
const POSE_VARIANTS: &[(u32, i16, u32)] = &[
    (12, 0, 1),
    (12, 1, 2),
    (12, 2, 3),
    (12, 3, 4),
    (13, 0, 1),
    (13, 1, 2),
    (13, 2, 3),
    (13, 3, 4),
    (16, 0, 1),
    (16, 1, 2),
    (16, 2, 3),
    (16, 3, 4),
];

/// The mood → POSE-entry re-select (readout 002 §2): the mood relay's
/// SelectEntry(pose) ← entry[+6] (`1110:16a9`) re-selects the variant when
/// a measured mood row exists. Demo-scoped MEASURED rows only — design 13
/// (Matt): mood 11 → X2 (POSE 1301 "points"), 16 → X3 (1302 "arms
/// crossed"), 18 → X1 (1300 "hands in pockets"); moods 4/2 showed no
/// visible change (absent). Design 16 (Gary) has NO rows: every school
/// Gary cel change is arm-driven (16102 → 16152 → 16102), his staged pose
/// 0 stands. The runtime mood-DB entry+6 is not in any RF [VERIFY] — do
/// not generalize beyond these rows.
const MOOD_POSE: &[(u32, i16, i16)] = &[(13, 11, 1), (13, 16, 2), (13, 18, 0)];

/// The mood re-select row for a (design, mood) query, if measured.
pub fn mood_pose_of(design: u32, mood: i16) -> Option<i16> {
    MOOD_POSE
        .iter()
        .find(|(d, m, _)| *d == design && *m == mood)
        .map(|(_, _, pose)| *pose)
}

/// The EXPR overlay table (law 9, readout-1653/000 §4 — RF-decoded rows
/// `{design}01..{design}20` = (exprId, w1, w2), shipped as measured data;
/// the engine's EXPR→cast-DB relay is not asm-traced [VERIFY §7 #1]).
/// Rows are the DEMO MOODS ONLY — measured windows + the RF decode of
/// exactly the moods the demo walks exercise; nothing invented beyond
/// them (unmapped mood → no eye overlay, mouth set 0).
///   * design 12 (Lilly): EXPR 1{2}01..20 — mood 1→(w1 0, w2 1),
///     4→(7,0), 14→(7,2);
///   * design 16 (Gary): demo moods 2→(3,2), 3→(5,2), 6→(9,0), 7→(9,2),
///     11→(3,0) — mood 7 is the independent golden cross-validation
///     (eye 16419 fit 9.80 vs 13.44 NONE, readout §4);
///   * design 13 (Matt): demo moods 1→(0,1), 3→(5,2), 4→(7,0),
///     11→(3,0), 16→(4,2), 18→(10,1).
const EXPR_OVERLAYS: &[(u32, i16, u32, u32)] = &[
    (12, 1, 0, 1),
    (12, 4, 7, 0),
    (12, 14, 7, 2),
    (13, 1, 0, 1),
    (13, 3, 5, 2),
    (13, 4, 7, 0),
    (13, 11, 3, 0),
    (13, 16, 4, 2),
    (13, 18, 10, 1),
    (16, 2, 3, 2),
    (16, 3, 5, 2),
    (16, 6, 9, 0),
    (16, 7, 9, 2),
    (16, 11, 3, 0),
];

/// The measured EXPR row for a (design, mood): `(w1, w2)` — the eye index
/// and the mouth set. `None` = unmapped mood (no invented rows, law 9).
pub fn expr_overlay_of(design: u32, mood: i16) -> Option<(u32, u32)> {
    EXPR_OVERLAYS
        .iter()
        .find(|(d, m, _, _)| *d == design && *m == mood)
        .map(|(_, _, w1, w2)| (*w1, *w2))
}

/// The eye/brow overlay cel id (law 9): `design×1000 + X×100 + 10 + w1` —
/// X is the RESOLVED POSE VARIANT (the eye band rides the body's variant
/// digit: the composite writers stamp the eye proxy at base+10,
/// readout-1653/000 §1.2/§4). This is the UNARMED form; the resolver's
/// draw path keys the SAME base as the body ([`actor_base_of`]), so an
/// armed actor's eye lands in the +50 twins (13467-class, all present in
/// the RFs). `None` = unmapped (design, mood) — the caller draws no eye
/// overlay, never an invented cel. Measured pins: (12, X4, 1)→12410,
/// (12, X4, 4/14)→12417, (16, X4, 7)→16419.
pub fn actor_eye_id(design: u32, variant_x: u32, mood: i16) -> Option<u32> {
    let (w1, _) = expr_overlay_of(design, mood)?;
    Some(design * 1000 + variant_x * 100 + 10 + w1)
}

/// The resolved variant X digit for a (slot, pose) query — the POSE-table
/// row's X (law 4); the generic fallback applies for non-demo casts. The
/// eye band needs the same X the body resolves to.
pub fn pose_variant_x(slot: i16, pose: i16) -> Option<u32> {
    let design = design_of_slot(slot)?;
    POSE_VARIANTS
        .iter()
        .find(|(d, p, _)| *d == design && *p == pose)
        .map(|(_, _, x)| *x)
}

/// The mood's mouth-viseme SET (law 9's w2; the st[+0x20] selector,
/// `1050:21f5-2229`). Unmapped mood → 0, the corpus default (the former
/// v1 constant; readout-1653/000 §4 measured w2 for every demo mood).
/// The mouth cel = base + set×5 + 30 + shape ([`crate::mouth::mouth_cel_id`]).
pub fn mouth_set_of(design: u32, mood: i16) -> u32 {
    expr_overlay_of(design, mood).map_or(0, |(_, w2)| w2)
}

/// One resolved op-1 action script (the op-1 handler's arm payload): the
/// CYCLING frame queue and the END law's Δ. `frames` are the script's
/// queue-stalling frames in play order — op-0 cel frames remapped
/// `(actnId/100)×1000 + arg%1000` (`1070:1b5b-1b9b`) each holding 1×speed
/// = 6 ticks (api+0x0c `1020:1b35`), op-3 waits holding arg×speed
/// (api+0x24 `1020:1cca`) with no cel — snd / actor-command frames
/// (zero ticks, `1178:0564` table) never enter. The runner posts ALL of
/// them in one pass (`1178:0501-0519`). Stored verbatim in
/// [`crate::state::ActiveAction`] — no encoding.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActionCelScript {
    /// The timed queue in play order (non-empty and carries ≥1 cel —
    /// a cel-less script cannot arm a body and never resolves).
    pub frames: Vec<crate::state::ActionFrame>,
    /// The script's engine duration in ticks at the default speed 6 —
    /// the END law's Δ: the action ends at fire + total.
    pub total_ticks: u32,
}

/// The +50 mirror-family arm digit (readout §1.3/§2: `+50 ⇔ field37≠field35`
/// @ MAIN16 `1050:1fd7` — the arm appends 50 to the variant-selected base
/// without changing the X digit). The ARM PREDICATE lives on
/// [`crate::state::ActorState::armed`] (facing ≠ materialization facing);
/// demo rows: Matt walk-in (mat 1) → 13152; Gary op-4 6|2 → 16152;
/// op-4 6|0 → 16102; Matt op-4 3|1 → arm OFF → 13252.
pub const VARIANT_OR50: u32 = 50;

/// The body BASE for a (slot, pose, arm) query: `design×1000 +
/// variant×100 + (+50 arm)` (asm `FUN_1050_1dfd` @ MAIN16 `1050:1e3b-1e4f`,
/// readout §1.1). `None` = an unmeasured (design, pose) row — the caller
/// logs the honest miss; the id is never invented.
///
/// The POSE-VARIANT table is MEASURED for designs 13/16 (readout law 4:
/// pose 0→X1 … 3→X4). Other designs fall back to the ENGINE's own id
/// formula, which is design-generic (readout 009 §4: charId×1000 +
/// variant×100 + pose(+50), `1050:1e3b` — the measured X = pose+1 rows ARE
/// that formula instantiated): X = pose + 1, clamped to the 4-row POSE
/// band. [VERIFY] per-design (the 005 cast renders through this fallback;
/// its golden frames show the same band structure).
pub fn actor_base_of(slot: i16, pose: i16, arm: bool) -> Option<u32> {
    let design = design_of_slot(slot)?;
    let measured = POSE_VARIANTS
        .iter()
        .find(|(d, p, _)| *d == design && *p == pose)
        .map(|(_, _, x)| *x);
    let x = match measured {
        Some(x) => x,
        None => {
            // The generic fallback renders ONLY non-demo casts (the 005
            // walk): the demo cast's three designs (12/13/16) are all
            // measured now (law 4) — an unmapped demo (design, pose) row
            // stays an honest miss, never an invented draw.
            if cast_play() == CastPlay::DemoCast {
                return None;
            }
            (pose + 1).clamp(1, 4) as u32
        }
    };
    Some(design * 1000 + x * 100 + if arm { VARIANT_OR50 } else { 0 })
}

/// The body cel id for a base: the +2 idle sprite (composite proxy
/// view+0x46, asm `1050:0425` — 16402 105×221 / 13402 86×235 / 13152).
pub fn actor_body_id(slot: i16, pose: i16, arm: bool) -> Option<u32> {
    actor_base_of(slot, pose, arm).map(|base| base + 2)
}

/// The action LEGS underlay cel id (readout 000 §4, ticket 001): the X=0
/// band's `{design}003 "action legs normal"` / `{design}004 "action legs
/// flipped"` pair — the legs beneath the torso-only X=5 action bodies,
/// written by the action path's composite proxy view+0x08
/// (`1050:121b`, called from `1120:11f1`): `cel = charId×1000 + (arm ? 4 :
/// 3)` (`1050:12af-12d7`). The port keys the arm on the SAME +50 predicate
/// as the body ([`crate::state::ActorState::armed`]). UI chrome
/// ({D}000/001 buttons, {D}002 profile card) is never staged.
pub fn action_legs_id(design: u32, flipped: bool) -> u32 {
    design * 1000 + if flipped { 4 } else { 3 }
}

/// A resolved, ready-to-compose actor cel with its window offset (law 3).
pub struct ResolvedCel {
    pub image: Im08Image,
    pub offset: (i32, i32),
}

/// The ACTORS stem for a 4/5-digit cel id (law 1). [VERIFY] partition.
pub fn actors_stem(id: u32) -> Option<&'static str> {
    match id {
        1000..=10999 => Some("ACTORS1"),
        11000..=15999 => Some("ACTORS2"),
        16000..=18999 => Some("ACTORS3"),
        19000..=29999 => Some("ACTORS4"),
        _ => None,
    }
}

/// The SCENES stem for a backdrop cel id (law 7). [VERIFY] partition.
pub fn scene_stem(id: u32) -> Option<&'static str> {
    match id {
        100..=349 => Some("SCENES1"),
        350..=529 => Some("SCENES2"),
        530..=699 => Some("SCENES3"),
        _ => None,
    }
}

/// The design band for a cast slot (law 2); `None` outside the id space.
pub fn design_of_slot(slot: i16) -> Option<u32> {
    match cast_play() {
        CastPlay::DemoCast => {
            let d = DESIGN_SLOT_OFFSET + slot as i32;
            if (1..=39).contains(&d) {
                Some(d as u32)
            } else {
                None
            }
        }
        CastPlay::Five00 => five00_design_of(slot),
    }
}

/// The cast-play selection: the design-of-slot law is per-play MEASURED
/// data (law 2 pins design = 10 + slot for the DEMO kid cast only — the
/// 005 cast maps differently, readout 000 §3.3). The golden 005 session
/// pins its cast (golden/macos9/sessions/user-corpus-captures/005-lut/
/// events.jsonl `cast` records — slot → body design): 6→14 (Dr X), 3→19
/// (Double-O-4), 1→16 (Double-O-5), 12→4 (the narrator/agent chief art).
/// Process-global because the walk is a per-process, single-play run (the
/// bins select before walking; tests default to the demo law).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CastPlay {
    DemoCast,
    Five00,
}

static CAST_PLAY: std::sync::atomic::AtomicU8 = std::sync::atomic::AtomicU8::new(0);

pub fn set_cast_play(play: CastPlay) {
    CAST_PLAY.store(
        match play {
            CastPlay::DemoCast => 0,
            CastPlay::Five00 => 1,
        },
        std::sync::atomic::Ordering::Relaxed,
    );
}

pub fn cast_play() -> CastPlay {
    match CAST_PLAY.load(std::sync::atomic::Ordering::Relaxed) {
        1 => CastPlay::Five00,
        _ => CastPlay::DemoCast,
    }
}

/// The play's title-band cap top in window rows (readout 000 §4 — per-play
/// MEASURED: demo 134, 005 110 = its crop rows 88..119 + the stage origin).
/// Process-global for the same reason as CAST_PLAY: the bins select before
/// walking; tests and the demo default to the demo band.
static TITLE_BAND: std::sync::atomic::AtomicI32 = std::sync::atomic::AtomicI32::new(134);

pub fn set_title_band_origin(row: i32) {
    TITLE_BAND.store(row, std::sync::atomic::Ordering::Relaxed);
}

pub fn title_band_origin() -> i32 {
    TITLE_BAND.load(std::sync::atomic::Ordering::Relaxed)
}

/// The 005 cast table (measured — the golden session's cast records, cited
/// above). `None` = a slot outside the recorded cast (honest miss).
fn five00_design_of(slot: i16) -> Option<u32> {
    match slot {
        6 => Some(14),
        3 => Some(19),
        1 => Some(16),
        12 => Some(4),
        _ => None,
    }
}

/// The resolver: decode + the measured-cel law. Missing rows are counted
/// in `misses` — the walk's honest gap report (never invented).
pub struct CelResolver<'a> {
    assets: &'a Assets,
    /// (slot, pose) queries that had no measured row or failed decode.
    pub misses: Vec<(i16, i16)>,
    /// The decoded ACTN action scripts, keyed by resource id — loaded ONCE
    /// at resolver construction by walking the four ACTORS RFs (the ticket
    /// 001 law: read the RFs once at load; op-1 action play resolves
    /// through this table). The 183-script corpus census is pinned by
    /// hwh-logic/tests/animation.rs (histogram {0:3016, 1:350, 3:300}).
    pub actns: BTreeMap<u32, actn::ActnScript>,
    /// Honest ACTN-table gaps: per-stem open/decode failures, cross-stem
    /// duplicate ids, op-1 queries with no script or no cel frame. Never a
    /// silent fallback.
    pub action_misses: Vec<String>,
    /// The five MAIN.RF theater chrome strips, loaded once (session-static:
    /// the theater-view constructor loads them once, readout 000 §3).
    /// `None` = a strip decode miss — compose skips chrome and the
    /// first-shot gate's chrome line assertion fails on it (never invented).
    pub chrome: Option<hwh_host::TheaterChrome>,
    /// The frozen caption atlas (font.bin, readout 002 §2), loaded once.
    /// `None` = the oracle input was absent or malformed — captions are
    /// skipped and the walk reports the gap (never an invented glyph).
    pub font: Option<hwh_assets::GlyphAtlas>,
    /// True when the font atlas failed to load (walk stats line).
    pub font_miss: Option<String>,
}

/// Load the ACTN table once: walk the four ACTORS RFs, decode every ACTN
/// resource (ticket 001: read the RFs once at load). Failures land in the
/// returned miss list — never a panic, never a silent skip.
fn load_actns(assets: &Assets) -> (BTreeMap<u32, actn::ActnScript>, Vec<String>) {
    let mut map = BTreeMap::new();
    let mut misses = Vec::new();
    for stem in ["ACTORS1", "ACTORS2", "ACTORS3", "ACTORS4"] {
        let rf = match assets.rf(stem) {
            Ok(rf) => rf,
            Err(e) => {
                misses.push(format!("{}: {}", stem, e));
                continue;
            }
        };
        for res in &rf.resources {
            if res.type_code != "ACTN" {
                continue;
            }
            let id = res.id as u16 as u32;
            let data = match rf.data_of(res) {
                Some(d) => d,
                None => {
                    misses.push(format!("ACTN {}#{}: no data", stem, id));
                    continue;
                }
            };
            match actn::decode(&data) {
                Ok(script) => {
                    if map.insert(id, script).is_some() {
                        misses.push(format!(
                            "ACTN id {} re-decoded from {} (cross-stem duplicate)",
                            id, stem
                        ));
                    }
                }
                Err(e) => misses.push(format!("ACTN {}#{}: {}", stem, id, e)),
            }
        }
    }
    (map, misses)
}

impl<'a> CelResolver<'a> {
    pub fn new(assets: &'a Assets) -> CelResolver<'a> {
        let (font, font_miss) = match assets.font_atlas() {
            Ok(atlas) => (Some(atlas), None),
            Err(e) => (None, Some(e)),
        };
        let (actns, action_misses) = load_actns(assets);
        CelResolver {
            assets,
            misses: Vec::new(),
            actns,
            action_misses,
            chrome: hwh_host::TheaterChrome::load(assets),
            font,
            font_miss,
        }
    }

    /// The scene backdrop cel (clut-999 realized, composed opaquely).
    pub fn scene_backdrop(&mut self, cel: u32) -> Option<Im08Image> {
        let stem = scene_stem(cel)?;
        self.assets.im08(stem, cel as i16)
    }

    /// The scene dressing cel (row×10+1): engine site MAIN16
    /// `1178:1009..1023` — `[this+0x2c] = row×10+1` when the scene-has-
    /// overlay flag is set, else the unused marker 1 (readout 000 §3). The
    /// port keys on cel-exists: an absent cel (scene 68 and any scene
    /// without overlay art) → `None` → no dressing. The returned offset is
    /// the cel's RAW Im08 anchor — NO pin subtraction: the dressing window
    /// dest is `DRESSING_ORIGIN + anchor` and the (59,14) origin ≡
    /// STAGE_ORIGIN − (11,7) already folds the pin in (readout 000 §5).
    pub fn scene_dressing(&mut self, cel: u32) -> Option<ResolvedCel> {
        let stem = scene_stem(cel)?;
        let image = self.assets.im08(stem, cel as i16)?;
        let (ax, ay) = self.anchor_of(stem, cel)?;
        Some(ResolvedCel {
            image,
            offset: (ax, ay),
        })
    }

    /// Shared actor-band decode: stem law → Im08 → anchor − pin (law 3).
    fn resolve_actor_id(&mut self, id: u32) -> Option<ResolvedCel> {
        let stem = actors_stem(id)?;
        let image = self.assets.im08(stem, id as i16)?;
        let (ax, ay) = self.anchor_of(stem, id)?;
        Some(ResolvedCel {
            image,
            offset: (ax - PIN_X, ay - PIN_Y),
        })
    }

    /// The actor BODY cel for (slot, pose, arm): the POSE-variant law →
    /// base → id `base+2` → decode + anchor offset (law 3). Unmeasured
    /// queries return `None` and are recorded in `misses` — never invented.
    pub fn actor_cel(&mut self, slot: i16, pose: i16, arm: bool) -> Option<ResolvedCel> {
        let resolved = actor_body_id(slot, pose, arm).and_then(|id| self.resolve_actor_id(id));
        if resolved.is_none() {
            self.misses.push((slot, pose));
        }
        resolved
    }

    /// The action BODY cel for an active op-1 action: resolves the (already
    /// plain) cel id through the same actor-band law (X=5 band, e.g. 13500).
    /// A decode miss logs to `action_misses` — never invented.
    pub fn actor_action_cel(&mut self, cel_id: u32) -> Option<ResolvedCel> {
        let resolved = self.resolve_actor_id(cel_id);
        if resolved.is_none() {
            self.action_misses
                .push(format!("action body cel {} failed to decode", cel_id));
        }
        resolved
    }

    /// The action LEGS underlay cel: [`action_legs_id`] decoded (readout
    /// 000 §4 — every design carries exactly the five X=0 cels; the legs
    /// anchor sits ~168 px below the body anchor, the same-figure bottom
    /// band). A decode miss logs to `action_misses`.
    pub fn actor_legs_cel(&mut self, design: u32, flipped: bool) -> Option<ResolvedCel> {
        let id = action_legs_id(design, flipped);
        let resolved = self.resolve_actor_id(id);
        if resolved.is_none() {
            self.action_misses
                .push(format!("action legs cel {} failed to decode", id));
        }
        resolved
    }

    /// The op-1 action → its DECODED script: the frame list + the engine
    /// duration ([`ActionCelScript`]). The design's action list = its ACTN
    /// ids in ascending order (design×100+1 .. design×100+99), `index` is
    /// the 1-based position (readout 000 §5 [VERIFY — §7 #1: 1-based list
    /// index vs the ACTR count field]); the winner's op-0 cel frames remap
    /// through `(actnId/100)×1000 + arg%1000` (`1070:1b5b-1b9b`) and its
    /// engine duration is the queued SetCel+Wait chain (cel = 1×speed via
    /// api+0x0c `1020:1b35`, wait = n×speed via api+0x24 `1020:1cca`; the
    /// corpus carries zero op-2 STOP frames, so the queue exhaustion at
    /// fire + total IS the end law). `None` = no script or NO cel frame —
    /// the id is never invented (a cel-less script cannot arm a body; the
    /// miss is logged).
    pub fn action_script(&mut self, design: u32, index: i16) -> Option<ActionCelScript> {
        let hit = if index < 1 {
            None
        } else {
            let lo = design * 100 + 1;
            let hi = design * 100 + 99;
            self.actns.range(lo..=hi).nth(index as usize - 1).and_then(
                |(id, script)| {
                    // The timed queue: op-0 cels (remapped, 6 ticks each)
                    // + op-3 waits (n×6 ticks, no cel); snd and any
                    // runner-only op stall nothing.
                    let speed = crate::thing_vm::DEFAULT_SPEED_TICKS;
                    let frames: Vec<crate::state::ActionFrame> = script
                        .frames
                        .iter()
                        .filter_map(|f| match f.kind() {
                            Some(actn::ActnOp::Cel) => Some(crate::state::ActionFrame {
                                cel: Some((id / 100) * 1000 + (f.arg as u32) % 1000),
                                ticks: speed,
                            }),
                            Some(actn::ActnOp::Wait) => Some(crate::state::ActionFrame {
                                cel: None,
                                ticks: f.arg as u32 * speed,
                            }),
                            _ => None,
                        })
                        .collect();
                    if frames.iter().any(|f| f.cel.is_some()) {
                        Some(ActionCelScript {
                            frames,
                            total_ticks: script.total_ticks(6),
                        })
                    } else {
                        None
                    }
                },
            )
        };
        if hit.is_none() {
            self.action_misses.push(format!(
                "op-1 design {} action {} → no ACTN script or no cel frame",
                design, index
            ));
        }
        hit
    }

    /// The actor MOUTH overlay cel for the same query: `base + set×5 + 30 +
    /// shape` (asm `1050:21f5-2229`, readout §2.1 — the band-30 viseme set;
    /// the base carries the +50 arm, so an ARMED speaker draws the +50
    /// mouth twins, e.g. Matt 13182). The SET is the mood's EXPR w2 (law 9,
    /// `mouth_set_of` — 0 when the mood is unmapped). No miss log: the body
    /// resolution for the same query already logged it (the mouth never
    /// draws without its body).
    pub fn actor_mouth_cel(
        &mut self,
        slot: i16,
        pose: i16,
        arm: bool,
        mood: i16,
        shape_si: u8,
    ) -> Option<ResolvedCel> {
        let set = mouth_set_of(design_of_slot(slot)?, mood);
        let id = actor_base_of(slot, pose, arm)
            .map(|base| crate::mouth::mouth_cel_id(base, set, u32::from(shape_si)))?;
        let stem = actors_stem(id)?;
        let image = self.assets.im08(stem, id as i16)?;
        let (ax, ay) = self.anchor_of(stem, id)?;
        Some(ResolvedCel {
            image,
            offset: (ax - PIN_X, ay - PIN_Y),
        })
    }

    /// The actor EYE/BROW overlay cel (law 9): `base + 10 + w1(mood)` —
    /// decoded through the same actor-band law (the eye rides the body's
    /// variant band via the SAME base as the body — the composite proxy
    /// writers stamp the eye at base+10, so the +50 arm carries into the
    /// +50 eye twins, e.g. armed Matt 13467). Own Im08 anchor − pin. An
    /// unmapped (design, mood) resolves `None` and draws nothing — never
    /// an invented row. No miss log: the eye is a silent no-show outside
    /// the measured rows (the body's own resolution logged any body gap).
    pub fn actor_eye_cel(
        &mut self,
        slot: i16,
        pose: i16,
        arm: bool,
        mood: i16,
    ) -> Option<ResolvedCel> {
        let design = design_of_slot(slot)?;
        let (w1, _) = expr_overlay_of(design, mood)?;
        let base = actor_base_of(slot, pose, arm)?;
        let id = base + 10 + w1;
        let stem = actors_stem(id)?;
        let image = self.assets.im08(stem, id as i16)?;
        let (ax, ay) = self.anchor_of(stem, id)?;
        Some(ResolvedCel {
            image,
            offset: (ax - PIN_X, ay - PIN_Y),
        })
    }

    /// The Im08 header anchor (BE i16 pair @0: anchor_y, anchor_x) read
    /// from the live resource bytes (hwh-assets::im08 header law).
    fn anchor_of(&self, stem: &str, id: u32) -> Option<(i32, i32)> {
        let rf = self.assets.rf(stem).ok()?;
        let res = rf.find("Im08", id as i16)?;
        let data = rf.data_of(res)?;
        if data.len() < 8 {
            return None;
        }
        let ay = i16::from_be_bytes([data[0], data[1]]) as i32;
        let ax = i16::from_be_bytes([data[2], data[3]]) as i32;
        Some((ax, ay))
    }
}

/// The window offset for a resolved cel (law 3) — free function so
/// `dispatch::recompose` reads it without touching resolver internals.
pub fn window_offset_of(cel: &ResolvedCel) -> (i32, i32) {
    cel.offset
}
