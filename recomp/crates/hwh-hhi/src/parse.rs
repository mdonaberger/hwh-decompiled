//! Byte-oriented `.hhi` parser.
//!
//! Ported from `hhi-reader/src/main.rs` (proven against every archived play),
//! tightened for byte exactness.
//!
//! **Map slots are ABSOLUTE (offset, length) spans into the RAW play buffer
//! (byte 0 = 'H' of "Header:") — RESOLVED via decomp + byte verification
//! (ticket 007/008):** the loader is a linear in-memory scan (`main16_raw.c`
//! 24180, 2836; no fseek/ftell), so Map position in the file is irrelevant.
//! Verified byte-exact on both sample plays:
//! - type 1 slots = the `Char:` definition lines (span includes the leading
//!   `\r\n`; e.g. demo `<<128 35 0 1>>` = Narrator's Char line).
//! - type 2 slots = an act's script region: demo `<<551 2496 0 2>>` ends at
//!   3047 == Header.totalLength; bioclass's two acts are `[566..3287)` and
//!   `[3524..6254)` (≈ EOF), one per Map.
//! - type 4 slots = nested `Map:` line spans or the `-1` sentinel (length
//!   ≈ Header.chunkLength).
//!
//! Line endings: plays mix CRLF and bare-CR (bioclass starts a body after a
//! bare `\r`). Sections/commands are parsed after normalizing `\r\n`/`\r` →
//! `\n`; offsets in `Chunk`/`MapSection` line_offset are normalized-space,
//! while **MapSlot offset/length stay RAW-buffer values** (per above).
//! Chunk line: the engine scans `Chunk:` + `%d` with scanf and then reads
//! commands straight from the stream, so version-100 plays ride the body on
//! the header line (`Chunk: 0 <<  8 26  1 Title... >>`); there the body
//! starts at the `<<` following the index, not after the newline.
//!
//! Raw-text preservation (the byte-exact-save prerequisite): the bytes the
//! field grammar does not consume are captured verbatim at parse time, in
//! RAW file coordinates — `Header::padding`, [`Play::orphan`] (the stray
//! bytes between the Header line and the first section line),
//! `MapSection::raw_tail` (everything after a Map line's last slot through
//! to the next section, where a v110 act's script rides inline),
//! `Chunk::line_tail`/`raw_prefixes`/`raw_tails` (the chunk-line tail, the
//! inter-command separators and per-command trailing text), and
//! [`Play::trailing`] (the final `\x00` sentinel). The writer re-emits these
//! spans verbatim, so a save reproduces the original line ends (`\r\n` vs
//! bare `\r`) and filler bytes exactly.

use crate::model::{CharDef, Chunk, Command, CuedCommand, Header, MapSection, MapSlot, Play};

#[derive(Clone, Debug)]
pub struct ParseError {
    /// Offset in the **normalized** byte buffer (see module docs).
    pub offset: usize,
    pub message: String,
}

impl std::fmt::Display for ParseError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        write!(f, "at byte {}: {}", self.offset, self.message)
    }
}

impl std::error::Error for ParseError {}

/// `\s` → space; `\0` terminator → removed. Matches the original's unescaping.
pub fn unescape(s: &str) -> String {
    s.replace("\\s", " ").replace("\\0", "")
}

/// The engine's line-ending normalization (`\r\n` → `\n`, then bare `\r` → `\n`).
pub fn normalize_endings(raw: &[u8]) -> Vec<u8> {
    let mut out = Vec::with_capacity(raw.len());
    let mut i = 0;
    while i < raw.len() {
        if raw[i] == b'\r' {
            if i + 1 < raw.len() && raw[i + 1] == b'\n' {
                i += 1; // CRLF → one \n
            }
            out.push(b'\n');
            i += 1;
        } else {
            out.push(raw[i]);
            i += 1;
        }
    }
    out
}

