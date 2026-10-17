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
//! (emitting Map slots verbatim), so the fields above are stale until
//! [`recompute`] runs.
//!
//! # The save-side recompute law ([`recompute`])
//!
//! **The 1994 engine recomputes at save; it does not maintain the
//! geometry incrementally per edit.** Decomp evidence:
//!
//! - The editor's mutation path never touches byte geometry. Every stage
//!   operation funnels through `FUN_1148_1829` (`main16_raw.c:24681`) →
//!   gate `FUN_1148_133e` (`:24338`) → append `FUN_1148_196e` (`:24728`)
//!   or the EventToken constructor `FUN_1148_1b16` (`:24911`), which
//!   formats each recorded token with the `<< %hd %hd %hd %hd %hd >>`
//!   template (`s_<<__hd__hd__hd__hd__hd_>>_11c0_1b7f`, referenced at
//!   `main16_raw.c:25000`) into a token array. No function on that path
//!   reads or writes a Map span or a header length. (The UI dialog layer
//!   above the save — e.g. `FUN_1138_02d2`, `main16_raw.c:21643`, the
//!   Save-As dialog constructor — only wires menu handlers; the pooled
//!   11c0 string tables it stores carry the emitter templates, not the
//!   law.)
//! - The loader is a linear scan of the whole text buffer
//!   (`FUN_1148_11e1`, `main16_raw.c:24180`; the
//!   `token is not in textbuffer` error at `:24290`), so Map position in
//!   the file is irrelevant and the spans are absolute raw-buffer
//!   offsets (parse.rs module docs, ticket 007/008).
//!
//! The saved buffer itself is the proof of what the save recomputes.
//! Both shipped plays were saved by MAIN16's editor; measuring their
//! bytes against their own header fields gives one uniform law
//! (demo.hhi 3285 bytes, bioclass.hhi 6255 bytes, byte-verified):
//!
//! - `Header` field 1 `total_length` = the raw byte offset of the FIRST
//!   `\r\nMap:` line — the length of the header + cast + chunk-script
//!   region that precedes the Map directory (demo: 3047 = the
//!   `\r\nMap:` at 3047; bioclass: 566 = the `\r\nMap:` at 566).
//! - `Header` field 2 `chunk_length` = the emitted length of the FIRST
//!   Map section's line prefix + slot table (demo: `[3047..3284)` =
//!   237; bioclass: `[566..806)` = 240 — in both files exactly the
//!   `\r\nMap: ` prefix plus the slot groups, excluding any inline
//!   script riding the Map line's raw tail).
//! - Map type-1 slot (charId *k*) = the FULL raw span of the
//!   `\r\nChar: *k*` line, from its leading `\r\n` to the next
//!   `\r\n` (demo `<<128 35 0 1>>`, bioclass `<<128 34 0 1>>`).
//! - Map type-2 slot = an ACT REGION re-anchored by landmark identity.
//!   The corpus carries two flavors (all three instances byte-verified):
//!   the script flavor runs from the first `\r\nChunk:` line to the next
//!   Map line or end-of-content (demo `<<551 2496 0 2>>` ends at 3047 =
//!   the Map line; bioclass map 1 `<<3524 2730 0 2>>` ends at 6254 =
//!   pre-sentinel EOF); the directory flavor runs from the PREVIOUS Map
//!   line to the own section's line (bioclass map 2 `<<566 2721 0 2>>` =
//!   `[566..3287)`, covering map 1's line with its inline act script).
//!   recompute recognizes which landmark a stale span anchors to and
//!   re-measures that region; a span that matches no landmark is left
//!   stale rather than guessed.
//! - Map type-4 slot = the NEXT Map line's span (offset = its `\r\n`
//!   start, length = line start through the end of its slot table —
//!   bioclass Map 1 `<<3287 237 0 4>>` = `[3287..3524)`); the LAST
//!   section carries offset `-1` and its own span by the same rule
//!   (bioclass Map 2 `<<-1 237 0 4>>`). demo's on-disk sentinel value
//!   (235, keyword-anchored) deviates from bioclass's line-anchored
//!   237 by exactly the `\r\n` — the two shipped saves disagree on
//!   that one value; recompute uses the line-anchored rule uniformly,
//!   which is the rule demo's own `chunk_length` (237) agrees with.
//!
//! [`recompute`] derives every field above from the CURRENT content by
//! serializing the document (`write_hhi`), measuring the produced
//! buffer — the same scan-your-own-output move as the original save —
//! and writing the values back. Because field 1/2 digit widths shift
//! every downstream offset, the derive-and-measure step iterates to a
//! fixpoint (bounded; sane documents converge in 1–2 passes).
//!
//! Scope: geometry only. The raw captures (`Header::padding`,
//! `Chunk::raw_prefixes`/`raw_tails`, `MapSection::raw_tail`,
//! `Play::trailing`) are CONTENT, not geometry, and are left as
//! captured; the current emitter does not read them back. Type-2 slot
//! *membership* (which section carries the slot) is preserved — the
//! corpus pairing is file-specific (demo: the Map follows the chunks;
//! bioclass: the Map precedes its act), so only slot VALUES are
//! recomputed, never added or dropped.

