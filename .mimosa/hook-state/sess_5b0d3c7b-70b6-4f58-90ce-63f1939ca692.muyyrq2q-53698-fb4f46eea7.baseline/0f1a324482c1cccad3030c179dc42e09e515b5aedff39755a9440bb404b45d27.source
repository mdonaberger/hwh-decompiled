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

/// Extract the scene id from shot-op fields (field 0).
pub fn shot_scene_id(fields: &[i32]) -> Option<i32> {
    fields.first().copied()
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
}
