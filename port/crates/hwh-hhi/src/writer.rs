// law: HHI_CONSTRUCTION — the build side of the .hhi law. The parse side
// (header/character/chunk/map/cursor) replays retained byte spans
// (HHI_FORMAT.md:17 round-trip law); NOTHING in the parse tree can
// construct a record from structured values (the span fields are
// pub(crate)). This module is the construction layer: builders that emit
// canonical .hhi byte forms from editor data, such that
// `Play::parse(builder_output)` succeeds and re-serializes byte-identically.
//
// Byte-form law (every width/separator below is corpus-verified over all 7
// fixtures — demo, bioclass, 005, hippie, Brndead, philned, jjfood — and
// the fixture-rebuild test in this file reconstructs every fixture byte
// from parsed structured values alone):
//
// Header (HHI_FORMAT.md:43-66, scanf "Header: %hd %ld %ld %hd %hd %hd %hd
// %hd %hd"):
//   `Header: v tl cl scene r0 nchars flag r1 r2 <padding>`
//   9 plain decimal fields, single-space separated, one trailing space,
//   then the raw padding block ending CRLF. Canonical padding for new
//   plays = demo.hhi's `[0x00] + [0xF1; 93] + "\r\n"`.
//
// Char (HHI_FORMAT.md:71-99, scanf "%s%s%02d%02d%02d%02d%02d%02d%02d%4d"):
//   `Char: slot display name\0 gender body voice pose reserved costume\r\n`
//   plain decimals, name = the escaped token (escape_token + `\0`
//   terminator), CRLF line ending (every observed record).
//
// Chunk (HHI_FORMAT.md:102-126): `Chunk: <index> <body>` — body bytes are
//   Text segments and `<<...>>` commands inline, NOT line-separated.
//
// Commands (serializer table, HHI_FORMAT.md:128-182, verified against
// MAIN16.DLL seg-11c0; op-8 corpus widths from 4 title-shot instances):
//   ops 1,2,3,4,5,7,12,13,14,15,16,17,19: `<< op arg arg ... >>` — plain
//       decimals, single spaces.
//   op 18 (scene shot): `<< %2d %2d %2d` then per staged record
//       ` %2d %3d %3d %2d %2d %2d` (slot x y z pose mood — readout 002
//       field order) then ` >>`  — e.g. demo's
//       `<< 18 14  1  6  57  42  1  3  7 >>`.
//   op 8 (title shot / opener): `<< %2d %2d %2d %s(title\0) %2d(count)`
//       then per record ` %2d %3d %3d` (slot x y) — the grammar of
//       `hwh_host::placement::decode_opener` (`4 + count×3` args) and the
//       seg-11c0 scanf loop (`"%2hd %2hd %2hd %s "` + `"%2hd "` +
//       `"%hd "×3` per record, DGROUP @0x8edfb). All four corpus openers
//       are count=2 — e.g. philned's
//       `<<  8 11  1 Phil\sand\sNed's\s...\0  2  4  72  88  1 213  65 >>`
//       = row 11, flag_b 1, count 2, records (4,72,88) and (1,213,65).
//
// Map (HHI_FORMAT.md:184-221): `Map: ` + tight groups
//   `<<start length charId slotType>>` (NO inner padding —
//   `<<128 35 0 1>>`), single-space separated, ending with the sentinel
//   `<<-1 length 0 4>>`, then the raw tail (canonical EOF tail ` \x00`,
//   demo/jjfood/005/hippie/Brndead form).
//
// Well-formedness law enforced here (parse-side poison patterns): a Text
// segment must not contain `<<` (the chunk scanner would read it as a
// command — HHI_FORMAT.md:118-126) and no constructed byte span may
// contain a line-start `Char:`/`Chunk:`/`Map:` keyword (the boundary rule,
// cursor::Cursor::boundary_from, would split the record). Every section
// that is followed by another must end with `\n` so the next keyword is
// line-start anchored. Text tokens (names, titles, word-spotting) must not
// contain LF or NUL (LF breaks the record; NUL is the terminator law,
// HHI_FORMAT.md:223-231).
#![allow(clippy::module_name_repetitions)]

use crate::character;
use crate::{Header, HhiError, MapSection, MapSlot, Play, Section};

/// CRLF — the record line-ending law of every observed file
/// (HHI_FORMAT.md:223 "Line endings: CRLF throughout").
pub const CRLF: &[u8] = b"\r\n";

// ---------------------------------------------------------------------------
// Field-order facts (the truth Lane 2 builds against)
// ---------------------------------------------------------------------------

/// Field order and meaning of the 9 header fields (HHI_FORMAT.md:47-61).
pub const HEADER_FIELDS: [&str; 9] = [
    "version",       // 110 demo-era engine files; 100 user-authored plays
    "total_length",  // engine's chunk-text byte length (observed demo: 3047; NOT the raw body sum — engine-buffer units, see readout notes)
    "chunk_length",  // engine's first-chunk text length (observed demo: 237)
    "scene_id",      // backdrop resource index of the play's opening scene
    "reserved0",     // always 0 in the corpus
    "num_chars",     // number of Char: records (demo: 13 = Narrator + 12)
    "flag",          // always 1 in the corpus
    "reserved1",     // always 0 in the corpus
    "reserved2",     // always 0 in the corpus
];

/// Default `flag` (field 6) of every corpus header.
pub const HEADER_FLAG_DEFAULT: i32 = 1;

/// Field order and meaning of the 9 Char fields (HHI_FORMAT.md:75-90).
pub const CHAR_FIELDS: [&str; 9] = [
    "slot",        // 0-based slot; 0 is always the Narrator (HHI_FORMAT.md:97)
    "display_id",  // usually equals slot
    "name",        // escaped token: `\s` = space, `\0` = C-string terminator
    "gender",      // 1 = male, 2 = female (HHI_FORMAT.md:89)
    "body_type",   // Im08 sprite-set selector (HHI_FORMAT.md:90-95)
    "voice_type",  // TTS voice profile
    "pose_group",  // default pose group
    "reserved",    // always 0 in the corpus
    "costume",     // costume/variant index
];

/// Default `reserved` (field 7) of every corpus Char record.
pub const CHAR_RESERVED_DEFAULT: i32 = 0;

/// Field order and meaning of one `<<start length charId slotType>>` map
/// slot (HHI_FORMAT.md:191-201).
pub const MAP_SLOT_FIELDS: [&str; 4] = [
    "start",    // byte offset into the engine's chunk text buffer
    "length",   // byte length of the slot's text
    "char_id",  // owning character (0 = Narrator)
    "slot_type",// 1 = speech, 2 = narration, 4 = sentinel (HHI_FORMAT.md:204-214)
];

/// The map slot-type values (HHI_FORMAT.md:204-214).
pub const MAP_TYPE_SPEECH: i32 = 1;
pub const MAP_TYPE_NARRATION: i32 = 2;
pub const MAP_TYPE_SENTINEL: i32 = 4;

/// The sentinel's `start` value (HHI_FORMAT.md:212-214: the final slot is
/// always `<<-1 length 0 4>>`).
pub const MAP_SENTINEL_START: i32 = -1;

/// Canonical EOF tail of a constructed Map record (` \x00` — the demo,
/// jjfood, 005, hippie and Brndead form).
pub const MAP_TAIL_CANONICAL: &[u8] = b" \x00";

/// Per-record printf widths of the op-8 opener serializer (slot %2d,
/// x %3d, y %3d — hwh_host::placement::decode_opener grammar `4 + count×3`
/// args, all four corpus openers byte-verified at count=2).
pub const OP8_RECORD_WIDTHS: [usize; 3] = [2, 3, 3];

/// Op-8 argument layout after the opcode (the facts the editor model
/// renders against): three fixed ints + the title token + the count +
/// `(slot x y)` per staged record. `row` is the backdrop-row slot
/// (PlayDoc.scene_row law: row×10 = backdrop cel base); `flag_b`'s
/// semantics are [VERIFY] (0 or 1 in the corpus).
pub const OP8_ARG_FIELDS: [&str; 5] = [
    "row",   // backdrop row (scene_row law)
    "flag_b",// 0 or 1 in the corpus — semantics [VERIFY]
    "title", // escaped + `\0`-terminated play title
    "count", // number of staged records (2 in every corpus opener)
    "(slot x y)×count", // staged records, widths [2, 3, 3]
];

// ---------------------------------------------------------------------------
// Errors
// ---------------------------------------------------------------------------

