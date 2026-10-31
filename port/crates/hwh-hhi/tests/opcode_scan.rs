//! law: ticket 005 — synthetic play exercising each documented opcode family
//! (18/9/5 scene-shot, 7/17 speech, 1/2/3/4/13/15/16/19 actionset) plus the
//! corpus-observed undocumented ids (8/12/14) and one fully unknown id (42).
//! Scan counts must match, args must be preserved verbatim, and the
//! round-trip must stay byte-exact. Ops 2/9/17 stay opaque arg vectors
//! (HHI_FORMAT.md [VERIFY] rows) — the scanner never interprets them.

mod common;

use common::read_fixture;
use std::collections::BTreeMap;

/// Build the synthetic play bytes (CRLF law, HHI_FORMAT.md:223).
fn synthetic_play() -> Vec<u8> {
    let mut b = Vec::new();
    b.extend_from_slice(b"Header: 110 500 100 5 0 3 1 0 0 \x00");
    b.extend_from_slice(&[0xF1u8; 93]);
    b.extend_from_slice(b"\r\n");
    b.extend_from_slice(b"Char: 0 0 Narrator\\0 2 26 2 6 0 0\r\n");
    b.extend_from_slice(b"Char: 1 1 Gus\\0 1 11 8 7 0 9\r\n");
    b.extend_from_slice(b"Char: 2 2 Lilly\\sLee\\0 2 23 11 12 0 0\r\n");
    b.extend_from_slice(
        b"Chunk: 0 \r\
<< 18 14  1  6  57  42  1  3  7 >>\r\
<< 18 68 0 >>\r\
<< 5 1538 >>Hello there.\r\n\
<< 9 4 \\rTitle\\sCard\\0 0 >><< 7 6 >>Speech text.\r\
<< 17 minute\\s\\0 menete\\0 >><< 1 6 5 >><< 2 6 4 >><< 3 3 115 50 >>\r\
<< 4 6 2 >><< 13 1 >><< 15 3 237 54 0 >><< 16 8 0 >><< 19 3 2 >>\r\
<< 8 19  1 Hippie\\sLove\\son\\sMars\\0  2  1 299  40 >>\r\
<< 12 3 1 >><< 14 2 0 >><< 42 7 >>tail text\r\n",
    );
    b.extend_from_slice(b"Map: <<0 5 0 1>> <<5 10 1 2>> <<-1 3 0 4>> \x00");
    b
}

fn commands_of(play: &hwh_hhi::Play) -> Vec<&hwh_hhi::Command> {
    play.chunks()
        .flat_map(|c| c.commands())
        .collect()
}

#[test]
fn scan_counts_match_every_family() {
    let play = hwh_hhi::Play::parse(&synthetic_play()).expect("synthetic play parses");
    let cmds = commands_of(&play);
    assert_eq!(cmds.len(), 18, "2×op18 + 16 single-command families");

    let mut counts: BTreeMap<u8, usize> = BTreeMap::new();
    for c in &cmds {
        *counts.entry(c.op).or_default() += 1;
    }
    let expected: BTreeMap<u8, usize> = [
        (1u8, 1usize), (2, 1), (3, 1), (4, 1), (5, 1), (7, 1), (8, 1), (9, 1),
        (12, 1), (13, 1), (14, 1), (15, 1), (16, 1), (17, 1), (18, 2), (19, 1),
        (42, 1),
    ]
    .into_iter()
    .collect();
    assert_eq!(counts, expected);
}