use crate::model::{CharDef, Command, CuedCommand, MapSlot, Play};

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
        let cue: CuedCommand = (cmd, None, 0);
        self.doc.chunks[chunk_ix].commands.push(cue);
        Ok(())
    }

    /// Recompute the save-side geometry of the wrapped play
    /// ([`recompute`]).
    pub fn recompute(&mut self) {
        recompute(&mut self.doc);
    }
}

/// Maximum derive-and-measure passes. Each pass can only grow the header
/// field digit widths toward their final size, so sane documents converge
/// in 1–2 passes; the cap only guards pathological width oscillation.
const RECOMPUTE_PASSES: usize = 16;

/// Recompute the save-side offset/length geometry of `doc` in place: the
/// header `total_length`/`chunk_length`, every `MapSlot` offset/length,
/// `Chunk::body_offset`/`body_len` and `MapSection::line_offset` — all
/// derived from the document's CURRENT content per the law in the module
/// docs. Leaves the raw content captures untouched. If the mutated
/// document cannot be serialized back into a parsable buffer (a writer
/// invariant violation), the document is left unchanged.
pub fn recompute(doc: &mut Play) {
    // The stale values describe the buffer the play was parsed from;
    // they are the landmark table for span re-anchoring and must not
    // drift while the derive-and-measure loop converges.
    let old_map_starts = old_map_line_starts(doc);
    let old_slots: Vec<Vec<MapSlot>> = doc.map_sections.iter().map(|s| s.slots.clone()).collect();
    for _ in 0..RECOMPUTE_PASSES {
        let raw = crate::write_hhi(doc);
        let measured = match measure(&raw, doc, &old_map_starts, &old_slots) {
            Some(m) => m,
            // serialize→parse is a writer invariant (writer.rs round-trip
            // tests); an unparsable buffer means corrupt doc state — do
            // not guess geometry for it.
            None => return,
        };
        let converged = geometry_eq(doc, &measured);
        apply(doc, measured);
        if converged {
            return;
        }
    }
}

/// The geometry measured off one serialized buffer, keyed to the doc's
/// section/chunk identity.
#[derive(Clone, Debug)]
struct Geometry {
    total_length: i32,
    chunk_length: i32,
    /// Per map section (in `Play::map_sections` order): the section's
    /// slots with recomputed offset/length values.
    slots: Vec<Vec<MapSlot>>,
    /// Per chunk: (body_offset, body_len) in the normalized space of the
    /// measured buffer.
    chunk_bodies: Vec<(usize, usize)>,
    /// Per map section: the line offset in the normalized space.
    line_offsets: Vec<usize>,
}