/// A construction failure. `output()` never panics; every rejected input
/// is one of these.
#[derive(Debug, Clone)]
pub enum WriterError {
    /// A chunk Text segment contains `<<` — the scanner would read it as a
    /// command (HHI_FORMAT.md:118-126).
    TextContainsCommandOpen { at: usize },
    /// A constructed span contains a line-start section keyword, which the
    /// parse boundary rule (cursor::Cursor::boundary_from) would treat as
    /// the next record.
    SectionKeywordInjection { keyword: String, at: usize },
    /// Display text (name/title/word-spotting) contains LF or NUL — LF
    /// breaks the record, NUL is the terminator law.
    InvalidTextByte { display: String, byte: u8 },
    /// A command's argument list does not fit its serializer shape.
    CommandShape { op: u8, message: String },
    /// A raw verbatim token carries bytes a file token cannot.
    InvalidRawToken { token: String, byte: u8 },
    /// A section that is followed by another section does not end with LF
    /// (the next keyword would stop being line-start anchored).
    SectionNotNewlineTerminated { section: &'static str },
    /// The assembled stream failed `Play::parse` (a builder bug — never
    /// expected; carried verbatim for the caller).
    Parse(HhiError),
}

impl std::fmt::Display for WriterError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            WriterError::TextContainsCommandOpen { at } => {
                write!(f, "chunk text contains `<<` at byte {at} — escape or split it (the scanner reads it as a command)")
            }
            WriterError::SectionKeywordInjection { keyword, at } => {
                write!(f, "line-start keyword `{keyword}` at byte {at} would split the record")
            }
            WriterError::InvalidTextByte { display, byte } => {
                write!(f, "display text {display:?} contains byte 0x{byte:02X} (LF/NUL are unrepresentable)")
            }
            WriterError::CommandShape { op, message } => {
                write!(f, "op-{op} argument shape: {message}")
            }
            WriterError::InvalidRawToken { token, byte } => {
                write!(f, "raw token {token:?} contains byte 0x{byte:02X} (whitespace/`<<`/`>>` would corrupt the command)")
            }
            WriterError::SectionNotNewlineTerminated { section } => {
                write!(f, "{section} section is followed by another but does not end with LF")
            }
            WriterError::Parse(e) => write!(f, "constructed stream failed parse: {e}"),
        }
    }
}

impl std::error::Error for WriterError {}

// ---------------------------------------------------------------------------
// Escaping
// ---------------------------------------------------------------------------

/// Encode display text as a file token: space → `\s`, CR → `\r`
/// (HHI_FORMAT.md:223-231 — the ONLY documented escapes; `\0` is added by
/// [`escape_token_terminated`]). A literal backslash is **not**
/// representable: the decoder keeps `\X` as backslash+X verbatim for
/// undocumented X (crate::unescape), so no encoding of one byte round-
/// trips — builders reject `\` (with LF and NUL) instead of inventing an
/// escape.
pub fn escape_token(display: &str) -> String {
    let mut out = String::with_capacity(display.len() + 2);
    for c in display.chars() {
        match c {
            ' ' => out.push_str("\\s"),
            '\r' => out.push_str("\\r"),
            other => out.push(other),
        }
    }
    out
}

/// `escape_token` plus the `\0` C-string terminator (the corpus name and
/// title form — every Char name and every op-8/op-9/op-17 text token).
pub fn escape_token_terminated(display: &str) -> String {
    let mut out = escape_token(display);
    out.push_str("\\0");
    out
}

// ---------------------------------------------------------------------------
// Shared span validation
// ---------------------------------------------------------------------------

const KEYWORDS: [&[u8]; 3] = [b"Char:", b"Chunk:", b"Map:"];

/// Reject `<<` inside chunk Text (scanner collision law).
fn validate_text_segment(bytes: &[u8]) -> Result<(), WriterError> {
    if let Some(at) = find(bytes, b"<<") {
        return Err(WriterError::TextContainsCommandOpen { at });
    }
    reject_line_start_keywords(bytes)
}

/// Reject line-start `Char:`/`Chunk:`/`Map:` inside any constructed span
/// (boundary-split law). A keyword at byte 0 of a chunk BODY never splits
/// (the boundary scan starts strictly after the position and requires a
/// preceding LF), so only LF-preceded keywords are poison.
fn reject_line_start_keywords(bytes: &[u8]) -> Result<(), WriterError> {
    let mut i = 0usize;
    while i < bytes.len() {
        if bytes[i] == b'\n' {
            for kw in KEYWORDS {
                if bytes[i + 1..].starts_with(kw) {
                    return Err(WriterError::SectionKeywordInjection {
                        keyword: String::from_utf8_lossy(kw).into_owned(),
                        at: i + 1,
                    });
                }
            }
        }
        i += 1;
    }
    Ok(())
}

/// Reject the bytes a file token cannot carry (used for verbatim Raw args:
/// whitespace would shift the printf shape, `<<`/`>>` would collide with
/// the command scanner, NUL is the terminator law).
fn validate_raw_token(token: &str) -> Result<(), WriterError> {
    for &b in token.as_bytes() {
        if matches!(b, b' ' | b'\t' | b'\n' | b'\r' | 0) {
            return Err(WriterError::InvalidRawToken {
                token: token.to_string(),
                byte: b,
            });
        }
    }
    if token.contains("<<") || token.contains(">>") {
        return Err(WriterError::InvalidRawToken {
            token: token.to_string(),
            byte: b'<',
        });
    }
    Ok(())
}

/// Reject the display bytes that cannot survive token encoding: LF (record
/// break), NUL (terminator law) and backslash (the decoder keeps `\X`
/// verbatim for undocumented X — no backslash encoding round-trips, see
/// [`escape_token`]). CR is escapable (`\r`), space is escapable (`\s`).
fn validate_display_text(display: &str) -> Result<(), WriterError> {
    for c in display.chars() {
        if c == '\n' || c == '\0' || c == '\\' {
            return Err(WriterError::InvalidTextByte {
                display: display.to_string(),
                byte: if c == '\n' {
                    b'\n'
                } else if c == '\0' {
                    0
                } else {
                    b'\\'
                },
            });
        }
    }
    Ok(())
}

fn find(hay: &[u8], needle: &[u8]) -> Option<usize> {
    if needle.is_empty() || hay.len() < needle.len() {
        return None;
    }
    hay.windows(needle.len()).position(|w| w == needle)
}

/// Render `v` right-aligned in `width` spaces (printf `%*d` law).
fn push_width(v: i32, width: usize, out: &mut Vec<u8>) {
    let s = format!("{v:>width$}");
    out.extend_from_slice(s.as_bytes());
}

// ---------------------------------------------------------------------------
// Commands
// ---------------------------------------------------------------------------

/// One argument of a constructed command.
#[derive(Debug, Clone)]
pub enum CommandArg {
    /// A plain decimal (printf `%d`/`%Nd`).
    Int(i32),
    /// Display text — rendered through `escape_token` (no terminator; add
    /// it to the display text or use the op constructors).
    Text(String),
    /// A verbatim file token (escaped form, e.g. `\rFriends\sForever?\0`).
    /// The canonical round-trip path for parsed foreign tokens.
    Raw(String),
}

impl CommandArg {
    fn render(&self, out: &mut Vec<u8>) -> Result<(), WriterError> {
        match self {
            CommandArg::Int(v) => out.extend_from_slice(v.to_string().as_bytes()),
            CommandArg::Text(display) => {
                validate_display_text(display)?;
                let token = escape_token(display);
                validate_raw_token(&token).map_err(|_| WriterError::InvalidRawToken {
                    token: token.clone(),
                    byte: b'<',
                })?;
                out.extend_from_slice(token.as_bytes());
            }
            CommandArg::Raw(token) => {
                validate_raw_token(token)?;
                out.extend_from_slice(token.as_bytes());
            }
        }
        Ok(())
    }
}

/// One staged-character record of an op-18 scene shot
/// (`slot x y z pose mood` — readout 002 field order, HHI_FORMAT.md:144).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ShotRecord {
    pub slot: i32,
    /// Raw signed scene-stage pixel x (negative = offstage,
    /// HHI_FORMAT.md:184-221 coordinate note).
    pub x: i32,
    /// Raw signed scene-stage pixel y.
    pub y: i32,
    /// Z-order (HHI_FORMAT.md:144).
    pub z: i32,
    pub pose: i32,
    pub mood: i32,
}

impl ShotRecord {
    pub fn new(slot: i32, x: i32, y: i32, z: i32, pose: i32, mood: i32) -> ShotRecord {
        ShotRecord { slot, x, y, z, pose, mood }
    }
}

/// One staged record of an op-8 opener (`slot x y` — the
/// `hwh_host::placement::Placement` triple).
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct OpenerRecord {
    pub slot: i32,
    /// Raw signed scene-stage pixel x (negative = offstage).
    pub x: i32,
    /// Raw signed scene-stage pixel y.
    pub y: i32,
}

impl OpenerRecord {
    pub fn new(slot: i32, x: i32, y: i32) -> OpenerRecord {
        OpenerRecord { slot, x, y }
    }
}

/// One `<< opcode args >>` command in canonical serializer form.
#[derive(Debug, Clone)]
pub struct CommandSpec {
    pub op: u8,
    pub args: Vec<CommandArg>,
}

impl CommandSpec {
    /// A command in the plain serializer form `<< op arg arg ... >>`
    /// (every documented op except 8/18). Use the named constructors below
    /// for the documented ops.
    pub fn plain(op: u8, args: Vec<CommandArg>) -> CommandSpec {
        CommandSpec { op, args }
    }

