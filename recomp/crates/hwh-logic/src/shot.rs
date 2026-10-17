//! Shot-op (cue 18) field semantics — decoded from the MAIN16.DLL decomp
//! plus the SCNE/Im08/snd resource inventories (recomp/tools/scne_decode.py).
//!
//! STRUCTURE (proven): the EventToken ctor streams the cue with the
//! `<< %hd %hd %hd %hd %hd >>` format (FUN_1148_1b16, main16_raw.c:25000;
//! format string at 11c0:1b7f, continuation `%hd %hd %hd %hd %hd` at
//! 11c0:1b99) straight across record boundaries. Layout after the opcode:
//!   (feature, COUNT, COUNT × (slot, x, y, pose, mood, z))
//!   demo:     `<<18 14 1 6 57 42 1 3 7>>`  = 2 + 1×6 fields ✓
//!   bioclass: `<<18 36 3 10 50 8 1 0 1 6 -102 43 2 0 10 5 326 30 1 0 7>>`
//!                                          = 2 + 3×6 fields ✓
//!   short form `<<18 68 0>>` = feature 68, no placements ✓
//!
//! FIELD 0 IS THE SHOT'S SCENE KEY. The stage backdrop law (VM-proven
//! 2026-10-12 against the demo-vm-capture + bioclass-vm-capture frames,
//! NCC over the realized-palette Im08 luma): the shot op cuts the stage to
//! SCNE `field0 + 24`, and the backdrop is that scene's Im08 family
//! (`(field0+24)*10`). Five independent confirmations, each at 2-3 VM
//! ticks with the winner's NCC >= 0.44 and the runner-up far behind:
//!   feature 11 (Lilly)  -> scene 35 -> Im08 350 bathroom   @demo 1140, 2715
//!   feature 12 (Matt)   -> scene 36 -> Im08 360 arcade     @demo 1560, 1815
//!   feature 14 (Gary)   -> scene 38 -> Im08 380 living room @demo 315, 585, 2445
//!   feature 20          -> scene 44 -> Im08 440 school      @demo 3242..end
//!   feature 36          -> scene 60 -> Im08 600 classroom   @bioclass start..end
//! The old "field0 = scene id" reading (14 -> SCNE 140) never existed in
//! the resources; the old "bioclass shows the bathroom (350)" note was a
//! misidentification — the bioclass VM frames are the classroom (600) at
//! every sampled tick.
//!
//! `<<18 68 0>>` is the STAGE CLEAR: SCNE 92 does not exist (the SCNE
//! table is the scene inventory — all 51 records carry their Im08
//! family), and the demo VM shows an empty (black) stage exactly between
//! that op and the next shot (`<<18 20>>`) — demo ticks 3135..3227 black,
//! then 440 from 3242. Beware: MAIN.RF carries unrelated Im08 prop
//! sprites in the 9xx band (e.g. a 25x35 prop at 920) — scene existence
//! must be tested against SCNE, never against the Im08 family. The
//! `<<9 2 The Next Day At School...>>` title runs over the cleared
//! stage; the stage does NOT clear again at play end (440 persists to
//! the capture end).
//!
//! The scene-sound cue (op 5) carries the SAME pairing as ambience: each
//! SCNE bundles its `snd ` at id 1500+scene_id (SCNE[8:10]; SCENES2.RF
//! carries snd 1535..1552 for scenes 35..52). In the demo both >=1500
//! cues (`<<5 1538>>`, `<<5 1544>>`) co-fire with shot ops 14/20 that map
//! to the same scenes (38/44), so the op-5 cut is redundant there; the
//! recomp keeps it behind bg_override for the bioclass pin (play_hhi
//! `--bg`). Scene -> Im08 transform: FUN_10f0_04c1 (main16_raw.c:18491-
//! 18492) preloads SCNE `p1` and Im08 `p1*10 .. p1*10+9` — family =
//! scene*10, variant digit 0..3 (+0 = 500x250 backdrop anchor at (11,7);
//! +1 = foreground overlay; +2/+3 = 92x46 scene-picker thumbnails,
//! unused in playback).
//!
//! WAVE-5 CLOSE-UP DISCRIMINATION (VM NCC, 2026-10-12): the demo
//! "close-up" windows are NOT alternate art. The arcade (ticks
//! 1470..2010), bath (1035..1455) and living VM stages all match the +0
//! backdrop at scale 1.0 offset (0,0) — luma NCC 0.8161 / 0.6442 / 0.8654
//! — and the school window is 440 + the full-frame 441 overlay. The
//! record body itself (name/long blocks, the [A,X,A,Y] trailer with
//! A=306, SCNE 62 = 320) has no reader in the recovered decomp beyond
//! the FUN_10f0_04c1 range preload (per-type loaders behind the
//! unrecovered jumptable at 10f0:02c4), so no case/camera law exists to
//! implement: the close-up look is the wide backdrop 1:1 plus
//! full-height actor sprites and the family+1 overlay. Keep
//! camera_rect unset and the +0 selection (recomp/tools/scne_decode.py
//! `--dump`/`--trailer` reproduce the inventory).

