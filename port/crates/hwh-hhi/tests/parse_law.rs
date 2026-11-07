//! law: HHI_FORMAT.md §1-§5 structural assertions against demo.hhi (the doc's
//! own worked example) plus the corpus laws that generalize beyond it.

mod common;

use common::{read_fixture, FIXTURES};

fn demo() -> hwh_hhi::Play {
    let bytes = read_fixture("demo.hhi");
    hwh_hhi::Play::parse(&bytes).expect("demo.hhi parses")
}

#[test]
fn demo_header_fields_match_hhi_format_section_1() {
    let play = demo();
    let h = &play.header;
    // HHI_FORMAT.md:47: "Header: 110 3047 237 5 0 13 1 0 0 <padding>"
    assert_eq!(h.version, 110);
    assert_eq!(h.total_length, 3047);
    assert_eq!(h.chunk_length, 237);
    assert_eq!(h.scene_id, 5);
    assert_eq!(h.reserved0, 0);
    assert_eq!(h.num_chars, 13);
    assert_eq!(h.flag, 1);
    assert_eq!(h.reserved1, 0);
    assert_eq!(h.reserved2, 0);
}

#[test]
fn demo_header_padding_is_f1_fill_block() {
    // HHI_FORMAT.md:62-66: 0xF1-filled padding block, 93 bytes observed,
    // terminated by CRLF; demo.hhi also carries the leading NUL byte.
    let play = demo();
    let pad = &play.header.padding;
    assert_eq!(pad.len(), 96, "padding = NUL + 93×0xF1 + CRLF");
    assert_eq!(pad[0], 0x00);
    assert!(pad[1..94].iter().all(|&b| b == 0xF1));
    assert_eq!(&pad[94..], b"\r\n");
}

#[test]
fn demo_has_13_chars_matching_numchars() {
    let play = demo();
    assert_eq!(play.header.num_chars, 13);
    assert_eq!(play.characters().count(), 13);
}

#[test]
fn demo_char_zero_is_narrator_gender_2() {
    // HHI_FORMAT.md:97-99: Character 0 is always the Narrator (gender 2).
    let play = demo();
    let narrator = play.characters().find(|c| c.slot == 0).expect("slot 0");
    assert_eq!(narrator.name, "Narrator");
    assert_eq!(narrator.gender, 2);
    assert!(narrator.name_terminated, "name carries the \\0 terminator");
}

#[test]
fn demo_gus_body_type_11() {
    // HHI_FORMAT.md:90-95: bodyType selects the Im08 sprite set
    // (Gus → IDs 1101-11xx, the P0 window-demo cel).
    let play = demo();
    let gus = play.characters().find(|c| c.slot == 1).expect("slot 1");
    assert_eq!(gus.name, "Gus");
    assert_eq!(gus.body_type, 11);
    assert_eq!(gus.role, 9, "ROLE 9 = 'student' (round 42)");
}

#[test]
fn demo_chunk_count_and_shape() {
    let play = demo();
    let chunks: Vec<&hwh_hhi::Chunk> = play.chunks().collect();
    assert_eq!(chunks.len(), 1);
    assert_eq!(chunks[0].index, 0);
    assert!(play.command_count() > 0);
    // The body opens with the CR byte that follows "Chunk: 0 " — a text
    // segment, then the scene-shot command for scene 14
    // (HHI_FORMAT.md:144 worked example).
    assert_eq!(
        match &chunks[0].segments[0] {
            hwh_hhi::Segment::Text(t) => t.as_slice(),
            other => panic!("expected leading text segment, got {:?}", other),
        },
        b"\r"
    );
    let first = match &chunks[0].segments[1] {
        hwh_hhi::Segment::Command(c) => c,
        other => panic!("expected leading command, got {:?}", other),
    };
    assert_eq!(first.op, 18);
    assert_eq!(first.args, vec!["14", "1", "6", "57", "42", "1", "3", "7"]);
}

#[test]
fn demo_map_slots_and_sentinel_shape() {
    // HHI_FORMAT.md:184-221: 13 name slots (type 1), one narration slot
    // (type 2), then the <<-1 len 0 4>> sentinel; tail is " \0" at EOF.
    let play = demo();
    let maps: Vec<&hwh_hhi::MapSection> = play.maps().collect();
    assert_eq!(maps.len(), 1);
    let slots = &maps[0].slots;
    assert_eq!(slots.len(), 15);
    assert_eq!(
        (slots[0].start, slots[0].length, slots[0].char_id, slots[0].slot_type),
        (128, 35, 0, 1)
    );
    let narration = &slots[13];
    assert_eq!((narration.start, narration.length, narration.slot_type), (551, 2496, 2));
    let sentinel = &slots[14];
    assert!(sentinel.is_sentinel());
    assert_eq!((sentinel.start, sentinel.length, sentinel.char_id, sentinel.slot_type), (-1, 235, 0, 4));
    assert_eq!(maps[0].tail, b" \x00");
}

