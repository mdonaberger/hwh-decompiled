//! THE ROUND-TRIP LAW (ticket item 2): `from_play(p) → to_play() → parse →
//! serialize == the original bytes` for the 5 shipped plays. The doc model
//! replays the byte image of everything it does not own (header padding,
//! Char records, Map sections, command raws), so an unedited doc exports
//! byte-exact.

mod common;

use common::shipped_plays;
use hwh_editor::PlayDoc;
use hwh_hhi::Play;


#[test]
fn round_trip_all_five_shipped_plays_byte_exact() {
    let mut checked = Vec::new();
    for (name, path) in shipped_plays() {
        let bytes = std::fs::read(&path).unwrap_or_else(|e| panic!("read {}: {}", path.display(), e));
        let play = Play::parse(&bytes).unwrap_or_else(|e| panic!("parse {}: {}", name, e));
        let doc = PlayDoc::from_play(&play);
        let out = doc.to_play().serialize();
        assert_eq!(
            out.len(),
            bytes.len(),
            "{}: exported length {} != original {}",
            name,
            out.len(),
            bytes.len()
        );
        assert_eq!(out, bytes, "{}: exported bytes differ from the original", name);
        // And the doc's own serialize agrees.
        assert_eq!(doc.serialize(), bytes, "{}: doc serialize differs", name);
        checked.push(name);
    }
    assert_eq!(checked, ["demo", "bioclass", "005", "jjfood", "philned"]);
}

/// The header length field law: `total_length = Chunk-keyword offset + 7
/// (the `Chunk: ` token) + chunk body length` — exact on demo, 005 and
/// jjfood. bioclass/philned carry STALE field values (their header padding
/// embeds old pre-sections — the hwh-hhi lib.rs header note); the test pins
/// that divergence instead of pretending the law holds there.
#[test]
fn header_length_law() {
    for (name, path) in shipped_plays() {
        let bytes = std::fs::read(&path).expect("read play");
        let play = Play::parse(&bytes).expect("parse play");
        let chunk_off = bytes
            .windows(7)
            .position(|w| w == b"Chunk: ")
            .expect("chunk keyword");
        let body_len: usize = play
            .chunks()
            .map(|c| {
                c.segments
                    .iter()
                    .map(|s| match s {
                        hwh_hhi::Segment::Text(b) => b.len(),
                        hwh_hhi::Segment::Command(cm) => cm.raw.len(),
                    })
                    .sum::<usize>()
            })
            .sum();
        let computed = chunk_off + 7 + body_len;
        match name {
            "demo" | "005" | "jjfood" => assert_eq!(
                play.header.total_length, computed as i32,
                "{}: total_length != chunk offset + 7 + body ({})",
                name, computed
            ),
            // The stale-field band: documented, not silently "fixed".
            "bioclass" => assert_ne!(play.header.total_length, computed as i32),
            "philned" => assert_ne!(play.header.total_length, computed as i32),
            _ => {}
        }
    }
}