fn geometry_eq(doc: &Play, g: &Geometry) -> bool {
    doc.header.fields[1] == g.total_length
        && doc.header.fields[2] == g.chunk_length
        && doc.chunks.iter().map(|c| (c.body_offset, c.body_len)).eq(g.chunk_bodies.iter().copied())
        && doc
            .map_sections
            .iter()
            .map(|s| s.line_offset)
            .eq(g.line_offsets.iter().copied())
        && doc
            .map_sections
            .iter()
            .map(|s| s.slots.as_slice())
            .eq(g.slots.iter().map(|v| v.as_slice()))
}

fn apply(doc: &mut Play, g: Geometry) {
    doc.header.fields[1] = g.total_length;
    doc.header.fields[2] = g.chunk_length;
    for (chunk, (offset, len)) in doc.chunks.iter_mut().zip(g.chunk_bodies) {
        chunk.body_offset = offset;
        chunk.body_len = len;
    }
    for (ix, section) in doc.map_sections.iter_mut().enumerate() {
        section.line_offset = g.line_offsets[ix];
        section.slots = g.slots[ix].clone();
    }
    // Keep the flattened slot view consistent with the per-section view.
    doc.map = doc
        .map_sections
        .iter()
        .flat_map(|s| s.slots.iter().copied())
        .collect();
}

