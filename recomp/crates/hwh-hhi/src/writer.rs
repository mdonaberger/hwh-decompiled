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
//! Byte-exact save: every byte the field grammar does not consume is
//! captured at parse time in RAW file coordinates (`Header::padding`,
//! `Play::orphan`, `Chunk::line_tail`/`raw_prefixes`/`raw_tails`,
//! `MapSection::raw_tail`, `Play::trailing`) and re-emitted verbatim, so a
//! save reproduces the original line ends (`\r\n` vs bare `\r`) and filler
//! bytes exactly. [`write_hhi`] therefore returns `Vec<u8>`. Sections carry
//! a LEADING `\r\n` (that is how the emitter strings are written; every
//! section line in both shipped plays is preceded by `\r\n`), so the file
//! ends with the last section's content and no trailing newline.

use crate::model::{Command, MapSection, Play};

/// Space → `\s`: keeps a free-text string one scanf `%s` token.
fn escape(s: &str) -> String {
    s.replace(' ', "\\s")
}

/// Append UTF-8 text to the byte buffer.
fn push_str(out: &mut Vec<u8>, s: &str) {
    out.extend_from_slice(s.as_bytes());
}

/// Right-justify `value` to `width` (printf `%*d` semantics: wider values
/// print in full, never truncated).
fn push_padded(out: &mut Vec<u8>, value: i32, width: usize) {
    let s = value.to_string();
    for _ in s.len()..width {
        out.push(b' ');
    }
    push_str(out, &s);
}

/// One `<< … >>` command record.
fn write_command(out: &mut Vec<u8>, cmd: &Command) {
    push_str(out, "<<");
    match cmd {
        // Corpus-decoded shot emitter: `<< %2hd …` with width 3 at record
        // positions 5, 6, 12 and 18 (position 1 = the opcode; e.g. bioclass
        // `<< 18 36  3 10  50   8 … 326  30 …`).
        Command::Shot { fields } => {
            const WIDE: [usize; 21] = [
                2, 2, 2, 2, 3, 3, 2, 2, 2, 2, 2, 3, 2, 2, 2, 2, 2, 3, 2, 2, 2,
            ];
            out.push(b' ');
            push_padded(out, 18, WIDE[0]);
            for (i, field) in fields.iter().enumerate() {
                out.push(b' ');
                push_padded(out, *field, WIDE.get(i + 1).copied().unwrap_or(2));
            }
            push_str(out, " >>");
        }
        Command::Title { style, text, post } => {
            // `<< 9 style [\r]text\0 … >>` — the engine strips one leading
            // `\r` escape and reads to the `\0`; the bytes after the style
            // integer (`post`, captured verbatim at parse) carry the escape
            // and the ignored tail. Hand-built records render from `text`.
            if post.is_empty() {
                push_str(out, &format!(" 9 {style} \\r{}\\0 >>", escape(text)));
            } else {
                push_str(out, &format!(" 9 {style}{post} >>"));
            }
        }
        Command::WordReplace {
            surface,
            replacement,
        } => {
            // `<< 17 surface\0 replacement\0 >>` — one separator space
            // between the two scanf tokens (corpus: `minute\s\0 menete\0`).
            push_str(
                out,
                &format!(" 17 {}\\0 {}\\0 >>", escape(surface), escape(replacement)),
            );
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
            push_str(
                out,
                &format!(
                    " 8 {scene_key} {open} {}\\0 {}",
                    escape(title),
                    placements.len()
                ),
            );
            for p in placements {
                push_str(out, &format!(" {} {} {}", p.slot, p.x, p.y));
            }
            push_str(out, " >>");
        }
        Command::Speak { char_id } => push_str(out, &format!(" 7 {char_id} >>")),
        Command::Sound { resource_id } => push_str(out, &format!(" 5 {resource_id} >>")),
        Command::Beat { beat } => push_str(out, &format!(" 13 {beat} >>")),
        Command::Pose { char_id, pose } => {
            push_str(out, &format!(" 1 {char_id} {pose} >>"));
        }
        Command::Mood { char_id, mood } => {
            push_str(out, &format!(" 2 {char_id} {mood} >>"));
        }
        Command::MoveTo { char_id, x, y } => {
            push_str(out, &format!(" 3 {char_id} {x} {y} >>"));
        }
        Command::Facing { char_id, facing } => {
            push_str(out, &format!(" 4 {char_id} {facing} >>"));
        }
        Command::Animate {
            char_id,
            dx,
            dy,
            mode,
        } => {
            push_str(out, &format!(" 15 {char_id} {dx} {dy} {mode} >>"));
        }
        Command::Visibility { char_id, state } => {
            push_str(out, &format!(" 16 {char_id} {state} >>"));
        }
        Command::Action { char_id, count } => {
            push_str(out, &format!(" 19 {char_id} {count} >>"));
        }
        Command::SlotState { slot, state } => {
            push_str(out, &format!(" 12 {slot} {state} >>"));
        }
        Command::Unknown { opcode, args } => {
            push_str(out, &format!(" {opcode}"));
            for arg in args {
                push_str(out, &format!(" {arg}"));
            }
            push_str(out, " >>");
        }
    }
}

