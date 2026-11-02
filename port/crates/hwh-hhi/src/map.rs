// law: HHI_FORMAT.md:184-221 §5 Map — the byte-offset index (scanf
// "%02d%02d%04d%2d%02d%02d%02d", symbol
// s__02d__02d__04d__2d__02d__02d__02_11c0_4c0e, seg 11c0 of MAIN16.DLL; the
// engine logs slots as "Slot no. %d start %d end %d %s"). Observed file shape
// (corpus-verified across all 7 fixtures): `Map: ` followed by slot groups
// `<<start len charId slotType>>` separated by single spaces, then a raw tail
// (typically ` \0` at EOF or ` \r\n` before the next section). The sentinel
// is `<<-1 len 0 4>>` (HHI_FORMAT.md:212-214) — but the stale pre-sections in
// bioclass.hhi/philned.hhi end with a REAL type-4 slot instead of a -1
// sentinel, so the sentinel is treated as data, not a parse requirement.
//
// Group-recognition law: a group is consumed only when it matches the strict
// shape above (single spaces, 4 integers); on the first mismatch the rest of
// the record is captured as the raw tail. This keeps the stale inline chunk
// text that follows the maps of bioclass/philned verbatim — its `<<`-groups
// (speech/sound commands) are not slot-shaped and would never be consumed as
// slots.

use crate::cursor::Cursor;

/// One `<<start len charId slotType>>` slot of the byte-offset index.
#[derive(Debug, Clone)]
pub struct MapSlot {
    /// Byte offset into the chunk text where this slot begins.
    pub start: i32,
    /// Number of bytes in this slot.
    pub length: i32,
    /// Owning character id (0 = Narrator).
    pub char_id: i32,
    /// Content type: 1 = speech, 2 = narration, 4 = sentinel/end (HHI_FORMAT.md:204-214).
    pub slot_type: i32,
    /// Raw bytes between `<<` and `>>` (round-trip law).
    pub(crate) inner_raw: Vec<u8>,
}

impl MapSlot {
    /// The `<<-1 len 0 4>>` end marker (HHI_FORMAT.md:212-214).
    pub fn is_sentinel(&self) -> bool {
        self.start == -1
    }
}

/// One `Map:` record: the parsed slot run plus the raw tail bytes.
#[derive(Debug, Clone)]
pub struct MapSection {
    pub slots: Vec<MapSlot>,
    /// Raw bytes after the last slot group to the record end (e.g. ` \0`).
    pub tail: Vec<u8>,
}

impl MapSection {
    pub(crate) fn parse(cur: &mut Cursor, end: usize) -> Result<MapSection, crate::HhiError> {
        cur.eat(b"Map: ")?;
        let input = cur.input;
        let content = &input[cur.pos..end];
        cur.pos = end;
        let mut slots = Vec::new();
        let mut i = 0usize;
        loop {
            // Non-first groups must be separated from the previous one by
            // exactly one space; the separator is peeked, not consumed, so a
            // failed match leaves the tail starting at that space.
            let cand = if slots.is_empty() {
                i
            } else if content.get(i) == Some(&b' ') {
                i + 1
            } else {
                break;
            };
            match try_slot(content, cand) {
                Some((slot, next)) => {
                    let is_sentinel = slot.is_sentinel();
                    slots.push(slot);
                    i = next;
                    // Engine law: the -1 sentinel is the final slot
                    // (HHI_FORMAT.md:212-214); stop the group run there.
                    if is_sentinel {
                        break;
                    }
                }
                None => break,
            }
        }
        Ok(MapSection {
            slots,
            tail: content[i..].to_vec(),
        })
    }

    pub(crate) fn serialize_into(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(b"Map: ");
        for (i, slot) in self.slots.iter().enumerate() {
            if i > 0 {
                out.push(b' ');
            }
            out.push(b'<');
            out.push(b'<');
            out.extend_from_slice(&slot.inner_raw);
            out.extend_from_slice(b">>");
        }
        out.extend_from_slice(&self.tail);
    }
}

/// Strictly match `<<int int int int>>` at `at`; returns the slot and the
/// offset just past the closing `>>`. Single-space separators only — this is
/// the corpus shape and keeps command-like `<< 5 617 >>` groups (2 fields,
/// padded) in the tail.
fn try_slot(content: &[u8], at: usize) -> Option<(MapSlot, usize)> {
    if !content[at..].starts_with(b"<<") {
        return None;
    }
    let mut p = at + 2;
    let mut vals = [0i32; 4];
    for (f, val) in vals.iter_mut().enumerate() {
        if f > 0 {
            if content.get(p) != Some(&b' ') {
                return None;
            }
            p += 1;
        }
        let start = p;
        if content.get(p) == Some(&b'-') {
            p += 1;
        }
        let digits_start = p;
        while matches!(content.get(p), Some(c) if c.is_ascii_digit()) {
            p += 1;
        }
        if p == digits_start {
            return None;
        }
        let text = std::str::from_utf8(&content[start..p]).ok()?;
        *val = text.parse::<i32>().ok()?;
    }
    if !content[p..].starts_with(b">>") {
        return None;
    }
    Some((
        MapSlot {
            start: vals[0],
            length: vals[1],
            char_id: vals[2],
            slot_type: vals[3],
            inner_raw: content[at + 2..p].to_vec(),
        },
        p + 2,
    ))
}
