// law: HHI_FORMAT.md:71-99 §2 Character definitions (scanf
// "%s%s%02d%02d%02d%02d%02d%02d%02d%4d", symbol
// s__s__s__02d__02d__02d__02d__02d__02d__02d__4d_11c0_4e3f, seg 11c0 of
// MAIN16.DLL) plus the escape laws of HHI_FORMAT.md:223-231 (Encoding notes:
// `\s` = literal space, `\0` = C-string terminator, `\r` = carriage return).
// In the file text the escapes are two-byte sequences (0x5C 's', 0x5C '0');
// the raw token is retained for byte-exact replay, the decoded form is the
// consumer view. Character 0 is always the Narrator (HHI_FORMAT.md:97-99).

use crate::cursor::Cursor;
use crate::HhiError;

/// One `Char:` record.
#[derive(Debug, Clone)]
pub struct Character {
    pub slot: i32,
    pub display_id: i32,
    /// Raw name token as it appears in the file (escapes intact, e.g. `Gus\0`).
    pub name_raw: Vec<u8>,
    /// Decoded name (`\s` → space, decoding stops at the `\0` terminator).
    pub name: String,
    /// Whether the raw name token carried the `\0` C-string terminator.
    pub name_terminated: bool,
    /// 1 = male, 2 = female (HHI_FORMAT.md:89).
    pub gender: i32,
    /// Actor body/face resource index selecting the Im08 sprite set (HHI_FORMAT.md:90-95).
    pub body_type: i32,
    pub voice_type: i32,
    pub pose_group: i32,
    pub reserved: i32,
    /// The character's ROLE id (1..=27 over ROLE; 0 = none) — round 42:
    /// jjfood/hippie Larry = 11 = "slacker" (the round-8 golden UI pin),
    /// Tiffanie 15 "whiz kid", JJ 3 "class clown". HHI_FORMAT §2's old
    /// "costume" name was wrong; the wire field is unchanged.
    pub role: i32,
    /// Raw token text of all 9 fields (round-trip law).
    pub(crate) tokens_raw: Vec<Vec<u8>>,
    /// Raw line-ending bytes of this record (CRLF in every observed file).
    pub(crate) eol: Vec<u8>,
}

impl Character {
    /// Parse one `Char:` record whose content ends at `end` (exclusive).
    pub(crate) fn parse(cur: &mut Cursor, end: usize) -> Result<Character, HhiError> {
        cur.eat(b"Char: ")?;
        let input = cur.input;
        let content_start = cur.pos;
        let content = &input[cur.pos..end];
        cur.pos = end;
        let eol_len = if content.ends_with(b"\r\n") {
            2
        } else if content.ends_with(b"\n") || content.ends_with(b"\r") {
            1
        } else {
            0
        };
        let line = &content[..content.len() - eol_len];
        let eol = content[content.len() - eol_len..].to_vec();

        let tokens: Vec<&[u8]> = line.split(|&c| c == b' ').collect();
        if tokens.len() != 9 {
            return Err(cur.err_at(
                content_start,
                format!(
                    "Char: record must have 9 space-separated fields, found {}",
                    tokens.len()
                ),
            ));
        }
        let field = |i: usize| -> Result<(i32, usize), HhiError> {
            // Field offset in the file = content_start + sum(token lens + spaces).
            let off = content_start + tokens[..i].iter().map(|t| t.len() + 1).sum::<usize>();
            if tokens[i].is_empty() {
                return Err(cur.err_at(off, format!("Char: record field {} is empty (double space?)", i)));
            }
            let text = std::str::from_utf8(tokens[i]).map_err(|_| {
                cur.err_at(off, format!("Char: field {}: token is not ASCII", i))
            })?;
            let v = text
                .parse::<i32>()
                .map_err(|_| cur.err_at(off, format!("Char: field {}: {} is not an i32", i, text)))?;
            Ok((v, off))
        };
        let (slot, _) = field(0)?;
        let (display_id, _) = field(1)?;
        let (gender, _) = field(3)?;
        let (body_type, _) = field(4)?;
        let (voice_type, _) = field(5)?;
        let (pose_group, _) = field(6)?;
        let (reserved, _) = field(7)?;
        let (role, _) = field(8)?;
        let (name, name_terminated) = decode_name(tokens[2]);

        Ok(Character {
            slot,
            display_id,
            name_raw: tokens[2].to_vec(),
            name,
            name_terminated,
            gender,
            body_type,
            voice_type,
            pose_group,
            reserved,
            role,
            tokens_raw: tokens.iter().map(|t| t.to_vec()).collect(),
            eol,
        })
    }

    pub(crate) fn serialize_into(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(b"Char: ");
        for (i, tok) in self.tokens_raw.iter().enumerate() {
            if i > 0 {
                out.push(b' ');
            }
            out.extend_from_slice(tok);
        }
        out.extend_from_slice(&self.eol);
    }
}

/// Decode a name/title token: `\s` → space, `\0` → C-string terminator
/// (stops decoding), `\r` → carriage return; any other escaped byte is kept
/// literally. law: HHI_FORMAT.md:223-231.
pub fn decode_name(raw: &[u8]) -> (String, bool) {
    let mut s = String::new();
    let mut terminated = false;
    let mut i = 0;
    while i < raw.len() {
        if raw[i] == b'\\' && i + 1 < raw.len() {
            match raw[i + 1] {
                b's' => {
                    s.push(' ');
                    i += 2;
                }
                b'0' => {
                    terminated = true;
                    break;
                }
                b'r' => {
                    s.push('\r');
                    i += 2;
                }
                other => {
                    s.push('\\');
                    s.push(other as char);
                    i += 2;
                }
            }
        } else {
            s.push(raw[i] as char);
            i += 1;
        }
    }
    (s, terminated)
}

