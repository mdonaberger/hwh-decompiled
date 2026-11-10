// law: character→cel + scene→backdrop resolution. Frame-verified
// (readout 006, 2026-10-31) against golden/macos9/sessions/demo-vm-capture
// frames with the corner/MAE method; the load-bearing constants are now
// asm-pinned by readout 009 (placement/anchor: HH16 `10f0:3e52`/`1e8a`;
// id formula: MAIN16 `1050:1e3b`/`1058:02e1`; pin (11,7) = the SCENES
// backdrop anchor convention, corpus-universal). The one demo-scoped law
// the round-77 header flagged (design = 10 + slot) was SUPERSEDED by the
// ACTR identity match (law 2, scout-cast §1); the +24 row conversion
// stays placement.rs's (hwh-host, capture lane). The playback applier is
// located (ActionSequence::runStage @ MAIN16 `1178:03c8`, readout 009 §7)
// — the cast DB is engine-side —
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
//  2. THE DESIGN LAW is the ACTR identity match (readout scout-cast §1,
//     2026-11-05 — supersedes the demo-scoped "design = 10 + slot" reading,
//     which was the demo cast's default-kid accident): a play's Char block
//     resolves through its (body, voice, poseGroup, costume[, name])
//     identity to the ACTR row whose id IS the charId of the cel law
//     `charId×1000 + variant×100 + pose(+50)` (MAIN16 `1050:1e3b`;
//     [`resolve_design`]). The demo's Char rows 1..12 are ACTR 11..22
//     VERBATIM, so the demo renders identically through the generic law
//     (the golden zero-delta gate); HHI_FORMAT.md:90-95's "bodyType →
//     sprite set" is REFUTED (demo Lilly body 23 renders design-12 art,
//     frame-exact — the .hhi bodyType is the kid's DB body field).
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
//  4. pose → X band: the RF POSE table (readout 002 §2 + scout-cast §2 —
//     POSE {D}00..{D}03 rows, 4 per design × 22 designs, loaded in the
//     CastDb): pose 0→X1 ("hand in pocket(s)" family), 1→X2 ("arms
//     crossed"/"points"), 2→X3 ("hands on hips"/"magazine"/"cupped"),
//     3→X4 ("on the phone"). X = pose + 1 on ALL 88 corpus rows — the
//     measured per-design rows (12/13/16, frame/position-exact on the
//     staged rows: scene-14/12 pose 3 → 16402/13402; scene-20 Gary pose 0
//     → 16102, golden-fit 19.82; scene-11 Lilly pose 3 → 12402,
//     golden-fit 15.62 with the scale sweep bottoming at exactly 1.00×)
//     are byte-identical members of the same universal table. YZ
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
//     350-523, SCENES3 = 530-663 — PARTITION BYTE-PINNED (round 82,
//     RF-map census of iso_extract/SCENES{1,2,3}.RF with the rf.rs
//     ref-entry law): the three Im08 id sets are exactly
//     {110..293}/{350..523}/{530..663} (76/72/52 rows, per-backdrop
//     quartets ids ≡ 0..3 mod 10); no SCENES4 stem exists.
//
//  8. op-1 ACTION cels (readout 000 §2/§4/§5, ticket 001): the ACTN table
//     loads ONCE at resolver construction (all four ACTORS RFs); the
//     design's action list = its ACTN ids ascending, arg n = 1-based
//     index — BYTE-PINNED (round 82, RF census): the ACTN ids ARE
//     design×100 + n with n starting at 1 (ACTORS1 ACTN ids
//     101..107/201..208/301..309/…, ACTORS2 1101..1104/…, maxima
//     1006/1510/1809/2208), so "1-based" is the id formula itself; the
//     played action's op-0 cels (remap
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
//  9. EXPR overlay selectors (readout-1653/000 §4 + scout-cast §2 — the
//     `{design}01..{design}20` EXPR rows are (exprId, w1∈0..10, w2∈0..2),
//     loaded per design in the CastDb; 20 rows × 22 designs):
//     EYE cel = base + 10 + EXPR.w1(mood); MOUTH SET = EXPR.w2(mood) —
//     cel = base + set×5 + 30 + shape (`1050:21f5-2229` band-30 law; the
//     base carries the +50 arm). 5/5 measured golden windows agree
//     (Lilly moods 1/4/14; Gary mood 7 → eye 16419 independently
//     golden-fit 9.80 vs 13.44 NONE). The former demo-mood-only
//     EXPR_OVERLAYS rows were byte-identical members; per-design
//     deviations exist (mood 10: design 11 (8,1) vs design 15 (1,1); mood
//     12: design 16 (2,2) vs design 11 (1,2)), so rows are loaded per
//     design, never unified — no rows beyond the RF are invented (unmapped
//     mood → no eye overlay, mouth set 0 = the corpus default).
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

