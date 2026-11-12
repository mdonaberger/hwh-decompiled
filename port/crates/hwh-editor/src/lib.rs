// law: the Hollywood High EDITOR document model (org 20261104-2119, Lane 2)
// over the playback stack's laws: hwh-hhi (byte-exact .hhi round-trip,
// HHI_FORMAT.md), hwh-host (placement + compositor), hwh-logic (engine
// state + cel resolution + the walk's line-unit/classification surface),
// hwh-tts (the SVTTS personality table — the voice picker).
//
// The ticket's contract surface:
//   PlayDoc { title, scene_row, cast, script, version }  — the document
//   CastMember { slot, design, name, x, y, z, pose, mood, facing, voice_type }
//   Para { speaker_slot, text, kind: ParaKind }          — the script lines
//   PlayDoc::from_play(&Play) -> PlayDoc                 — import
//   PlayDoc::to_play() -> Play                           — export
//   PlayDoc::render_stage(&Assets) -> StageFrame         — the canvas feed
// plus the fidelity fields and mutators documented in `doc` (the contract
// fields are unchanged; extras are additive and carry the byte image the
// round-trip law needs).
#![allow(dead_code)]

pub mod doc;
pub mod lineedit;
pub mod paneops;
pub mod pasteline;
pub mod picker;
pub mod savetable;
pub mod stage;
pub mod textscroll;
pub mod voice;

pub use doc::{CastMember, Para, ParaKind, PlayDoc};
pub use lineedit::LineEdit;
pub use paneops::PaneOps;
pub use pasteline::ScriptPaste;
pub use picker::{PickerGate, PickerHost};
pub use savetable::{FlushArm, SaveTable};
pub use stage::{render_stage, render_stage_index, stage_frame_of, StageFrame};
pub use textscroll::TextScroll;
