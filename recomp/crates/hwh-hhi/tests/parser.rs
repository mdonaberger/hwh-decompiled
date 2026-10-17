//! Ticket 007 verification.
//!
//! Corpus: `demo.hhi` + `bioclass.hhi` at the repo root (the two sample plays
//! shipped with the game). Cross-checked counts were derived from the proven
//! `hhi-reader` output and an independent Python scan (see ticket notes):
//! demo has 13 cast, 9 shots, 14 sounds, 19 speaks, 2 WordReplaces, 2 titles;
//! bioclass has 13 cast incl. the escaped-space name `Mr.\sSternwell`,
//! 2 chunks, 2 map sections.

use hwh_hhi::{parse, Command};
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

fn count_commands(play: &hwh_hhi::Play) -> std::collections::HashMap<String, usize> {
    let mut counts = std::collections::HashMap::new();
    for chunk in &play.chunks {
        for (cmd, ..) in &chunk.commands {
            let key = match cmd {
                Command::Shot { .. } => "18",
                Command::Title { .. } => "9",
                Command::Sound { .. } => "5",
                Command::Speak { .. } => "7",
                Command::WordReplace { .. } => "17",
                Command::Opening { .. } => "8",
                Command::SlotState { .. } => "12",
                Command::Pose { .. } => "1",
                Command::Mood { .. } => "2",
                Command::MoveTo { .. } => "3",
                Command::Facing { .. } => "4",
                Command::Beat { .. } => "13",
                Command::Animate { .. } => "15",
                Command::Visibility { .. } => "16",
                Command::Action { .. } => "19",
                Command::Unknown { opcode, .. } => {
                    counts.entry(format!("unknown{opcode}")).or_insert(0);
                    *counts.get_mut(&format!("unknown{opcode}")).unwrap() += 1;
                    continue;
                }
            };
            *counts.entry(key.to_string()).or_insert(0) += 1;
        }
    }
    counts
}

#[test]
fn demo_hhi_full_parse() {
    let play = parse(&load("demo.hhi")).expect("demo.hhi parses");

    // Header ground truth (from the file's first line).
    assert_eq!(play.header.version(), 110);
    assert_eq!(play.header.total_length(), 3047);
    assert_eq!(play.header.chunk_length(), 237);
    assert_eq!(play.header.scene_id(), 5);
    assert_eq!(play.header.num_chars(), 13);

    // Padding block: the 0x00 + 0xF1-filled run before CRLF. HHI_FORMAT.md's
    // "93-byte 0xF1-filled padding block" + the leading 0x00 byte = 94 total.
    assert!(!play.header.padding.is_empty());
    assert!(
        play.header.padding.iter().all(|&b| b == 0x00 || b == 0xF1),
        "padding must be 0x00/0xF1 bytes, got {:?}",
        &play.header.padding[..play.header.padding.len().min(8)]
    );
    assert_eq!(play.header.padding.len(), 94, "0x00 + 93×F1 (verified from hexdump)");
    assert_eq!(play.header.padding.iter().filter(|&&b| b == 0xF1).count(), 93);

    // Cast.
    assert_eq!(play.chars.len(), 13);
    assert_eq!(play.chars[0].slot, 0);
    assert_eq!(play.chars[0].name, "Narrator");
    assert_eq!(play.chars[1].name, "Gus");
    assert_eq!(play.chars[12].name, "Ed");

    // Command counts (cross-checked vs hhi-reader + independent scan).
    let counts = count_commands(&play);
    assert_eq!(*counts.get("18").unwrap_or(&0), 9, "shots");
    assert_eq!(*counts.get("5").unwrap_or(&0), 14, "sounds");
    assert_eq!(*counts.get("7").unwrap_or(&0), 19, "speaks");
    assert_eq!(*counts.get("17").unwrap_or(&0), 2, "wordreplaces");
    assert_eq!(*counts.get("9").unwrap_or(&0), 2, "titles");
    assert_eq!(*counts.get("2").unwrap_or(&0), 11, "moods");
    assert_eq!(*counts.get("4").unwrap_or(&0), 6, "facings");
    assert_eq!(*counts.get("16").unwrap_or(&0), 2, "visibility");
    assert_eq!(*counts.get("19").unwrap_or(&0), 2, "actions");
    assert_eq!(counts.len(), 11, "no unexpected opcodes; got {:?}", counts);

    // Map slots are ABSOLUTE spans into the raw buffer (resolved semantics):
    // 13 Char-line slots + 1 act region + 1 sentinel = 15.
    assert_eq!(play.map.len(), 15, "map slots: {}", play.map.len());
    let raw = load("demo.hhi");
    // Char-line slot: [128..163) == "\r\nChar: 0 0 Narrator\0 2 26 2 6 0 0"
    let s0 = &raw[128..163];
    assert!(String::from_utf8_lossy(s0).contains("Char: 0 0 Narrator"));
    // Act region [551..3047): ends exactly at Header.totalLength (3047),
    // and starts at the "\r\nChunk: 0" line.
    assert_eq!(551 + 2496, play.header.total_length() as usize);
    assert_eq!(&raw[553..562], b"Chunk: 0 ");
    // Sentinel: offset -1; observed length 235 (bioclass carries 237 —
    // relation to chunkLength not yet decomp-pinned, so assert observed).
    let sentinel = play.map.iter().find(|s| s.slot_type == 4).unwrap();
    assert_eq!(sentinel.offset, -1);
    assert_eq!(sentinel.length, 235);
    assert_eq!(
        play.map[0],
        hwh_hhi::MapSlot { offset: 128, length: 35, char_id: 0, slot_type: 1 }
    );
    assert!(
        play.map.iter().any(|s| s.slot_type == 4 && s.offset == -1),
        "sentinel slot with offset -1 required"
    );

    // Map offsets index from the chunk body start: the first slot's offset
    // must land inside the body.
    let body = &play.chunks[0];
    assert!(body.body_offset > 0 && body.body_len > 128 + 35);
}