    /// Rebuild a command from a parsed `Command`'s `op` + `args` (the
    /// corpus replay path): numeric tokens become [`CommandArg::Int`],
    /// everything else stays [`CommandArg::Raw`], and the op-8/op-18 width
    /// laws re-render the corpus spacing byte-exactly.
    pub fn from_parsed(op: u8, args: &[String]) -> CommandSpec {
        let args = args
            .iter()
            .map(|t| match t.parse::<i32>() {
                Ok(v) => CommandArg::Int(v),
                Err(_) => CommandArg::Raw(t.clone()),
            })
            .collect();
        CommandSpec { op, args }
    }

    /// `<< 1 slot action >>` — play the design's n-th ACTN action
    /// (opcodes.rs OP_PLAY_ACTION law; serializer `<< %hd %hd %hd >>`).
    pub fn play_action(slot: i32, action: i32) -> CommandSpec {
        CommandSpec::plain(1, vec![CommandArg::Int(slot), CommandArg::Int(action)])
    }

    /// `<< 2 charId moodId >>` — set mood (opcodes.rs OP_SET_MOOD).
    pub fn set_mood(char_id: i32, mood: i32) -> CommandSpec {
        CommandSpec::plain(2, vec![CommandArg::Int(char_id), CommandArg::Int(mood)])
    }

    /// `<< 3 slot x y >>` — move to raw scene-stage pixels
    /// (opcodes.rs OP_MOVE_TO).
    pub fn move_to(slot: i32, x: i32, y: i32) -> CommandSpec {
        CommandSpec::plain(
            3,
            vec![CommandArg::Int(slot), CommandArg::Int(x), CommandArg::Int(y)],
        )
    }

    /// `<< 4 slot facing >>` — set facing (opcodes.rs OP_SET_FACING).
    pub fn set_facing(slot: i32, facing: i32) -> CommandSpec {
        CommandSpec::plain(4, vec![CommandArg::Int(slot), CommandArg::Int(facing)])
    }

    /// `<< 5 soundId >>` — sound cue (opcodes.rs OP_SOUND_CUE).
    pub fn sound_cue(sound_id: i32) -> CommandSpec {
        CommandSpec::plain(5, vec![CommandArg::Int(sound_id)])
    }

    /// `<< 7 charId >>` — speak assignment; the following text is the
    /// para (opcodes.rs OP_SPEAK).
    pub fn speak(char_id: i32) -> CommandSpec {
        CommandSpec::plain(7, vec![CommandArg::Int(char_id)])
    }

    /// `<< 8 row flag_b title\0 count (slot x y)×count >>` — the op-8 title
    /// shot / opener ([`OP8_ARG_FIELDS`]; widths per [`OP8_RECORD_WIDTHS`]).
    /// Grammar = `hwh_host::placement::decode_opener` (`4 + count×3` args) and
    /// the seg-11c0 scanf loop; `title` is display text (escaped +
    /// `\0`-terminated here). The short form (no staged records) is
    /// `records: &[]`.
    pub fn title_shot_records(row: i32, flag_b: i32, title: &str, records: &[OpenerRecord]) -> CommandSpec {
        CommandSpec {
            op: 8,
            args: vec![
                CommandArg::Int(row),
                CommandArg::Int(flag_b),
                CommandSpec::terminated_text(title),
                CommandArg::Int(records.len() as i32),
            ]
            .into_iter()
            .chain(
                records
                    .iter()
                    .flat_map(|r| {
                        [
                            CommandArg::Int(r.slot),
                            CommandArg::Int(r.x),
                            CommandArg::Int(r.y),
                        ]
                    }),
            )
            .collect(),
        }
    }

    /// `<< 9 style \rTitle\0 alignment >>` — title card (opcodes.rs
    /// OP_TITLE_CARD [VERIFY]; the `\r` prefix is the demo token law).
    pub fn title_card(style: i32, title: &str, alignment: i32) -> CommandSpec {
        CommandSpec::plain(
            9,
            vec![
                CommandArg::Int(style),
                Self::terminated_text(&format!("\r{title}")),
                CommandArg::Int(alignment),
            ],
        )
    }

    /// `<< 13 n >>` — action/beat (opcodes.rs OP_BEAT).
    pub fn beat(n: i32) -> CommandSpec {
        CommandSpec::plain(13, vec![CommandArg::Int(n)])
    }

    /// `<< 15 slot x y pose >>` — walk start at ABSOLUTE stage pixels
    /// (opcodes.rs OP_ANIMATE_MOVE; readout 002 re-key law).
    pub fn animate_move(slot: i32, x: i32, y: i32, pose: i32) -> CommandSpec {
        CommandSpec::plain(
            15,
            vec![
                CommandArg::Int(slot),
                CommandArg::Int(x),
                CommandArg::Int(y),
                CommandArg::Int(pose),
            ],
        )
    }

    /// `<< 16 slot state >>` — set visibility, argument order (slot,
    /// state) proven from the corpus (opcodes.rs OP_SET_VISIBILITY).
    pub fn set_visibility(slot: i32, state: i32) -> CommandSpec {
        CommandSpec::plain(16, vec![CommandArg::Int(slot), CommandArg::Int(state)])
    }

    /// `<< 17 surface\0 replacement\0 >>` — pronunciation word-spotting
    /// (opcodes.rs OP_WORD_REPLACE [VERIFY]; both tokens `\0`-terminated).
    pub fn word_replace(surface: &str, replacement: &str) -> CommandSpec {
        CommandSpec::plain(
            17,
            vec![Self::terminated_text(surface), Self::terminated_text(replacement)],
        )
    }

    /// Display text as a verbatim escaped + `\0`-terminated token (the
    /// corpus name/title/word law). Poison bytes are caught at render.
    fn terminated_text(display: &str) -> CommandArg {
        CommandArg::Raw(escape_token_terminated(display))
    }

    /// `<< 18 sceneId count (slot x y z pose mood)×count >>` — scene shot
    /// with staged records (readout 002 field order). The short form
    /// (count 0, no records) is `records: &[]`.
    pub fn scene_shot(scene_id: i32, records: &[ShotRecord]) -> CommandSpec {
        let mut args = vec![
            CommandArg::Int(scene_id),
            CommandArg::Int(records.len() as i32),
        ];
        args.extend(
            records
                .iter()
                .flat_map(|r| {
                    [
                        CommandArg::Int(r.slot),
                        CommandArg::Int(r.x),
                        CommandArg::Int(r.y),
                        CommandArg::Int(r.z),
                        CommandArg::Int(r.pose),
                        CommandArg::Int(r.mood),
                    ]
                }),
        );
        CommandSpec { op: 18, args }
    }

    /// `<< 19 slot state >>` — set actor state (opcodes.rs OP_ACTOR_STATE).
    pub fn actor_state(slot: i32, state: i32) -> CommandSpec {
        CommandSpec::plain(19, vec![CommandArg::Int(slot), CommandArg::Int(state)])
    }

    /// Canonical serializer bytes (the width laws of this module's header
    /// doc). Errors only on poison bytes or a shape violation.
    pub fn render(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = Vec::new();
        out.extend_from_slice(b"<< ");
        match self.op {
            18 => {
                // `<< %2d(op) %2d %2d` + per-record ` %2d %3d %3d %2d %2d %2d` + ` >>`.
                // args = [scene, count, then 6 fields per staged record].
                if self.args.len() < 2 || !(self.args.len() - 2).is_multiple_of(6) {
                    return Err(WriterError::CommandShape {
                        op: 18,
                        message: format!(
                            "expected 2 + 6k args (scene, count, records), found {}",
                            self.args.len()
                        ),
                    });
                }
                push_width(self.op as i32, 2, &mut out);
                for (i, arg) in self.args.iter().enumerate() {
                    let v = self.int_arg(arg, 18, i)?;
                    // i 0 = scene, 1 = count, then record fields
                    // (slot, x, y, z, pose, mood) with widths 2,3,3,2,2,2.
                    let width = match i {
                        0 | 1 => 2,
                        _ => match (i - 2) % 6 {
                            0 => 2,
                            1 | 2 => 3,
                            3..=5 => 2,
                            _ => unreachable!(),
                        },
                    };
                    out.push(b' ');
                    push_width(v, width, &mut out);
                }
            }
            8 => {
                // `<< %2d(op) %2d %2d %s %2d(count)` + per record
                // ` %2d %3d %3d` + ` >>` — args = [row, flag_b, title,
                // count, then 3 ints per staged record]
                // (hwh_host::placement::decode_opener: 4 + count×3).
                if self.args.len() < 4 || !(self.args.len() - 4).is_multiple_of(3) {
                    return Err(WriterError::CommandShape {
                        op: 8,
                        message: format!(
                            "expected 4 + 3k args (row, flag_b, title, count, records), found {}",
                            self.args.len()
                        ),
                    });
                }
                // head: `%2d` of the op itself, then `%2d %2d %s %2d`
                push_width(self.op as i32, 2, &mut out);
                for i in 0..2 {
                    let v = self.int_arg(&self.args[i], 8, i)?;
                    out.push(b' ');
                    push_width(v, 2, &mut out);
                }
                out.push(b' ');
                self.args[2].render(&mut out)?;
                let count = self.int_arg(&self.args[3], 8, 3)?;
                out.push(b' ');
                push_width(count, 2, &mut out);
                if self.args.len() != 4 + (count.max(0) as usize) * 3 {
                    return Err(WriterError::CommandShape {
                        op: 8,
                        message: format!(
                            "count {} does not match the {} staged ints present",
                            count,
                            self.args.len() - 4
                        ),
                    });
                }
                // record widths (corpus + scanf law): slot %2d, x %3d, y %3d
                for i in 4..self.args.len() {
                    let v = self.int_arg(&self.args[i], 8, i)?;
                    out.push(b' ');
                    push_width(v, OP8_RECORD_WIDTHS[(i - 4) % 3], &mut out);
                }
            }
            _ => {
                out.extend_from_slice(self.op.to_string().as_bytes());
                for arg in &self.args {
                    out.push(b' ');
                    arg.render(&mut out)?;
                }
            }
        }
        out.extend_from_slice(b" >>");
        Ok(out)
    }