/// The shot-op scene key (field 0): the SCNE the stage cuts to.
///
/// `scene = feature + 24` — VM-proven at five features (11->35 bathroom,
/// 12->36 arcade, 14->38 living room, 20->44 school locker, 36->60
/// classroom). 68 maps to the nonexistent scene 92: the stage CLEARS
/// (see module docs).
pub fn shot_scene(feature: i32) -> i32 {
    feature + 24
}

/// Extract the featured-actor id from shot-op fields (field 0; 68/0 = wide).
pub fn shot_feature_id(fields: &[i32]) -> Option<i32> {
    fields.first().copied()
}

/// The scene addressed by a scene-sound cue (op 5), `None` for plain sfx.
///
/// SCNE ambience band: id = 1500 + scene (SCNE[8:10]). Ids below it are
/// ordinary `snd ` resources and leave the stage untouched.
/// Wave-36 caveat: the ENGINE's sound path has no band check at all
/// (`snd {id}` plays verbatim, HH16 10e0:039d — w36-sfx/FINDINGS.md);
/// this mapping models the op-5 script-cue lane only
/// (`Player::play_snd_cue`).
pub fn scene_sound_scene(sound_id: i32) -> Option<i32> {
    (sound_id >= 1500).then(|| sound_id - 1500)
}

/// Decode shot-op fields into actor placements.
///
/// The dispatcher receives the cue's args with the OPCODE STRIPPED
/// (hwh-hhi parse.rs match 18 => `args.to_vec()`), so the layout is:
///   (feature, COUNT, then COUNT × (slot, x, y, pose, mood, z))
/// Verified against both corpus files (2026-10-08; structure re-anchored
/// 2026-10-12 on the FUN_1148_1b16 stream-parse):
///   demo:     [14, 1, 6, 57, 42, 1, 3, 7]
///             = feature 14 (Gary close-up), Gary(slot 6) at (57,42)
///               pose 1 mood 3 z 7
///   bioclass: [36, 3, 10, 50, 8, 1, 0, 1,  6, -102, 43, 2, 0, 10,
///                    5, 326, 30, 1, 0, 7]
///             = feature 36, 3 × Stella(10) (50,8) z 1, Gary(6) (-102,43)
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

/// Scene id maps to the Im08 backdrop family via scene_id*10
/// (FUN_10f0_04c1, main16_raw.c:18492: Im08 preload `p1*10 .. p1*10+9`).
pub fn scne_bg_family(scene_id: i32) -> i32 {
    scene_id * 10
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn demo_shot_feature_ids() {
        assert_eq!(shot_feature_id(&[14, 1, 6, 57, 42, 1, 3, 7]), Some(14));
        assert_eq!(shot_feature_id(&[68, 0]), Some(68)); // wide shot
        assert_eq!(shot_feature_id(&[]), None);
    }

    #[test]
    fn shot_cuts_scene_plus_24() {
        // VM-proven feature -> SCNE map (demo-vm-capture, bioclass-vm-capture).
        assert_eq!(shot_scene(14), 38); // living room 380 @demo 315
        assert_eq!(shot_scene(11), 35); // bathroom 350 @demo 1140
        assert_eq!(shot_scene(12), 36); // arcade 360 @demo 1560
        assert_eq!(shot_scene(20), 44); // school locker 440 @demo 3242
        assert_eq!(shot_scene(36), 60); // classroom 600 @bioclass
        assert_eq!(shot_scene(68), 92, "stage clear: SCNE 92 does not exist");
    }

    #[test]
    fn scene_sound_addresses_the_stage() {
        // SCNE ambience band: 1500+scene (SCNE[8:10]).
        assert_eq!(scene_sound_scene(1538), Some(38)); // 'living room'
        assert_eq!(scene_sound_scene(1544), Some(44)); // 'school locker'
        assert_eq!(scene_sound_scene(1511), Some(11)); // 'spaceship'
        assert_eq!(scene_sound_scene(1026), None, "bioclass sfx: no stage change");
        assert_eq!(scene_sound_scene(1122), None, "demo dialog sfx");
        assert_eq!(scene_sound_scene(1123), None);
    }

    #[test]
    fn bg_family_mapping() {
        assert_eq!(scne_bg_family(38), 380); // living room (SCENES2) — VM at demo 315
        assert_eq!(scne_bg_family(44), 440); // school locker (SCENES2) — VM at demo 2715
        assert_eq!(scne_bg_family(60), 600); // classroom (SCENES3)
        assert_eq!(scne_bg_family(35), 350); // bathroom (SCENES2)
    }

    #[test]
    fn demo_placements() {
        let f = [14, 1, 6, 57, 42, 1, 3, 7];
        assert_eq!(shot_feature_id(&f), Some(14));
        assert_eq!(shot_placements(&f), vec![(6, 57, 42, 1, 3, 7)]);
    }

    #[test]
    fn bioclass_placements() {
        let f = [
            36, 3, 10, 50, 8, 1, 0, 1, // Stella at (50,8)
            6, -102, 43, 2, 0, 10, // Gary offstage left
            5, 326, 30, 1, 0, 7, // Susan at (326,30)
        ];
        assert_eq!(shot_feature_id(&f), Some(36));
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