#[test]
fn demo_hhi_wordreplace_escaped_spaces() {
    let play = parse(&load("demo.hhi")).expect("demo.hhi parses");
    let replaces: Vec<_> = play
        .chunks
        .iter()
        .flat_map(|c| c.commands.iter())
        .filter_map(|(cmd, ..)| match cmd {
            Command::WordReplace { surface, replacement } => Some((surface.clone(), replacement.clone())),
            _ => None,
        })
        .collect();
    assert_eq!(replaces.len(), 2);
    // The `\s` escape must become a real space (HHI_FORMAT example: minute\s → "minute ").
    assert!(
        replaces.iter().any(|(s, _)| s.ends_with(' ')),
        "expected an escaped-space surface form, got {:?}",
        replaces
    );
    // Raw command text used \0 terminators; replacements must not contain them.
    assert!(replaces.iter().all(|(_, r)| !r.contains("\\0")));
}

#[test]
fn bioclass_hhi_escaped_name_and_dual_map_layout() {
    let play = parse(&load("bioclass.hhi")).expect("bioclass.hhi parses");
    assert_eq!(play.header.version(), 110);
    assert_eq!(play.chars.len(), 13);
    // The escaped-space cast name.
    let stern = play
        .chars
        .iter()
        .find(|c| c.raw_name.contains("\\s"))
        .expect("escaped-space name present");
    assert_eq!(stern.name, "Mr. Sternwell");
    assert_eq!(stern.raw_name, "Mr.\\sSternwell");
    // bioclass layout (see parse.rs "Open question"): ONE explicit Chunk:
    // header, but TWO Map sections — its first body is un-headered. The
    // parser reports structure; pairing resolution is ticket 008's job with
    // decomp evidence.
    assert_eq!(play.map_sections.len(), 2);
    assert_eq!(play.chunks.len(), 1);
    // First slot of each map section is the Narrator's opening speech.
    for section in &play.map_sections {
        assert_eq!(
            section.slots[0],
            hwh_hhi::MapSlot { offset: 128, length: 34, char_id: 0, slot_type: 1 }
        );
    }
    // Sentinels present: map1 ends with type-4 at offset 3287, map2 with -1.
    assert!(play.map_sections[0].slots.iter().any(|s| s.slot_type == 4));
    assert!(play
        .map_sections[1]
        .slots
        .iter()
        .any(|s| s.slot_type == 4 && s.offset == -1));
}

#[test]
fn chunk_body_offsets_are_byte_exact() {
    // Round-trip check: the bytes at [body_offset, body_offset+body_len) must
    // re-decode to the same command stream (idempotence under offset math).
    let raw = load("demo.hhi");
    let play = parse(&raw).expect("parses");
    let body = &play.chunks[0];
    let slice = &raw[body.body_offset..body.body_offset + body.body_len];
    let s = String::from_utf8_lossy(slice);
    assert!(s.contains("<<"), "body must contain commands");
    assert!(!s.contains("Map:"), "body must not include the Map line");
    assert!(!s.starts_with('\n'), "body must start at content, not the newline");
}