/// Measure one serialized buffer: parse it back (the reader is the
/// coordinate authority — the same buffer-scanning move as the original
/// save) and derive the save law's values from the produced bytes.
///
/// Sections and chunks are matched back to `doc` by their positions in
/// the emitted text (the writer orders sections by offset; the caller's
/// order defines the identity).
fn measure(
    raw: &[u8],
    doc: &Play,
    old_map_starts: &[(i32, usize)],
    old_slots: &[Vec<MapSlot>],
) -> Option<Geometry> {
    let parsed = match crate::parse(raw) {
        Ok(p) => p,
        Err(_) => return None,
    };
    // normalized→raw position map: `parse` measures in normalized space
    // (`\r\n`/`\r` → `\n`), MapSlot/header values live in raw space.
    let rmap = crate::parse::raw_offset_map(raw);

    // Map sections in WRITTEN order (the writer sorts by line offset).
    // Written order is stable across the fixpoint because the mutation
    // paths (add_char/record_op) only insert inside one section.
    let mut order: Vec<usize> = (0..doc.map_sections.len()).collect();
    order.sort_by_key(|&ix| (doc.map_sections[ix].line_offset, ix));
    if parsed.map_sections.len() != order.len() {
        return None;
    }

    // Raw start of each section's `\r\nMap:` line: parse's line_offset
    // points at the `Map:` keyword (normalized); step back over the
    // line end and convert to raw space.
    let mut line_starts_raw = Vec::with_capacity(order.len());
    for &ix in &order {
        let kw_norm = parsed.map_sections[ix].line_offset;
        match rmap.get(kw_norm).copied() {
            Some(kw_raw) => line_starts_raw.push(kw_raw.saturating_sub(2)),
            None => return None,
        }
    }

    // Where each section's slot table ends in raw space: `Map: ` plus the
    // emitted slot groups `<<o l c t>> `.
    let table_ends_raw: Vec<usize> = line_starts_raw
        .iter()
        .map(|&start| slot_table_end(raw, start))
        .collect();

    // End of content (the trailing sentinel is not part of any section).
    let content_end = raw.len() - parsed.trailing.len();

    // Header field 1: total_length = the first Map line's raw start.
    let total_length = line_starts_raw.first().copied().unwrap_or(content_end) as i32;
    // Header field 2: chunk_length = the FIRST section's emitted
    // line+table length.
    let chunk_length = match (line_starts_raw.first(), table_ends_raw.first()) {
        (Some(&start), Some(&end)) => (end - start) as i32,
        _ => 0,
    };
    // Map slot values. Slot identity = (written section position, slot
    // position); only offset/length change. The ORIGINAL stale values
    // (`old_slots`) are the landmark table: they describe the buffer the
    // play was parsed from, and every mutation path only inserts
    // content, so each landmark a stale span anchors to still exists in
    // the fresh buffer under a new position.
    let mut slots: Vec<Vec<MapSlot>> = old_slots.to_vec();
    for (written_ix, &doc_ix) in order.iter().enumerate() {
        let parsed_slots = &parsed.map_sections[written_ix].slots;
        if slots[doc_ix].len() != parsed_slots.len() {
            return None;
        }
        // The next section's line span (type-4 target); for the last
        // section the target is the section itself (offset -1).
        let next_in_text = if written_ix + 1 < line_starts_raw.len() {
            Some((line_starts_raw[written_ix + 1], table_ends_raw[written_ix + 1], false))
        } else if !line_starts_raw.is_empty() {
            Some((line_starts_raw[written_ix], table_ends_raw[written_ix], true))
        } else {
            None
        };
        let chunk_line = find(raw, b"\r\nChunk: ", 0);
        let mut char_spans: Vec<(i32, usize, usize)> = Vec::new();
        for slot_ix in 0..slots[doc_ix].len() {
            let parsed_slot = parsed_slots[slot_ix];
            let value = match parsed_slot.slot_type {
                // The full raw span of this cast member's Char line.
                1 => {
                    if char_spans.is_empty() {
                        char_spans = char_line_spans(raw);
                    }
                    char_spans
                        .iter()
                        .find(|(id, _, _)| *id == parsed_slot.char_id)
                        .map(|&(_, start, end)| MapSlot {
                            offset: start as i32,
                            length: (end - start) as i32,
                            ..parsed_slot
                        })
                }
                // Re-anchor the region the stale span points at (see
                // `reanchor_type2`).
                2 => reanchor_type2(
                    old_slots[doc_ix][slot_ix],
                    written_ix,
                    old_map_starts,
                    chunk_line,
                    content_end,
                    &line_starts_raw,
                )
                .map(|(start, end)| MapSlot {
                    offset: start as i32,
                    length: (end - start) as i32,
                    ..parsed_slot
                }),
                // The next (or own, last section) Map line's span.
                4 => next_in_text.map(|(start, end, is_last)| MapSlot {
                    offset: if is_last { -1 } else { start as i32 },
                    length: (end - start) as i32,
                    ..parsed_slot
                }),
                // No corpus evidence for other slot types: keep the stale
                // value under the fresh identity.
                _ => Some(old_slots[doc_ix][slot_ix]),
            };
            match value {
                Some(v) => slots[doc_ix][slot_ix] = v,
                // A span whose landmark vanished (or a type-1 slot whose
                // cast member is missing): the slot table is inconsistent
                // with the content — keep the stale value rather than
                // guessing.
                None => slots[doc_ix][slot_ix] = old_slots[doc_ix][slot_ix],
            }
        }
    }

    // Chunk bodies and section line offsets, straight off the reparse
    // (the reader's normalized coordinates). Written chunk rank ↔ doc
    // chunk via the same offset ordering the writer used.
    let mut chunk_bodies = vec![(0usize, 0usize); doc.chunks.len()];
    if parsed.chunks.len() != doc.chunks.len() {
        return None;
    }
    let mut chunk_order: Vec<usize> = (0..doc.chunks.len()).collect();
    chunk_order.sort_by_key(|&ix| (doc.chunks[ix].body_offset, ix));
    for (rank, &doc_ix) in chunk_order.iter().enumerate() {
        chunk_bodies[doc_ix] = (parsed.chunks[rank].body_offset, parsed.chunks[rank].body_len);
    }
    let line_offsets = order
        .iter()
        .map(|&doc_ix| parsed.map_sections[written_of(doc_ix, &order)].line_offset)
        .collect();

    Some(Geometry {
        total_length,
        chunk_length,
        slots,
        chunk_bodies,
        line_offsets,
    })
}

