// law: op-18/3/15 placement — HHI_FORMAT.md §4 (the serializer-verified
// opcode table; MAIN16.DLL file offset 0x5561d pushes op 18 with format
// `<< %2hd %2hd %2hd` then per record ` %2hd %3hd %3hd %2hd %2hd %2hd`).
// FIELD ORDER corrected by readout 002 (2026-10-31, golden-proven: the
// doc's former `pose mood` names for fields 4/5 mis-selected every pose —
// scene-20 Gary pose 0 → 16102 fits 19.8 vs 39.9 for the old parse's
// 16402):
//
//   op 18 — scene change / shot header: `<< 18 sceneId count (slot x y z
//           pose mood)×count >>` — z is the 4th field, pose the 5th, mood
//           the 6th. Records carry NO entry/exit-direction fields.
//           Coordinates are RAW SIGNED stage pixels against a ~500×250
//           backdrop (HHI_FORMAT.md "Coordinate space" note): negatives are
//           offstage positions authored directly in the play text (bioclass
//           stages record `6 -102 43 …`); there is NO scaling between the
//           text form and the engine's token stores anywhere in MAIN16.DLL.
//   op  3 — absolute move: `<< 3 slot x y >>`.
//   op 15 — walk start: `<< 15 slot x y pose >>` — (x, y) is the ABSOLUTE
//           walk START (not a delta: golden glide (237,54) → (115,50),
//           readout 002 §1); the 4th field is the walk's POSE entry
//           (demo `<< 15 3 237 54 0 >>` = Matt POSE 1300, X=1 → 13152).
//
// The playback applier is LOCATED (readout 009 §7): ActionSequence::runStage
// @ MAIN16 `1178:03c8`, instruction-type jump table `1178:0x564` — these
// decode laws remain the SERIALIZER-verified shapes, applied at the parse
// surface of hwh-hhi::chunk::Command; semantics porting is P2.
#![allow(dead_code)]

use hwh_hhi::Command;

/// Stage→window offset: where the 500×250 backdrop plane sits inside the
/// 640×455 engine window (and therefore the origin every stage coordinate
/// is displayed through).
///
/// law: asm-pinned as a decomposition (readout 009 §1) — the engine's
/// placement law is `cel top-left = point + anchor`, anchors entering
/// VERBATIM (HH16 `10f0:3e52` BlitDest; the anchor pair is filled from the
/// Im08 header dword 0 at `10f0:1e8a`, centered default when 0). Every
/// corpus 500×250 SCENES backdrop carries anchor (11,7), so the measured
/// backdrop top-left (70,21) = plane origin (59,14) + backdrop anchor
/// (11,7), and the port's `authored + (70,21) + (anchor − (11,7))` is
/// arithmetically identical to the engine law for EVERY cel
/// (`(70,21) − (11,7) = (59,14)`) — no correction is possible or needed;
/// the tuple's meaning is "where a standard-anchored cel lands".
/// Measured evidence (2026-10-31, readout 006): in the golden demo capture
/// `golden/macos9/sessions/demo-vm-capture/frames/f00002.jpg` (1280×768),
/// within the demo frozen window crop 316,84,957,539 (641×455), the
/// displayed backdrop rect is cols 69..570 × rows 20..271 (≈500×250 at
/// 1:1, horizontally centered: 640-500 = 2×70); cross-correlating oracle
/// cel SCENES2#380 (demo scene 14's backdrop — see [`scene_backdrop_cel`])
/// against the frame gives corner MAE 9.06 at (70,21) vs 14.81 at (70,20)
/// and >50 for every other candidate cel, so (70,21) is the best-measured
/// origin (±1 for the crop/JPEG edge). Ticket 010 re-derived the window
/// from the golden frames (stage-area cross-correlation vs the port's own
/// rendered plane): (316,84) locks on f00002 AND f00003, sharp basin.
/// This tuple is the SINGLE named constant for the offset — do NOT inline
/// or re-derive it at any other site.
pub const STAGE_ORIGIN: (i32, i32) = (70, 21);

/// Map a stage point to a window-plane point (raw signed stage pixels in,
/// offstage negatives pass through — clipping is the blit's job).
pub fn stage_to_window(x: i32, y: i32) -> (i32, i32) {
    (STAGE_ORIGIN.0 + x, STAGE_ORIGIN.1 + y)
}