/// The POSE-variant X digit is RF-decoded data now: every design's
/// `POSE {D}00..{D}03` rows (`{D}00..{D}03` = pose 0..3) load at resolver
/// construction (hwh_assets::cast::CastDb — scout-cast §2: 4 rows × 22
/// designs, X = pose + 1 on all 88 rows). The former per-design hard-coded
/// POSE_VARIANTS rows (12/13/16) were byte-identical and are deleted; the
/// former DemoCast refusal for unmeasured designs is dead — the RF table
/// covers all designs (the X = pose+1 rows ARE the engine's own id-formula
/// instantiation, readout 009 §4).
///
/// The mood → POSE-entry re-select (readout 002 §2): the mood relay's
/// SelectEntry(pose) ← entry[+6] (`1110:16a9`) re-selects the variant when
/// a measured mood row exists. MEASURED rows only — design 13
/// (Matt): mood 11 → X2 (POSE 1301 "points"), 16 → X3 (1302 "arms
/// crossed"), 18 → X1 ("hands in pockets"); moods 4/2 showed no
/// visible change (absent). Design 16 (Gary) has NO rows: every school
/// Gary cel change is arm-driven (16102 → 16152 → 16102), his staged pose
/// 0 stands. RETAINED as measured data (the round-82
/// re-read): the runtime mood-DB entry+6 is NOT in any RF — the MOOD
/// resources are (name, w1, w2) name rows and the EXPR rows carry
/// (mood, w1, w2), no pose word — so no RF row can source the relay
/// (the relay is a runtime-DB read, a capture-lane fact).
/// Deleting these rows would change Matt's demo moods 11/16/18 cels, so
/// they stay byte-for-byte with their readout citations.
const MOOD_POSE: &[(u32, i16, i16)] = &[(13, 11, 1), (13, 16, 2), (13, 18, 0)];

/// The mood re-select row for a (design, mood) query, if measured.
pub fn mood_pose_of(design: u32, mood: i16) -> Option<i16> {
    MOOD_POSE
        .iter()
        .find(|(d, m, _)| *d == design && *m == mood)
        .map(|(_, _, pose)| *pose)
}

