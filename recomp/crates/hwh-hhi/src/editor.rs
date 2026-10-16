//! Editor document model — the cast/stage operations that mutate a
//! [`Play`] through the recorder shapes of MAIN16.DLL seg 1148.
//!
//! # The recorder funnel (decomp `main16_raw.c`)
//!
//! Every editor stage operation reaches one append funnel,
//! `FUN_1148_1829` (`main16_raw.c:24681`):
//!
//! 1. **Gate.** Each recorder first runs the shared permission/reference
//!    gate `FUN_1148_133e` (`main16_raw.c:24338`; called from the
//!    recorders at `:25494`, `:25686`, `:26290`) and **aborts without
//!    appending** when it returns nonzero (`:25494-25497` in the speak
//!    recorder). The gate resolves the target reference and rejects a
//!    mismatched one (the `Bad reference number` path, `:24816`).
//! 2. **Opcode-first arg block.** The recorder stores the opcode constant
//!    before the argument words: `7` (Speak) in the speak recorder
//!    `FUN_1148_22ee` at `main16_raw.c:25599`, `2` (Set mood) in
//!    `FUN_1148_24cb` at `:25776`, `0x13` = 19 (Set actor state) in
//!    `FUN_1148_2dee` at `:26376`.
//! 3. **Funnel append.** `FUN_1148_1829` dispatches on its instruction
//!    flag: EventToken append (`FUN_1148_1b16`, `main16_raw.c:24911` —
//!    constructs a token with the `needed to construct a EventToken`
//!    string at `:24965` and the `<< %hd %hd %hd %hd %hd >>` serializer
//!    at `:25000`) or instruction append (`FUN_1148_196e`,
//!    `main16_raw.c:24728`).
//! 4. **Bounds law.** Both append paths index-check the target array
//!    before writing — `FUN_1148_1b16`'s loop head
//!    `count == 0 || limit <= index` fails into the
//!    `Bad index for RefArrayBase` error at `main16_raw.c:25025` — and
//!    bump the running indices only after a successful insert
//!    (`FUN_1148_196e`'s `+= 1` bookkeeping).
//!
//! `EditorDoc` mirrors that law: **validate, then push** — the gate first
//! ([`EditError::DuplicateSlot`] ports the reference-resolution gate; the
//! demo-roster and read-only halves of `FUN_1148_133e` are UI/process
//! state that does not exist in a parsed [`Play`]), then the array
//! ([`EditError::NoSuchChunk`] ports the `RefArrayBase` bounds law), then
//! the append itself.
//!
//! # Staleness contract
//!
//! A mutation changes section content but not the recorded geometry:
//! `Chunk::body_offset`/`body_len`, the `Map` slots' absolute spans and
//! the header's `total_length`/`chunk_length` all describe the buffer the
//! play was parsed from. [`crate::write_hhi`] re-serializes from the AST
//! (emitting Map slots verbatim), so the fields above are stale until the
//! save-side recompute, which lives outside this crate.

use crate::model::{CharDef, Command, CuedCommand, Play};

/// Why an editor mutation was rejected.
///
/// Each variant ports one decomp check; see the module docs for the
/// anchor per check.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum EditError {
    /// `FUN_1148_133e`'s reference resolution (`main16_raw.c:24816`
    /// `Bad reference number`): the requested cast slot is already
    /// occupied — the cast is keyed by slot (`Play::char_by_slot`).
    DuplicateSlot { slot: i32 },
    /// `FUN_1148_1b16`'s RefArray bounds law (`main16_raw.c:25025`
    /// `Bad index for RefArrayBase`): the chunk index is outside
    /// `0..Play::chunks.len()`.
    NoSuchChunk { chunk_ix: usize, chunks: usize },
}

/// A play opened for editing: the parsed AST plus the recorder-shaped
/// mutations.
#[derive(Clone, Debug)]
pub struct EditorDoc {
    doc: Play,
}

impl EditorDoc {
    /// Open a parsed play for editing.
    pub fn new(doc: Play) -> Self {
        EditorDoc { doc }
    }

    /// The parsed play (read side).
    pub fn play(&self) -> &Play {
        &self.doc
    }

    /// Consume the editor, yielding the mutated play for serialization.
    pub fn into_play(self) -> Play {
        self.doc
    }

    /// Append a cast definition to the Char section.
    ///
    /// Recorder shape: `FUN_1148_133e` gate first — here, the slot must
    /// be unoccupied (slot 0 is the Narrator's; see `model::CharDef`) —
    /// then the push. The header's `numChars` count (field 5;
    /// `HHI_FORMAT.md` §Header, demo.hhi: 13 fields ↔ 13 `Char:` lines)
    /// is bumped to keep the count consistent with the cast.
    pub fn add_char(&mut self, def: CharDef) -> Result<(), EditError> {
        // Gate (FUN_1148_133e's reference resolution): reject an
        // occupied slot without touching the document.
        if self.doc.char_by_slot(def.slot).is_some() {
            return Err(EditError::DuplicateSlot { slot: def.slot });
        }
        self.doc.chars.push(def);
        self.doc.header.fields[5] = self.doc.chars.len() as i32;
        Ok(())
    }