/// `doc_ix` (index into `doc.map_sections`) → its written-order position.
fn written_of(doc_ix: usize, order: &[usize]) -> usize {
    order.iter().position(|&w| w == doc_ix).unwrap_or(doc_ix)
}

/// The slot table of the section whose `\r\nMap:` line starts at `start`:
/// the line prefix `\r\nMap: ` plus consecutive `<<o l c t>> ` groups
/// (the space after a group's `>>` counts into the table wherever the
/// byte physically sits — group or captured tail). Returns the raw end
/// position.
fn slot_table_end(raw: &[u8], start: usize) -> usize {
    let mut pos = start + b"\r\nMap: ".len();
    loop {
        let group = group_end(raw, pos);
        match group {
            Some(end) => pos = end,
            None => return pos,
        }
    }
}

/// End of one `<<o l c t>> ` group at `pos`, or `None`.
fn group_end(raw: &[u8], pos: usize) -> Option<usize> {
    if raw.get(pos) != Some(&b'<') || raw.get(pos + 1) != Some(&b'<') {
        return None;
    }
    let mut end = pos + 2;
    for field in 0..4 {
        if field > 0 {
            if raw.get(end) != Some(&b' ') {
                return None;
            }
            end += 1;
        }
        end = token_end(raw, end)?;
    }
    if raw.get(end) != Some(&b'>') || raw.get(end + 1) != Some(&b'>') {
        return None;
    }
    end += 2;
    if raw.get(end) == Some(&b' ') {
        end += 1;
    }
    Some(end)
}

/// End (exclusive) of the integer token starting at `pos`.
fn token_end(raw: &[u8], pos: usize) -> Option<usize> {
    let mut end = pos;
    if raw.get(end) == Some(&b'-') {
        end += 1;
    }
    let digits_start = end;
    while matches!(raw.get(end), Some(c) if c.is_ascii_digit()) {
        end += 1;
    }
    if end == digits_start {
        return None;
    }
    Some(end)
}

/// Raw spans of every top-level `\r\nChar: <slot> ` line: (slot, start,
/// end). Command bodies separate records with bare `\r`, so a
/// `\r\nChar: ` sequence only occurs at a cast line.
fn char_line_spans(raw: &[u8]) -> Vec<(i32, usize, usize)> {
    let mut spans = Vec::new();
    let mut i = 0;
    while let Some(off) = find(raw, b"\r\nChar: ", i) {
        let num_start = off + b"\r\nChar: ".len();
        let num_end = token_end(raw, num_start).unwrap_or(num_start);
        let slot: i32 = std::str::from_utf8(&raw[num_start..num_end])
            .ok()
            .and_then(|s| s.parse().ok())
            .unwrap_or(-1);
        let end = find(raw, b"\r\n", num_end).unwrap_or(raw.len());
        spans.push((slot, off, end));
        i = end;
    }
    spans
}

/// The OLD map line starts in raw coordinates, recovered from the stale
/// values alone: `total_length` is the FIRST Map line's start (uniform
/// header law, byte-verified on both shipped plays) and every non-last
/// type-4 slot's offset is the NEXT Map line's start (uniform slot law).
/// Returned as (start, written section index), ascending. These anchor
/// stale type-2 spans to landmarks whose fresh positions
/// [`reanchor_type2`] reads off the measured buffer.
fn old_map_line_starts(doc: &Play) -> Vec<(i32, usize)> {
    let mut starts: Vec<(i32, usize)> = Vec::new();
    if !doc.map_sections.is_empty() && doc.header.fields[1] > 0 {
        starts.push((doc.header.fields[1], 0));
    }
    for (ix, section) in doc.map_sections.iter().enumerate() {
        for slot in &section.slots {
            if slot.slot_type == 4 && slot.offset > 0 {
                starts.push((slot.offset, ix + 1));
            }
        }
    }
    starts.sort_by_key(|&(start, _)| start);
    starts.dedup();
    starts
}