/// The EXPR overlay rows are RF-decoded data now: every design's
/// `EXPR {D}01..{D}20` rows (id = design×100 + mood; (mood, w1 eye index,
/// w2 mouth set)) load at resolver construction (hwh_assets::cast::CastDb
/// — scout-cast §2: 20 rows × 22 designs; per-design deviations exist, so
/// rows are loaded per design, never unified). The former hard-coded
/// EXPR_OVERLAYS rows (the demo moods of designs 12/13/16, readout-1653/
/// 000 §4) were byte-identical and are deleted; beyond them NO rows are
/// invented — an unmapped (design, mood) still means no eye overlay and
/// mouth set 0 (law 9).
///
/// The measured EXPR row for a (design, mood): `(w1, w2)` — the eye index
/// and the mouth set. `None` = unmapped mood (no invented rows, law 9).
pub fn expr_overlay_of(db: &hwh_assets::cast::CastDb, design: u32, mood: i16) -> Option<(u32, u32)> {
    let row = db.exprs.get(&(design, mood as u16))?;
    Some((u32::from(row.w1), u32::from(row.w2)))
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
pub fn actor_eye_id(
    db: &hwh_assets::cast::CastDb,
    design: u32,
    variant_x: u32,
    mood: i16,
) -> Option<u32> {
    // THE NEUTRAL DEFAULT (scout-h-face-gov §5, jjfood #3/#5/#6/#10): an
    // unmapped (design, mood) — mood 0 at staging, any mood with no EXPR
    // row — draws the NEUTRAL pair base+10 (w1 = 0), never no eye. The
    // golden wears the pair at rest (8110/10110/3110 art-verified).
    let w1 = expr_overlay_of(db, design, mood).map_or(0, |(w, _)| w);
    Some(design * 1000 + variant_x * 100 + 10 + w1)
}

/// The resolved variant X digit for a (design, pose) query — the RF POSE
/// row's X (law 4; the CastDb carries all 22 designs). Design 0 (an
/// unresolved cast row) has no POSE rows → `None`. The eye band needs the
/// same X the body resolves to.
pub fn pose_variant_x(db: &hwh_assets::cast::CastDb, design: u32, pose: i16) -> Option<u32> {
    if design == 0 {
        return None;
    }
    match db.poses.get(&(design, pose.max(0) as u16)) {
        Some(row) => Some(u32::from(row.x)),
        None => Some((pose + 1).clamp(1, 4) as u32),
    }
}

/// The mood's mouth-viseme SET (law 9's w2; the st[+0x20] selector,
/// `1050:21f5-2229`). Unmapped mood → 0, the corpus default (the former
/// v1 constant; readout-1653/000 §4 measured w2 for every demo mood).
/// The mouth cel = base + set×5 + 30 + shape ([`crate::mouth::mouth_cel_id`]).
pub fn mouth_set_of(db: &hwh_assets::cast::CastDb, design: u32, mood: i16) -> u32 {
    expr_overlay_of(db, design, mood).map_or(0, |(_, w2)| w2)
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
    /// THE SND SCHEDULE (scout-iaction-sfx, 2026-11-05): the op-1 snd
    /// words at their queue offsets — `(fire + offset, snd id)`; the
    /// runner posts each as a zero-tick thing-record op-4 through the
    /// SAME strict queue as the cels/waits (1178:0484 → api+0x30), so a
    /// snd sounds at its script position. Snd stalls nothing (0 ticks;
    /// `frames`/`total_ticks` unchanged). 350 words corpus-wide; 11/13
    /// jjfood actions carry them.
    pub snds: Vec<(u32, u16)>,
}

/// The +50 mirror-family arm digit (readout §1.3/§2: `+50 ⇔ field37≠field35`
/// @ MAIN16 `1050:1fd7` — the arm appends 50 to the variant-selected base
/// without changing the X digit). The ARM PREDICATE lives on
/// [`crate::state::ActorState::armed`] (facing ≠ materialization facing);
/// demo rows: Matt walk-in (mat 1) → 13152; Gary op-4 6|2 → 16152;
/// op-4 6|0 → 16102; Matt op-4 3|1 → arm OFF → 13252.
pub const VARIANT_OR50: u32 = 50;

/// The body BASE for a (design, variant X, arm) query: `design×1000 +
/// variant×100 + (+50 arm)` (asm `FUN_1050_1dfd` @ MAIN16 `1050:1e3b-1e4f`,
/// readout §1.1). `None` = design 0 (an unresolved cast row — the honest
/// miss; the id is never invented). The variant X comes from
/// [`pose_variant_x`] (the RF POSE row's digit, fallback X = pose + 1
/// clamped to the 4-row POSE band).
pub fn actor_base_of(design: u32, variant_x: u32, arm: bool) -> Option<u32> {
    if design == 0 {
        return None;
    }
    Some(design * 1000 + variant_x * 100 + if arm { VARIANT_OR50 } else { 0 })
}

/// The body cel id for a base: the +2 idle sprite (composite proxy
/// view+0x46, asm `1050:0425` — 16402 105×221 / 13402 86×235 / 13152).
pub fn actor_body_id(db: &hwh_assets::cast::CastDb, design: u32, pose: i16, arm: bool) -> Option<u32> {
    actor_base_of(design, pose_variant_x(db, design, pose)?, arm).map(|base| base + 2)
}

/// The actor FACE cel id for a base: the +4 face piece (composite proxy
/// view+0x64, MAIN16 seg-1050 composite SetCels `20ff/211d/215b/2199/21e8`
/// and the push-arg twin `22c0` — scout-mouth-chrome §A.2). `{D}{X}04` is a
/// face-sized piece drawn OVER the body and it is opaque across the whole
/// face: armed Gary 16154 (58×63, anchor (132,12) = the body 16152's own)
/// is 100% opaque over the baked closed-mouth rows 49..57 × cols 33..49 and
/// carries NO mouth ink there — only clean cheeks + baked brows — so the
/// face piece ERASES the body art's baked closed mouth and the viseme band
/// draws on clean skin. Every design carries `{X}02..05` in BOTH arms (the
/// hwh-assets census gate); the own-anchor law carries the pre-shifted
/// unarmed art (16104 anchor (169,11) = body (129,11) +40).
pub fn actor_face_id(db: &hwh_assets::cast::CastDb, design: u32, pose: i16, arm: bool) -> Option<u32> {
    actor_base_of(design, pose_variant_x(db, design, pose)?, arm).map(|base| base + 4)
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

/// The ACTORS stem for a 4/5-digit cel id (law 1). Partition
/// BYTE-PINNED (round 82): the four stems' ACTR id runs are exactly
/// 1-10 / 11-15 / 16-18 / 19-22 (RF-map census of the ACTR rows), so
/// the design = id/1000 banding below IS the file partition; the Im08
/// cel bands run 1000..10805 / 11000..15935 / 16000..18906 /
/// 19000..22979 (ACTORS1 also carries the sub-1000 profile/btn art,
/// ids 300..999 — outside the cel law).
pub fn actors_stem(id: u32) -> Option<&'static str> {
    match id {
        1000..=10999 => Some("ACTORS1"),
        11000..=15999 => Some("ACTORS2"),
        16000..=18999 => Some("ACTORS3"),
        19000..=29999 => Some("ACTORS4"),
        _ => None,
    }
}

/// The SCENES stem for a backdrop cel id (law 7). Partition
/// BYTE-PINNED (round 82, RF-map census): the exact Im08 id sets are
/// 110..293 (SCENES1, 76 rows), 350..523 (SCENES2, 72), 530..663
/// (SCENES3, 52); the matcher's bands cover them with the same
/// verdicts (an id outside the sets has no stem either way).
pub fn scene_stem(id: u32) -> Option<&'static str> {
    match id {
        100..=349 => Some("SCENES1"),
        350..=529 => Some("SCENES2"),
        530..=699 => Some("SCENES3"),
        _ => None,
    }
}