#[test]
fn args_preserved_verbatim() {
    let play = hwh_hhi::Play::parse(&synthetic_play()).expect("synthetic play parses");
    let cmds = commands_of(&play);

    // Op 18 record form: 6-field staging record with the doc's own example
    // values (HHI_FORMAT.md:144).
    let op18 = cmds.iter().find(|c| c.op == 18).unwrap();
    assert_eq!(op18.args, vec!["14", "1", "6", "57", "42", "1", "3", "7"]);

    // Op 9 title: escapes intact in the args view (HHI_FORMAT.md:145).
    let op9 = cmds.iter().find(|c| c.op == 9).unwrap();
    assert_eq!(op9.args, vec!["4", "\\rTitle\\sCard\\0", "0"]);

    // Op 17 word replacement [VERIFY]: opaque arg vector (HHI_FORMAT.md:152).
    let op17 = cmds.iter().find(|c| c.op == 17).unwrap();
    assert_eq!(op17.args, vec!["minute\\s\\0", "menete\\0"]);

    // Op 2 mood [VERIFY]: opaque arg vector (HHI_FORMAT.md:161).
    let op2 = cmds.iter().find(|c| c.op == 2).unwrap();
    assert_eq!(op2.args, vec!["6", "4"]);

    // Op 8 (corpus-observed, undocumented): retained opaquely.
    let op8 = cmds.iter().find(|c| c.op == 8).unwrap();
    assert_eq!(
        op8.args,
        vec!["19", "1", "Hippie\\sLove\\son\\sMars\\0", "2", "1", "299", "40"]
    );

    // Fully unknown id 42: retained, never dropped.
    let op42 = cmds.iter().find(|c| c.op == 42).unwrap();
    assert_eq!(op42.args, vec!["7"]);
    assert!(hwh_hhi::opcodes::info(42).is_none());
}

#[test]
fn command_raw_replays_double_spaces_exactly() {
    let play = hwh_hhi::Play::parse(&synthetic_play()).expect("synthetic play parses");
    let cmds = commands_of(&play);
    let op18 = cmds.iter().find(|c| c.op == 18).unwrap();
    assert_eq!(
        op18.raw,
        b"<< 18 14  1  6  57  42  1  3  7 >>".to_vec(),
        "serializer emits %2hd/%3hd-style padding; raw replay keeps it"
    );
    let op8 = cmds.iter().find(|c| c.op == 8).unwrap();
    assert_eq!(
        op8.raw,
        b"<< 8 19  1 Hippie\\sLove\\son\\sMars\\0  2  1 299  40 >>".to_vec()
    );
}

#[test]
fn synthetic_roundtrip_is_byte_exact() {
    let bytes = synthetic_play();
    let play = hwh_hhi::Play::parse(&bytes).expect("synthetic play parses");
    assert_eq!(play.serialize(), bytes);
}

#[test]
fn opcode_citation_table_groundings() {
    use hwh_hhi::opcodes::Grounding;
    let i18 = hwh_hhi::opcodes::info(18).expect("18 documented");
    assert_eq!(i18.grounding, Grounding::SerializerVerified);
    assert!(i18.evidence.contains("0x5561d"));
    for op in [2u8, 9, 17] {
        let info = hwh_hhi::opcodes::info(op).expect("doc [VERIFY] row");
        assert_eq!(info.grounding, Grounding::DocVerify, "op {} must stay [VERIFY]", op);
    }
    for op in [8u8, 12, 14] {
        let info = hwh_hhi::opcodes::info(op).expect("corpus row");
        assert_eq!(info.grounding, Grounding::CorpusObserved);
    }
    // All 16 table rows cite evidence.
    for row in hwh_hhi::opcodes::table() {
        assert!(!row.evidence.is_empty());
    }
}

#[test]
fn corpus_opcode_union_matches_census() {
    // Census of the 7-fixture corpus (byte scan, 2026-10-31): exactly these
    // 16 ids occur. Locks both directions: nothing dropped, nothing invented.
    let mut seen: BTreeMap<u8, usize> = BTreeMap::new();
    for name in common::FIXTURES {
        let bytes = read_fixture(name);
        let play = hwh_hhi::Play::parse(&bytes)
            .unwrap_or_else(|e| panic!("{}: {}", name, e));
        for c in commands_of(&play) {
            *seen.entry(c.op).or_default() += 1;
        }
    }
    let mut ids: Vec<u8> = seen.keys().copied().collect();
    ids.sort_unstable();
    assert_eq!(
        ids,
        vec![1u8, 2, 3, 4, 5, 7, 8, 9, 12, 13, 14, 15, 16, 17, 18, 19]
    );
    // Total command census across the corpus.
    let total: usize = seen.values().sum();
    assert_eq!(total, 916, "corpus command census");
}
