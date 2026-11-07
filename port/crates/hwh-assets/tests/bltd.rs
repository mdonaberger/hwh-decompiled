//! BLTd gates (round 44, 2026-11-07): the MAIN.RF dialog-template
//! inventory — 14 records, the header law (type 20 / count / zero pad /
//! window rect), and the fixed-head law (item 0's label always at
//! +0x40, u16be strlen at +0x3e, no NUL; count==1 records consume
//! exactly). The per-item grammar is the next decode round.

mod common;
use common::repo_root;
use hwh_assets::{bltd, Assets};

/// (id, byte length, count, rect, first label) — the corpus census,
/// locked. Rect = (top, left, bottom, right).
const CENSUS: &[(i16, usize, u16, [i16; 4], &str)] = &[
    (130, 122, 2, [93, 62, 197, 450], "OK"),
    (131, 250, 4, [90, 220, 190, 535], "Save"),
    (200, 66, 1, [0, 0, 352, 386], "21"),
    (201, 352, 7, [0, 0, 238, 612], "OK"),
    (202, 238, 5, [0, 0, 292, 224], "OK"),
    (203, 296, 6, [0, 0, 237, 488], "OK"),
    (204, 548, 12, [0, 0, 175, 614], "OK"),
    (205, 200, 4, [0, 0, 175, 614], "OK"),
    (206, 108, 2, [0, 0, 433, 588], "OK"),
    (207, 106, 2, [0, 0, 135, 376], "OK"),
    (208, 358, 6, [0, 0, 250, 500], "OK"),
    (209, 446, 9, [0, 0, 238, 612], "OK"),
    (210, 242, 5, [0, 0, 238, 612], "OK"),
    (211, 122, 2, [93, 62, 217, 450], "OK"),
];

#[test]
fn all_14_main_bltd_records_match_the_header_law() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let rf = assets.rf("MAIN").expect("open MAIN.RF");
    let mut rows: Vec<(i16, usize, bltd::BltdHead)> = Vec::new();
    for res in &rf.resources {
        if res.type_code != "BLTd" {
            continue;
        }
        let data = rf.data_of(res).expect("BLTd data");
        let head = bltd::decode_head(&data)
            .unwrap_or_else(|e| panic!("BLTd {} failed: {}", res.id, e));
        rows.push((res.id, data.len(), head));
    }
    rows.sort_by_key(|(id, _, _)| *id);
    assert_eq!(rows.len(), 14, "census: 14 MAIN BLTd records");
    for ((id, len, head), (wid, wlen, wcount, wrect, wlabel)) in rows.iter().zip(CENSUS) {
        assert_eq!(id, wid, "id order");
        assert_eq!(*len, *wlen, "BLTd {id}: byte length");
        assert_eq!(head.count, *wcount, "BLTd {id}: item count");
        assert_eq!(head.rect, *wrect, "BLTd {id}: window rect");
        assert_eq!(head.first_label, *wlabel, "BLTd {id}: first label");
        // THE FIXED-HEAD LAW: count==1 records are head + label, exact.
        if head.count == 1 {
            assert_eq!(*len, 0x40 + head.first_label.len(), "BLTd {id}: exact tail");
        }
    }
}

#[test]
fn decode_head_rejects_foreign_and_broken_carriers() {
    // UNMAIN's BLTd is a 16-bit carrier: type word 20 only (no u32 tag).
    let unmain16 = [0x00, 0x14, 0x00, 0x02];
    assert!(bltd::decode_head(&unmain16).is_err(), "u16 carrier rejected");
    // Wrong type tag.
    let mut bad = [0u8; 0x42];
    bad[0..4].copy_from_slice(&21u32.to_be_bytes());
    assert!(bltd::decode_head(&bad).is_err(), "type 21 rejected");
    // Truncated first label.
    let mut short = [0u8; 0x3f];
    short[0..4].copy_from_slice(&20u32.to_be_bytes());
    assert!(bltd::decode_head(&short).is_err(), "truncated label rejected");
    // Inverted rect.
    let mut inv = [0u8; 0x44];
    inv[0..4].copy_from_slice(&20u32.to_be_bytes());
    inv[8..16].copy_from_slice(&[0, 100, 0, 0, 0, 50, 0, 0]); // bottom 0 < top 100
    assert!(bltd::decode_head(&inv).is_err(), "inverted rect rejected");
}