/// THE DESIGN LAW (the recomp wave-35 CASTLAW — the VM-verified corpus
/// cast-art law, `git show 3d326120:recomp/crates/hwh-host/src/player.rs`
/// `cast_body`, decomp MAIN16 FUN_1170_2010 @33278 + FUN_1170_1e55 @33213
/// + FUN_1068_0dfc @12287), split by play header version:
///
/// * **v110 plays** (demo/bioclass/005): family = `base(9) + slot + 1` —
///   PURE SLOT ARITHMETIC (the DB key `*(cast+0x18) + slot + 1`; the ACTR
///   record's +8 field IS its own id, so family == the ACTR resource id ==
///   key: slot 1 → ACTR 11 Gus … slot 12 → ACTR 22 Ed). The Char line's
///   NAME is never consulted (005 renames slots 1/3/6/12 and still draws
///   Gus 11/Matt 13/Gary 16/Ed 22 — golden head cel 13104 zNCC 0.865,
///   recomp/target/w34-cast/READOUT.md), and the body_type column is
///   designer-picker junk in ALL plays (005 slot-3 body 19 — the value the
///   port's former `body ∈ 1..=22 → body` fallback mis-read as design 19 =
///   Baby). Out-of-range key (the FUN_1170_2101 count-1 < key guard) draws
///   the engine's raw constant sprite pair 7/8 — design 7. Slot 0 is the
///   narrator: no stage sprite (ACTR 0 is the MAIN.RF voice record; the
///   engine's sprite creator runs only for staged cast members).
/// * **v100 plays** (philned/jjfood/…): the play's cast sheet carries its
///   own art — the Char line's castId (displayId) column IS the sprite
///   family (ACTR 0 "Narrator" + ACTR 1-10 ACTORS1 customs make the v100
///   roster contiguous: philned Phil 4 → Alligator 4106, Sid 2 → 2106,
///   Ned 1 → Hippie Rat 1106 — golden-verified 2026-10-13). [INFERENCE]
///   the +0x18 base seeding site is stack-garbled in the decomp; the split
///   is arbitrated by the golden captures, which show the customs where
///   the v110 roster law renders humans.
pub fn resolve_design(
    db: &hwh_assets::cast::CastDb,
    char: &hwh_hhi::Character,
    play_version: i32,
) -> Option<u32> {
    if play_version >= 110 {
        match char.slot {
            // Narrator: no stage sprite (ACTR 0 is the voice roster).
            0 => None,
            slot => {
                let key = 9 + slot + 1; // FUN_1170_2010: *(cast+0x18)=9 + slot + 1
                if key > 0 && db.actrs.contains_key(&u32::try_from(key).ok()?) {
                    Some(key as u32)
                } else {
                    // FUN_1170_1e55's else arm: the raw constant 7/8 pair.
                    Some(7)
                }
            }
        }
    } else {
        // v100: the castId column IS the sprite family; 0 = the narrator
        // (no stage sprite, the play_hhi cast loop skips body 0).
        u32::try_from(char.display_id).ok().filter(|id| *id > 0)
    }
}

/// Resolve a play's whole `Char:` cast into (slot → design). `None`
/// designs are recorded in the miss list (the honest gap report; such a
/// slot's actors never draw — the id is never invented). The walk loads
/// this into [`crate::state::EngineState::cast`] before the first op-18.
pub fn resolve_cast(
    play: &hwh_hhi::Play,
    db: &hwh_assets::cast::CastDb,
) -> (std::collections::BTreeMap<i16, u32>, Vec<String>) {
    let mut cast = std::collections::BTreeMap::new();
    let mut misses = Vec::new();
    for char in play.characters() {
        let slot = match i16::try_from(char.slot) {
            Ok(s) => s,
            Err(_) => {
                misses.push(format!(
                    "cast: char slot {} out of the i16 op-arg space — unresolved",
                    char.slot
                ));
                continue;
            }
        };
        match resolve_design(db, char, play.header.version) {
            Some(design) => {
                cast.insert(slot, design);
            }
            None => misses.push(format!(
                "cast: slot {} '{}' (body {} voice {} poseGroup {}) — no ACTR row (never draws)",
                slot, char.name, char.body_type, char.voice_type, char.pose_group
            )),
        }
    }
    (cast, misses)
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

/// The resolver: decode + the measured-cel law. Missing rows are counted
/// in `misses` — the walk's honest gap report (never invented).
pub struct CelResolver<'a> {
    assets: &'a Assets,
    /// (design, pose) queries that had no row or failed decode (design 0 =
    /// an unresolved cast row — the actor never stages art).
    pub misses: Vec<(u32, i16)>,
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
    /// The RF cast database (scout-cast §2): every ACTR/POSE/EXPR row of
    /// the four ACTORS RFs, loaded once at construction alongside the
    /// ACTN table. The POSE rows carry every design's variant X digits
    /// (law 4), the EXPR rows every design's overlay selectors (law 9),
    /// the ACTR rows the identity tuples the design law matches.
    pub cast: hwh_assets::cast::CastDb,
    /// The five MAIN.RF theater chrome strips, loaded once (session-static:
    /// the theater-view constructor loads them once, readout 000 §3).
    /// `None` = a strip decode miss — compose skips chrome and the
    /// first-shot gate's chrome line assertion fails on it (never invented).
    pub chrome: Option<hwh_host::TheaterChrome>,
    /// The frozen caption atlas (font.bin, readout 002 §2) — the game's
    /// own serif caption face (owner 2026-11-07: "related to Times"),
    /// loaded once. `None` = the oracle input was absent or malformed —
    /// captions are skipped and the walk reports the gap (never an
    /// invented glyph).
    pub font: Option<hwh_assets::GlyphAtlas>,
    /// True when the font atlas failed to load (walk stats line).
    pub font_miss: Option<String>,
    /// The SCNE-record id inventory (the shot stage-fill law): every
    /// `SCNE` resource id in MAIN.RF + SCENES1/2/3, loaded once at
    /// construction (the same read-once law as the ACTN table). The
    /// corpus id space is 9 + 11..29 + 35..52 + 53..66; scene = feature+24
    /// beyond it (67→91, 68→92) holds no SCNE.
    scne_ids: std::collections::BTreeSet<i16>,
}

