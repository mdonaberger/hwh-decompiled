// hhi-reader — Reads and renders Hollywood High .hhi play files in the terminal.
//
// Parses the text-based .hhi screenplay format (Header, Char definitions, Chunk
// commands, Map index) and presents each section in a colorful, styled layout
// with the cast, scenes, spoken dialogue, sound cues, and stage directions.

use std::env;
use std::fs;
use std::path::Path;

// ── ANSI styling helpers ────────────────────────────────────────────────────

const RESET: &str = "\x1b[0m";
const BOLD: &str = "\x1b[1m";
const DIM: &str = "\x1b[2m";
const ITALIC: &str = "\x1b[3m";
const UNDERLINE: &str = "\x1b[4m";

fn fg(code: u8) -> String { format!("\x1b[38;5;{}m", code) }
fn bg(code: u8) -> String { format!("\x1b[48;5;{}m", code) }

// A small color palette for character speech (cycled by charId)
const SPEECH_COLORS: [u8; 16] = [
    81,  // cyan
    215, // orange
    156, // green
    183, // lavender
    222, // gold
    210, // pink
    117, // sky blue
    151, // sage
    217, // salmon
    141, // purple
    228, // pale yellow
    114, // mint
    204, // rose
    153, // powder blue
    180, // tan
    194, // pale green
];

fn speech_color(char_id: usize) -> u8 {
    SPEECH_COLORS[char_id % SPEECH_COLORS.len()]
}

// ── Data model ──────────────────────────────────────────────────────────────

struct Character {
    slot: usize,
    name: String,
    gender: u8,     // 1=male, 2=female
    body_type: u32, // actor sprite index
    voice: u32,
    pose: u32,
    flags: u32,     // v100 character/voice flag (0/1/2), 0 in v110
    role: u32,      // ROLE id (1..=27 over MAIN.RF ROLE table)
}

struct Header {
    version: u32,
    map_offset: u32,
    map_length: u32,
    scene_id: u32,
    num_chars: u32,
}

enum Command {
    OpeningShot { scene_id: i32, style: i32, title: String, actors: Vec<(usize, i32, i32)> }, // opcode 8 (v100)
    Shot { fields: Vec<i32> },          // opcode 18 (v110)
    Title { style: i32, text: String }, // opcode 9
    Sound { resource_id: i32 },         // opcode 5
    Speak { char_id: usize },           // opcode 7
    WordReplace { surface: String, replacement: String }, // opcode 17
    Pose { char_id: usize, pose: i32 }, // opcode 1
    Mood { char_id: usize, mood: i32 }, // opcode 2
    MoveTo { char_id: usize, x: i32, y: i32 }, // opcode 3
    Facing { char_id: usize, facing: i32 },    // opcode 4
    TalkState { char_id: usize, state: i32 },  // opcode 12 (v100)
    Beat { beat: i32 },                        // opcode 13
    ActionBandFlag { arg: i32, flag: i32 },    // opcode 14 (v100)
    WalkStart { char_id: usize, x: i32, y: i32, pose: i32 }, // opcode 15
    Visibility { char_id: usize, state: i32 }, // opcode 16
    ActorState { char_id: usize, state: i32 }, // opcode 19
    Unknown { opcode: i32, args: Vec<i32> },
    MapEntry { offset: i32, length: i32, char_id: i32, slot_type: i32 },
}
struct MapSlot {
    offset: i32,
    length: i32,
    char_id: i32,
    slot_type: i32,
}

// ── Parser ──────────────────────────────────────────────────────────────────

fn unescape(s: &str) -> String {
    s.replace("\\s", " ").replace("\\0", "")
}