/// Parse a complete play. Offsets in the returned structures are relative to
/// the normalized buffer (use [`normalize_endings`] to reproduce it); the
/// raw-capture fields (`Header::padding`, [`Play::orphan`],
/// [`Chunk::line_tail`]/`raw_prefixes`/`raw_tails`, `MapSection::raw_tail`,
/// [`Play::trailing`]) hold RAW file coordinates, verbatim.
pub fn parse(raw: &[u8]) -> Result<Play, ParseError> {
    let norm = normalize_endings(raw);
    let rmap = raw_offset_map(raw);
    parse_normalized(&norm, raw, &rmap)
}

/// Normalized→raw offset map: entry *i* is the raw offset of normalized
/// byte *i*, entry `norm.len()` is `raw.len()`. Normalization maps each
/// `\r\n`/`\r` onto one `\n`, so consecutive entries may be 1 or 2 apart
/// and every raw byte belongs to exactly one normalized byte.
pub(crate) fn raw_offset_map(raw: &[u8]) -> Vec<usize> {
    let mut map = Vec::with_capacity(raw.len() + 1);
    let mut i = 0usize;
    while i < raw.len() {
        map.push(i);
        if raw[i] == b'\r' {
            i += 1; // the \r maps onto the normalized \n …
            if i < raw.len() && raw[i] == b'\n' {
                i += 1; // … and a CRLF absorbs its \n
            }
        } else {
            i += 1;
        }
    }
    map.push(raw.len());
    map
}

/// The raw bytes image of normalized span `[a, b)`.
pub(crate) fn raw_span<'a>(raw: &'a [u8], map: &[usize], a: usize, b: usize) -> &'a [u8] {
    &raw[map[a]..map[b]]
}

/// Split into lines on `\n` with their offsets in the given buffer.
fn lines_with_offsets(buf: &[u8]) -> Vec<(usize, &[u8])> {
    let mut out = Vec::new();
    let mut start = 0usize;
    for (i, &b) in buf.iter().enumerate() {
        if b == b'\n' {
            out.push((start, &buf[start..i]));
            start = i + 1;
        }
    }
    if start < buf.len() {
        out.push((start, &buf[start..]));
    }
    out
}

fn decode(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).into_owned()
}

