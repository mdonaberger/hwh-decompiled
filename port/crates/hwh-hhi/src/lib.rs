// law: HHI_FORMAT.md (whole doc — the .hhi law carrier; its §4 note at
// HHI_FORMAT.md:132-138 records the opcode serializer table + Map slot layout
// as verified byte-exact against MAIN16.DLL by capstone disassembly of the
// engine's seg-11c0 scanf strings, 2026-10-09) + HHI_FORMAT.md:17 ("The
// format was designed for round-trip fidelity").
//
// Parse law (ticket 005): a .hhi file is a keyword-delimited section stream.
// `Header: ` first, then `Char:` / `Chunk:` / `Map:` records in FILE ORDER —
// the order is NOT fixed across the corpus (bioclass.hhi runs Map, Map,
// Chunk; philned.hhi runs Char×11, Map, Map, Char, Chunk), so a fixed-order
// reader would misparse them. Every keyword occurrence in all 7 fixtures is
// line-start anchored (verified by byte census, 2026-10-31), which is the
// boundary rule implemented in `cursor::Cursor::boundary_from`.
//
// Round-trip law: every record retains its raw byte spans (field tokens,
// padding, name tokens, eol, chunk body segments, map groups + tail) and
// `serialize` is a faithful replay of those spans — not a re-render. For
// every input x: `Play::parse(x) == Ok(p)` implies `p.serialize() == x`.
// The tests enforce this over the 7 fixtures AND every truncation of them.
#![allow(dead_code)]

pub mod character;
pub mod chunk;
pub mod cursor;
pub mod header;
pub mod map;
pub mod opcodes;
pub mod writer;

use std::fmt;

pub use character::Character;
pub use chunk::{Chunk, Command, Segment};
pub use header::Header;
pub use map::{MapSection, MapSlot};

/// Decode a raw HHI escaped token to its display text (HHI_FORMAT.md §2/§4:
/// `\s` = escaped space in names and titles, `\0` = string terminator,
/// `\r` = carriage return — the op-9 title prefix marker at
/// HHI_FORMAT.md:145,227). Undocumented escapes stay verbatim (never
/// invented); the decoder stops at the first `\0`.
///
/// Display law for the title surface (readout 002 §1): the leading `\r` is
/// invisible in single-line rendering (a CR draws nothing and advances
/// nothing) — the drawn text is the remainder, e.g. `\rFriends\sForever?\0`
/// → `Friends Forever?`.
pub fn unescape(raw: &str) -> String {
    let mut out = String::with_capacity(raw.len());
    let mut chars = raw.chars();
    while let Some(c) = chars.next() {
        if c == '\\' {
            match chars.next() {
                Some('s') => out.push(' '),
                Some('r') => out.push('\r'),
                Some('0') => break, // terminator: everything after is not text
                Some(other) => {
                    out.push('\\');
                    out.push(other);
                }
                None => out.push('\\'),
            }
        } else {
            out.push(c);
        }
    }
    out
}

/// A parse failure with line/column context. `Play::parse` never panics;
/// every malformed input is an `HhiError`.
#[derive(Debug, Clone)]
pub struct HhiError {
    pub offset: usize,
    pub line: u32,
    pub col: u32,
    pub message: String,
}

impl HhiError {
    pub(crate) fn at(input: &[u8], offset: usize, message: impl Into<String>) -> HhiError {
        let offset = offset.min(input.len());
        let mut line = 1u32;
        let mut col = 1u32;
        for &b in &input[..offset] {
            if b == b'\n' {
                line += 1;
                col = 1;
            } else {
                col += 1;
            }
        }
        HhiError {
            offset,
            line,
            col,
            message: message.into(),
        }
    }
}

impl fmt::Display for HhiError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(
            f,
            "hhi parse error at line {}, col {} (offset {}): {}",
            self.line, self.col, self.offset, self.message
        )
    }
}

impl std::error::Error for HhiError {}

/// One section record of the play, in file order.
#[derive(Debug, Clone)]
pub enum Section {
    Character(Character),
    Chunk(Chunk),
    Map(MapSection),
}

impl Section {
    pub(crate) fn serialize_into(&self, out: &mut Vec<u8>) {
        match self {
            Section::Character(c) => c.serialize_into(out),
            Section::Chunk(c) => c.serialize_into(out),
            Section::Map(m) => m.serialize_into(out),
        }
    }
}

/// A parsed .hhi play: the header plus the section stream.
#[derive(Debug, Clone)]
pub struct Play {
    pub header: Header,
    pub sections: Vec<Section>,
}

impl Play {
    /// Parse a complete .hhi file. Never panics on any input.
    pub fn parse(input: &[u8]) -> Result<Play, HhiError> {
        let mut cur = cursor::Cursor::new(input);
        let header = header::Header::parse(&mut cur)?;
        let mut sections = Vec::new();
        while cur.pos < input.len() {
            let end = cur.boundary_from(cur.pos);
            if input[cur.pos..].starts_with(b"Char:") {
                sections.push(Section::Character(character::Character::parse(&mut cur, end)?));
            } else if input[cur.pos..].starts_with(b"Chunk:") {
                sections.push(Section::Chunk(chunk::Chunk::parse(&mut cur, end)?));
            } else if input[cur.pos..].starts_with(b"Map:") {
                sections.push(Section::Map(map::MapSection::parse(&mut cur, end)?));
            } else {
                return Err(cur.err("expected a section keyword (Char:/Chunk:/Map:)"));
            }
        }
        Ok(Play { header, sections })
    }

    /// Byte-exact re-serialization: a faithful replay of the retained raw
    /// spans (HHI_FORMAT.md:17).
    pub fn serialize(&self) -> Vec<u8> {
        let mut out = Vec::new();
        self.header.serialize_into(&mut out);
        for section in &self.sections {
            section.serialize_into(&mut out);
        }
        out
    }

    /// Character records in file order.
    pub fn characters(&self) -> impl Iterator<Item = &Character> {
        self.sections.iter().filter_map(|s| match s {
            Section::Character(c) => Some(c),
            _ => None,
        })
    }

    /// Chunk records in file order.
    pub fn chunks(&self) -> impl Iterator<Item = &Chunk> {
        self.sections.iter().filter_map(|s| match s {
            Section::Chunk(c) => Some(c),
            _ => None,
        })
    }

    /// Map records in file order.
    pub fn maps(&self) -> impl Iterator<Item = &MapSection> {
        self.sections.iter().filter_map(|s| match s {
            Section::Map(m) => Some(m),
            _ => None,
        })
    }

    /// Total number of scanned `<< ... >>` commands across all chunks.
    pub fn command_count(&self) -> usize {
        self.chunks()
            .map(|c| c.commands().count())
            .sum()
    }

    /// Total number of parsed Map slots across all map records.
    pub fn map_slot_count(&self) -> usize {
        self.maps().map(|m| m.slots.len()).sum()
    }
}