fn parse_char_line(line: &str) -> Option<Character> {
    let rest = line.strip_prefix("Char:")?.trim_start();
    let mut parts = rest.splitn(3, ' ');
    let slot: usize = parts.next().unwrap_or("0").trim().parse().unwrap_or(0);
    let _id = parts.next().unwrap_or("");
    let remainder = parts.next().unwrap_or("");
    let (name_raw, after_name) = match remainder.find("\\0") {
        Some(pos) => (&remainder[..pos], &remainder[pos + 2..]),
        None => (remainder, ""),
    };
    let nums: Vec<u32> = after_name
        .split_whitespace()
        .filter_map(|s| s.parse().ok())
        .collect();
    let gn = |i: usize| -> u32 { nums.get(i).copied().unwrap_or(0) };
    Some(Character {
        slot,
        name: unescape(name_raw),
        gender: gn(0) as u8,
        body_type: gn(1),
        voice: gn(2),
        pose: gn(3),
        flags: gn(4),
        role: gn(5),
    })
}

fn parse_map_line(line: &str) -> Vec<MapSlot> {
    let mut slots = Vec::new();
    let mut search = line.strip_prefix("Map:").unwrap_or(line);
    while let Some(start) = search.find("<<") {
        if let Some(end) = search[start..].find(">>") {
            let inner = &search[start + 2..start + end];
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
            }
            search = &search[start + end + 2..];
        } else {
            break;
        }
    }
    slots
}

fn slice_latin1(raw: &[u8], off: usize, len: usize) -> String {
    let end = (off + len).min(raw.len());
    if off >= raw.len() { return String::new(); }
    raw[off..end].iter().map(|&b| b as char).collect()
}

fn parse_hhi(raw: &[u8]) -> (Header, Vec<Character>, Vec<(Command, Option<String>)>, Vec<MapSlot>) {
    // ── Header (fixed 128-byte record; stop at first NUL or CR/LF) ──
    let hdr_end = raw.iter().position(|&b| b == 0 || b == b'\r' || b == b'\n').unwrap_or(raw.len().min(128));
    let header_line = slice_latin1(raw, 0, hdr_end);
    let nums: Vec<&str> = header_line
        .strip_prefix("Header:")
        .unwrap_or("")
        .split_whitespace()
        .collect();
    let parse = |i: usize| -> u32 { nums.get(i).and_then(|s| s.parse().ok()).unwrap_or(0) };
    let header = Header {
        version: parse(0),
        map_offset: parse(1),
        map_length: parse(2),
        scene_id: parse(3),
        num_chars: parse(5),
    };

    // ── Active Map (at Header.map_offset) ──
    let mut map_slots = Vec::new();
    let mo = header.map_offset as usize;
    let ml = header.map_length as usize;
    if mo > 0 && mo < raw.len() && ml > 4 {
        let map_str = slice_latin1(raw, mo, ml + 4);
        let trimmed = map_str.trim_start_matches(|c| c == '\r' || c == '\n');
        if trimmed.starts_with("Map:") {
            map_slots = parse_map_line(trimmed);
        }
    }

    let text_all: String = raw.iter().map(|&b| b as char).collect();
    let text_norm = text_all.replace("\r\n", "\n").replace("\r", "\n");
    if map_slots.is_empty() {
        map_slots = parse_map(&text_norm);
    }

    // ── Characters & Chunk via active Map (handles incremental saves like philned/bioclass) ──
    let mut characters = Vec::new();
    let mut chunk_bodies = Vec::new();
    for slot in &map_slots {
        if slot.offset < 0 || slot.length <= 0 { continue; }
        let off = slot.offset as usize;
        let len = slot.length as usize;
        let rec_raw = slice_latin1(raw, off, len + 2).replace("\r\n", "\n").replace("\r", "\n");
        let rec = rec_raw.trim_start_matches('\n');
        let first_line = rec.lines().next().unwrap_or("");
        match slot.slot_type {
            1 => {
                if let Some(c) = parse_char_line(first_line) {
                    characters.push(c);
                }
            }
            2 => {
                let body = rec.strip_prefix("Chunk:")
                    .map(|s| s.trim_start())
                    .and_then(|s| s.find(|c: char| c.is_whitespace()).map(|p| &s[p + 1..]))
                    .unwrap_or(&rec);
                chunk_bodies.push(body.to_string());
            }
            _ => {}
        }
    }

    // Fallback linear scan if Map lacked records
    if characters.is_empty() {
        for line in text_norm.lines() {
            if let Some(c) = parse_char_line(line) {
                if !characters.iter().any(|x| x.slot == c.slot) {
                    characters.push(c);
                }
            }
        }
    }
    characters.sort_by_key(|c| c.slot);

    let chunk_body = if !chunk_bodies.is_empty() {
        chunk_bodies.join("\n")
    } else if let Some(chunk_start) = text_norm.find("Chunk: 0") {
        let chunk_section = &text_norm[chunk_start + "Chunk: 0".len()..];
        let trimmed = chunk_section.trim_start_matches(' ');
        match trimmed.find("\nMap:") {
            Some(pos) => trimmed[..pos].to_string(),
            None => trimmed.to_string(),
        }
    } else {
        String::new()
    };

    let commands = parse_chunk(&chunk_body);
    (header, characters, commands, map_slots)
}