/// Re-anchor one stale type-2 span to the measured buffer. The corpus
/// carries two flavors of type-2 region (both byte-verified):
///
/// - **script flavor** — the stale start is NOT a Map line start: the
///   span runs from the `\r\nChunk:` line to the NEXT Map line (demo:
///   `[551..3047)`), or to end-of-content when no Map line follows
///   (bioclass map 1: `[3524..6254)`).
/// - **directory flavor** — the stale start IS a Map line start (the
///   previous section's): the span runs from that Map line to the OWN
///   section's line (bioclass map 2: `[566..3287)`, covering the first
///   Map line with its inline act script).
///
/// `None` = the stale span anchors to no recognizable landmark (never-
/// anchored `offset <= 0`, or a value that matches nothing) — the caller
/// keeps the stale value instead of guessing.
fn reanchor_type2(
    stale: MapSlot,
    own_written_ix: usize,
    old_map_starts: &[(i32, usize)],
    fresh_chunk_line: Option<usize>,
    fresh_content_end: usize,
    fresh_map_starts: &[usize],
) -> Option<(usize, usize)> {
    if stale.offset <= 0 {
        return None;
    }
    // Directory flavor: the stale start names an old Map line.
    if let Some(&(_, ix)) = old_map_starts.iter().find(|&&(start, _)| start == stale.offset) {
        if ix >= own_written_ix || ix >= fresh_map_starts.len() {
            return None;
        }
        return Some((fresh_map_starts[ix], fresh_map_starts[own_written_ix]));
    }
    // Script flavor: from the chunk line to the first Map line that
    // followed it in the old buffer (by landmark identity), or to the
    // end of content.
    let start = fresh_chunk_line?;
    let end = old_map_starts
        .iter()
        .find(|&&(s, _)| s > stale.offset)
        .and_then(|&(_, ix)| fresh_map_starts.get(ix).copied())
        .unwrap_or(fresh_content_end)
        .min(fresh_content_end);
    Some((start, end.max(start)))
}

fn find(haystack: &[u8], needle: &[u8], from: usize) -> Option<usize> {
    if from >= haystack.len() {
        return None;
    }
    haystack[from..]
        .windows(needle.len())
        .position(|w| w == needle)
        .map(|p| p + from)
}

#[cfg(test)]
mod tests {
    use super::{EditError, EditorDoc, recompute};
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