    fn int_arg(&self, arg: &CommandArg, op: u8, i: usize) -> Result<i32, WriterError> {
        match arg {
            CommandArg::Int(v) => Ok(*v),
            other => Err(WriterError::CommandShape {
                op,
                message: format!("arg {i} must be an integer, found {other:?}"),
            }),
        }
    }
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

/// The canonical new-play padding: demo.hhi's `[0x00] + [0xF1; 93] +
/// CRLF` (HHI_FORMAT.md:62-66 "93 bytes in observed files" — demo form).
pub fn canonical_header_padding() -> Vec<u8> {
    let mut pad = Vec::with_capacity(96);
    pad.push(0x00);
    pad.extend_from_slice(&[0xF1; 93]);
    pad.extend_from_slice(CRLF);
    pad
}

/// Builds the `Header:` record.
#[derive(Debug, Clone)]
pub struct HeaderBuilder {
    pub version: i32,
    pub total_length: i32,
    pub chunk_length: i32,
    pub scene_id: i32,
    pub reserved0: i32,
    pub num_chars: i32,
    pub flag: i32,
    pub reserved1: i32,
    pub reserved2: i32,
    /// Raw padding bytes (must end with LF when sections follow). Defaults
    /// to [`canonical_header_padding`].
    pub padding: Vec<u8>,
}

impl HeaderBuilder {
    /// A new-play header: version 100 (user plays), the corpus defaults
    /// (reserved 0, flag 1) and the canonical demo-style padding.
    pub fn new(version: i32, total_length: i32, chunk_length: i32, scene_id: i32, num_chars: i32) -> HeaderBuilder {
        HeaderBuilder {
            version,
            total_length,
            chunk_length,
            scene_id,
            reserved0: 0,
            num_chars,
            flag: HEADER_FLAG_DEFAULT,
            reserved1: 0,
            reserved2: 0,
            padding: canonical_header_padding(),
        }
    }

    /// Import a parsed header (padding bytes retained verbatim).
    pub fn from_parsed(h: &Header) -> HeaderBuilder {
        HeaderBuilder {
            version: h.version,
            total_length: h.total_length,
            chunk_length: h.chunk_length,
            scene_id: h.scene_id,
            reserved0: h.reserved0,
            num_chars: h.num_chars,
            flag: h.flag,
            reserved1: h.reserved1,
            reserved2: h.reserved2,
            padding: h.padding.clone(),
        }
    }

    /// Canonical bytes: `Header: ` + the 9 plain decimals single-space
    /// separated + one trailing space + the raw padding.
    pub fn output(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = Vec::new();
        out.extend_from_slice(b"Header: ");
        for (i, v) in [
            self.version,
            self.total_length,
            self.chunk_length,
            self.scene_id,
            self.reserved0,
            self.num_chars,
            self.flag,
            self.reserved1,
            self.reserved2,
        ]
        .iter()
        .enumerate()
        {
            if i > 0 {
                out.push(b' ');
            }
            out.extend_from_slice(v.to_string().as_bytes());
        }
        out.push(b' ');
        if self.padding.is_empty() || self.padding.last() != Some(&b'\n') {
            return Err(WriterError::SectionNotNewlineTerminated {
                section: "Header padding",
            });
        }
        reject_line_start_keywords(&self.padding)?;
        out.extend_from_slice(&self.padding);
        Ok(out)
    }
}

// ---------------------------------------------------------------------------
// Char
// ---------------------------------------------------------------------------

/// Builds one `Char:` record (field order = [`CHAR_FIELDS`], CRLF ending).
#[derive(Debug, Clone)]
pub struct CharBuilder {
    pub slot: i32,
    pub display_id: i32,
    /// Display name (escaped + `\0`-terminated on output).
    pub name: String,
    pub gender: i32,
    pub body_type: i32,
    pub voice_type: i32,
    pub pose_group: i32,
    pub reserved: i32,
    pub costume: i32,
}

impl CharBuilder {
    /// A new character (reserved defaults to 0 — the corpus law). Eight
    /// fields is the corpus Char shape itself (field 7 is the always-0
    /// reserved), hence the argument count.
    #[allow(clippy::too_many_arguments)]
    pub fn new(
        slot: i32,
        display_id: i32,
        name: &str,
        gender: i32,
        body_type: i32,
        voice_type: i32,
        pose_group: i32,
        costume: i32,
    ) -> CharBuilder {
        CharBuilder {
            slot,
            display_id,
            name: name.to_string(),
            gender,
            body_type,
            voice_type,
            pose_group,
            reserved: CHAR_RESERVED_DEFAULT,
            costume,
        }
    }

    /// Import a parsed record (the name re-encodes through
    /// `escape_token` + the parsed terminator flag).
    pub fn from_parsed(c: &character::Character) -> Result<CharBuilder, WriterError> {
        validate_display_text(&c.name)?;
        Ok(CharBuilder {
            slot: c.slot,
            display_id: c.display_id,
            name: c.name.clone(),
            gender: c.gender,
            body_type: c.body_type,
            voice_type: c.voice_type,
            pose_group: c.pose_group,
            reserved: c.reserved,
            costume: c.costume,
        })
    }

    /// The raw name token (escaped form + `\0` terminator).
    pub fn name_token(&self) -> Result<Vec<u8>, WriterError> {
        validate_display_text(&self.name)?;
        Ok(escape_token_terminated(&self.name).into_bytes())
    }

    /// Canonical bytes: `Char: slot display <name\0> gender body voice
    /// pose reserved costume\r\n`.
    pub fn output(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = Vec::new();
        out.extend_from_slice(b"Char: ");
        for (i, v) in [
            self.slot,
            self.display_id,
        ]
        .iter()
        .enumerate()
        {
            if i > 0 {
                out.push(b' ');
            }
            out.extend_from_slice(v.to_string().as_bytes());
        }
        out.push(b' ');
        out.extend_from_slice(&self.name_token()?);
        for v in [
            self.gender,
            self.body_type,
            self.voice_type,
            self.pose_group,
            self.reserved,
            self.costume,
        ] {
            out.push(b' ');
            out.extend_from_slice(v.to_string().as_bytes());
        }
        out.extend_from_slice(CRLF);
        Ok(out)
    }
}

// ---------------------------------------------------------------------------
// Chunk
// ---------------------------------------------------------------------------

/// One span of a constructed chunk body.
#[derive(Debug, Clone)]
pub enum BodySegment {
    /// Verbatim body bytes (dialogue, narration, `\r`/`\r\n` breaks, even
    /// a trailing `\x00` — all corpus-legal). Must not contain `<<` or a
    /// line-start section keyword.
    Text(Vec<u8>),
    /// A constructed command (canonical serializer bytes).
    Command(CommandSpec),
}

/// Builds one `Chunk: <index> <body>` record.
#[derive(Debug, Clone)]
pub struct ChunkBuilder {
    pub index: i32,
    pub segments: Vec<BodySegment>,
}

impl ChunkBuilder {
    pub fn new(index: i32) -> ChunkBuilder {
        ChunkBuilder {
            index,
            segments: Vec::new(),
        }
    }

    /// Push display text (UTF-8 bytes, validated).
    pub fn text(&mut self, display: &str) -> &mut ChunkBuilder {
        self.segments.push(BodySegment::Text(display.as_bytes().to_vec()));
        self
    }

    /// Push verbatim body bytes (`\r`/`\r\n` breaks, trailing `\x00`, …).
    pub fn text_bytes(&mut self, bytes: &[u8]) -> &mut ChunkBuilder {
        self.segments.push(BodySegment::Text(bytes.to_vec()));
        self
    }

    /// Push a bare CR — the corpus paragraph-break byte (demo bodies
    /// separate paras with `\r`, blank lines with `\r\r`).
    pub fn newline(&mut self) -> &mut ChunkBuilder {
        self.text_bytes(b"\r")
    }