fn parse_normalized(buf: &[u8], raw: &[u8], rmap: &[usize]) -> Result<Play, ParseError> {
    let lines = lines_with_offsets(buf);
    if lines.is_empty() {
        return Err(ParseError {
            offset: 0,
            message: "empty file".into(),
        });
    }

    // ── Header ──
    let (hdr_off, hdr_line) = lines[0];
    if !hdr_line.starts_with(b"Header:") {
        return Err(ParseError {
            offset: hdr_off,
            message: "missing Header: line".into(),
        });
    }
    let mut nums = [0i32; 9];
    let mut filled = 0usize;
    let mut scan = 7usize; // after "Header:"
    for slot in nums.iter_mut() {
        while scan < hdr_line.len() && hdr_line[scan].is_ascii_whitespace() {
            scan += 1;
        }
        let start = scan;
        while scan < hdr_line.len()
            && (hdr_line[scan].is_ascii_digit() || (scan == start && hdr_line[scan] == b'-'))
        {
            scan += 1;
        }
        if scan == start {
            break;
        }
        *slot = decode(&hdr_line[start..scan])
            .parse()
            .map_err(|_| ParseError {
                offset: hdr_off + start,
                message: "bad header number".into(),
            })?;
        filled += 1;
    }
    if filled < 7 {
        return Err(ParseError {
            offset: hdr_off,
            message: format!("header has {filled} numeric fields, need ≥7"),
        });
    }
    // Padding block: raw bytes after the last numeric field to end of line
    // (the 0xF1-filled block). scanf consumes the trailing separator, so skip
    // whitespace before capturing. RAW coordinates: demo-style filler is
    // not UTF-8 and the writer emits the block byte-exactly.
    while scan < hdr_line.len() && hdr_line[scan].is_ascii_whitespace() {
        scan += 1;
    }
    let padding = raw_span(
        raw,
        rmap,
        hdr_off + scan.min(hdr_line.len()),
        hdr_off + hdr_line.len(),
    )
    .to_vec();
    let header = Header {
        fields: nums,
        padding,
    };

    // ── Characters ──
    let mut chars = Vec::new();
    for &(off, line) in &lines {
        if let Some(rest) = strip_prefix_bytes(line, b"Char:") {
            let text = decode(rest);
            let text = text.trim_start();
            let mut parts = text.splitn(3, ' ');
            let slot: i32 = parts
                .next()
                .unwrap_or("0")
                .trim()
                .parse()
                .map_err(|_| ParseError {
                    offset: off,
                    message: "bad Char slot".into(),
                })?;
            let display_id = parts.next().unwrap_or("").trim().to_string();
            // Field 2 numerically: the v100 art-body carrier (cast law).
            let cast_id: u32 = display_id.parse().unwrap_or(0);
            let remainder = parts.next().unwrap_or("");
            // Name is everything up to the `\0` escape.
            let (name_raw, after_name) = match remainder.find("\\0") {
                Some(pos) => (&remainder[..pos], &remainder[pos + 2..]),
                None => (remainder, ""),
            };
            let nums: Vec<u32> = after_name
                .split_whitespace()
                .filter_map(|s| s.parse().ok())
                .collect();
            let gn = |i: usize| -> u32 { nums.get(i).copied().unwrap_or(0) };
            chars.push(CharDef {
                slot,
                display_id,
                cast_id,
                raw_name: name_raw.to_string(),
                name: unescape(name_raw),
                gender: gn(0),
                body_type: gn(1),
                voice_type: gn(2),
                pose_group: gn(3),
                reserved: gn(4),
                costume: gn(5),
            });
        }
    }

    // ── Sections ──
    // The trailing `\x00` sentinel (the creator's EOF terminator, e.g.
    // bioclass's final `>>\x00`) belongs to no section; every section span
    // stops before it.
    let trailing: Vec<u8> = if buf.last() == Some(&0) {
        let start = buf.iter().rposition(|&b| b == 0).unwrap_or(buf.len());
        raw[rmap[start]..].to_vec()
    } else {
        Vec::new()
    };
    let content_end = buf.len() - trailing.len();
    // The orphan span: everything between the Header line's line-end and
    // the first section line (`Char:`/`Map:`/`Chunk:`), RAW coordinates.
    // bioclass.hhi carries a stray `Ma` line there. The span excludes the
    // line-end before the first section (the section emitters supply their
    // own leading `\r\n`) but includes the Header line's own line-end, so
    // verbatim emission reproduces `...\r\nMa` before the next `\r\nChar:`.
    let orphan: Vec<u8> = match lines
        .iter()
        .position(|(_, line)| {
            strip_prefix_bytes(line, b"Char:").is_some()
                || strip_prefix_bytes(line, b"Map:").is_some()
                || strip_prefix_bytes(line, b"Chunk:").is_some()
        })
        .filter(|&ix| ix > 0)
    {
        Some(ix) => {
            let first_start = lines[ix].0;
            raw_span(raw, rmap, lines[0].0 + lines[0].1.len(), first_start - 1).to_vec()
        }
        None => Vec::new(),
    };
    // Section line starts (`Map:`/`Chunk:`) — the span boundary every
    // section runs to (minus its line-end).
    let section_starts: Vec<usize> = lines
        .iter()
        .filter(|(_, line)| {
            strip_prefix_bytes(line, b"Map:").is_some()
                || strip_prefix_bytes(line, b"Chunk:").is_some()
        })
        .map(|(off, _)| *off)
        .collect();

    // ── Chunks (bodies + normalized byte offsets) ──
    let mut chunks = Vec::new();
    for &(off, line) in &lines {
        if let Some(rest) = strip_prefix_bytes(line, b"Chunk:") {
            // scanf semantics: skip whitespace, then read an optionally
            // signed integer. The engine is a linear scan (main16_raw.c
            // 24180) that reads the command stream from whatever byte
            // follows the number, so any remainder on this line is not part
            // of the index — v100 plays ride the chunk body on the header
            // line (`Chunk: 0 <<  8 26  1 Title... >>`).
            let mut scan = 0usize;
            while scan < rest.len() && rest[scan].is_ascii_whitespace() {
                scan += 1;
            }
            let num_start = scan;
            if scan < rest.len() && matches!(rest[scan], b'-' | b'+') {
                scan += 1;
            }
            let digits_start = scan;
            while scan < rest.len() && rest[scan].is_ascii_digit() {
                scan += 1;
            }
            if scan == digits_start {
                return Err(ParseError {
                    offset: off,
                    message: "bad Chunk index".into(),
                });
            }
            let index: i32 = decode(&rest[num_start..scan])
                .parse()
                .map_err(|_| ParseError {
                    offset: off,
                    message: "bad Chunk index".into(),
                })?;
            // Body starts after this line's newline — except in v100 plays,
            // where the body rides on the header line and begins at the
            // first `<<` following the chunk index.
            let body_offset = match rest[scan..].windows(2).position(|w| w == b"<<") {
                Some(rel) => off + "Chunk:".len() + scan + rel,
                None => off + line.len() + 1,
            };
            // The chunk-line tail: raw bytes between the index and the body
            // (` \r` v110 / ` ` v100), emitted verbatim by the writer.
            let line_tail = raw_span(raw, rmap, off + "Chunk:".len() + scan, body_offset).to_vec();
            // Body ends where the next Map:/Chunk: line starts; the newline
            // before it is the body's last byte boundary (excluded). The
            // trailing sentinel (if any) ends the file's last section.
            let body_end = match section_starts.iter().copied().find(|&s| s > off) {
                Some(next) => next.saturating_sub(1),
                None => content_end,
            }
            .min(content_end);
            let body_len = body_end.saturating_sub(body_offset);
            let (commands, raw_prefixes, raw_tails) = parse_chunk_commands(
                &buf[body_offset..body_offset + body_len],
                raw,
                rmap,
                body_offset,
            );
            chunks.push(Chunk {
                index,
                body_offset,
                body_len,
                line_tail,
                commands,
                raw_prefixes,
                raw_tails,
            });
        }
    }

    // ── Map sections ──
    let mut map = Vec::new();
    let mut map_sections = Vec::new();
    for &(off, line) in &lines {
        if strip_prefix_bytes(line, b"Map:").is_some() {
            let text = decode(line);
            let mut pos = 0usize;
            // Tail starts after the `Map:` keyword when the line captures
            // no slot at all.
            let mut last_slot_end = "Map:".len();
            let mut slots = Vec::new();
            while let Some(rel) = text[pos..].find("<<") {
                let start = pos + rel;
                let Some(end_rel) = text[start..].find(">>") else {
                    break;
                };
                let end = start + end_rel + 2;
                let inner = &text[start + 2..start + end_rel];
                let nums: Vec<i32> = inner
                    .split_whitespace()
                    .filter_map(|s| s.parse().ok())
                    .collect();
                if nums.len() >= 4 {
                    slots.push(MapSlot {
                        offset: nums[0],
                        length: nums[1],
                        char_id: nums[2],
                        slot_type: nums[3],
                    });
                    last_slot_end = end;
                }
                pos = end;
            }
            // Raw tail: everything after the last captured slot through to
            // the next section's line-end (the next `Map:`/`Chunk:` line,
            // or the trailing sentinel). A v110 act's script rides inline
            // on its Map line after the slot table, so this tail is the
            // act's free text plus its inline commands.
            let tail_end = match section_starts.iter().copied().find(|&s| s > off) {
                Some(next) => next.saturating_sub(1),
                None => content_end,
            }
            .min(content_end)
            .max(off + last_slot_end);
            let raw_tail = raw_span(raw, rmap, off + last_slot_end, tail_end).to_vec();
            map.append(&mut slots.clone());
            map_sections.push(MapSection {
                line_offset: off,
                slots,
                raw_tail,
            });
        }
    }

    Ok(Play {
        header,
        orphan,
        chars,
        chunks,
        map,
        map_sections,
        trailing,
    })
}

