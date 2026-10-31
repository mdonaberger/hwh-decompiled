// law: HHI_FORMAT.md:102-126 §3 Chunk — the screenplay body. A `Chunk: N`
// record is the index N, one space, then the raw body text up to the next
// line-start section keyword (or EOF). Commands are embedded inline — NOT
// line-separated (HHI_FORMAT.md:118-126): the engine scans for `<<`, reads to
// the first `>>`, and resumes text; the scan here mirrors that law
// (EventToken constructor FUN_1148_1b16 parses `<< %hd ... >>` shot headers,
// HHI_FORMAT.md:259). Corpus laws this capture relies on (all 7 fixtures):
// - every `<<` in a chunk body is closed by a `>>` (bodies are balanced); an
//   unterminated `<<` is a parse error, never silently text;
// - command inners are pure ASCII, so `args` can carry verbatim token text;
// - bodies may end with a raw NUL byte (bioclass/philned) and with bare `\r`
//   runs before the closing CRLF (hippie `…>>\r\r\n`, Brndead `…>>\r\r\r\n`) —
//   all preserved verbatim in Text/Command raw spans.
//
// Byte-exactness law: the body is stored as an ordered segment list
// (Text | Command) and serialization replays `Command.raw` — the double
// spaces inside `<< 18 14  1  6  57  42  1  3  7 >>` are file bytes, not
// re-rendered output (HHI_FORMAT.md:17).

use crate::cursor::Cursor;
use crate::HhiError;

/// One scanned `<< opcode args >>` command.
#[derive(Debug, Clone)]
pub struct Command {
    /// Opcode id (first token of the inner text). Unknown/undocumented ids
    /// are retained opaquely — never dropped, never reinterpreted
    /// (HHI_FORMAT.md:134-138; ops 2/9/17 stay opaque per ticket 005).
    pub op: u8,
    /// Remaining inner tokens, verbatim (escapes intact, e.g. `\rTitle\0`).
    /// Fidelity path for bytes is `raw`; `args` is the consumer view.
    pub args: Vec<String>,
    /// The complete `<<...>>` bytes, verbatim.
    pub raw: Vec<u8>,
}

/// A span of the chunk body: raw text or a scanned command.
#[derive(Debug, Clone)]
pub enum Segment {
    Text(Vec<u8>),
    Command(Command),
}

/// One `Chunk: N` record.
#[derive(Debug, Clone)]
pub struct Chunk {
    pub index: i32,
    /// Raw decimal token of the index (round-trip law).
    pub(crate) index_raw: Vec<u8>,
    /// Body segments in file order; concatenation reproduces the body bytes.
    pub segments: Vec<Segment>,
}

impl Chunk {
    pub(crate) fn parse(cur: &mut Cursor, end: usize) -> Result<Chunk, HhiError> {
        cur.eat(b"Chunk: ")?;
        let (index, index_raw) = cur.int_token()?;
        cur.eat(b" ")?;
        let input = cur.input;
        let body_offset = cur.pos;
        let body = &input[cur.pos..end];
        cur.pos = end;
        let segments = scan(body, body_offset, cur)?;
        Ok(Chunk {
            index,
            index_raw,
            segments,
        })
    }

    /// Convenience: the commands of this chunk in file order.
    pub fn commands(&self) -> impl Iterator<Item = &Command> {
        self.segments.iter().filter_map(|s| match s {
            Segment::Command(c) => Some(c),
            Segment::Text(_) => None,
        })
    }

    pub(crate) fn serialize_into(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(b"Chunk: ");
        out.extend_from_slice(&self.index_raw);
        out.push(b' ');
        for seg in &self.segments {
            match seg {
                Segment::Text(t) => out.extend_from_slice(t),
                Segment::Command(c) => out.extend_from_slice(&c.raw),
            }
        }
    }
}

/// Scan a chunk body into Text/Command segments (engine `<<`-scan law).
/// `body_offset` is the body's offset in the file, for error positions.
fn scan(body: &[u8], body_offset: usize, cur: &Cursor) -> Result<Vec<Segment>, HhiError> {
    let mut segments = Vec::new();
    let mut i = 0usize;
    while i < body.len() {
        let start = match find(body, i, b"<<") {
            Some(a) => a,
            None => {
                segments.push(Segment::Text(body[i..].to_vec()));
                break;
            }
        };
        if start > i {
            segments.push(Segment::Text(body[i..start].to_vec()));
        }
        let close = find(body, start + 2, b">>").ok_or_else(|| {
            cur.err_at(
                body_offset + start,
                "unterminated command: `<<` without a closing `>>` in chunk body",
            )
        })?;
        let inner = &body[start + 2..close];
        let (op, args) = parse_command_tokens(inner, cur, body_offset + start)?;
        segments.push(Segment::Command(Command {
            op,
            args,
            raw: body[start..close + 2].to_vec(),
        }));
        i = close + 2;
    }
    Ok(segments)
}

fn find(hay: &[u8], from: usize, needle: &[u8]) -> Option<usize> {
    if from > hay.len() {
        return None;
    }
    hay[from..]
        .windows(needle.len())
        .position(|w| w == needle)
        .map(|p| p + from)
}

/// Split the inner text into (opcode, args). The opcode is the first
/// whitespace-separated token and must fit u8 (engine `%hd` opcode space as
/// serialized — HHI_FORMAT.md:128-182); the rest are kept verbatim.
fn parse_command_tokens(inner: &[u8], cur: &Cursor, cmd_start: usize) -> Result<(u8, Vec<String>), HhiError> {
    let text = std::str::from_utf8(inner).map_err(|_| {
        cur.err_at(cmd_start, "command inner text is not ASCII (invalid UTF-8)")
    })?;
    let mut tokens = text.split_whitespace();
    let op_tok = tokens
        .next()
        .ok_or_else(|| cur.err_at(cmd_start, "command `<< >>` has no opcode token"))?;
    let op = op_tok
        .parse::<u8>()
        .map_err(|_| cur.err_at(cmd_start, format!("command opcode `{}` is not a u8", op_tok)))?;
    Ok((
        op,
        tokens.map(|t| t.to_string()).collect(),
    ))
}