    /// Push a constructed command.
    pub fn command(&mut self, spec: CommandSpec) -> &mut ChunkBuilder {
        self.segments.push(BodySegment::Command(spec));
        self
    }

    /// Import a parsed chunk: text spans verbatim, commands rebuilt
    /// through [`CommandSpec::from_parsed`] (canonical widths).
    pub fn from_parsed(c: &crate::chunk::Chunk) -> Result<ChunkBuilder, WriterError> {
        let mut b = ChunkBuilder::new(c.index);
        for seg in &c.segments {
            match seg {
                crate::chunk::Segment::Text(t) => {
                    validate_text_segment(t)?;
                    b.segments.push(BodySegment::Text(t.clone()));
                }
                crate::chunk::Segment::Command(cmd) => {
                    b.segments.push(BodySegment::Command(CommandSpec::from_parsed(
                        cmd.op,
                        &cmd.args,
                    )));
                }
            }
        }
        Ok(b)
    }

    /// Canonical bytes: `Chunk: <index> ` + segments.
    pub fn output(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = Vec::new();
        out.extend_from_slice(b"Chunk: ");
        out.extend_from_slice(self.index.to_string().as_bytes());
        out.push(b' ');
        for seg in &self.segments {
            match seg {
                BodySegment::Text(t) => {
                    validate_text_segment(t)?;
                    out.extend_from_slice(t);
                }
                BodySegment::Command(c) => out.extend_from_slice(&c.render()?),
            }
        }
        Ok(out)
    }
}

// ---------------------------------------------------------------------------
// Map
// ---------------------------------------------------------------------------

/// One constructed `<<start length charId slotType>>` slot.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MapSlotSpec {
    pub start: i32,
    pub length: i32,
    pub char_id: i32,
    pub slot_type: i32,
}

impl MapSlotSpec {
    pub fn new(start: i32, length: i32, char_id: i32, slot_type: i32) -> MapSlotSpec {
        MapSlotSpec { start, length, char_id, slot_type }
    }

    /// The `<<-1 length 0 4>>` end marker (HHI_FORMAT.md:212-214).
    pub fn sentinel(length: i32) -> MapSlotSpec {
        MapSlotSpec {
            start: MAP_SENTINEL_START,
            length,
            char_id: 0,
            slot_type: MAP_TYPE_SENTINEL,
        }
    }

    /// Import a parsed slot's values.
    pub fn from_parsed(s: &MapSlot) -> MapSlotSpec {
        MapSlotSpec {
            start: s.start,
            length: s.length,
            char_id: s.char_id,
            slot_type: s.slot_type,
        }
    }

    fn render(&self, out: &mut Vec<u8>) {
        out.extend_from_slice(b"<<");
        for (i, v) in [self.start, self.length, self.char_id, self.slot_type]
            .iter()
            .enumerate()
        {
            if i > 0 {
                out.push(b' ');
            }
            out.extend_from_slice(v.to_string().as_bytes());
        }
        out.extend_from_slice(b">>");
    }
}

/// Builds one `Map:` record: tight slot groups + the raw tail (defaults to
/// [`MAP_TAIL_CANONICAL`], the ` \x00` EOF form).
#[derive(Debug, Clone)]
pub struct MapBuilder {
    pub slots: Vec<MapSlotSpec>,
    pub tail: Vec<u8>,
}

impl MapBuilder {
    pub fn new() -> MapBuilder {
        MapBuilder {
            slots: Vec::new(),
            tail: MAP_TAIL_CANONICAL.to_vec(),
        }
    }

    /// Push a slot.
    pub fn slot(&mut self, spec: MapSlotSpec) -> &mut MapBuilder {
        self.slots.push(spec);
        self
    }

    /// Push the sentinel `<<-1 length 0 4>>`.
    pub fn sentinel(&mut self, length: i32) -> &mut MapBuilder {
        self.slots.push(MapSlotSpec::sentinel(length));
        self
    }

    /// Replace the raw tail (default ` \x00`).
    pub fn tail_bytes(&mut self, bytes: &[u8]) -> &mut MapBuilder {
        self.tail = bytes.to_vec();
        self
    }

    /// Import a parsed map record: slot values canonically re-rendered,
    /// tail bytes verbatim.
    pub fn from_parsed(m: &MapSection) -> Result<MapBuilder, WriterError> {
        reject_line_start_keywords(&m.tail)?;
        Ok(MapBuilder {
            slots: m.slots.iter().map(MapSlotSpec::from_parsed).collect(),
            tail: m.tail.clone(),
        })
    }

    /// Canonical bytes: `Map: ` + groups joined by single spaces + tail.
    pub fn output(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = Vec::new();
        out.extend_from_slice(b"Map: ");
        for (i, slot) in self.slots.iter().enumerate() {
            if i > 0 {
                out.push(b' ');
            }
            slot.render(&mut out);
        }
        reject_line_start_keywords(&self.tail)?;
        out.extend_from_slice(&self.tail);
        Ok(out)
    }
}

impl Default for MapBuilder {
    fn default() -> MapBuilder {
        MapBuilder::new()
    }
}

// ---------------------------------------------------------------------------
// Play assembly
// ---------------------------------------------------------------------------

/// One section of a constructed play, in file order.
#[derive(Debug, Clone)]
pub enum PlaySection {
    Char(CharBuilder),
    Chunk(ChunkBuilder),
    Map(MapBuilder),
}

impl PlaySection {
    fn name(&self) -> &'static str {
        match self {
            PlaySection::Char(_) => "Char",
            PlaySection::Chunk(_) => "Chunk",
            PlaySection::Map(_) => "Map",
        }
    }

    fn output(&self) -> Result<Vec<u8>, WriterError> {
        match self {
            PlaySection::Char(c) => c.output(),
            PlaySection::Chunk(c) => c.output(),
            PlaySection::Map(m) => m.output(),
        }
    }

    /// Import a parsed section (canonical re-render of its values).
    pub fn from_parsed(s: &Section) -> Result<PlaySection, WriterError> {
        match s {
            Section::Character(c) => Ok(PlaySection::Char(CharBuilder::from_parsed(c)?)),
            Section::Chunk(c) => Ok(PlaySection::Chunk(ChunkBuilder::from_parsed(c)?)),
            Section::Map(m) => Ok(PlaySection::Map(MapBuilder::from_parsed(m)?)),
        }
    }
}

/// Assembles a complete .hhi byte stream: header + sections in order.
///
/// The composition path for Lane 2's `PlayDoc::to_play`:
/// `PlayWriter::output()` → `Play::parse` (via [`PlayWriter::to_play`])
/// yields the span-retaining `Play` the playback stack consumes.
#[derive(Debug, Clone)]
pub struct PlayWriter {
    pub header: HeaderBuilder,
    pub sections: Vec<PlaySection>,
}

impl PlayWriter {
    pub fn new(header: HeaderBuilder) -> PlayWriter {
        PlayWriter {
            header,
            sections: Vec::new(),
        }
    }

    pub fn push(&mut self, section: PlaySection) -> &mut PlayWriter {
        self.sections.push(section);
        self
    }

    pub fn char(&mut self, c: CharBuilder) -> &mut PlayWriter {
        self.push(PlaySection::Char(c))
    }

    pub fn chunk(&mut self, c: ChunkBuilder) -> &mut PlayWriter {
        self.push(PlaySection::Chunk(c))
    }

    pub fn map(&mut self, m: MapBuilder) -> &mut PlayWriter {
        self.push(PlaySection::Map(m))
    }

    /// The canonical .hhi bytes. Every section followed by another must
    /// end with LF (the line-start keyword law); the header padding always
    /// must.
    pub fn output(&self) -> Result<Vec<u8>, WriterError> {
        let mut out = self.header.output()?;
        let last = self.sections.len().saturating_sub(1);
        for (i, section) in self.sections.iter().enumerate() {
            let bytes = section.output()?;
            if i < last && bytes.last() != Some(&b'\n') {
                return Err(WriterError::SectionNotNewlineTerminated {
                    section: section.name(),
                });
            }
            out.extend_from_slice(&bytes);
        }
        Ok(out)
    }

    /// `Play::parse(self.output()?)` — the construction→parse identity
    /// path. The parse round-trip law (`Ok(parse(x)) ⇒ serialize(x) == x`)
    /// makes the result byte-stable.
    pub fn to_play(&self) -> Result<Play, WriterError> {
        let bytes = self.output()?;
        Play::parse(&bytes).map_err(WriterError::Parse)
    }

    /// Import a parsed play as a writer document (header + every section
    /// canonically re-rendered from its values). Used by the corpus
    /// rebuild proof: `PlayWriter::from_play(&Play::parse(x)?).output()`
    /// must reproduce `x` byte-exactly for every fixture.
    pub fn from_play(p: &Play) -> Result<PlayWriter, WriterError> {
        let mut w = PlayWriter::new(HeaderBuilder::from_parsed(&p.header));
        for s in &p.sections {
            w.push(PlaySection::from_parsed(s)?);
        }
        Ok(w)
    }
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

#[cfg(test)]
mod tests {
    use super::*;
    use std::path::PathBuf;

