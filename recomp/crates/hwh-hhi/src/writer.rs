//! Byte-oriented `.hhi` writer — the inverse of [`crate::parse`], mirroring
//! the creator engine's printf grammar (MAIN16.DLL seg 11c0; FINDINGS.md
//! "EDITOR-LANE RECON": the editor saves .hhi itself with strings that
//! byte-match the reader templates).
//!
//! Writer strings (seg 11c0 file offsets, verified against `iso_extract/MAIN16.DLL`):
//! - `Header: %hd %ld %ld %hd ` @ 0x12d4 + `%hd ` @ 0x12ed — the header head
//!   carries the first four fields, the remaining five ride the `%hd `
//!   continuation; every field is followed by one space.
//! - `\r\nChar: %hd %hd %s %hd %hd %hd %hd %hd %hd ` @ 0x0713 — the `%s`
//!   name keeps its `\s` escapes and gains the literal `\0` terminator.
//! - `\r\nChunk: %hd ` @ 0x052a, bare `\r` @ 0x051a as the body separator.
//!   Version-100 plays ride the body directly on the chunk line
//!   (`Chunk: 0 <<  8 26  1 Title… >>`); version-110 plays emit `\r` first.
//! - `\r\nMap: ` @ 0x2280, `<<` @ 0x2287, `>> ` @ 0x228a — one `<<a b c d>> `
//!   group per slot, exactly as both shipped plays render them.
//!
//! Sections carry a LEADING `\r\n` (that is how the emitter strings are
//! written), so the file ends with the last section's text and no trailing
//! newline — both shipped plays end that way.
//!
//! Command bodies: the reader is whitespace-insensitive inside `<< >>`
//! (`parse.rs` splits on whitespace), so any spacing re-parses to the same
//! AST. The emitters still follow the corpus-decoded grammar: `<< %2hd …`
//! with width 3 at positions 5, 6, 12 and 18 for the opcode-18 shot record
//! (reproduces all 18 corpus shot lines byte-for-byte), single-space `%hd`
//! fields for the integer commands, and the `\s`-escaped `\0`-terminated
//! scanf tokens for the string commands (9/8/17).
//!
//! The header padding block is stored raw (`Header.padding`); a `.hhi`'s
//! padding can carry non-UTF-8 filler bytes (demo.hhi pads with 0xF1), and
//! [`String`] cannot hold those, so the padding goes through
//! `String::from_utf8_lossy`. Field-level data is unaffected; demo-style
//! filler therefore round-trips as replacement characters (bioclass-style
//! padding — NULs, control bytes and ASCII — is byte-exact).

use crate::model::{Command, MapSection, Play};

/// Space → `\s`: keeps a free-text string one scanf `%s` token.
fn escape(s: &str) -> String {
    s.replace(' ', "\\s")
}

/// Right-justify `value` to `width` (printf `%*d` semantics: wider values
/// print in full, never truncated).
fn push_padded(out: &mut String, value: i32, width: usize) {
    let s = value.to_string();
    for _ in s.len()..width {
        out.push(' ');
    }
    out.push_str(&s);
}

/// One `<< … >>` command record.
fn write_command(out: &mut String, cmd: &Command) {
    out.push_str("<<");
    match cmd {
        // Corpus-decoded shot emitter: `<< %2hd …` with width 3 at record
        // positions 5, 6, 12 and 18 (position 1 = the opcode; e.g. bioclass
        // `<< 18 36  3 10  50   8 … 326  30 …`).
        Command::Shot { fields } => {
            const WIDE: [usize; 21] = [
                2, 2, 2, 2, 3, 3, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 3, 2, 2, 2,
            ];
            out.push(' ');
            push_padded(out, 18, WIDE[0]);
            for (i, field) in fields.iter().enumerate() {
                out.push(' ');
                push_padded(out, *field, WIDE.get(i + 1).copied().unwrap_or(2));
            }
            out.push_str(" >>");
        }
        Command::Title { style, text } => {
            // `<< 9 style \rTitle\0 … >>` — the engine strips one leading
            // `\r` escape and reads to the `\0`; nothing after it re-parses.
            out.push_str(&format!(" 9 {style} \\r{}\\0 >>", escape(text)));
        }
        Command::WordReplace {
            surface,
            replacement,
        } => {
            // `<< 17 surface\0 replacement\0 >>`
            out.push_str(&format!(" 17 {}\\0{}\\0 >>", escape(surface), escape(replacement)));
        }
        Command::Opening {
            scene_key,
            open,
            title,
            placements,
        } => {
            // `<< 8 sceneKey open Title\0 count (slot x y)×count >>` — no
            // `\r` before the title: parse_opening keeps any prefix in the
            // text, so the stored title must re-emit verbatim.
            out.push_str(&format!(
                " 8 {scene_key} {open} {}\\0 {}",
                escape(title),
                placements.len()
            ));
            for p in placements {
                out.push_str(&format!(" {} {} {}", p.slot, p.x, p.y));
            }
            out.push_str(" >>");
        }
        Command::Speak { char_id } => out.push_str(&format!(" 7 {char_id} >>")),
        Command::Sound { resource_id } => out.push_str(&format!(" 5 {resource_id} >>")),
        Command::Beat { beat } => out.push_str(&format!(" 13 {beat} >>")),
        Command::Pose { char_id, pose } => {
            out.push_str(&format!(" 1 {char_id} {pose} >>"));
        }
        Command::Mood { char_id, mood } => {
            out.push_str(&format!(" 2 {char_id} {mood} >>"));
        }
        Command::MoveTo { char_id, x, y } => {
            out.push_str(&format!(" 3 {char_id} {x} {y} >>"));
        }
        Command::Facing { char_id, facing } => {
            out.push_str(&format!(" 4 {char_id} {facing} >>"));
        }
        Command::Animate {
            char_id,
            dx,
            dy,
            mode,
        } => {
            out.push_str(&format!(" 15 {char_id} {dx} {dy} {mode} >>"));
        }
        Command::Visibility { char_id, state } => {
            out.push_str(&format!(" 16 {char_id} {state} >>"));
        }
        Command::Action { char_id, count } => {
            out.push_str(&format!(" 19 {char_id} {count} >>"));
        }
        Command::SlotState { slot, state } => {
            out.push_str(&format!(" 12 {slot} {state} >>"));
        }
        Command::Unknown { opcode, args } => {
            out.push_str(&format!(" {opcode}"));
            for arg in args {
                out.push_str(&format!(" {arg}"));
            }
            out.push_str(" >>");
        }
    }
}