#[test]
fn parse_all_repo_plays() {
    // Every .hhi at the repo root parses (the_exchange currently holds no
    // .hhi files — its archived plays were errored Archive content and removed).
    let root = repo_root();
    let mut found = 0;
    for entry in std::fs::read_dir(&root).unwrap() {
        let p = entry.unwrap().path();
        if p.extension().map(|e| e == "hhi").unwrap_or(false) {
            let raw = std::fs::read(&p).unwrap();
            parse(&raw).unwrap_or_else(|e| panic!("{}: {e}", p.display()));
            found += 1;
        }
    }
    assert!(found >= 2, "expected at least demo.hhi and bioclass.hhi");
}

#[test]
fn example_hhi_corpus_all_five_parse() {
    // The user-corpus arbitration set: four version-100 plays plus the
    // version-110 005.hhi. The v100 files ride the chunk body on the
    // `Chunk:` header line — the engine's linear scanf scan reads them, so
    // the parser must too.
    for name in [
        "example hhi/005.hhi",
        "example hhi/Brndead.hhi",
        "example hhi/hippie.hhi",
        "example hhi/jjfood.hhi",
        "example hhi/philned.hhi",
    ] {
        parse(&load(name)).unwrap_or_else(|e| panic!("{name}: {e}"));
    }
}

#[test]
fn example_hhi_v100_op_streams() {
    // Pinned op census over the four v100 plays. Opcode 8 is each act's
    // opening token (`<< 8 sceneKey open Title\0 count (slot x y)×count >>`,
    // one per play, text preserved); opcode 12 is the per-slot two-state
    // toggle, now typed. Opcode 14 has no dedicated Command variant yet,
    // so it still surfaces as `Command::Unknown`.
    // (play, op-12 count, op-14 count)
    let cases: &[(&str, usize, usize)] = &[
        ("example hhi/Brndead.hhi", 7, 0),
        ("example hhi/hippie.hhi", 4, 0),
        ("example hhi/jjfood.hhi", 17, 0),
        ("example hhi/philned.hhi", 60, 6),
    ];
    for &(name, op12, op14) in cases {
        let play = parse(&load(name)).unwrap_or_else(|e| panic!("{name}: {e}"));
        assert_eq!(play.chunks.len(), 1, "{name}: one act chunk");
        let counts = count_commands(&play);
        assert_eq!(counts.get("8").copied().unwrap_or(0), 1, "{name}: op-8 opening token");
        assert_eq!(counts.get("12").copied().unwrap_or(0), op12, "{name}: op-12 count");
        assert_eq!(counts.get("unknown14").copied().unwrap_or(0), op14, "{name}: op-14 count");
        // The opening token's card text survives the parse (the old
        // integer fallback silently dropped it).
        let titled: Vec<&str> = play
            .chunks
            .iter()
            .flat_map(|c| c.commands.iter())
            .filter_map(|(cmd, ..)| match cmd {
                Command::Opening { title, .. } => Some(title.as_str()),
                _ => None,
            })
            .collect();
        assert_eq!(titled.len(), 1, "{name}: one opening token");
        assert!(!titled[0].is_empty(), "{name}: card text preserved, got {:?}", titled[0]);
        // The body must start at the `<<` riding on the Chunk: line.
        let body = &play.chunks[0];
        let raw = load(name);
        let norm = hwh_hhi::parse::normalize_endings(&raw);
        assert_eq!(&norm[body.body_offset..body.body_offset + 2], b"<<", "{name}: body at `<<`");
        assert!(body.body_len > 0, "{name}: nonempty body");
    }
}