    fn repo_root() -> PathBuf {
        std::env::var_os("HWH_ROOT")
            .map(PathBuf::from)
            .unwrap_or_else(|| PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../.."))
    }

    fn fixture(name: &str) -> Vec<u8> {
        std::fs::read(repo_root().join(name))
            .unwrap_or_else(|e| panic!("cannot read fixture {}: {}", name, e))
    }

    const FIXTURES: &[&str] = &[
        "demo.hhi",
        "bioclass.hhi",
        "example hhi/005.hhi",
        "example hhi/hippie.hhi",
        "example hhi/Brndead.hhi",
        "example hhi/philned.hhi",
        "example hhi/jjfood.hhi",
    ];

    /// Construction law: parse(builder bytes) succeeds and the parse-side
    /// replay is byte-identical.
    fn assert_parse_identity(bytes: &[u8]) -> Play {
        let play = Play::parse(bytes)
            .unwrap_or_else(|e| panic!("constructed stream failed parse: {}", e));
        assert_eq!(play.serialize(), bytes, "parse->serialize diverges");
        play
    }

    // -- escaping -----------------------------------------------------------

    #[test]
    fn escape_token_roundtrips_display_text() {
        let zoo = [
            "Gus",
            "Phil and Ned's Excellent Space Adventure",
            "Friends Forever?",
            "carriage\rreturn",
            "tabs\tand!punct?stay",
            "",
        ];
        for display in zoo {
            let escaped = escape_token(display);
            let decoded = crate::unescape(&escaped);
            assert_eq!(decoded, display, "escape/unescape diverges for {display:?}");
            let (name, terminated) =
                character::decode_name(escape_token_terminated(display).as_bytes());
            assert!(terminated);
            assert_eq!(name, display, "terminated name diverges for {display:?}");
        }
        // corpus token forms
        assert_eq!(escape_token("Phil and Ned's"), "Phil\\sand\\sNed's");
        assert_eq!(escape_token_terminated("Gus"), "Gus\\0");
    }

    // -- canonical command byte forms --------------------------------------

    #[test]
    fn canonical_command_byte_forms() {
        let cases: Vec<(CommandSpec, &str)> = vec![
            (CommandSpec::play_action(7, 6), "<< 1 7 6 >>"),
            (CommandSpec::set_mood(2, 14), "<< 2 2 14 >>"),
            (CommandSpec::move_to(1, -17, 74), "<< 3 1 -17 74 >>"),
            (CommandSpec::set_facing(7, 1), "<< 4 7 1 >>"),
            (CommandSpec::sound_cue(1538), "<< 5 1538 >>"),
            (CommandSpec::speak(6), "<< 7 6 >>"),
            (
                CommandSpec::title_card(4, "Friends Forever?", 0),
                "<< 9 4 \\rFriends\\sForever?\\0 0 >>",
            ),
            (CommandSpec::beat(1), "<< 13 1 >>"),
            (CommandSpec::animate_move(3, 237, 54, 0), "<< 15 3 237 54 0 >>"),
            (CommandSpec::set_visibility(8, 0), "<< 16 8 0 >>"),
            (
                CommandSpec::word_replace("minute ", "menete"),
                "<< 17 minute\\s\\0 menete\\0 >>",
            ),
            (CommandSpec::actor_state(3, 2), "<< 19 3 2 >>"),
            // op 18: %2d %2d %2d + records %2d %3d %3d %2d %2d %2d (demo form)
            (
                CommandSpec::scene_shot(14, &[ShotRecord::new(6, 57, 42, 1, 3, 7)]),
                "<< 18 14  1  6  57  42  1  3  7 >>",
            ),
            (
                CommandSpec::scene_shot(11, &[ShotRecord::new(2, 122, 37, 2, 3, 4)]),
                "<< 18 11  1  2 122  37  2  3  4 >>",
            ),
            // short form (005.hhi corpus bytes)
            (CommandSpec::scene_shot(68, &[]), "<< 18 68  0 >>"),
            // negative offstage coordinate (bioclass corpus widths)
            (
                CommandSpec::scene_shot(
                    36,
                    &[ShotRecord::new(6, -102, 43, 2, 0, 10), ShotRecord::new(7, 50, 8, 1, 0, 10)],
                ),
                "<< 18 36  2  6 -102  43  2  0 10  7  50   8  1  0 10 >>",
            ),
            // op 8 opener: row, flag_b, title, count, records [2,3,3] (philned bytes)
            (
                CommandSpec::title_shot_records(
                    11,
                    1,
                    "Phil and Ned's Excellent Space Adventure",
                    &[OpenerRecord::new(4, 72, 88), OpenerRecord::new(1, 213, 65)],
                ),
                "<<  8 11  1 Phil\\sand\\sNed's\\sExcellent\\sSpace\\sAdventure\\0  2  4  72  88  1 213  65 >>",
            ),
            // op 8 with negative record coordinate (jjfood bytes)
            (
                CommandSpec::title_shot_records(
                    17,
                    0,
                    "J.J. Oxnard, Food Inspector",
                    &[OpenerRecord::new(8, 379, 13), OpenerRecord::new(7, -67, 56)],
                ),
                "<<  8 17  0 J.J.\\sOxnard,\\sFood\\sInspector\\0  2  8 379  13  7 -67  56 >>",
            ),
            // op 8 short form (count 0)
            (
                CommandSpec::title_shot_records(5, 1, "Empty", &[]),
                "<<  8  5  1 Empty\\0  0 >>",
            ),
            // opaque corpus op keeps the plain single-space form
            (
                CommandSpec::plain(12, vec![CommandArg::Int(4), CommandArg::Int(1)]),
                "<< 12 4 1 >>",
            ),
        ];
        for (spec, expected) in cases {
            let rendered = spec.render().unwrap_or_else(|e| panic!("{expected}: {e}"));
            assert_eq!(
                String::from_utf8_lossy(&rendered),
                expected,
                "op {} diverges",
                spec.op
            );
        }
    }

    #[test]
    fn from_parsed_renders_corpus_command_bytes() {
        // parsed args (split_whitespace tokens) must re-render the exact
        // corpus raw bytes for every width-sensitive op form.
        let cases: Vec<(&str, u8, Vec<&str>)> = vec![
            ("<< 18 14  1  6  57  42  1  3  7 >>", 18, vec!["14", "1", "6", "57", "42", "1", "3", "7"]),
            ("<< 18 68  0 >>", 18, vec!["68", "0"]),
            ("<< 18 36  3 10  50   8  1  0 10  5 326  30  1  0  7 >>", 18, vec!["36", "3", "10", "50", "8", "1", "0", "10", "5", "326", "30", "1", "0", "7"]),
            ("<<  8 11  1 Phil\\sand\\sNed's\\sExcellent\\sSpace\\sAdventure\\0  2  4  72  88  1 213  65 >>", 8, vec!["11", "1", "Phil\\sand\\sNed's\\sExcellent\\sSpace\\sAdventure\\0", "2", "4", "72", "88", "1", "213", "65"]),
            ("<<  8 17  0 J.J.\\sOxnard,\\sFood\\sInspector\\0  2  8 379  13  7 -67  56 >>", 8, vec!["17", "0", "J.J.\\sOxnard,\\sFood\\sInspector\\0", "2", "8", "379", "13", "7", "-67", "56"]),
            ("<<  8 19  1 Hippie\\sLove\\son\\sMars\\0  2  1 299  40  3  58  48 >>", 8, vec!["19", "1", "Hippie\\sLove\\son\\sMars\\0", "2", "1", "299", "40", "3", "58", "48"]),
            ("<<  8 26  1 Braindead\\sin\\sthe\\sO.R.\\0  2  9 120  34  4 317  46 >>", 8, vec!["26", "1", "Braindead\\sin\\sthe\\sO.R.\\0", "2", "9", "120", "34", "4", "317", "46"]),
            ("<< 9 4 \\rFriends\\sForever?\\0 0 >>", 9, vec!["4", "\\rFriends\\sForever?\\0", "0"]),
            ("<< 17 minute\\s\\0 menete\\0 >>", 17, vec!["minute\\s\\0", "menete\\0"]),
            ("<< 12 4 1 >>", 12, vec!["4", "1"]),
            ("<< 14 6 2 5 >>", 14, vec!["6", "2", "5"]),
        ];
        for (expected, op, args) in cases {
            let spec = CommandSpec::from_parsed(op, &args.iter().map(|s| s.to_string()).collect::<Vec<_>>());
            let rendered = spec.render().unwrap_or_else(|e| panic!("{expected}: {e}"));
            assert_eq!(String::from_utf8_lossy(&rendered), expected);
        }
    }

    // -- per-section byte forms --------------------------------------------

    #[test]
    fn header_char_chunk_map_byte_forms_match_demo() {
        // Header line (demo.hhi bytes 0..130): fields + [0x00] + 93×0xF1 + CRLF.
        let h = HeaderBuilder::new(110, 3047, 237, 5, 13);
        let mut expected = b"Header: 110 3047 237 5 0 13 1 0 0 \x00".to_vec();
        expected.extend_from_slice(&[0xF1; 93]);
        expected.extend_from_slice(b"\r\n");
        assert_eq!(h.output().unwrap(), expected);

        // Char lines (demo.hhi bytes 130..).
        let gus = CharBuilder::new(1, 1, "Gus", 1, 11, 8, 7, 9);
        assert_eq!(gus.output().unwrap(), b"Char: 1 1 Gus\\0 1 11 8 7 0 9\r\n");
        let narrator = CharBuilder::new(0, 0, "Narrator", 2, 26, 2, 6, 0);
        assert_eq!(narrator.output().unwrap(), b"Char: 0 0 Narrator\\0 2 26 2 6 0 0\r\n");

        // Chunk body slices (demo.hhi): title card + speech + word replace.
        let mut chunk = ChunkBuilder::new(0);
        chunk
            .command(CommandSpec::title_card(4, "Friends Forever?", 0))
            .text("Gary's parents just left.")
            .command(CommandSpec::speak(6))
            .text("Hello, is this Lilly?")
            .command(CommandSpec::word_replace("minute ", "menete"));
        assert_eq!(
            chunk.output().unwrap(),
            b"Chunk: 0 << 9 4 \\rFriends\\sForever?\\0 0 >>Gary's parents just left.<< 7 6 >>Hello, is this Lilly?<< 17 minute\\s\\0 menete\\0 >>"
        );

        // Map record (demo.hhi map line): tight groups + sentinel + ` \x00`.
        let mut map = MapBuilder::new();
        map
            .slot(MapSlotSpec::new(128, 35, 0, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(163, 30, 1, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(551, 2496, 0, MAP_TYPE_NARRATION))
            .sentinel(235);
        assert_eq!(
            map.output().unwrap(),
            b"Map: <<128 35 0 1>> <<163 30 1 1>> <<551 2496 0 2>> <<-1 235 0 4>> \x00"
        );
    }

    // -- GATE 1: minimal 1-char / 1-chunk play ------------------------------

    #[test]
    fn gate_minimal_play_construct_parse_serialize_identity() {
        let mut w = PlayWriter::new(HeaderBuilder::new(100, 0, 0, 5, 1));
        w.char(CharBuilder::new(0, 0, "Narrator", 2, 26, 2, 6, 0));
        let mut chunk = ChunkBuilder::new(0);
        chunk
            .command(CommandSpec::scene_shot(14, &[ShotRecord::new(0, 0, 0, 0, 0, 0)]))
            .text("Once upon a stage.")
            .text_bytes(b"\r\n");
        w.chunk(chunk);
        let mut map = MapBuilder::new();
        map
            .slot(MapSlotSpec::new(0, 18, 0, MAP_TYPE_NARRATION))
            .sentinel(0);
        w.map(map);

        let bytes = w.output().expect("assemble");
        assert!(bytes.starts_with(b"Header: 100 "));
        let play = assert_parse_identity(&bytes);
        // structure survived: 1 char, 1 chunk with 1 command, 1 map with 2 slots
        assert_eq!(play.characters().count(), 1);
        assert_eq!(play.chunks().count(), 1);
        assert_eq!(play.command_count(), 1);
        assert_eq!(play.map_slot_count(), 2);
        // the to_play composition path agrees
        let via_to_play = w.to_play().expect("to_play");
        assert_eq!(via_to_play.serialize(), bytes);
    }

    // -- GATE 2: the philned/jjfood shape (op-8 opener + cast + op-7) -------

    #[test]
    fn gate_user_play_shape_op8_staged_cast_speech_identity() {
        let mut w = PlayWriter::new(HeaderBuilder::new(100, 0, 0, 5, 3));
        w.char(CharBuilder::new(0, 0, "Narrator", 2, 26, 2, 6, 0));
        w.char(CharBuilder::new(1, 1, "Phil Tester", 1, 11, 8, 7, 9));
        w.char(CharBuilder::new(2, 2, "Ned", 1, 20, 5, 8, 5));

        // op-8 opener: row 11, flag_b 1, count 2, records (4,72,88) + (1,213,65)
        let mut chunk = ChunkBuilder::new(0);
        chunk.command(CommandSpec::title_shot_records(
            11,
            1,
            "Phil and Ned's Excellent Space Adventure",
            &[OpenerRecord::new(4, 72, 88), OpenerRecord::new(1, 213, 65)],
        ));
        // narration + staged actor lines: op-7 speech, moods, facings, sound
        chunk
            .command(CommandSpec::speak(0))
            .text("Phil and Ned have strayed from their group.")
            .newline()
            .command(CommandSpec::speak(1))
            .command(CommandSpec::set_mood(1, 1))
            .text("This is awesome, dude.")
            .command(CommandSpec::set_facing(1, 2))
            .text("Just look at all this neat sonar stuff.")
            .command(CommandSpec::play_action(1, 2))
            .newline()
            .command(CommandSpec::speak(2))
            .command(CommandSpec::sound_cue(1004))
            .command(CommandSpec::move_to(2, 124, 71))
            .text("It's radar, doofus.")
            .command(CommandSpec::actor_state(2, 1))
            .command(CommandSpec::set_visibility(2, 1))
            .text_bytes(b"\r\n");
        w.chunk(chunk);

        let mut map = MapBuilder::new();
        map
            .slot(MapSlotSpec::new(0, 44, 0, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(44, 22, 1, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(66, 19, 2, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(85, 900, 0, MAP_TYPE_NARRATION))
            .sentinel(0);
        w.map(map);

        let bytes = w.output().expect("assemble");
        let play = assert_parse_identity(&bytes);
        assert_eq!(play.characters().count(), 3);
        assert_eq!(play.header.num_chars, 3);
        assert_eq!(play.header.version, 100);
        // header = 100 (user plays), flag 1, reserved 0
        assert_eq!(play.header.flag, 1);
        assert_eq!(
            (
                play.header.reserved0,
                play.header.reserved1,
                play.header.reserved2
            ),
            (0, 0, 0)
        );
        // op-8 opener survived as the first command with its escaped title,
        // and the arg vector satisfies the decode_opener contract
        // (4 + count×3 args, count at args[3])
        let first = play
            .chunks()
            .next()
            .unwrap()
            .commands()
            .next()
            .unwrap()
            .clone();
        assert_eq!(first.op, 8);
        assert_eq!(first.args[2], "Phil\\sand\\sNed's\\sExcellent\\sSpace\\sAdventure\\0");
        assert_eq!(first.args[3], "2");
        assert_eq!(first.args.len(), 4 + 2 * 3);
        // speech text is owned by the right chars via the escaped name
        let names: Vec<String> = play.characters().map(|c| c.name.clone()).collect();
        assert_eq!(names, vec!["Narrator".to_string(), "Phil Tester".to_string(), "Ned".to_string()]);
    }

    // -- GATE 3: demo-shaped op-18 play, built from scratch -----------------

    #[test]
    fn gate_demo_shape_op18_play_identity() {
        let mut w = PlayWriter::new(HeaderBuilder::new(110, 0, 0, 5, 4));
        w.char(CharBuilder::new(0, 0, "Narrator", 2, 26, 2, 6, 0));
        w.char(CharBuilder::new(1, 1, "Gus", 1, 11, 8, 7, 9));
        w.char(CharBuilder::new(2, 2, "Lilly", 2, 23, 11, 12, 0));
        w.char(CharBuilder::new(6, 6, "Gary", 1, 8, 7, 4, 7));

        let mut chunk = ChunkBuilder::new(0);
        chunk.newline();
        // opening shot exactly as demo opens: `<< 18 14  1  6  57  42  1  3  7 >>`
        chunk.command(CommandSpec::scene_shot(14, &[ShotRecord::new(6, 57, 42, 1, 3, 7)]));
        chunk
            .command(CommandSpec::sound_cue(1538))
            .command(CommandSpec::title_card(4, "Friends Forever?", 0))
            .text("Gary's parents just left for the evening.")
            .command(CommandSpec::speak(6))
            .text("Hello, is this Lilly? This is Gary.")
            .newline()
            .newline();
        // second shot: scene 11, Lilly staged at (122,37) z2 pose3 mood4
        chunk.command(CommandSpec::scene_shot(11, &[ShotRecord::new(2, 122, 37, 2, 3, 4)]));
        chunk
            .command(CommandSpec::speak(2))
            .command(CommandSpec::sound_cue(848))
            .text("Oh, hi Gary. What's up?")
            .command(CommandSpec::speak(6))
            .text("I was...uh, just wondering.")
            .command(CommandSpec::beat(1))
            .command(CommandSpec::animate_move(6, 237, 54, 0))
            .command(CommandSpec::actor_state(6, 2))
            .command(CommandSpec::set_visibility(6, 1))
            .text_bytes(b"\r\n");
        w.chunk(chunk);

        let mut map = MapBuilder::new();
        map
            .slot(MapSlotSpec::new(128, 35, 0, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(163, 30, 1, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(193, 34, 2, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(227, 31, 6, MAP_TYPE_SPEECH))
            .slot(MapSlotSpec::new(551, 2496, 0, MAP_TYPE_NARRATION))
            .sentinel(235);
        w.map(map);

        let bytes = w.output().expect("assemble");
        let play = assert_parse_identity(&bytes);
        assert_eq!(play.characters().count(), 4);
        let cmds: Vec<u8> = play
            .chunks()
            .flat_map(|c| c.commands().map(|c| c.op))
            .collect();
        assert!(cmds.contains(&18));
        assert_eq!(cmds.iter().filter(|&&o| o == 18).count(), 2);
        // the demo opener form is reproduced byte-exactly inside the stream
        let window = bytes.windows(34).find(|w| w.starts_with(b"<< 18 14")).unwrap();
        assert_eq!(window, b"<< 18 14  1  6  57  42  1  3  7 >>");
        assert_eq!(play.map_slot_count(), 6);
    }

    // -- GATE 4: multi-chunk play -------------------------------------------

    #[test]
    fn gate_multi_chunk_play_identity() {
        let mut w = PlayWriter::new(HeaderBuilder::new(100, 0, 0, 68, 2));
        w.char(CharBuilder::new(0, 0, "Narrator", 2, 26, 2, 6, 0));
        w.char(CharBuilder::new(1, 1, "Gus", 1, 11, 8, 7, 9));
        let mut c0 = ChunkBuilder::new(0);
        c0.command(CommandSpec::scene_shot(68, &[]))
            .text("Act one.")
            .text_bytes(b"\r\n");
        w.chunk(c0);
        let mut m0 = MapBuilder::new();
        m0.slot(MapSlotSpec::new(0, 8, 0, MAP_TYPE_NARRATION))
            .sentinel(0);
        m0.tail_bytes(b" \r\n"); // mid-file map: CRLF-terminated like the corpus
        w.map(m0);
        let mut c1 = ChunkBuilder::new(1);
        c1.command(CommandSpec::speak(1))
            .text("Act two.")
            .text_bytes(b"\r\n");
        w.chunk(c1);
        let mut m1 = MapBuilder::new();
        m1.slot(MapSlotSpec::new(0, 8, 1, MAP_TYPE_SPEECH)).sentinel(0);
        w.map(m1);

        let bytes = w.output().expect("assemble");
        let play = assert_parse_identity(&bytes);
        assert_eq!(play.chunks().count(), 2);
        assert_eq!(play.maps().count(), 2);
        // order preserved: Chunk 0, Map, Chunk 1, Map
        let kinds: Vec<&'static str> = play
            .sections
            .iter()
            .map(|s| match s {
                Section::Character(_) => "Char",
                Section::Chunk(_) => "Chunk",
                Section::Map(_) => "Map",
            })
            .collect();
        assert_eq!(kinds, vec!["Char", "Char", "Chunk", "Map", "Chunk", "Map"]);
    }

    // -- THE CORPUS PROOF: rebuild every fixture from structured values -----

    #[test]
    fn rebuild_all_seven_fixtures_byte_exact() {
        for name in FIXTURES {
            let original = fixture(name);
            let play = Play::parse(&original)
                .unwrap_or_else(|e| panic!("{}: parse failed: {}", name, e));
            let rebuilt = PlayWriter::from_play(&play)
                .unwrap_or_else(|e| panic!("{}: import failed: {}", name, e))
                .output()
                .unwrap_or_else(|e| panic!("{}: rebuild failed: {}", name, e));
            assert_eq!(
                rebuilt, original,
                "{}: canonical rebuild diverges from fixture bytes",
                name
            );
        }
    }

    // -- poison rejection ----------------------------------------------------

    #[test]
    fn poison_patterns_are_rejected_not_emitted() {
        // line-start keyword in text would split the record (this text has
        // no `<<`, so the keyword check is the one that fires)
        let mut chunk = ChunkBuilder::new(0);
        chunk.text("line one\r\nMap: stale text");
        assert!(matches!(
            chunk.output(),
            Err(WriterError::SectionKeywordInjection { keyword, .. }) if keyword == "Map:"
        ));
        // `<<` in text is caught first (scanner collision)
        let mut chunk = ChunkBuilder::new(0);
        chunk.text("a << b");
        assert!(matches!(
            chunk.output(),
            Err(WriterError::TextContainsCommandOpen { .. })
        ));
        // LF or NUL in a name is unrepresentable
        let bad = CharBuilder::new(1, 1, "two\nlines", 1, 1, 1, 1, 0);
        assert!(matches!(bad.output(), Err(WriterError::InvalidTextByte { byte: b'\n', .. })));
        let bad = CharBuilder::new(1, 1, "nul\0byte", 1, 1, 1, 1, 0);
        assert!(matches!(bad.output(), Err(WriterError::InvalidTextByte { byte: 0, .. })));
        // a literal backslash cannot round-trip (decoder keeps `\X` verbatim)
        let bad = CharBuilder::new(1, 1, "back\\slash", 1, 1, 1, 1, 0);
        assert!(matches!(bad.output(), Err(WriterError::InvalidTextByte { byte: b'\\', .. })));
        // `>>` inside a command text arg would close the command early
        let spec = CommandSpec::title_card(4, "a >> b", 0);
        assert!(matches!(spec.render(), Err(WriterError::InvalidRawToken { .. })));
        // op-18 shape violations
        let bad = CommandSpec::plain(18, vec![CommandArg::Int(5)]);
        assert!(matches!(bad.render(), Err(WriterError::CommandShape { op: 18, .. })));
        // op-8 needs 4 + 3k args AND the count field must match the record
        // ints present (decode_opener contract)
        let bad = CommandSpec::plain(8, vec![CommandArg::Int(1); 9]);
        assert!(matches!(bad.render(), Err(WriterError::CommandShape { op: 8, .. })));
        let bad = CommandSpec::plain(
            8,
            vec![
                CommandArg::Int(5),
                CommandArg::Int(1),
                CommandArg::Raw("T\\0".into()),
                CommandArg::Int(2),
                CommandArg::Int(1),
                CommandArg::Int(2),
                CommandArg::Int(3),
            ],
        );
        assert!(matches!(bad.render(), Err(WriterError::CommandShape { op: 8, .. })));
        // a mid-file section must end with LF
        let mut w = PlayWriter::new(HeaderBuilder::new(100, 0, 0, 5, 1));
        let mut c0 = ChunkBuilder::new(0);
        c0.text("no trailing newline");
        w.chunk(c0); // chunk is followed by a map → must end with \n
        let mut m = MapBuilder::new();
        m.sentinel(0);
        w.map(m);
        assert!(matches!(
            w.output(),
            Err(WriterError::SectionNotNewlineTerminated { section: "Chunk" })
        ));
        // header padding must end with LF
        let mut h = HeaderBuilder::new(100, 0, 0, 5, 0);
        h.padding = b" \x00".to_vec();
        assert!(matches!(
            h.output(),
            Err(WriterError::SectionNotNewlineTerminated { section: "Header padding" })
        ));
        // keyword injection via header padding override
        let mut h = HeaderBuilder::new(100, 0, 0, 5, 0);
        h.padding = b" \r\nChar: 1 1 x\\0 1 1 1 0 0\r\n".to_vec();
        assert!(matches!(
            h.output(),
            Err(WriterError::SectionKeywordInjection { keyword, .. }) if keyword == "Char:"
        ));
    }

    // -- exported field-order facts stay locked ------------------------------

    #[test]
    fn field_order_facts_are_locked() {
        assert_eq!(
            HEADER_FIELDS,
            [
                "version",
                "total_length",
                "chunk_length",
                "scene_id",
                "reserved0",
                "num_chars",
                "flag",
                "reserved1",
                "reserved2"
            ]
        );
        assert_eq!(
            CHAR_FIELDS,
            [
                "slot",
                "display_id",
                "name",
                "gender",
                "body_type",
                "voice_type",
                "pose_group",
                "reserved",
                "costume"
            ]
        );
        assert_eq!(MAP_SLOT_FIELDS, ["start", "length", "char_id", "slot_type"]);
        assert_eq!(OP8_RECORD_WIDTHS, [2, 3, 3]);
        assert_eq!(
            OP8_ARG_FIELDS,
            ["row", "flag_b", "title", "count", "(slot x y)×count"]
        );
        // corpus defaults
        assert_eq!(HEADER_FLAG_DEFAULT, 1);
        assert_eq!(CHAR_RESERVED_DEFAULT, 0);
        assert_eq!(MAP_SENTINEL_START, -1);
        assert_eq!(MAP_TAIL_CANONICAL, b" \x00");
        // and the builders emit in that order: field 7 of Char is reserved=0
        let out = CharBuilder::new(3, 3, "X", 1, 1, 1, 1, 1).output().unwrap();
        let fields: Vec<&[u8]> = out[6..out.len() - 2].split(|&b| b == b' ').collect();
        assert_eq!(fields.len(), 9);
        assert_eq!(fields[7], b"0");
    }
}