fn strip_prefix_bytes<'a>(line: &'a [u8], prefix: &[u8]) -> Option<&'a [u8]> {
    if line.len() >= prefix.len() && &line[..prefix.len()] == prefix {
        Some(&line[prefix.len()..])
    } else {
        None
    }
}

// ── Chunk command parsing (ported from hhi-reader) ──────────────────────────

fn parse_chunk_commands(
    body: &[u8],
    raw: &[u8],
    rmap: &[usize],
    base: usize,
) -> (Vec<CuedCommand>, Vec<Vec<u8>>, Vec<Vec<u8>>) {
    let chunk = &decode(body);
    let mut result: Vec<CuedCommand> = Vec::new();
    let mut raw_prefixes: Vec<Vec<u8>> = Vec::new();
    let mut raw_tails: Vec<Vec<u8>> = Vec::new();
    let mut pos = 0;
    let bytes = chunk.as_bytes();

    while pos < bytes.len() {
        // Find next <<
        if let Some(rel) = chunk[pos..].find("<<") {
            let cmd_start = pos + rel;
            // Raw separator span before this command: everything since the
            // previous `>>` (or the body start). The cleaned-text assembly
            // below may drop it (whitespace-only runs carry no words); the
            // raw capture keeps it — these are the inter-command
            // separators the old AST dropped. RAW coordinates via the
            // normalized→raw map (body-local `pos` + `base`).
            raw_prefixes.push(raw_span(raw, rmap, base + pos, base + cmd_start).to_vec());
            // The previous command's raw tail is the same span.
            if let Some(last_tail) = raw_tails.last_mut() {
                *last_tail = raw_prefixes.last().expect("just pushed").clone();
            }
            // Text before this command belongs to the previous command
            if cmd_start > pos {
                let between = &chunk[pos..cmd_start];
                let trimmed = between.trim_matches(|c| c == '\n' || c == '\r');
                if !trimmed.is_empty() {
                    if let Some(last) = result.last_mut() {
                        if last.1.is_none() {
                            last.1 = Some(unescape(trimmed));
                        } else {
                            let existing = last.1.as_ref().unwrap().clone();
                            last.1 = Some(format!("{} {}", existing, unescape(trimmed)));
                        }
                    }
                }
            }

            // Find matching >>
            if let Some(end_rel) = chunk[cmd_start..].find(">>") {
                let cmd_end = cmd_start + end_rel + 2;
                let inner = &chunk[cmd_start + 2..cmd_start + end_rel];
                let cmd = parse_command(inner);
                result.push((cmd, None, (base + cmd_start) as u32));
                raw_tails.push(Vec::new());
                pos = cmd_end;
            } else {
                break;
            }
        } else {
            // Remaining text — also the last command's raw tail (verbatim,
            // unlike the trimmed text view below).
            if let Some(last_tail) = raw_tails.last_mut() {
                *last_tail = raw_span(raw, rmap, base + pos, base + chunk.len()).to_vec();
            }
            let rest = chunk[pos..].trim();
            if !rest.is_empty() {
                if let Some(last) = result.last_mut() {
                    if last.1.is_none() {
                        last.1 = Some(unescape(rest));
                    }
                }
            }
            break;
        }
    }

    (result, raw_prefixes, raw_tails)
}

