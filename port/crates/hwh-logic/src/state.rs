// law: engine state for the MAIN16 playback band. The playback applier is
// unlocated (HHI_FORMAT.md:249-266, readout 003 §2.7 NOT-grounded #5), so
// the state shape is pinned by the SERIALIZER-verified opcode argument
// fields (HHI_FORMAT.md §4 table, byte-exact vs MAIN16.DLL 2026-10-09) plus
// the editor-recorder validation band: the recorders assert against a
// staged/offstage actor table ("Trying to ... offstage character" strings
// live in the FUN_1148_* recorder band, HHI_FORMAT.md:247-258), so dispatch
// maintains actors keyed by slot exactly as the op-18 records name them.
//
// State fields per opcode (HHI_FORMAT.md §4):
//   op 18 record `slot x y pose mood z` → position/pose/mood/z (raw signed
//        stage pixels; negatives are offstage and pass through unclamped —
//        placement.rs law, bioclass stages `6 -102 43 …`).
//   op 3 `slot x y` → absolute position.  op 15 `slot dx dy mode` → delta.
//   op 1 `slot pose`; op 2 `charId moodId` [VERIFY]; op 4 `slot facing`.
//   op 16 `slot state` → visibility (v0 applies AT DISPATCH — the doc notes
//        the real engine applies it at the para's speech completion,
//        FUN_1158_2daa +0x92, main16_raw.c:30228-30242; flagged in dispatch).
//   op 19 `slot state` → actor state (recorder FUN_1148_2dee).
//
// Scene/backdrop: `scene_backdrop_cel` (hwh-host::placement, [VERIFY]
// frame-verified law (scene+24)×10) with scene 68 special-cased to no
// backdrop (cel 920 does not exist in the SCENES* corpus — readout 006).
#![allow(dead_code)]

use std::collections::BTreeMap;

/// One staged actor's engine record (the op-18 fields plus the actionset
/// state the later ops mutate).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ActorState {
    pub slot: i16,
    /// Raw signed stage pixels; offstage negatives legal (placement.rs law).
    pub x: i16,
    pub y: i16,
    pub pose: i16,
    pub mood: i16,
    /// Z-order: overlapping pixels resolve to the higher z (compositor law).
    pub z: i16,
    /// op 4 facing (`0` front, `1` left, `2` right, `3` back — doc "approx").
    pub facing: i16,
    /// op 16 visibility (v0: applied at dispatch — see module header).
    pub visible: bool,
    /// op 19 actor state.
    pub state: i16,
}

impl ActorState {
    /// Build from an op-18 staging record (the staging fields are the
    /// record's ground truth; actionset fields start at their defaults).
    pub fn from_placement(p: hwh_host::Placement) -> ActorState {
        ActorState {
            slot: p.slot,
            x: p.x,
            y: p.y,
            pose: p.pose,
            mood: p.mood,
            z: p.z,
            facing: 0,
            visible: true,
            state: 0,
        }
    }
}

/// The engine state the dispatch walk maintains.
#[derive(Debug, Clone, Default)]
pub struct EngineState {
    /// Current scene id (the last op-18 `sceneId`).
    pub scene: i16,
    /// Resolved backdrop cel id; `None` = no-backdrop scene (68) or a scene
    /// whose (scene+24)×10 cel does not exist in the SCENES* corpus.
    pub backdrop_cel: Option<u32>,
    /// Resolved dressing cel id (row×10+1 — the engine's `[this+0x2c]`
    /// overlay field at MAIN16 `1178:1009..1023`, readout 000 §3): carried
    /// as backdrop+1; `None` = no-backdrop scene (68) or an unresolvable
    /// backdrop row. Whether the +1 cel actually exists keys the DRAW at
    /// resolution time (cel-exists law, readout 000 §2) — a missing cel
    /// resolves to no dressing, never an invented blit.
    pub dressing_cel: Option<u32>,
    /// Actor table keyed by slot (op-18 rebuild + actionset mutation).
    pub actors: BTreeMap<i16, ActorState>,
    /// Tick stamp of the most recently applied command (integer counter
    /// view — the pump itself lives in the host; PLAN.md:25-31 no clocks).
    pub last_tick: u16,
    /// Commands applied so far (the walk's census).
    pub applied: usize,
    /// The active op-9 title surface: (display text, until-tick). Set by
    /// op 9 for TITLE_HOLD_TICKS from its stamp (the R3 hold window);
    /// CLEARED BY RESTAGE — a scene change replaces the overlay (golden:
    /// title 2 vanishes exactly at the scene-20 shot, f00114 t3255, while
    /// its hold would run to 3302 — readout 002 §1 window table).
    pub title_active: Option<(String, u16)>,
}

impl EngineState {
    pub fn new() -> EngineState {
        EngineState::default()
    }

    /// Apply an op-18 shot: set the scene, REBUILD the actor table from the
    /// shot's records (the short form `<< 18 68 0 >>` clears the stage),
    /// resolve the backdrop cel. Law: the shot header is the engine's
    /// scene-change + stage-clear+restage primitive (HHI_FORMAT.md:140-146).
    pub fn restage(&mut self, shot: &hwh_host::Shot) {
        self.scene = shot.scene_id;
        // A scene change replaces the title overlay (see field doc — the
        // op-9 hold does NOT survive a restage; golden f00114 t3255).
        self.title_active = None;
        self.actors.clear();
        for rec in &shot.actors {
            self.actors.insert(rec.slot, ActorState::from_placement(*rec));
        }
        // Scene 68 = the no-backdrop scene (placement::scene_backdrop_cel
        // header law: its cel 920 does not exist; dispatcher special-case).
        if shot.scene_id == 68 {
            self.backdrop_cel = None;
        } else {
            let cel = hwh_host::scene_backdrop_cel(shot.scene_id);
            self.backdrop_cel = Some(cel);
        }
        // Dressing = row×10+1 (MAIN16 `1178:1009..1023`, readout 000 §3) —
        // arithmetic identity with the row×10 backdrop; cel-existence keys
        // the draw at resolution time (cel_resolution::scene_dressing).
        self.dressing_cel = self.backdrop_cel.map(|cel| cel + 1);
    }

    /// Actor accessor used by the actionset ops. `create_at` materializes a
    /// default record for a slot an actionset names before any op-18 staged
    /// it (the corpus drives unstaged slots: demo scene 20 stages only slot
    /// 6, then op 15/3/19/2 drive slot 3 — Matt entering offstage; the
    /// engine's own recorder band validates staged/offstage per play, so
    /// the walk must tolerate the unstaged case without dropping the op).
    pub fn actor_mut(&mut self, slot: i16, create_at: (i16, i16)) -> &mut ActorState {
        self.actors.entry(slot).or_insert_with(|| ActorState {
            slot,
            x: create_at.0,
            y: create_at.1,
            pose: 0,
            mood: 0,
            z: 0,
            facing: 0,
            visible: true,
            state: 0,
        })
    }
}
