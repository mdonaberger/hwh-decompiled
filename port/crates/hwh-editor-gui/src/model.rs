//! The editor's document model — THE SHARED CONTRACT, now REAL: Lane 2's
//! `hwh-editor` landed (org 20261104-2119), so this module is a thin
//! re-export. EVERY GUI module touches the model through here only, so
//! upstream API drift stays a one-file fix.
//!
//! The three dead stub pieces (the CharFields side table, the UNSTAGED
//! sentinel, the hand-rolled .hhi emitter) were deleted with the stub:
//! `PlayDoc` carries `chars` (the full Char record stream) and
//! `cast` (the STAGED actors) itself, and `serialize()` is Lane 2's
//! byte-exact exporter (round-trip 5/5 shipped plays at handoff).

pub use hwh_editor::{render_stage, CastMember, Para, ParaKind, PlayDoc, StageFrame};
pub use hwh_editor::voice::vox_name;