/// Resolve an op-18 `sceneId` to the scene backdrop cel id.
///
/// law: engine arithmetic asm-pinned (readout 009 §2) — cel = row × 10
/// (`imul ax, ax, 0xa` @ MAIN16 `1178:0fff`; the row is the scene value
/// the caller passes at `+8`; demo rows 38/35/36/44 → cels 380/350/360/440
/// are exactly the port's four frame-locked anchors). The `+24` (op-18
/// scene id → DB row) conversion stays [VERIFY] demo-scoped: the
/// scene-setter is vtable-dispatched and the conversion site was not
/// isolated (readout 009 §2); the composite law `(sceneId + 24) × 10` is
/// data-verified on the full demo corpus. Frame-verified on four demo
/// shots (2026-10-31, readout 006): matching the golden frames' backdrop
/// region (window origin + 500×250, corner band for cel identification)
/// against every 500×250 SCENES* cel gives cel 380 for scene 14 (corner
/// MAE 9.06), cel 350 for scene 11 (MAE 10.11), cel 360 for scene 12 (MAE
/// 4.77), cel 441/440 band for scene 20 (MAE 16.21) — all at
/// `(sceneId + 24) × 10`, with the next-best candidate ≥ 2.5× the MAE.
/// Cel files live per range across SCENES1/SCENES2/SCENES3
/// (`extracted/SCENES*/images/<id>_<id>.png`). Scene 68
/// (`<< 18 68 0 >>` title/blank form) maps to 920, which does not exist in
/// the corpus — scene 68 is the no-backdrop scene; the dispatcher (P1
/// ticket c) must special-case it, not this arithmetic.
pub fn scene_backdrop_cel(scene_id: i16) -> u32 {
    ((scene_id as i32) + 24) as u32 * 10
}

/// One op-18 staging record: `slot x y z pose mood` (readout 002 re-key —
/// pose is the 5th field, mood the 6th), raw signed stage pixels.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Placement {
    pub slot: i16,
    pub x: i16,
    pub y: i16,
    pub z: i16,
    pub pose: i16,
    pub mood: i16,
}

/// An op-18 shot: scene id plus the staged records in file order.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Shot {
    pub scene_id: i16,
    pub actors: Vec<Placement>,
}

/// Decode an op-18 command's arg vector (the tokens after `18`):
/// `sceneId count (slot x y z pose mood)×count` (readout 002 re-key).
///
/// Returns `None` when the command is not an op 18 or the arg shape is
/// malformed — callers decide whether that is an error (the engine's own
/// recorder validates and refuses, HHI_FORMAT.md §4 recorder note).
pub fn decode_shot(args: &[String]) -> Option<Shot> {
    if args.len() < 2 {
        return None;
    }
    let scene_id: i16 = args[0].parse().ok()?;
    let count: usize = args[1].parse().ok()?;
    if args.len() != 2 + count * 6 {
        return None;
    }
    let mut actors = Vec::with_capacity(count);
    for rec in args[2..].as_chunks::<6>().0 {
        actors.push(Placement {
            slot: rec[0].parse().ok()?,
            x: rec[1].parse().ok()?,
            y: rec[2].parse().ok()?,
            z: rec[3].parse().ok()?,
            pose: rec[4].parse().ok()?,
            mood: rec[5].parse().ok()?,
        });
    }
    Some(Shot { scene_id, actors })
}

/// Decode an op-18 `Command` (its `op` must be 18).
pub fn shot_of(cmd: &Command) -> Option<Shot> {
    if cmd.op != 18 {
        return None;
    }
    decode_shot(&cmd.args)
}

/// An op-3 absolute move: `slot x y`, raw signed stage pixels.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct AbsoluteMove {
    pub slot: i16,
    pub x: i16,
    pub y: i16,
}

/// Decode an op-3 `Command`.
pub fn absolute_move_of(cmd: &Command) -> Option<AbsoluteMove> {
    if cmd.op != 3 || cmd.args.len() != 3 {
        return None;
    }
    Some(AbsoluteMove {
        slot: cmd.args[0].parse().ok()?,
        x: cmd.args[1].parse().ok()?,
        y: cmd.args[2].parse().ok()?,
    })
}

/// An op-15 walk start: `slot x y pose` — (x, y) ABSOLUTE (the glide's
/// from-end; readout 002 §1), pose = the walk's POSE entry (readout 002 §2).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct WalkStart {
    pub slot: i16,
    pub x: i16,
    pub y: i16,
    pub pose: i16,
}

/// Decode an op-15 `Command`.
pub fn walk_start_of(cmd: &Command) -> Option<WalkStart> {
    if cmd.op != 15 || cmd.args.len() != 4 {
        return None;
    }
    Some(WalkStart {
        slot: cmd.args[0].parse().ok()?,
        x: cmd.args[1].parse().ok()?,
        y: cmd.args[2].parse().ok()?,
        pose: cmd.args[3].parse().ok()?,
    })
}