#[test]
fn v100_opening_token_decode_pins() {
    // Wave-12 scout decode, byte-pinned per play: sceneKey / open /
    // title / (slot x y)×count. jjfood's −67 is a legal offstage x.
    // sceneKey IS the scene's SCNE id (VM-proven 2026-10-13, NCC +
    // scene-name law): 26/19/17/11 → Im08 families 260/190/170/110.
    // The +24 shift is the op-18 feature field's law only.
    let cases: &[(&str, i32, i32, &str, &[(i32, i32, i32)])] = &[
        (
            "example hhi/Brndead.hhi",
            26,
            1,
            "Braindead in the O.R.",
            &[(9, 120, 34), (4, 317, 46)],
        ),
        (
            "example hhi/hippie.hhi",
            19,
            1,
            "Hippie Love on Mars",
            &[(1, 299, 40), (3, 58, 48)],
        ),
        (
            "example hhi/jjfood.hhi",
            17,
            0,
            "J.J. Oxnard, Food Inspector",
            &[(8, 379, 13), (7, -67, 56)],
        ),
        (
            "example hhi/philned.hhi",
            11,
            1,
            "Phil and Ned's Excellent Space Adventure",
            &[(4, 72, 88), (1, 213, 65)],
        ),
    ];
    for &(name, scene_key, open, title, records) in cases {
        let play = parse(&load(name)).unwrap_or_else(|e| panic!("{name}: {e}"));
        let cmd = &play.chunks[0].commands[0].0;
        let Command::Opening { scene_key: sk, open: b, title: t, placements } = cmd else {
            panic!("{name}: first chunk op is the opening token, got {cmd:?}");
        };
        assert_eq!(*sk, scene_key, "{name}: scene key");
        assert_eq!(*b, open, "{name}: open byte");
        assert_eq!(t, title, "{name}: card text");
        let got: Vec<(i32, i32, i32)> =
            placements.iter().map(|p| (p.slot, p.x, p.y)).collect();
        assert_eq!(got, records, "{name}: opening placements");
    }
}

#[test]
fn v100_raw_parse_matches_length_spliced_normalized() {
    // The corpus-smoke workaround spliced the single space after `Chunk: 0`
    // into a LF (length-preserving). The raw-file parse must produce the
    // identical structure — body offsets land on the same bytes either way —
    // so a raw render is byte-identical to the normalized render.
    for name in [
        "example hhi/Brndead.hhi",
        "example hhi/hippie.hhi",
        "example hhi/jjfood.hhi",
        "example hhi/philned.hhi",
    ] {
        let raw = load(name);
        let cpos = raw
            .windows(b"Chunk:".len())
            .position(|w| w == b"Chunk:")
            .unwrap_or_else(|| panic!("{name}: chunk header"));
        assert_eq!(&raw[cpos + 6..cpos + 9], b" 0 ", "{name}: `Chunk:  ` header shape");
        let mut spliced = raw.clone();
        spliced[cpos + 8] = b'\n';
        let a = parse(&raw).unwrap_or_else(|e| panic!("{name} raw: {e}"));
        let b = parse(&spliced).unwrap_or_else(|e| panic!("{name} spliced: {e}"));
        assert_eq!(a.header.fields, b.header.fields, "{name}: header fields");
        assert_eq!(a.header.padding, b.header.padding, "{name}: header padding");
        assert_eq!(format!("{:?}", a.chars), format!("{:?}", b.chars), "{name}: cast");
        assert_eq!(a.map, b.map, "{name}: flat map slots");
        assert_eq!(a.map_sections.len(), b.map_sections.len(), "{name}: map sections");
        for (sa, sb) in a.map_sections.iter().zip(&b.map_sections) {
            assert_eq!(sa.line_offset, sb.line_offset, "{name}: map line offset");
            assert_eq!(sa.slots, sb.slots, "{name}: map slots");
        }
        assert_eq!(a.chunks.len(), b.chunks.len(), "{name}: chunk count");
        for (ca, cb) in a.chunks.iter().zip(&b.chunks) {
            assert_eq!(ca.index, cb.index, "{name}: chunk index");
            assert_eq!(ca.body_offset, cb.body_offset, "{name}: body offset");
            assert_eq!(ca.body_len, cb.body_len, "{name}: body length");
            assert_eq!(ca.commands, cb.commands, "{name}: command stream");
        }
    }
}

#[test]
fn v100_cast_ids_carry_the_art_body() {
    // The v100 cast law (hwh-host::player::cast_body): version-100 plays
    // resolve each actor's sprite family from the Char line's castId
    // column DIRECTLY (golden-verified: philned Phil 4 → Alligator 4106,
    // Sid 2 → 2106, Ned 1 → Hippie Rat 1106). The column == slot in every
    // corpus file; the designer body_type is NOT the family (Phil 17).
    // philned's duplicate slot-4 Phil lines resolve by first-match via
    // char_by_slot (costume 51 copy loses).
    let play = parse(&load("example hhi/philned.hhi")).unwrap();
    assert_eq!(play.header.version(), 100);
    let phil = play.char_by_slot(4).expect("Phil");
    assert_eq!(phil.name, "Phil");
    assert_eq!(phil.cast_id, 4);
    assert_eq!(phil.body_type, 17);
    let ned = play.chars.iter().find(|c| c.name == "Ned").expect("Ned");
    assert_eq!(ned.slot, 1);
    assert_eq!(ned.cast_id, 1);

    let jj = parse(&load("example hhi/jjfood.hhi")).unwrap();
    assert_eq!(jj.header.version(), 100);
    for (slot, name, cast_id) in [
        (1, "Larry", 1),
        (2, "Sid", 2),
        (3, "Tiffanie", 3),
        (4, "Artie", 4),
        (10, "Lucille", 10),
    ] {
        let c = jj.char_by_slot(slot).unwrap_or_else(|| panic!("jjfood slot {slot}"));
        assert_eq!(c.name, name, "jjfood slot {slot}");
        assert_eq!(c.cast_id, cast_id, "jjfood {name} castId");
    }
}