    /// A play WITH a Map directory, shaped like demo.hhi's tail: two cast
    /// lines, one chunk body, then the Map line carrying two type-1 cast
    /// slots, the type-2 script slot and the type-4 sentinel. The header
    /// and slot values are the REAL saved-shape geometry of this exact
    /// layout (as if the play was parsed from a file the creator saved):
    /// total 128 = the `\r\nMap:` line start; chunk 63 = the Map line's
    /// prefix + slot groups; the spans anchor the lines they name. A
    /// mutation then shifts them, and recompute must re-derive them.
    fn mapped_play() -> Play {
        const SOURCE: &[u8] = b"Header: 110 128 63 5 0 2 1 0 0 \r\n\
             Char: 0 0 Narrator\\0 1 0 1 0 0 0\r\n\
             Char: 1 1 Gus\\0 1 11 8 7 0 9\r\n\
             Chunk: 0 \r<< 5 1538 >>A quiet hum.\r\n\
             Map: <<28 33 0 1>> <<61 29 1 1>> <<90 38 0 2>> <<-1 63 0 4>> ";
        parse(SOURCE).expect("mapped fixture parses")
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
        let written = String::from_utf8_lossy(&written).into_owned();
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
        let written = String::from_utf8_lossy(&written).into_owned();
        assert!(written.contains("<< 2 3 4 >>"), "mood record serialized: {written}");
        assert!(written.contains("<< 19 3 2 >>"), "action record serialized: {written}");

        let reparsed = parse(written.as_bytes()).expect("mutated play re-parses");
        let commands = &reparsed.chunks[0].commands;
        assert_eq!(
            (commands[0].0.clone(), commands[0].1.clone()),
            (Command::Sound { resource_id: 1538 }, Some("A quiet hum.".into())),
            "the pre-existing command and its cue are preserved as the prefix"
        );
        assert_eq!(commands[1].0, Command::Mood { char_id: 3, mood: 4 });
        assert_eq!(commands[1].1, None);
        assert_eq!(commands[2].0, Command::Action { char_id: 3, count: 2 });
        assert_eq!(commands[2].1, None);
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

    /// Independent re-derivation of the two header laws straight off the
    /// written bytes (no editor.rs code involved): total_length = the raw
    /// offset of the first `\r\nMap:` line; chunk_length = the first Map
    /// section's emitted line prefix + slot groups, each group `<<a b c
    /// d>>` plus the single space that follows it in the buffer.
    fn measure_header_laws(written: &[u8]) -> (i32, i32) {
        let total = written
            .windows(7)
            .position(|w| w == b"\r\nMap: ")
            .expect("written buffer has a Map line");
        let mut pos = total + b"\r\nMap: ".len();
        loop {
            if written.get(pos) != Some(&b'<') || written.get(pos + 1) != Some(&b'<') {
                break;
            }
            let close = written[pos + 2..]
                .windows(2)
                .position(|w| w == b">>")
                .expect("slot group closes")
                + pos
                + 2
                + 2;
            pos = close;
            if written.get(pos) == Some(&b' ') {
                pos += 1;
            }
        }
        (total as i32, (pos - total) as i32)
    }

    /// The ticket's round trip: add_char → recompute → write_hhi → the
    /// header lengths are consistent with the written bytes, and the
    /// reparse of those bytes reproduces the recomputed doc exactly —
    /// every Map slot's span slices the section it names. The fixture is
    /// normalized by one recompute first: the play under edit is one that
    /// was SAVED before (its Map spans are real), then mutated.
    #[test]
    fn add_char_then_recompute_matches_written_bytes() {
        let mut doc0 = mapped_play();
        recompute(&mut doc0);
        let mut editor = EditorDoc::new(doc0);
        editor.add_char(zoe()).expect("fresh slot is accepted");
        editor.recompute();

        let doc = editor.into_play();
        let written = write_hhi(&doc);

        // The header fields equal the independent byte measurement.
        let (total, chunk) = measure_header_laws(&written);
        assert_eq!(doc.header.total_length(), total, "total_length = first Map line offset");
        assert_eq!(doc.header.chunk_length(), chunk, "chunk_length = first Map table length");

        // The reparse of the written bytes reproduces the recomputed doc.
        let reparsed = parse(&written).expect("recomputed play re-parses");
        assert_eq!(reparsed.header.fields, doc.header.fields, "header fields");
        assert_eq!(
            (reparsed.chunks[0].body_offset, reparsed.chunks[0].body_len),
            (doc.chunks[0].body_offset, doc.chunks[0].body_len),
            "chunk body geometry"
        );
        assert_eq!(
            reparsed.map_sections[0].line_offset, doc.map_sections[0].line_offset,
            "Map line offset"
        );
        assert_eq!(reparsed.map_sections[0].slots, doc.map_sections[0].slots, "slot values");
        assert_eq!(reparsed.map, doc.map, "flattened slots");

        // Every recomputed span points at the section it names in the raw
        // written bytes.
        let slots = &doc.map_sections[0].slots;
        let at = |slot: &crate::model::MapSlot| {
            &written[slot.offset as usize..(slot.offset + slot.length) as usize]
        };
        // Type-1, char 0: the Narrator's Char line, `\r\n`-anchored.
        let narrator = at(&slots[0]);
        assert!(narrator.starts_with(b"\r\nChar: 0 "), "type-1 span anchors the cast line: {narrator:?}");
        assert!(&written[slots[0].offset as usize + slots[0].length as usize..].starts_with(b"\r\n"));
        // Type-1, char 1: Gus's line.
        assert!(at(&slots[1]).starts_with(b"\r\nChar: 1 "), "second cast line span");
        // Type-2: the script region, from the chunk line to the Map line.
        assert!(at(&slots[2]).starts_with(b"\r\nChunk: "), "type-2 span anchors the chunk line");
        assert_eq!(
            slots[2].offset as usize + slots[2].length as usize, total as usize,
            "type-2 ends at the Map line"
        );
        // Type-4 sentinel (-1): the Map line's own span, to end of content.
        assert_eq!(slots[3].offset, -1, "last section's sentinel offset");
        assert_eq!(
            slots[3].length as usize, written.len() - total as usize,
            "type-4 length covers the Map line through its trailing space"
        );

        // Fixpoint: re-serializing the recomputed doc is byte-stable, and
        // recompute on the reparsed copy changes nothing further.
        assert_eq!(write_hhi(&parse(&written).expect("reparse")), written, "serialization fixpoint");
        let mut again = parse(&written).unwrap();
        recompute(&mut again);
        assert_eq!(write_hhi(&again), written, "recompute is idempotent on a fresh doc");
    }

    /// The save law measured against the two shipped plays (both saved by
    /// MAIN16's own editor). The byte-exact write is asserted first:
    /// recompute only normalizes the demo sentinel slot's documented
    /// 2-byte variant (`235` keyword-anchored vs the line-anchored 237 —
    /// see the module docs); every header field and every other span
    /// equals the on-disk value.
    #[test]
    fn recompute_matches_shipped_play_geometry() {
        fn repo_root() -> std::path::PathBuf {
            std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
                .join("../../..")
                .canonicalize()
                .expect("repo root")
        }
        for (name, total, chunk) in [("demo.hhi", 3047, 237), ("bioclass.hhi", 566, 240)] {
            let raw = std::fs::read(repo_root().join(name))
                .unwrap_or_else(|e| panic!("read {name}: {e}"));
            let mut doc = parse(&raw).unwrap_or_else(|e| panic!("{name} parses: {e}"));
            assert_eq!(write_hhi(&doc), raw, "{name}: unmutated write is byte-exact");

            recompute(&mut doc);
            assert_eq!(doc.header.total_length(), total, "{name}: total_length");
            assert_eq!(doc.header.chunk_length(), chunk, "{name}: chunk_length");

            // Type-2: the script region.
            let script = doc
                .map
                .iter()
                .find(|s| s.slot_type == 2)
                .unwrap_or_else(|| panic!("{name}: has a script slot"));
            let expected_script = if name == "demo.hhi" { (551, 2496) } else { (3524, 2730) };
            assert_eq!(
                (script.offset, script.length),
                expected_script,
                "{name}: type-2 span"
            );

            // Type-4: next Map line span, or the -1 sentinel.
            let sentinels: Vec<(i32, i32)> = doc
                .map_sections
                .iter()
                .flat_map(|s| s.slots.iter())
                .filter(|s| s.slot_type == 4)
                .map(|s| (s.offset, s.length))
                .collect();
            let expected_sentinels: Vec<(i32, i32)> = if name == "demo.hhi" {
                vec![(-1, 237)]
            } else {
                vec![(3287, 237), (-1, 237)]
            };
            assert_eq!(sentinels, expected_sentinels, "{name}: type-4 spans");

            // Type-1: the Narrator's cast line.
            let narrator = doc.map.iter().find(|s| s.slot_type == 1).expect("cast slot");
            let expected_cast = if name == "demo.hhi" { (128, 35) } else { (128, 34) };
            assert_eq!((narrator.offset, narrator.length), expected_cast, "{name}: type-1 span");
        }
    }
}
