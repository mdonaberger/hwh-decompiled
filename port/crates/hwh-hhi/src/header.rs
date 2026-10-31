// law: HHI_FORMAT.md:43-66 §1 Header (scanf "Header: %hd %ld %ld %hd %hd %hd
// %hd %hd %hd", symbol s_Header___hd__ld__ld__hd__hd__hd___11c0_127c, seg 11c0
// of MAIN16.DLL). The 9 fields are stored with their raw decimal token text so
// re-serialization replays the file bytes exactly (HHI_FORMAT.md:17 —
// round-trip fidelity is a designed property of the format).
//
// Padding law (generalized from the corpus): after the 9th field the line
// carries the engine's metadata buffer, documented at HHI_FORMAT.md:62-66 as a
// 0xF1-filled block ("93 bytes in observed files" — true for demo.hhi only).
// The other six fixtures carry stale engine-buffer garbage there instead
// (bioclass/005/hippie/philned embed old Map lines and chunk text; jjfood
// embeds 0x51/0x56 filler and stray 0xF1/0xF9 bytes), and the block may span
// several CRLF lines. The port therefore captures the padding as RAW bytes
// from the byte after the 9th field's separating space up to the next
// line-start section keyword ("Char: "/"Chunk: "/"Map: ") — byte-exact for
// every observed file, no assumptions about content.

use crate::cursor::Cursor;
use crate::HhiError;

/// The `Header:` record: 9 numeric fields plus the raw padding block.
#[derive(Debug, Clone)]
pub struct Header {
    pub version: i32,
    pub total_length: i32,
    pub chunk_length: i32,
    pub scene_id: i32,
    pub reserved0: i32,
    pub num_chars: i32,
    pub flag: i32,
    pub reserved1: i32,
    pub reserved2: i32,
    /// Raw decimal token text of the 9 fields, in file order (round-trip law).
    pub(crate) field_raw: [Vec<u8>; 9],
    /// Raw padding bytes (may contain CRLFs, NULs, stale text — see module
    /// header). Includes the final CRLF that precedes the next section.
    pub padding: Vec<u8>,
}

impl Header {
    pub(crate) fn parse(cur: &mut Cursor) -> Result<Header, HhiError> {
        cur.eat(b"Header: ")?;
        let mut field_raw: [Vec<u8>; 9] = Default::default();
        let mut vals = [0i32; 9];
        for i in 0..9 {
            let (v, raw) = cur.int_token()?;
            vals[i] = v;
            field_raw[i] = raw;
            // 9 separating spaces: 8 between fields + 1 before the padding.
            cur.eat(b" ")?;
        }
        let padding = cur.rest_to_boundary().to_vec();
        Ok(Header {
            version: vals[0],
            total_length: vals[1],
            chunk_length: vals[2],
            scene_id: vals[3],
            reserved0: vals[4],
            num_chars: vals[5],
            flag: vals[6],
            reserved1: vals[7],
            reserved2: vals[8],
            field_raw,
            padding,
        })
    }

    pub(crate) fn serialize_into(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(b"Header: ");
        for (i, tok) in self.field_raw.iter().enumerate() {
            if i > 0 {
                out.push(b' ');
            }
            out.extend_from_slice(tok);
        }
        out.push(b' ');
        out.extend_from_slice(&self.padding);
    }
}