fn parse_command(inner: &str) -> Command {
    let inner = inner.trim();

    // Opcodes with embedded strings: 17 (word replace), 9 (title), and
    // the version-100 opening token 8.
    if inner.starts_with("17 ") || inner.starts_with("17\t") {
        // << 17 surface\0 replacement\0 >>
        let rest = &inner[3..];
        let parts: Vec<&str> = rest.splitn(2, "\\0").collect();
        let surface = unescape(parts[0].trim());
        let replacement = if parts.len() > 1 {
            unescape(parts[1].trim())
        } else {
            String::new()
        };
        return Command::WordReplace {
            surface,
            replacement,
        };
    }

    if inner.starts_with("9 ") {
        // << 9 style [\r]Title\0 … >> — everything after the style integer
        // is captured verbatim (`post`): the optional leading `\r` escape,
        // the `\0` terminator, and the trailing bytes the engine ignores
        // (corpus: ` \rFriends\sForever?\0 0`, ` Biology\sClass\0 0`).
        let rest = &inner[2..];
        let style_end = rest.find(' ').unwrap_or(rest.len());
        let style: i32 = rest[..style_end].parse().unwrap_or(0);
        let post = rest[style_end..].to_string();
        let title_text = post
            .trim_start_matches(' ')
            .trim_start_matches("\\r")
            .split("\\0")
            .next()
            .unwrap_or("");
        return Command::Title {
            style,
            text: unescape(title_text),
            post,
        };
    }

    if inner.starts_with("8 ") || inner.starts_with("8\t") {
        // << 8 sceneKey open Title\0 count (slot x y)×count >> — the
        // version-100 opening token. The title rides the engine's scanf
        // `%s`: the `\s` escapes keep it one token, the literal `\0`
        // terminates it before the count. A record without the `\0`
        // terminator falls through to the integer path (the placement
        // records cannot be located without it).
        if let Some(cmd) = parse_opening(&inner[1..]) {
            return cmd;
        }
    }

    // All other commands: space-separated integers.
    let nums: Vec<i32> = inner
        .split_whitespace()
        .filter_map(|s| s.parse().ok())
        .collect();

    if nums.is_empty() {
        return Command::Unknown {
            opcode: -1,
            args: vec![],
        };
    }

    let opcode = nums[0];
    let args = &nums[1..];

    match opcode {
        18 => Command::Shot {
            fields: args.to_vec(),
        },
        5 => Command::Sound {
            resource_id: args.first().copied().unwrap_or(0),
        },
        7 => Command::Speak {
            char_id: args.first().copied().unwrap_or(0),
        },
        1 => Command::Pose {
            char_id: arg(args, 0),
            pose: arg(args, 1),
        },
        2 => Command::Mood {
            char_id: arg(args, 0),
            mood: arg(args, 1),
        },
        3 => Command::MoveTo {
            char_id: arg(args, 0),
            x: arg(args, 1),
            y: arg(args, 2),
        },
        4 => Command::Facing {
            char_id: arg(args, 0),
            facing: arg(args, 1),
        },
        13 => Command::Beat { beat: arg(args, 0) },
        15 => Command::Animate {
            char_id: arg(args, 0),
            dx: arg(args, 1),
            dy: arg(args, 2),
            mode: arg(args, 3),
        },
        16 => Command::Visibility {
            char_id: arg(args, 0),
            state: arg(args, 1),
        },
        19 => Command::Action {
            char_id: arg(args, 0),
            count: arg(args, 1),
        },
        12 => Command::SlotState {
            slot: arg(args, 0),
            state: arg(args, 1),
        },
        _ => Command::Unknown {
            opcode,
            args: args.to_vec(),
        },
    }
}