/// A chunk body: command records separated by bare `\r`, each immediately
/// followed by its free text. The reader trims separator line ends off the
/// text, so this re-parses to the identical command/text pairing.
fn write_chunk_body(out: &mut String, chunk: &crate::model::Chunk) {
    let mut first = true;
    for (cmd, text) in &chunk.commands {
        if !first {
            out.push('\r');
        }
        first = false;
        write_command(out, cmd);
        if let Some(text) = text {
            out.push_str(text);
        }
    }
}

/// Serialize a parsed play back to `.hhi` text in the creator engine's
/// printf grammar. Sections are emitted in original file order
/// (`MapSection::line_offset` / `Chunk::body_offset`).
pub fn write_hhi(doc: &Play) -> String {
    let mut out = String::new();

    // Header: nine fields, each followed by one space (`Header: %hd %ld %ld
    // %hd ` + `%hd `×5), then the padding block verbatim.
    out.push_str("Header:");
    for field in &doc.header.fields {
        out.push(' ');
        out.push_str(&field.to_string());
    }
    out.push(' ');
    out.push_str(&String::from_utf8_lossy(&doc.header.padding));

    // Cast definitions.
    for c in &doc.chars {
        out.push_str("\r\nChar: ");
        out.push_str(&format!(
            "{} {} {}\\0 {} {} {} {} {} {} ",
            c.slot,
            c.display_id,
            c.raw_name,
            c.gender,
            c.body_type,
            c.voice_type,
            c.pose_group,
            c.reserved,
            c.costume
        ));
    }

    // Chunks and Map sections interleaved in original file order.
    enum Section<'a> {
        Map(&'a MapSection),
        Chunk(&'a crate::model::Chunk),
    }
    let mut items: Vec<(usize, Section<'_>)> = Vec::new();
    for section in &doc.map_sections {
        items.push((section.line_offset, Section::Map(section)));
    }
    for chunk in &doc.chunks {
        items.push((chunk.body_offset, Section::Chunk(chunk)));
    }
    items.sort_by_key(|(key, _)| *key);

    for (_, item) in items {
        match item {
            Section::Map(section) => {
                out.push_str("\r\nMap: ");
                for slot in &section.slots {
                    out.push_str(&format!(
                        "<<{} {} {} {}>> ",
                        slot.offset, slot.length, slot.char_id, slot.slot_type
                    ));
                }
            }
            Section::Chunk(chunk) => {
                out.push_str("\r\nChunk: ");
                out.push_str(&chunk.index.to_string());
                out.push(' ');
                // Version-100 plays ride the body on the chunk line; the
                // v110 writer emits a bare `\r` separator first.
                if doc.header.fields[0] != 100 {
                    out.push('\r');
                }
                write_chunk_body(&mut out, chunk);
            }
        }
    }

    out
}

#[cfg(test)]
mod tests {
    use super::write_hhi;
    use crate::model::{CharDef, MapSlot};
    use crate::parse;
    use std::path::PathBuf;

    fn repo_root() -> PathBuf {
        PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../..")
            .canonicalize()
            .expect("repo root")
    }

    fn load(name: &str) -> Vec<u8> {
        std::fs::read(repo_root().join(name)).unwrap_or_else(|e| panic!("read {name}: {e}"))
    }

    fn assert_chars_equal(a: &[CharDef], b: &[CharDef], what: &str) {
        assert_eq!(a.len(), b.len(), "{what}: char count");
        for (x, y) in a.iter().zip(b.iter()) {
            assert_eq!(x.slot, y.slot, "{what}: Char slot");
            assert_eq!(x.display_id, y.display_id, "{what}: Char display_id");
            assert_eq!(x.cast_id, y.cast_id, "{what}: Char cast_id");
            assert_eq!(x.raw_name, y.raw_name, "{what}: Char raw_name");
            assert_eq!(x.name, y.name, "{what}: Char name");
            assert_eq!(x.gender, y.gender, "{what}: Char gender");
            assert_eq!(x.body_type, y.body_type, "{what}: Char body_type");
            assert_eq!(x.voice_type, y.voice_type, "{what}: Char voice_type");
            assert_eq!(x.pose_group, y.pose_group, "{what}: Char pose_group");
            assert_eq!(x.reserved, y.reserved, "{what}: Char reserved");
            assert_eq!(x.costume, y.costume, "{what}: Char costume");
        }
    }

    fn assert_map_equal(a: &[MapSlot], b: &[MapSlot], what: &str) {
        assert_eq!(a.len(), b.len(), "{what}: map slot count");
        for (x, y) in a.iter().zip(b.iter()) {
            assert_eq!(x, y, "{what}: map slot");
        }
    }

    /// The ticket's round trip: parse bioclass.hhi → write → parse again →
    /// ASTs equal on the header fields, chunk count, and first Char line.
    #[test]
    fn bioclass_round_trip() {
        let first = parse(&load("bioclass.hhi")).expect("bioclass.hhi parses");
        let written = write_hhi(&first);

        // The written text opens with the writer-string prefix shape.
        let first_line: String = written.lines().next().unwrap_or("").into();
        println!("written first line: {first_line:?}");
        assert!(
            written.starts_with("Header: 110 "),
            "written text must open with `Header: 110 ` prefix, got {first_line:?}"
        );

        let second = parse(written.as_bytes()).expect("rewritten bioclass.hhi parses");

        assert_eq!(first.header.fields, second.header.fields, "header fields");
        assert_eq!(
            first.header.padding, second.header.padding,
            "header padding block (byte-exact: bioclass padding is UTF-8)"
        );
        assert_eq!(first.chars.len(), second.chars.len(), "char count");
        assert_chars_equal(&first.chars, &second.chars, "chars");
        // First Char line in full (the ticket's named assertion).
        let a = &first.chars[0];
        let b = &second.chars[0];
        assert_eq!((a.slot, &a.name, a.gender, a.body_type, a.costume),
                   (b.slot, &b.name, b.gender, b.body_type, b.costume),
                   "first Char line");
        assert_eq!(first.chunks.len(), second.chunks.len(), "chunk count");
        for (x, y) in first.chunks.iter().zip(second.chunks.iter()) {
            assert_eq!(x.index, y.index, "chunk index");
            assert_eq!(x.commands, y.commands, "chunk commands + free text");
        }
        assert_eq!(first.map_sections.len(), second.map_sections.len(), "map section count");
        assert_map_equal(&first.map, &second.map, "map slots");
    }

    /// demo.hhi rides the same grammar; its 0xF1 padding filler is not
    /// UTF-8 and goes through `from_utf8_lossy`, so the padding block is
    /// excluded from the equality while every field must round-trip.
    #[test]
    fn demo_round_trip_fields() {
        let first = parse(&load("demo.hhi")).expect("demo.hhi parses");
        let written = write_hhi(&first);
        assert!(written.starts_with("Header: 110 "), "prefix shape");
        let second = parse(written.as_bytes()).expect("rewritten demo.hhi parses");

        assert_eq!(first.header.fields, second.header.fields, "header fields");
        assert_eq!(first.header.total_length(), second.header.total_length());
        assert_eq!(first.chars.len(), second.chars.len(), "char count");
        assert_chars_equal(&first.chars, &second.chars, "chars");
        assert_eq!(first.chunks.len(), second.chunks.len(), "chunk count");
        for (x, y) in first.chunks.iter().zip(second.chunks.iter()) {
            assert_eq!(x.commands, y.commands, "chunk commands + free text");
        }
        assert_map_equal(&first.map, &second.map, "map slots");
    }

    /// The v100 opening token re-parses to the same Opening command.
    #[test]
    fn opening_token_round_trip() {
        let raw = b"Header: 100 990 205 5 0 13 1 0 0 \x00\
             \r\nChar: 0 0 Narrator\\0 2 1 1 6 0 0 \
             \r\nChunk: 0 <<  8 26  1 Braindead\\sin\\sthe\\sO.R.\\0 2 1 -67 160 2 320 160 >>\
             \r\nMap: <<128 34 0 1>> <<-1 205 0 4>> ";
        let first = parse(raw).expect("v100 snippet parses");
        let written = write_hhi(&first);
        let second = parse(written.as_bytes()).expect("rewritten snippet parses");
        assert_eq!(first.chunks[0].commands, second.chunks[0].commands, "opening token");
        assert_map_equal(&first.map, &second.map, "map slots");
    }
}
