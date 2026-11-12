// law: hwh-logic — the P1 (c) dispatch crate (ticket 007): the MAIN16.DLL
// game-logic band of readout 003 §1.1 — the .hhi token walk, the opcode
// dispatch, and the engine state it maintains. The playback applier that
// these modules re-implement is UNLOCATED in the decomp (HHI_FORMAT.md:249-266,
// readout 003 §2.7 NOT-grounded #5): the decode laws here are the
// serializer-verified opcode shapes of HHI_FORMAT.md §4 (MAIN16.DLL
// 0x5561d + seg-11c0 scanf band, byte-exact per its own 2026-10-09 note)
// plus the editor-recorder validation band (FUN_1148_1b16/1829/22ee/2b64/
// 2dee, decomp/src/text/script_editor.cpp + sprite/actor_manager.cpp), and
// the timing laws are the golden-anchor arithmetic of `timeline` (cited
// there from golden/macos9/sessions/demo-original/durations.json).
//
// Determinism (PLAN.md:25-31, readout 003 §1.4): integer tick arithmetic
// only (u16 wrap is behavior), no PRNG, no wall-clock reads. 16-bit
// wrapping is behavior in state arithmetic too (PLAN.md:285).
//
// Dependency law: workspace siblings only (see Cargo.toml).

pub mod actor;
pub mod captions;
pub mod cel_resolution;
pub mod command;
pub mod core;
pub mod dispatch;
pub mod dynarray;
pub mod forms;
pub mod gridclass;
pub mod json;
pub mod mouth;
pub mod overlay;
pub mod paras;
pub mod roll;
pub mod roster;
pub mod script_exec;
pub mod selector;
pub mod speech;
pub mod state;
pub mod state_ops;
pub mod talkcel;
pub mod thing_vm;
pub mod textlist;
pub mod timeline;
pub mod walk;
pub mod world;
pub mod savetable;
pub mod textcore;

pub use captions::{all_pages, page_at};
pub use paras::{para_window, PARA_WINDOWS};

pub use cel_resolution::{
    action_legs_id, actor_base_of, actor_body_id, actor_eye_id, actor_face_id, actors_stem,
    expr_overlay_of, mood_pose_of, mouth_set_of, pose_variant_x, resolve_cast, resolve_design,
    scene_stem, window_offset_of, CelResolver, VARIANT_OR50, PIN_X, PIN_Y,
};
pub use dispatch::{apply, walk_play, ApplyError, WalkProgress, WalkStats};
pub use mouth::{mouth_cel_id, mouth_open_at, MouthArm, MOUTH_SHAPE};
pub use overlay::{CREATEFONT_SITES, FACE_NAME, PORT_FACE, TEMPLATE_CALL_TIME};
pub use state::{
    action_frame_cel, ActionFrame, ActiveAction, ActorState, EngineState, Glide, PendingWalk,
    WALK_MAT_FACING, WALK_SPEED, stepper_ticks,
};
pub use thing_vm::{decode_record, decode_run_stage_frame, ApiSlots, RunStageFrameOp, ThingOp, DEFAULT_SPEED_TICKS};
pub use timeline::{
    action_fire_tick, is_soundtrack, EventLog, LineRec, Timeline, TimelineEvent,
    ACTION_WORD_TICKS, BEAT_SETTLE_TICKS, DEAD_AIR_LEAD_TICKS, EXIT_GAP_TICKS,
    OPENING_SPEECH_EPSILON, RESTAGE_DRAIN_TICKS, TICKS_PER_SECOND, TITLE_HOLD_TICKS,
    WALK_LEAD_TICKS,
};
