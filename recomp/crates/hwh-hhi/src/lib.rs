//! hwh-hhi — parser for Hollywood High's plain-text `.hhi` play format.
//!
//! Spec: `../../HHI_FORMAT.md`; original templates in `format.rs` (seg 11c0);
//! parser ported from `hhi-reader` with byte-exact offset tracking.

pub mod editor;
pub mod format;
pub mod model;
pub mod parse;
pub mod writer;

pub use editor::{EditError, EditorDoc};
pub use model::{CharDef, Chunk, Command, CuedCommand, Header, MapSlot, OpeningPlacement, Play};
pub use parse::{parse, unescape, ParseError};
pub use writer::write_hhi;