    /// Append a recorded stage operation to chunk `chunk_ix`'s command
    /// list.
    ///
    /// Recorder shape: the bounds law first (`FUN_1148_1b16`,
    /// `main16_raw.c:25025`) — `chunk_ix` must index an existing chunk —
    /// then the push of the opcode-first record as a command with no
    /// trailing text (`CuedCommand`). The appended command lands at the
    /// end of the chunk's command list: a new recording, not a rewrite.
    pub fn record_op(&mut self, chunk_ix: usize, cmd: Command) -> Result<(), EditError> {
        // Bounds law (Bad index for RefArrayBase): validate before push.
        if chunk_ix >= self.doc.chunks.len() {
            return Err(EditError::NoSuchChunk {
                chunk_ix,
                chunks: self.doc.chunks.len(),
            });
        }
        let cue: CuedCommand = (cmd, None);
        self.doc.chunks[chunk_ix].commands.push(cue);
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::{EditError, EditorDoc};
    use crate::model::{CharDef, Command, Play};
    use crate::{parse, write_hhi};

    /// A minimal v110 play: header, the Narrator, one chunk with one
    /// cued sound command. Built by parsing source text (not struct
    /// literals) so the fixture stays valid as `model.rs` grows fields.
    fn minimal_play() -> Play {
        const SOURCE: &[u8] = b"Header: 110 0 0 5 0 1 0 0 0 \r\n\
             Char: 0 0 Narrator\\0 1 0 1 0 0 0 \r\n\
             Chunk: 0 \r<< 5 1538 >>A quiet hum.";
        parse(SOURCE).expect("minimal fixture parses")
    }

    fn zoe() -> CharDef {
        CharDef {
            slot: 3,
            display_id: "12".into(),
            cast_id: 12,
            // Escaped-space name must survive the serialize/reparse loop
            // (`Mr.\sSternwell` law, tests/parser.rs).
            raw_name: "Zoe\\sB".into(),
            name: "Zoe B".into(),
            gender: 2,
            body_type: 3,
            voice_type: 4,
            pose_group: 1,
            reserved: 0,
            costume: 2,
        }
    }

    #[test]
    fn add_char_round_trips_through_write_and_reparse() {
        let mut doc = EditorDoc::new(minimal_play());
        doc.add_char(zoe()).expect("fresh slot is accepted");

        let written = write_hhi(&doc.into_play());
        let reparsed = parse(written.as_bytes()).expect("mutated play re-parses");

        let added = reparsed
            .char_by_slot(3)
            .expect("appended cast member observable after round-trip");
        assert_eq!(added.name, "Zoe B");
        assert_eq!(added.raw_name, "Zoe\\sB");
        assert_eq!(added.cast_id, 12);
        assert_eq!(added.gender, 2);
        assert_eq!(added.costume, 2);
        // The pre-existing cast and the header count ride along.
        assert!(reparsed.char_by_slot(0).is_some(), "Narrator kept");
        assert_eq!(reparsed.header.num_chars(), 2, "numChars tracks the cast");
    }

    #[test]
    fn add_char_rejects_occupied_slot_without_mutating() {
        let mut doc = EditorDoc::new(minimal_play());
        let before = write_hhi(doc.play());

        let err = doc
            .add_char(CharDef {
                slot: 0,
                ..zoe()
            })
            .expect_err("slot 0 is the Narrator's");
        assert_eq!(err, EditError::DuplicateSlot { slot: 0 });

        let after = write_hhi(doc.play());
        assert_eq!(before, after, "rejected mutation leaves the document untouched");
    }

    #[test]
    fn record_op_appends_and_round_trips() {
        let mut doc = EditorDoc::new(minimal_play());
        // Op 2: the FUN_1148_24cb recorder (`main16_raw.c:25776`).
        doc.record_op(0, Command::Mood { char_id: 3, mood: 4 })
            .expect("chunk 0 exists");
        // Op 19: the FUN_1148_2dee recorder (`main16_raw.c:26376`).
        doc.record_op(0, Command::Action { char_id: 3, count: 2 })
            .expect("chunk 0 exists");

        let written = write_hhi(&doc.into_play());
        assert!(written.contains("<< 2 3 4 >>"), "mood record serialized: {written}");
        assert!(written.contains("<< 19 3 2 >>"), "action record serialized: {written}");

        let reparsed = parse(written.as_bytes()).expect("mutated play re-parses");
        let commands = &reparsed.chunks[0].commands;
        assert_eq!(
            commands[0],
            (Command::Sound { resource_id: 1538 }, Some("A quiet hum.".into())),
            "the pre-existing command and its cue are preserved as the prefix"
        );
        assert_eq!(commands[1], (Command::Mood { char_id: 3, mood: 4 }, None));
        assert_eq!(commands[2], (Command::Action { char_id: 3, count: 2 }, None));
        assert_eq!(commands.len(), 3);
    }

    #[test]
    fn record_op_rejects_out_of_range_chunk_without_mutating() {
        let mut doc = EditorDoc::new(minimal_play());
        let before = write_hhi(doc.play());

        let err = doc
            .record_op(7, Command::Beat { beat: 1 })
            .expect_err("chunk 7 does not exist");
        assert_eq!(
            err,
            EditError::NoSuchChunk { chunk_ix: 7, chunks: 1 }
        );

        let after = write_hhi(doc.play());
        assert_eq!(before, after, "rejected mutation leaves the document untouched");
    }
}