fn arg(args: &[i32], i: usize) -> i32 {
    args.get(i).copied().unwrap_or(0)
}

/// The version-100 opening token after the opcode char:
/// `sceneKey open Title\0 count (slot x y)×count`. `None` when the
/// shape does not fit (missing `\0` terminator, non-integer head, or a
/// negative count) — the caller falls back to the integer path rather
/// than guessing where the records start.
fn parse_opening(rest: &str) -> Option<Command> {
    // The head fields ride scanf `%s` tokens with runs of separators
    // between them — split twice at the first whitespace of each run so
    // empty tokens from consecutive separators can't poison the parse.
    let mut it = rest.trim_start().splitn(2, char::is_whitespace);
    let scene_key = it.next().unwrap_or("").trim().parse::<i32>().ok()?;
    let mut it = it.next()?.trim_start().splitn(2, char::is_whitespace);
    let open = it.next().unwrap_or("").trim().parse::<i32>().ok()?;
    let tail = it.next()?.trim_start();
    let term = tail.find("\\0")?;
    let title = unescape(tail[..term].trim());
    let nums: Vec<i32> = tail[term + 2..]
        .split_whitespace()
        .filter_map(|s| s.parse().ok())
        .collect();
    let count = usize::try_from(nums.first().copied().unwrap_or(0)).ok()?;
    let mut placements = Vec::with_capacity(count);
    let mut idx = 1;
    while placements.len() < count && idx + 3 <= nums.len() {
        placements.push(crate::model::OpeningPlacement {
            slot: nums[idx],
            x: nums[idx + 1],
            y: nums[idx + 2],
        });
        idx += 3;
    }
    Some(Command::Opening {
        scene_key,
        open,
        title,
        placements,
    })
}