/// Load the SCNE id inventory once: walk MAIN.RF + SCENES1/2/3, collect
/// every `SCNE` resource id (open/parse failures contribute nothing — a
/// missing file simply carries no rows, the same tolerant law as
/// `load_actns`).
fn load_scne_ids(assets: &Assets) -> std::collections::BTreeSet<i16> {
    let mut ids = std::collections::BTreeSet::new();
    for stem in ["MAIN", "SCENES1", "SCENES2", "SCENES3"] {
        if let Ok(file) = assets.rf(stem) {
            for res in &file.resources {
                if res.type_code == "SCNE" {
                    ids.insert(res.id);
                }
            }
        }
    }
    ids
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
        let cast = hwh_assets::cast::load(assets);
        let scne_ids = load_scne_ids(assets);
        CelResolver {
            assets,
            misses: Vec::new(),
            actns,
            action_misses,
            cast,
            chrome: hwh_host::TheaterChrome::load(assets),
            font,
            font_miss,
            scne_ids,
        }
    }

    /// The SCNE-record existence test (the shot stage-fill law, recomp
    /// `player.rs::stage_fill`): a REAL shot feature whose SCNE record
    /// (scene = feature + 24) is absent from the RF corpus arms the
    /// engine's flat placeholder gray fill; the explicit `<<18 68 0>>`
    /// stage clear (SCNE 92 never exists by design) is BLACK, not gray.
    pub fn scne_exists(&self, scene: i16) -> bool {
        self.scne_ids.contains(&scene)
    }

    /// The missing-backdrop placeholder gray: nearest realized palette
    /// entry to the 005-VM-measured fill (113, 111, 111) — recomp
    /// `missing_fill_idx` (measured dominant-bucket mean through the sips
    /// BMP chain; nearest entry 127 (111,110,113), Manhattan d=5).
    pub fn missing_fill_index(&self) -> u8 {
        let pal = self.assets.realized();
        let mut best = 0u8;
        let mut best_d = i32::MAX;
        for (i, c) in pal.iter().enumerate() {
            let d = (c.r as i32 - 113).abs()
                + (c.g as i32 - 111).abs()
                + (c.b as i32 - 111).abs();
            if d < best_d {
                best_d = d;
                best = i as u8;
            }
        }
        best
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

    /// The actor BODY cel for (design, pose, arm): the RF POSE-variant law
    /// → base → id `base+2` → decode + anchor offset (law 3). Unresolved
    /// (design 0) queries return `None` and are recorded in `misses` —
    /// never invented.
    pub fn actor_cel(&mut self, design: u32, pose: i16, arm: bool) -> Option<ResolvedCel> {
        let resolved =
            actor_body_id(&self.cast, design, pose, arm).and_then(|id| self.resolve_actor_id(id));
        if resolved.is_none() {
            self.misses.push((design, pose));
        }
        resolved
    }

    /// The op-driven pose-family commit BODY cel (the 33e migration, PARITY-7):
    /// `design×1000 + family×100 + (+50 mirror) + frame` — the recomp
    /// `sprite_id(body, family, frame)` law (`player.rs:1405-1419`), decoded
    /// through the same actor-band law with its OWN Im08 anchor − pin. The
    /// frame digit is the measured park frame ([`crate::state_ops::
    /// op_commit_frame`]); the mirror window draws its +50 twin (frames
    /// 51-99 are the pre-mirrored resources). RF-absent ids miss honestly
    /// (the loader's silent skip — the recomp's `.or_else` family fallback
    /// stays the caller's law).
    pub fn actor_commit_cel(
        &mut self,
        design: u32,
        family: i32,
        frame: u32,
        mirror: bool,
    ) -> Option<ResolvedCel> {
        if design == 0 || !(0..=9).contains(&family) || frame == 0 || frame > 99 {
            return None;
        }
        // Carrier frames 51-99 (the DB-residue park pins of
        // `op_commit_frame`) ARE the family window's pre-mirrored twins
        // (50+f): the twin's SIDE rides the mirror flag — the (15,4)=53
        // cap-kid phone pin is family 4 frame 3, +50 per the landed
        // mirror law (the golden draws the twin side @~1664).
        let f = if frame > 49 { frame - 50 } else { frame };
        let id = design * 1000 + family as u32 * 100 + u32::from(mirror) * 50 + f;
        self.resolve_actor_id(id)
    }

    /// The commit base (the composite overlays keyed on the COMMIT family —
    /// the census joint law: the face/eye/mouth decade moves with the body
    /// twin): `design×1000 + family×100 + (+50 mirror)`.
    fn commit_base(design: u32, family: i32, mirror: bool) -> Option<u32> {
        if design == 0 || !(0..=9).contains(&family) {
            return None;
        }
        Some(design * 1000 + family as u32 * 100 + u32::from(mirror) * 50)
    }

    /// The commit FACE cover piece: commit base + 4 (the composite's cover
    /// law — `{D}{X}04` is opaque across the whole face and erases the body
    /// art's baked closed mouth; the census {X}02..05 band guarantees the
    /// row).
    pub fn actor_commit_face_cel(
        &mut self,
        design: u32,
        family: i32,
        mirror: bool,
    ) -> Option<ResolvedCel> {
        let id = Self::commit_base(design, family, mirror)? + 4;
        self.resolve_actor_id(id)
    }

    /// The commit EYE/BROW overlay: commit base + 10 + w1(mood) (law 9 —
    /// the EXPR row rides the family band; unmapped (design, mood) draws
    /// nothing).
    pub fn actor_commit_eye_cel(
        &mut self,
        design: u32,
        family: i32,
        mirror: bool,
        mood: i16,
    ) -> Option<ResolvedCel> {
        let (w1, _) = expr_overlay_of(&self.cast, design, mood)?;
        let id = Self::commit_base(design, family, mirror)? + 10 + w1;
        self.resolve_actor_id(id)
    }

    /// The commit MOUTH overlay: the viseme band at the commit base
    /// (readout 000 §2 — the set/shape law unchanged; only the base's
    /// family digit follows the commit).
    pub fn actor_commit_mouth_cel_set(
        &mut self,
        design: u32,
        family: i32,
        mirror: bool,
        mood: i16,
        shape_si: u8,
        speech_set: bool,
    ) -> Option<ResolvedCel> {
        let set = if speech_set {
            mouth_set_of(&self.cast, design, mood)
        } else {
            0
        };
        let base = Self::commit_base(design, family, mirror)?;
        let id = crate::mouth::mouth_cel_id(base, set, u32::from(shape_si));
        let stem = actors_stem(id)?;
        let image = self.assets.im08(stem, id as i16)?;
        let (ax, ay) = self.anchor_of(stem, id)?;
        Some(ResolvedCel {
            image,
            offset: (ax - PIN_X, ay - PIN_Y),
        })
    }

    /// The actor FACE overlay cel (the composite's cover law, [`actor_face_id`]):
    /// `base + 4` decoded through the same actor-band law with its OWN Im08
    /// anchor − pin (the anchor rides the art: armed Gary's face anchor
    /// (132,12) equals the body's → same dest; unarmed 16104 is the
    /// pre-shifted +40 art). Unresolved queries record `misses` like the
    /// body — never invented (the census gate pins `{X}04` on all 22
    /// designs × both arms, so a face miss is a loud corpus drift).
    pub fn actor_face_cel(&mut self, design: u32, pose: i16, arm: bool) -> Option<ResolvedCel> {
        let resolved =
            actor_face_id(&self.cast, design, pose, arm).and_then(|id| self.resolve_actor_id(id));
        if resolved.is_none() {
            self.misses.push((design, pose));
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

    /// THE W42 CENSUS MOUTH PATCH (REMEASURE-WAVES draw seam): resolves an
    /// absolute selector id through the actor-band law, silently — an
    /// RF-absent id is the recomp `mouth_sprite_id` law's honest no-patch
    /// (the draw skips, never a substitute; the loader's silent skip), NOT
    /// a decode drift, so it must not pollute `action_misses`.
    pub fn census_mouth_cel(&mut self, id: u32) -> Option<ResolvedCel> {
        self.resolve_actor_id(id)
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
    /// the 1-based position — BYTE-PINNED (round 82, RF census): the ACTN
    /// resource ids are design×100+n with n starting at 1
    /// (101..107/201..208/… up to the 1006/1510/1809/2208 maxima), so
    /// "arg n = the nth id" is the id formula itself, not an off-by-one
    /// convention; the winner's op-0 cel frames remap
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
                    // The snd schedule: op-1 words at their running
                    // offset (cel += 6, wait += arg×6 — the same clock
                    // the frame queue rides).
                    let mut snds: Vec<(u32, u16)> = Vec::new();
                    {
                        let mut off: u32 = 0;
                        for f in &script.frames {
                            match f.kind() {
                                Some(actn::ActnOp::Cel) => off += speed,
                                Some(actn::ActnOp::Wait) => off += f.arg as u32 * speed,
                                Some(actn::ActnOp::Snd) => {
                                    snds.push((off, f.arg));
                                }
                                _ => {}
                            }
                        }
                    }
                    if frames.iter().any(|f| f.cel.is_some()) {
                        Some(ActionCelScript {
                            frames,
                            total_ticks: script.total_ticks(6),
                            snds,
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
        design: u32,
        pose: i16,
        arm: bool,
        mood: i16,
        shape_si: u8,
    ) -> Option<ResolvedCel> {
        self.actor_mouth_cel_set(design, pose, arm, mood, shape_si, true)
    }

    /// THE REST-MOUTH SET LAW (scout-h-face-gov §5, jjfood #1/#10): the
    /// mouth set is SPEECH-SCOPED — inside the armed window it is the
    /// mood's EXPR w2 (`mouth_set_of`); everywhere else (rest, reset)
    /// set = 0 (design 7's set-0 si0 7130 exact-covers the baked snout;
    /// the set-2 7140 does not, and its lip-stroke renders beside the
    /// baked art = the doubled nose). `speech_set = false` selects the
    /// rest form.
    pub fn actor_mouth_cel_set(
        &mut self,
        design: u32,
        pose: i16,
        arm: bool,
        mood: i16,
        shape_si: u8,
        speech_set: bool,
    ) -> Option<ResolvedCel> {
        let set = if speech_set {
            mouth_set_of(&self.cast, design, mood)
        } else {
            0
        };
        let id = actor_base_of(design, pose_variant_x(&self.cast, design, pose)?, arm)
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
    /// the RF EXPR rows (the body's own resolution logged any body gap).
    pub fn actor_eye_cel(
        &mut self,
        design: u32,
        pose: i16,
        arm: bool,
        mood: i16,
    ) -> Option<ResolvedCel> {
        let (w1, _) = expr_overlay_of(&self.cast, design, mood)?;
        let base = actor_base_of(design, pose_variant_x(&self.cast, design, pose)?, arm)?;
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

impl CelResolver<'_> {
    /// THE PORTRAIT ICON (the editor's picker law): the actor's layered
    /// HEAD — body + face + eye(mood) + rest-mouth(mood) at the
    /// window-offset law (the same stack `dispatch::recompose` draws),
    /// cropped to the head band and tight bbox'd. One discrete image per
    /// (design, mood) — the golden's flat icons with eyes and mouth baked
    /// in.
    pub fn portrait_icon(&mut self, design: u32, mood: i16) -> Option<Im08Image> {
        self.portrait_band(design, mood, PortraitBand::Head)
    }

    /// THE PROFILE BUST (the owner's ruling): the same layered composite
    /// cropped to the actor's UPPER HALF — head + torso, not just the head.
    pub fn portrait_bust(&mut self, design: u32, mood: i16) -> Option<Im08Image> {
        self.portrait_band(design, mood, PortraitBand::UpperHalf)
    }

    /// THE PICKER PORTRAIT (the owner's law): the RF's own finished icon,
    /// cel `design*1000 + 0` (80x48 — the picker slot's 1:1 art; +1 is the
    /// second frame). Never recomposited.
    pub fn portrait_cel(&mut self, design: u32) -> Option<Im08Image> {
        let id = design * 1000;
        let stem = actors_stem(id)?;
        self.assets.im08(stem, id as i16)
    }

    /// THE POSE THUMB (the owner's rounds 14-15 law): cel
    /// `base + variant*50 + 56` — the POSE table's x digit 1..4 keys the
    /// +106/+156/+206/+256 family (one 50x49 mini figure per pose). The
    /// FLIP is the MIRRORED IMAGE of the same cel (drawn when the
    /// character faces the other direction); the +57 twin carries the RED
    /// SELECTION BAND baked in the art — exactly ONE well shows it (the
    /// selected pose), never a drawn frame.
    pub fn pose_thumb(&mut self, design: u32, pose: i16, flipped: bool) -> Option<Im08Image> {
        self.pose_thumb_sel(design, pose, flipped, false)
    }

    /// The SELECTED variant: the +57 cel with the red band baked in.
    pub fn pose_thumb_sel(&mut self, design: u32, pose: i16, flipped: bool, selected: bool) -> Option<Im08Image> {
        let vx = pose_variant_x(&self.cast, design, pose)?;
        let id = design * 1000 + vx * 50 + 56 + u32::from(selected);
        let stem = actors_stem(id)?;
        let mut img = self.assets.im08(stem, id as i16)?;
        if flipped {
            // Mirror in place: reverse every row.
            let w = img.width as usize;
            for row in 0..img.height as usize {
                let r = row * w;
                for x in 0..w / 2 {
                    img.pixels.swap(r + x, r + (w - 1 - x));
                }
            }
        }
        Some(img)
    }

    /// THE SCENE THUMB: the RF's own finished picker art, cel `row*10 + 2`
    /// (94x48 — the setting slot's 1:1 art).
    pub fn scene_thumb(&mut self, row: i16) -> Option<Im08Image> {
        let id = row as u32 * 10 + 2;
        let stem = scene_stem(id)?;
        self.assets.im08(stem, id as i16)
    }

    /// The SELECTED actor's stage outline mask: the full layered composite
    /// (the staged pose/arm family) as one image plus its window offset —
    /// the editor paints the 5px active-target ring from its opaque
    /// silhouette (hwh-host::editor_ui::paint_stage_ring).
    pub fn actor_outline_mask(
        &mut self,
        design: u32,
        pose: i16,
        arm: bool,
        mood: i16,
    ) -> Option<(Im08Image, (i32, i32))> {
        let (plane, w, _h, topx, topy) = self.composite_layers(design, pose, arm, mood)?;
        Some((
            Im08Image {
                width: w as u32,
                height: (plane.len() / w) as u32,
                anchor_x: 0,
                anchor_y: 0,
                pixels: plane,
                row_bytes: (w + 3) & !3,
                transparent_index: None,
                mask: None,
            },
            (topx, topy),
        ))
    }

    fn portrait_band(
        &mut self,
        design: u32,
        mood: i16,
        band: PortraitBand,
    ) -> Option<Im08Image> {
        let (plane, w, h, _topx, topy) = self.composite_layers(design, 0, false, mood)?;
        let eye = self.actor_eye_cel(design, 0, false, mood);
        // The band bottom: the CHIN/NECK below the eyes (the eye row is
        // the robust anchor — some face pieces are full-actor transparent
        // sheets, so neither cel height nor face ink is a reliable chin);
        // eyes sit mid-head, chin ~= eye + 38. The upper-half bust keeps
        // 60% of the composite.
        let head_h = match band {
            PortraitBand::Head => match eye.as_ref() {
                Some(eye) => (eye.offset.1 - topy + 38).min(h as i32).max(1),
                None => ((h as f32) * 0.60).ceil() as i32,
            },
            PortraitBand::UpperHalf => ((h as f32) * 0.60).ceil() as i32,
        } as usize;
        // Tight bbox of the band.
        let (mut x0, mut x1, mut y0, mut y1) = (w, 0usize, h, 0usize);
        for row in 0..head_h.min(h) {
            for col in 0..w {
                if plane[row * w + col] != 255 {
                    x0 = x0.min(col);
                    x1 = x1.max(col + 1);
                    y0 = y0.min(row);
                    y1 = y1.max(row + 1);
                }
            }
        }
        if x1 <= x0 || y1 <= y0 {
            return None;
        }
        let bw = x1 - x0;
        let bh = y1 - y0;
        let mut pixels = Vec::with_capacity(bw * bh);
        for row in y0..y1 {
            pixels.extend_from_slice(&plane[row * w + x0..row * w + x1]);
        }
        Some(Im08Image {
            width: bw as u32,
            height: bh as u32,
            anchor_x: 0,
            anchor_y: 0,
            pixels,
            row_bytes: (bw + 3) & !3,
            transparent_index: None,
            mask: None,
        })
    }

    /// The layered composite on one plane: body + face + eye + rest-mouth
    /// at the window-offset law. Returns (plane, w, h, topx, topy).
    fn composite_layers(
        &mut self,
        design: u32,
        pose: i16,
        arm: bool,
        mood: i16,
    ) -> Option<(Vec<u8>, usize, usize, i32, i32)> {
        let body = self.actor_cel(design, pose, arm)?;
        let face = self.actor_face_cel(design, pose, arm)?;
        let eye = self.actor_eye_cel(design, pose, arm, mood);
        let mouth = self.actor_mouth_cel_set(design, pose, arm, mood, 0, false);
        let mut layers: Vec<&ResolvedCel> = vec![&body, &face];
        if let Some(c) = eye.as_ref() {
            layers.push(c);
        }
        if let Some(c) = mouth.as_ref() {
            layers.push(c);
        }
        let topx = layers.iter().map(|c| c.offset.0).min()?;
        let topy = layers.iter().map(|c| c.offset.1).min()?;
        let boty = layers.iter().map(|c| c.offset.1 + c.image.height as i32).max()?;
        let rightx = layers.iter().map(|c| c.offset.0 + c.image.width as i32).max()?;
        let w = (rightx - topx) as usize;
        let h = (boty - topy) as usize;
        let mut plane = vec![255u8; w * h];
        for cel in layers {
            let (ox, oy) = (cel.offset.0 - topx, cel.offset.1 - topy);
            let (cw, ch) = (cel.image.width as usize, cel.image.height as usize);
            for row in 0..ch {
                for col in 0..cw {
                    let v = cel.image.pixels[row * cw + col];
                    if v == 255 {
                        continue;
                    }
                    let (px, py) = (ox + col as i32, oy + row as i32);
                    if px >= 0 && py >= 0 && (px as usize) < w && (py as usize) < h {
                        plane[py as usize * w + px as usize] = v;
                    }
                }
            }
        }
        Some((plane, w, h, topx, topy))
    }
}

/// The portrait crop law: the head band or the upper-half bust.
enum PortraitBand {
    Head,
    UpperHalf,
}