#[test]
fn name_escape_decoding_law() {
    // HHI_FORMAT.md:223-231: `\s` = literal space, `\0` = null terminator.
    let (name, term) = hwh_hhi::character::decode_name(b"Narrator\\0");
    assert_eq!(name, "Narrator");
    assert!(term);
    let (name, term) = hwh_hhi::character::decode_name(b"Dr\\sX\\0");
    assert_eq!(name, "Dr X");
    assert!(term);
    let (name, term) = hwh_hhi::character::decode_name(b"Open\\sended");
    assert_eq!(name, "Open ended");
    assert!(!term);
}

#[test]
fn bioclass_char12_name_uses_escaped_space() {
    let bytes = read_fixture("bioclass.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("bioclass.hhi parses");
    let sternwell = play.characters().find(|c| c.slot == 12).expect("slot 12");
    assert_eq!(sternwell.name_raw, b"Mr.\\sSternwell\\0".to_vec());
    assert_eq!(sternwell.name, "Mr. Sternwell");
}

#[test]
fn header_padding_is_stale_buffer_garbage_where_present() {
    // The 0xF1 fill is demo-specific (HHI_FORMAT.md:62-66 "in observed
    // files"); the other fixtures carry stale engine-buffer bytes. The
    // port's raw-capture law must reproduce them verbatim — bioclass's
    // block even embeds CRLFs and a stray "Ma" line before the first Char.
    let bytes = read_fixture("bioclass.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("bioclass.hhi parses");
    assert!(play.header.padding.ends_with(b"Ma\r\n"));
    assert!(play.header.padding.len() != 96);
}

#[test]
fn section_order_is_the_file_order_not_a_fixed_order() {
    // Corpus law: bioclass runs [Char×13, Map, Map, Chunk]; philned runs
    // [Char×11, Map, Map, Char, Chunk]. The stream reader must preserve
    // this order and round-trip it (see roundtrip.rs for the byte gate).
    let bytes = read_fixture("bioclass.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("bioclass.hhi parses");
    let kinds: Vec<&str> = play
        .sections
        .iter()
        .map(|s| match s {
            hwh_hhi::Section::Character(_) => "C",
            hwh_hhi::Section::Chunk(_) => "K",
            hwh_hhi::Section::Map(_) => "M",
        })
        .collect();
    assert_eq!(kinds.join(""), "CCCCCCCCCCCCCMMK");

    let bytes = read_fixture("example hhi/philned.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("philned.hhi parses");
    let kinds: Vec<&str> = play
        .sections
        .iter()
        .map(|s| match s {
            hwh_hhi::Section::Character(_) => "C",
            hwh_hhi::Section::Chunk(_) => "K",
            hwh_hhi::Section::Map(_) => "M",
        })
        .collect();
    assert_eq!(kinds.join(""), "CCCCCCCCCCCMMCK");
}

#[test]
fn philned_last_chunk_ends_with_raw_nul() {
    // Corpus law: chunk bodies may terminate with a raw NUL byte (no CRLF);
    // philned.hhi ends `…dude. \0` at EOF.
    let bytes = read_fixture("example hhi/philned.hhi");
    let play = hwh_hhi::Play::parse(&bytes).expect("philned.hhi parses");
    let chunk = play.chunks().last().expect("chunk");
    let mut body = Vec::new();
    for seg in &chunk.segments {
        match seg {
            hwh_hhi::Segment::Text(t) => body.extend_from_slice(t),
            hwh_hhi::Segment::Command(c) => body.extend_from_slice(&c.raw),
        }
    }
    assert_eq!(body.last(), Some(&0x00));
}

#[test]
fn all_fixtures_report_error_context_fields() {
    // HhiError carries line/col; smoke-check the struct on a bad input.
    // `eat` fails at the cursor position — offset 0 for a missing header.
    let err = hwh_hhi::Play::parse(b"Header:").unwrap_err();
    assert_eq!(err.line, 1);
    assert_eq!(err.col, 1);
    assert_eq!(err.offset, 0);
    // An error deep in the file reports the right line: line 3 holds the
    // malformed Char record (8 fields instead of 9).
    let mut bad = Vec::new();
    bad.extend_from_slice(b"Header: 110 10 10 5 0 2 1 0 0 \x00\r\n");
    bad.extend_from_slice(b"Char: 0 0 Narrator\\0 2 26 2 6 0 0\r\n");
    bad.extend_from_slice(b"Char: 1 1 X\\0 2 26 2 6 0\r\n");
    let err = hwh_hhi::Play::parse(&bad).unwrap_err();
    assert_eq!(err.line, 3, "context: {:?}", err);
    // Field-count errors report at the record content start (after `Char: `).
    assert_eq!(err.col, 7);
    assert!(err.offset > 60, "context: {:?}", err);
    let _ = FIXTURES.len(); // keep the common import honest
}