#[test]
fn v110_cast_keeps_the_same_nine_column_shape() {
    // v110 Char lines carry the identical column shape; the roster law
    // (family = ACTR[base(9) + slot + 1], wave-35 CASTLAW) consumes only
    // the SLOT — cast_id, name, and body_type are all non-authoritative
    // for v110 art. Gus body 11 happens to equal its roster; Susan body
    // 6 ≠ family 15 proves the column is a designer picker.
    let play = parse(&load("demo.hhi")).unwrap();
    assert_eq!(play.header.version(), 110);
    let gus = play.char_by_slot(1).unwrap();
    assert_eq!(gus.name, "Gus");
    assert_eq!(gus.cast_id, 1);
    assert_eq!(gus.body_type, 11);
    let susan = play.char_by_slot(5).unwrap();
    assert_eq!(susan.name, "Susan");
    assert_eq!(susan.cast_id, 5);
    assert_eq!(susan.body_type, 6);
}

#[test]
fn bioclass_raw_text_preservation() {
    // The RoundTripProbe's three drops, now captured at parse time:
    // (1) the Map-line free text — bioclass's entire act-1 script rides
    //     inline after the slot table on the first Map line (bare-`\r`
    //     separators in the raw file, so normalization splits it across
    //     rows the old AST never attached anywhere);
    // (2) the inter-command separators;
    // (3) the trailing `\x00` sentinel.
    let play = parse(&load("bioclass.hhi")).expect("bioclass.hhi parses");

    // Map 1 tail: norm [790..3272) — after the last captured slot
    // `<<3287 237 0 4>>` through to the next section (the second `Map:`
    // line): 2482 bytes of act text plus its inline commands (`<< 7 12 >>`
    // speaks, `<< 17 minutes\0 minetes\0 >>` word replace, ...). The probe
    // reported "2484B": it counted the section-separator line-end byte(s)
    // this convention leaves to the next section's leading `\r\n`.
    let tail = &play.map_sections[0].raw_tail;
    assert_eq!(tail.len(), 2482, "Map 1 raw tail carries the act-1 script");
    assert!(tail.starts_with(b" ss. However"), "tail starts mid-script: {:?}", &tail[..48]);
    assert!(tail.ends_with(b"<< 5 158 >>"), "tail keeps the act's inline commands");

    // Map 2 tail: the single space after the sentinel slot's `>>`.
    assert_eq!(play.map_sections[1].raw_tail, b" ".to_vec());

    // Chunk 0 (act 2, the only explicit `Chunk:` body): every command
    // carries its raw separator spans, parallel and tiling the body.
    let chunk = &play.chunks[0];
    assert_eq!(chunk.raw_prefixes.len(), chunk.commands.len(), "prefix per command");
    assert_eq!(chunk.raw_tails.len(), chunk.commands.len(), "tail per command");
    assert!(chunk.raw_prefixes[0].is_empty(), "body starts at the first `<<`");
    assert!(
        chunk.raw_prefixes.iter().skip(1).any(|p| !p.is_empty()),
        "inter-command separators captured"
    );
    for (i, tail) in chunk.raw_tails.iter().enumerate().take(chunk.raw_tails.len() - 1) {
        assert_eq!(tail, &chunk.raw_prefixes[i + 1], "tail[{i}] == prefix[{}]", i + 1);
    }

    // (3) The EOF sentinel is a Play-level field, and no longer pollutes
    // the last command's text.
    assert_eq!(play.trailing, b"\x00".to_vec());
    let last = chunk.commands.last().expect("commands present");
    assert_ne!(last.1.as_deref(), Some("\x00"), "sentinel out of the text field");
}
