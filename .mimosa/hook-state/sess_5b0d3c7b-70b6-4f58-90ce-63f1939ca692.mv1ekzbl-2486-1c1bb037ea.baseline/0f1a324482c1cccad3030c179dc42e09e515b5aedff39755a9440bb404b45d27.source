//! Shot-op (cue 18) field semantics — derived from .hhi cues + SCNE
//! resources (recomp/tools/scne_decode.py), NOT yet from the 11c0 decomp.
//!
//! Verified correlations (2026-10-07):
//! * demo.hhi: `<<18 14 1 6 57 42 1 3 7>>` etc. — field0 is a SCENE id and
//!   every value (11,12,14,20) names a SCNE resource in SCENES1.RF
//!   ('spaceship', 'auditorium', "mad scientist's lab", 'car').
//! * bioclass.hhi: `<<18 36 ...>>` — SCNE 36 = 'arcade' (SCENES2.RF).
//!   NOTE the recorded BioClass playback shows the BATHROOM (SCNE 35,
//!   bg family 350) — so field0 in THIS file is the script's *initial*
//!   scene pick, and the play's own act scripts cut to other scenes via
//!   later shots, OR the bathroom scene comes from the loader default
//!   (needs the seg 11c0 consumer to settle; queued).
//! * SCNE layout (verified): u16be w0,w1,w2,scene_id, u16be bg_hint
//!   (= 1500+scene_id; the LOADER maps it to the real Im08 family
//!   scene_id*10 — classroom 60→600 ✓, bathroom 35→350 ✓), u16be 0,
//!   u16be 0x0100, u16be 0, then two length-prefixed names, then trailer.
//!
//! Field map (working hypothesis, 9-field form):
//!   [0]=scene_id  [1..2]=pose/actor?  [2..3]=?  [4,5]=x,y (57,42 / 122,37
//!   / 156,50 / 116,59 — plausible actor anchor coords)  [6]=facing?
//!   [7]=?  [8]=?  — the 21-field bioclass form extends the same head.
//!   SUPERSEDED by shot_placements below (slice 29d): the dispatcher
//!   receives fields OPCODE-STRIPPED, layout (scene, COUNT, COUNT×(slot,
//!   x, y, pose, mood, z)) — keep that as the current decode.

/// Extract the scene id from shot-op fields (field 0).
pub fn shot_scene_id(fields: &[i32]) -> Option<i32> {
    fields.first().copied()
}

/// Decode shot-op fields into actor placements (slice 29d).
///
/// The dispatcher receives the cue's args with the OPCODE STRIPPED
/// (hwh-hhi parse.rs match 18 => `args.to_vec()`), so the layout is:
///   (scene, COUNT, then COUNT × (slot, x, y, pose, mood, z))
/// Verified against both corpus files (2026-10-08):
///   demo:     [14, 1, 6, 57, 42, 1, 3, 7]
///             = scene 14, 1 × Gary(slot 6) at (57,42) pose 1 mood 3 z 7
///   bioclass: [36, 3, 10, 50, 8, 1, 0, 1,  6, -102, 43, 2, 0, 10,
///                    5, 326, 30, 1, 0, 7]
///             = scene 36, 3 × Stella(10) (50,8) z 1, Gary(6) (-102,43)
///               z 10 (offstage left), Susan(5) (326,30) z 7
/// A tuple is dropped when the field run ends mid-tuple.
pub fn shot_placements(fields: &[i32]) -> Vec<(i32, i32, i32, i32, i32, i32)> {
    let mut out = Vec::new();
    if fields.len() < 2 {
        return out;
    }
    let count = fields[1].max(0) as usize;
    let mut idx = 2usize;
    for _ in 0..count {
        if idx + 5 >= fields.len() {
            break;
        }
        out.push((
            fields[idx],
            fields[idx + 1],
            fields[idx + 2],
            fields[idx + 3],
            fields[idx + 4],
            fields[idx + 5],
        ));
        idx += 6;
    }
    out
}

/// SCNE's bg-hint field maps to the real Im08 family via scene_id*10.
pub fn scne_bg_family(scene_id: i32) -> i32 {
    scene_id * 10
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn demo_shot_scene_ids() {
        assert_eq!(shot_scene_id(&[14, 1, 6, 57, 42, 1, 3, 7]), Some(14));
        assert_eq!(shot_scene_id(&[36, 3, 10, 50, 8, 1, 0, 1]), Some(36));
        assert_eq!(shot_scene_id(&[]), None);
    }

    #[test]
    fn bg_family_mapping() {
        assert_eq!(scne_bg_family(60), 600); // classroom (SCENES3)
        assert_eq!(scne_bg_family(35), 350); // bathroom (SCENES2)
        assert_eq!(scne_bg_family(36), 360); // arcade (SCENES2)
    }

    #[test]
    fn demo_placements() {
        let f = [14, 1, 6, 57, 42, 1, 3, 7];
        assert_eq!(shot_scene_id(&f), Some(14));
        assert_eq!(shot_placements(&f), vec![(6, 57, 42, 1, 3, 7)]);
    }

    #[test]
    fn bioclass_placements() {
        let f = [
            36, 3, 10, 50, 8, 1, 0, 1, // Stella at (50,8)
            6, -102, 43, 2, 0, 10, // Gary offstage left
            5, 326, 30, 1, 0, 7, // Susan at (326,30)
        ];
        assert_eq!(shot_scene_id(&f), Some(36));
        assert_eq!(
            shot_placements(&f),
            vec![(10, 50, 8, 1, 0, 1), (6, -102, 43, 2, 0, 10), (5, 326, 30, 1, 0, 7)]
        );
    }

    #[test]
    fn truncated_tuple_dropped() {
        // count says 2 but only one full tuple fits: keep the full one.
        let f = [14, 2, 6, 57, 42, 1, 3, 7, 99, 100];
        assert_eq!(shot_placements(&f), vec![(6, 57, 42, 1, 3, 7)]);
    }
}