/// A chunk body. Parsed chunks (raw spans present, one per command) emit
/// each command's captured leading bytes verbatim, then the rendered
/// record; the last command's captured tail (its trailing free text up to
/// the next section) closes the body — `raw_tails[i] == raw_prefixes[i+1]`,
/// so the tails are emitted once, at the end. Hand-built chunks fall back
/// to the printf law: command records separated by bare `\r`, each
/// immediately followed by its free text.
fn write_chunk_body(out: &mut Vec<u8>, chunk: &crate::model::Chunk) {
    if chunk.raw_prefixes.len() == chunk.commands.len()
        && chunk.raw_tails.len() == chunk.commands.len()
    {
        for (i, (cmd, ..)) in chunk.commands.iter().enumerate() {
            out.extend_from_slice(&chunk.raw_prefixes[i]);
            write_command(out, cmd);
        }
        if let Some(tail) = chunk.raw_tails.last() {
            out.extend_from_slice(tail);
        }
        return;
    }
    let mut first = true;
    for (cmd, text, _) in &chunk.commands {
        if !first {
            out.push(b'\r');
        }
        first = false;
        write_command(out, cmd);
        if let Some(text) = text {
            push_str(out, text);
        }
    }
}

/// Serialize a parsed play back to `.hhi` bytes in the creator engine's
/// printf grammar — byte-for-byte what [`crate::parse`] read, for any file
/// saved by the creator. Sections are emitted in original file order
/// (`MapSection::line_offset` / `Chunk::body_offset`); the bytes the field
/// grammar does not consume are re-emitted verbatim from the raw-capture
/// fields.
pub fn write_hhi(doc: &Play) -> Vec<u8> {
    let mut out: Vec<u8> = Vec::new();
    let mut s = String::new();

    // Header: nine fields, each followed by one space (`Header: %hd %ld %ld
    // %hd ` + `%hd `×5), then the padding block verbatim (raw bytes — it can
    // carry non-UTF-8 filler), then the orphan span (bioclass's stray `Ma`
    // line), also verbatim.
    s.push_str("Header:");
    for field in &doc.header.fields {
        s.push(' ');
        s.push_str(&field.to_string());
    }
    s.push(' ');
    out.extend_from_slice(s.as_bytes());
    out.extend_from_slice(&doc.header.padding);
    out.extend_from_slice(&doc.orphan);

    // Cast definitions. Both shipped plays end the line on the costume
    // column — no trailing space after the last `%hd`.
    for c in &doc.chars {
        s.clear();
        s.push_str("\r\nChar: ");
        s.push_str(&format!(
            "{} {} {}\\0 {} {} {} {} {} {}",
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
        out.extend_from_slice(s.as_bytes());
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
                s.clear();
                s.push_str("\r\nMap: ");
                out.extend_from_slice(s.as_bytes());
                for (i, slot) in section.slots.iter().enumerate() {
                    s.clear();
                    s.push_str(&format!(
                        "<<{} {} {} {}>>",
                        slot.offset, slot.length, slot.char_id, slot.slot_type
                    ));
                    out.extend_from_slice(s.as_bytes());
                    // Slots ride `>>`-space separated; after the last one the
                    // captured raw tail carries the spacing when present
                    // (a script tail, or the single space before the
                    // sentinel / section break).
                    if i + 1 < section.slots.len() || section.raw_tail.is_empty() {
                        out.push(b' ');
                    }
                }
                out.extend_from_slice(&section.raw_tail);
            }
            Section::Chunk(chunk) => {
                s.clear();
                s.push_str("\r\nChunk: ");
                s.push_str(&chunk.index.to_string());
                out.extend_from_slice(s.as_bytes());
                // Chunk-line tail: the captured raw bytes between the index
                // and the body (` \r` v110 / ` ` v100); the version-derived
                // separator is the hand-built fallback.
                if chunk.line_tail.is_empty() {
                    s.clear();
                    s.push(' ');
                    out.extend_from_slice(s.as_bytes());
                    // Version-100 plays ride the body on the chunk line; the
                    // v110 writer emits a bare `\r` separator first.
                    if doc.header.fields[0] != 100 {
                        out.push(b'\r');
                    }
                } else {
                    out.extend_from_slice(&chunk.line_tail);
                }
                write_chunk_body(&mut out, chunk);
            }
        }
    }

    // The EOF sentinel, verbatim (the creator's final `\x00`).
    out.extend_from_slice(&doc.trailing);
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

        // The written bytes open with the writer-string prefix shape.
        assert!(
            written.starts_with(b"Header: 110 "),
            "written text must open with `Header: 110 ` prefix, got {:?}",
            &written[..48.min(written.len())]
        );

        let second = parse(&written).expect("rewritten bioclass.hhi parses");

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
        assert_eq!(
            (a.slot, &a.name, a.gender, a.body_type, a.costume),
            (b.slot, &b.name, b.gender, b.body_type, b.costume),
            "first Char line"
        );
        assert_eq!(first.chunks.len(), second.chunks.len(), "chunk count");
        for (x, y) in first.chunks.iter().zip(second.chunks.iter()) {
            assert_eq!(x.index, y.index, "chunk index");
            assert_eq!(x.commands, y.commands, "chunk commands + free text");
        }
        assert_eq!(
            first.map_sections.len(),
            second.map_sections.len(),
            "map section count"
        );
        assert_map_equal(&first.map, &second.map, "map slots");
    }

    /// demo.hhi rides the same grammar. Its 0xF1 padding filler is not
    /// UTF-8; the padding block is captured raw and re-emitted byte-exactly,
    /// so the whole file round-trips (fields asserted individually anyway).
    #[test]
    fn demo_round_trip_fields() {
        let first = parse(&load("demo.hhi")).expect("demo.hhi parses");
        let written = write_hhi(&first);
        assert!(written.starts_with(b"Header: 110 "), "prefix shape");
        let second = parse(&written).expect("rewritten demo.hhi parses");

        assert_eq!(first.header.fields, second.header.fields, "header fields");
        assert_eq!(
            first.header.padding, second.header.padding,
            "padding block byte-exact"
        );
        assert_eq!(first.header.total_length(), second.header.total_length());
        assert_eq!(first.chars.len(), second.chars.len(), "char count");
        assert_chars_equal(&first.chars, &second.chars, "chars");
        assert_eq!(first.chunks.len(), second.chunks.len(), "chunk count");
        for (x, y) in first.chunks.iter().zip(second.chunks.iter()) {
            assert_eq!(x.commands, y.commands, "chunk commands + free text");
        }
        assert_map_equal(&first.map, &second.map, "map slots");
    }

    /// The byte-exact save, file 1 of 2: `write_hhi(parse(bytes)) == bytes`.
    #[test]
    fn bioclass_save_is_byte_exact() {
        let bytes = load("bioclass.hhi");
        let play = parse(&bytes).expect("bioclass.hhi parses");
        assert_eq!(
            write_hhi(&play),
            bytes,
            "write_hhi(parse(bioclass)) == bioclass.hhi"
        );
    }

    /// The byte-exact save, file 2 of 2: `write_hhi(parse(bytes)) == bytes`.
    #[test]
    fn demo_save_is_byte_exact() {
        let bytes = load("demo.hhi");
        let play = parse(&bytes).expect("demo.hhi parses");
        assert_eq!(
            write_hhi(&play),
            bytes,
            "write_hhi(parse(demo)) == demo.hhi"
        );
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
        let second = parse(&written).expect("rewritten snippet parses");
        // The arm-timing offsets (CuedCommand.2) ride the source byte
        // positions — the rewritten snippet reflows the header, so the
        // commands compare on (command, cue text) only.
        let cmds = |p: &crate::model::Play| -> Vec<_> {
            p.chunks[0]
                .commands
                .iter()
                .map(|(c, t, _)| (c.clone(), t.clone()))
                .collect()
        };
        assert_eq!(cmds(&first), cmds(&second), "opening token");
        assert_map_equal(&first.map, &second.map, "map slots");
    }
}