fn parse_chunk(chunk: &str) -> Vec<(Command, Option<String>)> {
    let mut result: Vec<(Command, Option<String>)> = Vec::new();
    let mut pos = 0;
    let bytes = chunk.as_bytes();

    while pos < bytes.len() {
        // Find next <<
        if let Some(rel) = chunk[pos..].find("<<") {
            let cmd_start = pos + rel;
            // Text before this command belongs to the previous command
            if cmd_start > pos {
                let between = &chunk[pos..cmd_start];
                let trimmed = between.trim_matches(|c| c == '\n' || c == '\r');
                if !trimmed.is_empty() {
                    // Attach to previous command as its text
                    if let Some(last) = result.last_mut() {
                        if last.1.is_none() {
                            last.1 = Some(unescape(trimmed));
                        } else {
                            // Merge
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
                result.push((cmd, None));
                pos = cmd_end;
            } else {
                break;
            }
        } else {
            // Remaining text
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

    result
}

fn parse_command(inner: &str) -> Command {
    let inner = inner.trim();

    // Special case: opcode 17 (word replace) and 9 (title) have embedded strings
    if inner.starts_with("17 ") || inner.starts_with("17\t") {
        // << 17 surface\0 replacement\0 >>
        let rest = &inner[3..];
        let parts: Vec<&str> = rest.splitn(2, "\\0").collect();
        let surface = unescape(parts[0].trim());
        let replacement = if parts.len() > 1 { unescape(parts[1].trim()) } else { String::new() };
        return Command::WordReplace { surface, replacement };
    }

    if inner.starts_with("8 ") || inner.starts_with("8\t") {
        // v100 Opening shot + title card:
        // << 8 sceneId style Title\0 count (slot x y)*count >>
        let rest = inner[1..].trim_start();
        let mut toks = rest.split_whitespace();
        let scene_id: i32 = toks.next().and_then(|s| s.parse().ok()).unwrap_or(0);
        let style: i32 = toks.next().and_then(|s| s.parse().ok()).unwrap_or(0);
        let after_style = rest
            .splitn(3, |c: char| c.is_whitespace())
            .nth(2)
            .unwrap_or("")
            .trim_start();
        // Handle multiple spaces between sceneId and style
        let mut p = rest;
        for _ in 0..2 {
            p = p.trim_start();
            if let Some(sp) = p.find(|c: char| c.is_whitespace()) {
                p = &p[sp..];
            }
        }
        let after = p.trim_start();
        let _ = after_style;
        let (title_raw, tail) = match after.find("\\0") {
            Some(pos) => (&after[..pos], &after[pos + 2..]),
            None => (after, ""),
        };
        let tail_nums: Vec<i32> = tail
            .split_whitespace()
            .filter_map(|s| s.parse().ok())
            .collect();
        let mut actors = Vec::new();
        if !tail_nums.is_empty() {
            let count = tail_nums[0].max(0) as usize;
            for i in 0..count {
                let base = 1 + i * 3;
                if base + 2 < tail_nums.len() {
                    actors.push((tail_nums[base] as usize, tail_nums[base + 1], tail_nums[base + 2]));
                }
            }
        }
        return Command::OpeningShot {
            scene_id,
            style,
            title: unescape(title_raw.trim_start_matches("\\r")),
            actors,
        };
    }

    if inner.starts_with("9 ") || inner.starts_with("9\t") {
        // << 9 style \rTitle\0 alignment >>
        let rest = inner[1..].trim_start();
        let mut parts = rest.splitn(2, |c: char| c.is_whitespace());
        let style: i32 = parts.next().unwrap_or("0").trim().parse().unwrap_or(0);
        let title_raw = parts.next().unwrap_or("").trim_start();
        let title_text = title_raw
            .trim_start_matches("\\r")
            .split("\\0")
            .next()
            .unwrap_or("");
        return Command::Title { style, text: unescape(title_text) };
    }

    // All other commands: parse as space-separated integers
    let nums: Vec<i32> = inner
        .split_whitespace()
        .filter_map(|s| s.parse().ok())
        .collect();

    if nums.is_empty() {
        return Command::Unknown { opcode: -1, args: vec![] };
    }

    let opcode = nums[0];
    let args = &nums[1..];

    match opcode {
        18 => Command::Shot { fields: args.to_vec() },
        5 => Command::Sound { resource_id: args.first().copied().unwrap_or(0) },
        7 => Command::Speak { char_id: args.first().copied().unwrap_or(0) as usize },
        1 => Command::Pose { char_id: arg_u(args, 0), pose: arg_i(args, 1) },
        2 => Command::Mood { char_id: arg_u(args, 0), mood: arg_i(args, 1) },
        3 => Command::MoveTo { char_id: arg_u(args, 0), x: arg_i(args, 1), y: arg_i(args, 2) },
        4 => Command::Facing { char_id: arg_u(args, 0), facing: arg_i(args, 1) },
        12 => Command::TalkState { char_id: arg_u(args, 0), state: arg_i(args, 1) },
        13 => Command::Beat { beat: arg_i(args, 0) },
        14 => Command::ActionBandFlag { arg: arg_i(args, 0), flag: arg_i(args, 1) },
        15 => Command::WalkStart { char_id: arg_u(args, 0), x: arg_i(args, 1), y: arg_i(args, 2), pose: arg_i(args, 3) },
        16 => Command::Visibility { char_id: arg_u(args, 0), state: arg_i(args, 1) },
        19 => Command::ActorState { char_id: arg_u(args, 0), state: arg_i(args, 1) },
        _ => Command::Unknown { opcode, args: args.to_vec() },
    }
}

fn arg_u(args: &[i32], i: usize) -> usize { args.get(i).copied().unwrap_or(0) as usize }
fn arg_i(args: &[i32], i: usize) -> i32 { args.get(i).copied().unwrap_or(0) }

fn parse_map(text: &str) -> Vec<MapSlot> {
    let mut slots = Vec::new();
    for line in text.lines() {
        if line.starts_with("Map:") {
            // Extract all << ... >> entries
            let mut search = &line[4..];
            while let Some(start) = search.find("<<") {
                if let Some(end) = search[start..].find(">>") {
                    let inner = &search[start + 2..start + end];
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
                    }
                    search = &search[start + end + 2..];
                } else {
                    break;
                }
            }
        }
    }
    slots
}

// ── Renderer ────────────────────────────────────────────────────────────────

fn char_name(chars: &[Character], id: usize) -> String {
    chars
        .iter()
        .find(|c| c.slot == id)
        .map(|c| c.name.clone())
        .unwrap_or_else(|| format!("Char#{}", id))
}

fn box_title(title: &str, subtitle: &str) {
    let line = "═".repeat(64);
    println!("{}{}╔{}╗{}", fg(51), BOLD, line, RESET);
    println!("{}{}║{:^64}║{}", fg(51), BOLD, title, RESET);
    if !subtitle.is_empty() {
        println!("{}{}║{:^64}║{}", fg(245), DIM, subtitle, RESET);
    }
    println!("{}{}╚{}╝{}", fg(51), BOLD, line, RESET);
}

fn section_header(icon: &str, title: &str, color: u8) {
    println!();
    println!("{}{}── {} {} ──{}", fg(color), BOLD, icon, title, RESET);
}

fn render(header: &Header, chars: &[Character], commands: &[(Command, Option<String>)], map: &[MapSlot], filename: &str) {
    // Title banner
    println!("\n{}{}╔══════════════════════════════════════════════════════════════════╗{}", fg(213), BOLD, RESET);
    println!("{}{}║{:^68}║{}", fg(213), BOLD, "🎬 HOLLYWOOD HIGH — PLAY VIEWER", RESET);
    println!("{}{}╚══════════════════════════════════════════════════════════════════╝{}", fg(213), BOLD, RESET);
    println!("{}{}   {}{}{}\n", DIM, fg(245), filename, RESET, RESET);

    // ── Metadata ──
    section_header("📋", "PLAY METADATA", 117);
    let ver_label = if header.version == 100 { "100 (Hollywood 1995)" } else if header.version == 110 { "110 (Hollywood High 1996)" } else { "other" };
    println!("  {}Format version{}   {}{}{} ({})", fg(117), RESET, fg(255), header.version, RESET, ver_label);
    println!("  {}Scene ID{}          {}{}{}", fg(117), RESET, fg(255), header.scene_id, RESET);
    println!("  {}Cast size{}         {}{}{}  characters", fg(117), RESET, fg(255), header.num_chars, RESET);
    println!("  {}Active Map{}        offset {} ({} bytes)", fg(117), RESET, header.map_offset, header.map_length);
    // ── Cast ──
    section_header("🎭", "THE CAST", 215);
    for c in chars {
        let gender_icon = if c.gender == 1 { "♂" } else { "♀" };
        let gender_color = if c.gender == 1 { fg(117) } else { fg(212) };
        let speaker_color = fg(speech_color(c.slot));
        print!("  {}{:>2}{} ", DIM, c.slot, RESET);
        print!("{}{}{:<14}{} ", speaker_color, BOLD, c.name, RESET);
        print!("{}{}{} ", gender_color, gender_icon, RESET);
        print!("{}body {}{} ", fg(245), c.body_type, RESET);
        print!("{}voice {}{} ", fg(245), c.voice, RESET);
        print!("{}pose {}{} ", fg(245), c.pose, RESET);
        print!("{}role {}{}", fg(245), c.role, RESET);
        if c.flags != 0 { print!(" {}flags {}{}", fg(245), c.flags, RESET); }
        println!();
    }

    // ── Asset summary ──
    section_header("🎵", "SOUND ASSETS USED", 156);
    let mut sounds: Vec<i32> = Vec::new();
    let mut seen = std::collections::HashSet::new();
    for (cmd, _) in commands {
        if let Command::Sound { resource_id } = cmd {
            if seen.insert(*resource_id) {
                sounds.push(*resource_id);
            }
        }
    }
    if sounds.is_empty() {
        println!("  {}(none){}", DIM, RESET);
    } else {
        let mut line = String::from("  ");
        for (i, s) in sounds.iter().enumerate() {
            line.push_str(&format!("{}snd #{}{}  ", fg(156), s, RESET));
            if (i + 1) % 6 == 0 {
                println!("{}", line.trim_end());
                line = String::from("  ");
            }
        }
        if !line.trim().is_empty() {
            println!("{}", line.trim_end());
        }
    }

    // ── The screenplay ──
    section_header("🎬", "THE SCREENPLAY", 222);
    println!();

    let mut shot_num = 0;
    for (cmd, text) in commands {
        match cmd {
            Command::OpeningShot { scene_id, style, title, actors } => {
                shot_num += 1;
                println!();
                println!("{}{}╔═════════════════════════════════════════════════════════════╗{}", fg(227), BOLD, RESET);
                println!("{}{}║{:^61}║{}", fg(227), BOLD, title.to_uppercase(), RESET);
                println!("{}{}╚═════════════════════════════════════════════════════════════╝{}", fg(227), BOLD, RESET);
                println!("  {}{}🎥 OPENING SHOT (v100) scene #{} style {} — {} staged actors{}", DIM, fg(51), scene_id, style, actors.len(), RESET);
            }
            Command::Shot { fields } => {
                shot_num += 1;
                // character count or scene-change flag, not a simple charId.
                let label = if fields.len() >= 2 {
                    let char_id = fields[1] as usize;
                    if char_id < chars.len() {
                        format!("focus: {}", char_name(chars, char_id))
                    } else {
                        format!("{} actors", fields[0])
                    }
                } else {
                    format!("{} fields", fields.len())
                };
                println!();
                println!("{}{}┌─────────────────────────────────────────────────────────┐{}", fg(51), BOLD, RESET);
                println!("{}{}│ 🎥 SHOT {}  {:<44}│{}", fg(51), BOLD, shot_num, label, RESET);
                if fields.len() > 2 {
                    let params: String = fields.iter().map(|v| v.to_string()).collect::<Vec<_>>().join(" ");
                    let truncated = if params.len() > 54 { format!("{}…", &params[..51]) } else { params };
                    println!("{}{}│ {}{:<55}│{}", fg(51), DIM, truncated, "", RESET);
                }
                println!("{}{}└─────────────────────────────────────────────────────────┘{}", fg(51), BOLD, RESET);
            }
            Command::Title { style, text: title } => {
                println!();
                println!("{}{}╔═════════════════════════════════════════════════════════════╗{}", fg(227), BOLD, RESET);
                println!("{}{}║{:^61}║{}", fg(227), BOLD, title.to_uppercase(), RESET);
                println!("{}{}╚═════════════════════════════════════════════════════════════╝{}", fg(227), BOLD, RESET);
                let _ = style;
            }
            Command::Sound { resource_id } => {
                println!("  {}{}🔊 plays sound #{}{}", ITALIC, fg(156), resource_id, RESET);
            }
            Command::Speak { char_id } => {
                let name = char_name(chars, *char_id);
                let color = speech_color(*char_id);
                let text_val = text.clone().unwrap_or_default();
                if !text_val.is_empty() {
                    println!();
                    println!("  {}{}{}{} ({}{}){}:", BOLD, fg(color), name, RESET, DIM, char_name(chars, *char_id).to_lowercase(), RESET);
                    // Word-wrap the speech
                    wrap_print(&text_val, color);
                }
            }
            Command::WordReplace { surface, replacement } => {
                println!("  {}{}🔤 pronunciation: '{}' → '{}'{}", DIM, fg(180), surface, replacement, RESET);
            }
            Command::Pose { char_id, pose } => {
                let name = char_name(chars, *char_id);
                println!("  {}{}📍 {} changes pose → {}{}", DIM, fg(150), name, pose, RESET);
            }
            Command::Mood { char_id, mood } => {
                let name = char_name(chars, *char_id);
                let mood_label = match *mood { 0 => "😐 neutral", 1 => "😊 happy", 2 => "😢 sad", 3 => "😠 angry", 4 => "😲 surprised", _ => "🎭 custom" };
                println!("  {}{}💭 {} mood → {} ({}){}", DIM, fg(183), name, mood, mood_label, RESET);
            }
            Command::MoveTo { char_id, x, y } => {
                let name = char_name(chars, *char_id);
                println!("  {}{}🚶 {} moves to ({}, {}){}", DIM, fg(153), name, x, y, RESET);
            }
            Command::Facing { char_id, facing } => {
                let name = char_name(chars, *char_id);
                let dir = match *facing { 0 => "front", 1 => "left", 2 => "right", _ => "back" };
                println!("  {}{}↪ {} faces {}{}", DIM, fg(153), name, dir, RESET);
            }
            Command::TalkState { char_id, state } => {
                let name = char_name(chars, *char_id);
                let st = if *state == 1 { "talking" } else { "idle" };
                println!("  {}{}💬 {} talk-state → {}{}", DIM, fg(245), name, st, RESET);
            }
            Command::Beat { beat } => {
                println!("  {}{}⏱  beat/pause ({}){}", DIM, fg(245), beat, RESET);
            }
            Command::ActionBandFlag { arg, flag } => {
                println!("  {}{}⚑  action-band flag ({}, {}){}", DIM, fg(245), arg, flag, RESET);
            }
            Command::WalkStart { char_id, x, y, pose } => {
                let name = char_name(chars, *char_id);
                println!("  {}{}🏃 {} walk-start ({}, {}) pose {}{}", DIM, fg(153), name, x, y, pose, RESET);
            }
            Command::Visibility { char_id, state } => {
                let name = char_name(chars, *char_id);
                let vis = if *state == 0 { "invisible 👻" } else { "visible 👀" };
                println!("  {}{}✨ {} becomes {}{}", DIM, fg(141), name, vis, RESET);
            }
            Command::ActorState { char_id, state } => {
                let name = char_name(chars, *char_id);
                println!("  {}{}🎬 {} actor-state ({}){}", DIM, fg(210), name, state, RESET);
            }
            Command::MapEntry { .. } => {}
            Command::Unknown { opcode, args } => {
                println!("  {}{}❓ unknown opcode {} args {:?}{}", DIM, fg(245), opcode, args, RESET);
            }
        }
    }

    // ── Map index ──
    section_header("🗺️", "TEXT MAP INDEX", 110);
    println!("  {}{:<10} {:<10} {:<12} {:<8}{}", DIM, "Offset", "Length", "Character", "Type", RESET);
    for slot in map {
        if slot.offset == -1 {
            println!("  {}── sentinel ── remaining {} bytes ──{}", DIM, slot.length, RESET);
            break;
        }
        let name = char_name(chars, slot.char_id as usize);
        let type_label = match slot.slot_type {
            1 => "speech",
            2 => "narration",
            4 => "sentinel",
            _ => "?",
        };
        let color = fg(speech_color(slot.char_id as usize));
        println!(
            "  {}{:>8}{}  {:>8}    {}{:<10}{} {:<8}",
            fg(245), slot.offset, RESET,
            slot.length,
            color, name, RESET,
            type_label,
        );
    }

    println!("\n{}{}╔══════════════════════════════════════════════════════════════════╗{}", fg(213), BOLD, RESET);
    println!("{}{}║{:^68}║{}", fg(213), BOLD, "✨ END OF PLAY ✨", RESET);
    println!("{}{}╚══════════════════════════════════════════════════════════════════╝{}", fg(213), BOLD, RESET);
    println!();
}

fn wrap_print(text: &str, color: u8) {
    let indent = "    ";
    let width = 60usize;
    let mut line = String::new();
    for word in text.split_whitespace() {
        if line.len() + word.len() + 1 > width {
            println!("{}{}{}{}{}", indent, fg(color), line, RESET, RESET);
            line.clear();
        }
        if !line.is_empty() {
            line.push(' ');
        }
        line.push_str(word);
    }
    if !line.is_empty() {
        println!("{}{}{}{}{}", indent, fg(color), line, RESET, RESET);
    }
}

// ── .exe extraction ─────────────────────────────────────────────────────────
//
// Self-extracting Hollywood/Hollywood High play executables bundle a mini
// player stub with the .hhi play data appended. The play data always begins
// with the ASCII signature "Header:". We scan for this marker to locate the
// embedded play, then extract from there to the end of the file (the play
// data is always the last thing in the .exe).

fn extract_play_from_exe(raw: &[u8]) -> Option<Vec<u8>> {
    // Search for the "Header:" signature. It should appear only once (in the
    // play data section), not in the player stub.
    let sig = b"Header:";
    let pos = find_play_header(raw, sig)?;
    // The play data extends from the "Header:" line to a point after the
    // final "Map:" sentinel. Since the play is the last section, we take
    // everything from "Header:" to EOF, then trim trailing garbage.
    let mut end = raw.len();
    // Trim trailing nulls/padding that the .exe bundler may add.
    while end > pos + 10 && raw[end - 1] == 0 {
        end -= 1;
    }
    Some(raw[pos..end].to_vec())
}

/// Find the "Header:" signature that starts a play, avoiding false positives
/// in the player stub. A real play header is followed by ASCII numbers.
fn find_play_header(data: &[u8], sig: &[u8]) -> Option<usize> {
    let mut search_from = 0;
    loop {
        let pos = data[search_from..].windows(sig.len()).position(|w| w == sig)?;
        let abs = search_from + pos;
        // Verify this looks like a real header: "Header:" followed by digits
        if let Some(after) = data.get(abs + sig.len()..abs + sig.len() + 4) {
            let has_digit = after.iter().any(|b| b.is_ascii_digit() || *b == b' ');
            if has_digit {
                return Some(abs);
            }
        }
        search_from = abs + 1;
        if search_from >= data.len() {
            return None;
        }
    }
}

// ── Main ────────────────────────────────────────────────────────────────────

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        eprintln!("usage: hhi-reader <file.hhi | play.exe> [--extract output.hhi]");
        eprintln!("  .hhi files are rendered directly.");
        eprintln!("  .exe files are scanned for an embedded play, then rendered.");
        eprintln!("  --extract writes the extracted .hhi to a file instead of rendering.");
        std::process::exit(1);
    }
    let path = Path::new(&args[1]);
    let raw = match fs::read(path) {
        Ok(d) => d,
        Err(e) => {
            eprintln!("error: cannot read {}: {}", path.display(), e);
            std::process::exit(1);
        }
    };

    // Check if this is an .exe (or non-.hhi) file that needs extraction.
    let is_exe = path
        .extension()
        .map(|e| e.eq_ignore_ascii_case("exe"))
        .unwrap_or(false);

    let play_data = if is_exe {
        // Scan for embedded play data.
        match extract_play_from_exe(&raw) {
            Some(data) => {
                eprintln!("{}📦 extracted {} bytes of play data from {}{}",
                    "\x1b[32m", data.len(), path.display(), "\x1b[0m");
                data
            }
            None => {
                eprintln!("error: no embedded play data found in {}", path.display());
                // Provide a helpful diagnosis of what the file actually is.
                if raw.starts_with(b"<!DOCTYPE") || raw.starts_with(b"<html") {
                    eprintln!("\nThis file is an HTML document (likely a Wayback Machine archive");
                    eprintln!("of a download page), not an actual Hollywood play executable.");
                    eprintln!("The original self-extracting play .exe files from theatrix.com");
                    eprintln!("were not preserved — only the web pages linking to them.");
                } else if !raw.starts_with(b"MZ") {
                    eprintln!("\nThis file does not have a valid EXE header (no MZ signature).");
                    eprintln!("It may not be a real executable.");
                } else {
                    eprintln!("\nThe file is a valid executable but does not contain a recognizable");
                    eprintln!("Hollywood play (no 'Header:' signature found).");
                }
                std::process::exit(1);
            }
        }
    } else {
        raw
    };

    // If --extract flag, write the .hhi and exit.
    if args.len() >= 3 && args[2] == "--extract" {
        let out = if args.len() >= 4 {
            Path::new(&args[3]).to_path_buf()
        } else {
            // Default: same name with .hhi extension
            let mut p = path.to_path_buf();
            p.set_extension("hhi");
            p
        };
        match fs::write(&out, &play_data) {
            Ok(_) => {
                eprintln!("{}✓ wrote {}{}{}", "\x1b[32m", out.display(), "\x1b[0m", "");
                return;
            }
            Err(e) => {
                eprintln!("error writing {}: {}", out.display(), e);
                std::process::exit(1);
            }
        }
    }

    let (header, chars, commands, map) = parse_hhi(&play_data);
    render(&header, &chars, &commands, &map, path.file_name().unwrap_or_default().to_str().unwrap_or(""));
}
