//! BLTd gates (rounds 44-46): the MAIN.RF dialog-template inventory —
//! 14 records decoded EXACTLY, header law (type 20 / count / zero pad
//! / window rect / reserved zero words), fixed-head law (item 0's
//! label always at +0x40), and the full per-item census: id / kind /
//! style / value / rect / label for all 67 items (round 46: kind =
//! the builder's 24-case dispatch selector; group/flags locked 0),
//! plus the item-law rejection gates.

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

/// (id, kind, style, value, rect, label) — one census row per item.
type ItemRow = (u16, u16, u16, u16, [i16; 4], &'static str);
const ITEMS: &[(i16, &[ItemRow])] = &[
    (
        130,
        &[
            (1, 12, 0x000c, 0, [72, 296, 92, 376], "OK"),
            (3, 22, 0x0400, 0, [12, 76, 60, 376], "Click OK please."),
        ],
    ),
    (
        131,
        &[
            (1, 12, 0x000e, 0, [70, 226, 90, 310], "Save"),
            (2, 12, 0x0c04, 0, [70, 150, 90, 214], "Cancel"),
            (3, 12, 0x0004, 0, [70, 18, 90, 103], "Don\u{2019}t Save"),
            (
                4,
                22,
                0x0400,
                0,
                [15, 18, 50, 280],
                "Save changes to this document before closing?",
            ),
        ],
    ),
    (200, &[(1, 17, 0x0004, 0, [0, 0, 341, 388], "21")]),
    (
        201,
        &[
            (1, 12, 0x000c, 0, [182, 509, 202, 569], "OK"),
            (2, 12, 0x0804, 0, [182, 427, 202, 493], "Cancel"),
            (3, 12, 0x0000, 0, [50, 440, 70, 559], "Story Starter"),
            (4, 12, 0x0000, 0, [90, 440, 110, 559], "Plot Twist"),
            (5, 12, 0x0000, 0, [130, 440, 150, 559], "Dialogue"),
            (6, 22, 0x0400, 0, [44, 22, 214, 398], "Hello!"),
            (7, 17, 0x0000, 0, [0, 0, 238, 612], "10"),
        ],
    ),
    (
        202,
        &[
            (1, 12, 0x000c, 0, [240, 123, 260, 187], "OK"),
            (2, 12, 0x0804, 0, [240, 30, 260, 100], "Cancel"),
            (3, 18, 0x0000, 0, [79, 30, 224, 191], ""),
            (4, 22, 0x0000, 0, [59, 33, 78, 201], "name"),
            (5, 17, 0x0000, 0, [0, 0, 292, 224], "12"),
        ],
    ),
    (
        203,
        &[
            (1, 12, 0x000c, 0, [164, 370, 184, 432], "OK"),
            (2, 12, 0x0804, 0, [120, 366, 140, 436], "Cancel"),
            (3, 12, 0x0000, 0, [71, 366, 91, 436], "Silence"),
            (4, 26, 0x0000, 0, [62, 46, 82, 315], "Category"),
            (5, 18, 0x0000, 0, [90, 46, 188, 315], "Effect"),
            (6, 17, 0x0000, 0, [0, 0, 237, 488], "11"),
        ],
    ),
    (
        204,
        &[
            (1, 12, 0x000e, 0, [130, 490, 150, 556], "OK"),
            (2, 12, 0x0806, 0, [90, 486, 110, 560], "Cancel"),
            (3, 22, 0x0400, 0, [38, 204, 58, 259], "Name:"),
            (7, 23, 0x0402, 0, [39, 265, 55, 436], "name"),
            (0, 22, 0x0000, 0, [72, 204, 92, 260], "Role:"),
            (4, 26, 0x0002, 0, [72, 261, 92, 440], ""),
            (0, 22, 0x0000, 0, [106, 204, 126, 260], "Hobby:"),
            (5, 26, 0x0002, 0, [106, 261, 126, 440], ""),
            (0, 22, 0x0000, 0, [140, 204, 160, 260], "Voice:"),
            (6, 26, 0x0002, 0, [140, 261, 160, 440], ""),
            (8, 12, 0x0002, 0, [50, 486, 70, 560], "Speak"),
            (9, 17, 0x0000, 0, [0, 0, 175, 614], "13"),
        ],
    ),
    (
        205,
        &[
            (1, 12, 0x000c, 0, [110, 490, 130, 556], "OK"),
            (2, 12, 0x0804, 0, [63, 486, 83, 560], "Cancel"),
            (3, 26, 0x0000, 58, [58, 204, 78, 440], "Voice"),
            (4, 17, 0x0000, 0, [0, 0, 175, 614], "13"),
        ],
    ),
    (
        206,
        &[
            (1, 12, 0x000e, 0, [390, 465, 408, 543], "OK"),
            (2, 17, 0x0000, 0, [0, 0, 341, 388], "21"),
        ],
    ),
    (
        207,
        &[
            (1, 12, 0x000c, 0, [84, 270, 104, 332], "OK"),
            (2, 22, 0x0400, 0, [3, 7, 56, 332], ""),
        ],
    ),
    (
        208,
        &[
            (1, 12, 0x0004, 0, [173, 379, 191, 439], "OK"),
            (2, 12, 0x0804, 0, [125, 379, 143, 441], "Cancel"),
            (3, 23, 0x0422, 0, [90, 56, 142, 240], ""),
            (
                4,
                26,
                0x0442,
                0,
                [176, 56, 196, 290],
                "Title on screen\\2 Seconds\\4 Seconds\\6 Seconds\\8 Seconds\\10 Seconds",
            ),
            (5, 17, 0x0000, 0, [0, 0, 292, 224], "948"),
            (6, 22, 0x0000, 0, [68, 54, 88, 198], "Create a title:"),
        ],
    ),
    (
        209,
        &[
            (1, 12, 0x000c, 0, [183, 501, 201, 567], "OK"),
            (2, 12, 0x0804, 0, [149, 502, 167, 564], "Cancel"),
            (3, 12, 0x0000, 0, [66, 495, 83, 573], "Speak"),
            (4, 22, 0x0402, 0, [82, 46, 100, 266], "seen"),
            (5, 23, 0x0402, 0, [122, 46, 140, 266], "spoken"),
            (6, 13, 0x0000, 0, [142, 46, 158, 342], "Change All"),
            (7, 22, 0x0002, 0, [62, 46, 80, 266], "Looks like:"),
            (8, 22, 0x0002, 0, [102, 46, 120, 266], "Sounds like:"),
            (9, 17, 0x0000, 0, [0, 0, 292, 224], "943"),
        ],
    ),
    (
        210,
        &[
            (1, 12, 0x000c, 0, [183, 501, 201, 567], "OK"),
            (2, 12, 0x0804, 0, [149, 502, 167, 564], "Cancel"),
            (3, 12, 0x0000, 0, [66, 495, 83, 573], "Speak"),
            (9, 17, 0x0000, 0, [0, 0, 292, 224], "943"),
            (10, 22, 0x0000, 0, [107, 46, 168, 397], ""),
        ],
    ),
    (
        211,
        &[
            (1, 12, 0x000c, 0, [92, 296, 112, 376], "OK"),
            (3, 22, 0x0400, 0, [12, 12, 80, 376], "Click OK please."),
        ],
    ),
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
fn all_14_main_bltd_records_decode_exactly_with_the_full_item_census() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let rf = assets.rf("MAIN").expect("open MAIN.RF");
    let mut total_items = 0usize;
    let mut checked = 0usize;
    for res in &rf.resources {
        if res.type_code != "BLTd" {
            continue;
        }
        let data = rf.data_of(res).expect("BLTd data");
        let tpl =
            bltd::decode(&data).unwrap_or_else(|e| panic!("BLTd {} failed: {}", res.id, e));
        let (wid, wrows) = ITEMS
            .iter()
            .find(|(id, _)| *id == res.id)
            .unwrap_or_else(|| panic!("BLTd {} missing from the item census", res.id));
        assert_eq!(tpl.type_tag, 20, "BLTd {wid}: type tag");
        assert_eq!(tpl.count as usize, wrows.len(), "BLTd {wid}: count vs census");
        assert_eq!(tpl.items.len(), wrows.len(), "BLTd {wid}: item census");
        for (k, ((wid_, wkind, wstyle, wvalue, wrect, wlabel), item)) in
            wrows.iter().zip(&tpl.items).enumerate()
        {
            assert_eq!(item.id, *wid_, "BLTd {wid} item {k}: id");
            assert_eq!(item.kind, *wkind, "BLTd {wid} item {k}: kind");
            assert_eq!(item.style, *wstyle, "BLTd {wid} item {k}: style");
            assert_eq!(item.value, *wvalue, "BLTd {wid} item {k}: value");
            assert_eq!(item.rect, *wrect, "BLTd {wid} item {k}: rect");
            assert_eq!(item.label, *wlabel, "BLTd {wid} item {k}: label");
            // Round-46 corpus locks: no authored radio groups, no
            // engine style bits (the builder's flag paths are dead on
            // this game's dialogs).
            assert_eq!(item.group, 0, "BLTd {wid} item {k}: group");
            assert_eq!(item.flags, 0, "BLTd {wid} item {k}: flags");
        }
        total_items += tpl.items.len();
        checked += 1;
    }
    assert_eq!(checked, 14, "census: 14 MAIN BLTd records");
    assert_eq!(total_items, 67, "census: 67 items across the corpus");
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

/// Build one minimal legal record: header + a single "OK" item.
fn one_item_record() -> Vec<u8> {
    let mut d = vec![0u8; 0x18];
    d[0..4].copy_from_slice(&20u32.to_be_bytes());
    d[4..6].copy_from_slice(&1u16.to_be_bytes()); // count
    // pad + rect (10,10,110,210) at +0x08 + reserved words stay zero
    d[8..10].copy_from_slice(&10i16.to_be_bytes());
    d[10..12].copy_from_slice(&10i16.to_be_bytes());
    d[12..14].copy_from_slice(&110i16.to_be_bytes());
    d[14..16].copy_from_slice(&210i16.to_be_bytes());
    // item: W = 38 + 2 ("OK", even) = 40; payload (item[2..]) is
    // 36 fixed bytes + strlen + label.
    let mut item = vec![0u8; 42]; // block = 2 + W
    item[0..2].copy_from_slice(&40u16.to_be_bytes()); // W
    item[10..12].copy_from_slice(&1u16.to_be_bytes()); // id (payload +0x08)
    item[0x0e..0x10].copy_from_slice(&12u16.to_be_bytes()); // kind (+0x0c)
    item[0x1c..0x1e].copy_from_slice(&5i16.to_be_bytes()); // top (+0x1a)
    item[0x1e..0x20].copy_from_slice(&6i16.to_be_bytes()); // left
    item[0x20..0x22].copy_from_slice(&25i16.to_be_bytes()); // bottom
    item[0x22..0x24].copy_from_slice(&106i16.to_be_bytes()); // right
    item[0x26..0x28].copy_from_slice(&2u16.to_be_bytes()); // strlen (+0x24)
    item[0x28..0x2a].copy_from_slice(b"OK");
    d.extend_from_slice(&item);
    d
}

#[test]
fn decode_consumes_a_minimal_record_exactly() {
    let d = one_item_record();
    assert_eq!(d.len(), 0x18 + 42);
    let tpl = bltd::decode(&d).expect("minimal record decodes");
    assert_eq!(tpl.count, 1);
    assert_eq!(tpl.items.len(), 1);
    assert_eq!(tpl.items[0].id, 1);
    assert_eq!(tpl.items[0].kind, 12);
    assert_eq!(tpl.items[0].rect, [5, 6, 25, 106]);
    assert_eq!(tpl.items[0].label, "OK");
    assert_eq!(tpl.items[0].value, 0);
}

#[test]
fn decode_rejects_item_law_violations() {
    // Size word below the empty-item floor.
    let mut d = one_item_record();
    let item_at = 0x18;
    d[item_at..item_at + 2].copy_from_slice(&37u16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "W < 38 rejected");

    // Block geometry law: W must equal 38 + slen (+ odd pad).
    let mut d = one_item_record();
    d[item_at..item_at + 2].copy_from_slice(&41u16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "W != 38+slen+pad rejected");

    // Nonzero zero-slot (payload +0x06).
    let mut d = one_item_record();
    d[item_at + 2 + 0x06..item_at + 2 + 0x08].copy_from_slice(&1u16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "nonzero zero slot rejected");

    // Nonzero extra far pointer (payload +0x02).
    let mut d = one_item_record();
    d[item_at + 2 + 0x02..item_at + 2 + 0x06].copy_from_slice(&1u32.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "nonzero extra pointer rejected");

    // Nonzero reserved word (+0x10).
    let mut d = one_item_record();
    d[0x10..0x12].copy_from_slice(&1u16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "nonzero reserved word rejected");

    // Empty/inverted item rect.
    let mut d = one_item_record();
    d[item_at + 2 + 0x1a..item_at + 2 + 0x1c].copy_from_slice(&25i16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "empty item rect rejected");

    // Odd-label pad byte must be zero: an odd-length label ("OK!" = 3)
    // carries one 0x00 pad byte (W = 38 + 3 + 1); corrupting it must
    // fail, restoring it must decode.
    let mut d = one_item_record();
    d.truncate(0x18); // header only
    let mut item = vec![0u8; 44]; // block = 2 + W(42): 36 fixed + strlen + 3 label + 1 pad
    item[0..2].copy_from_slice(&42u16.to_be_bytes());
    item[10..12].copy_from_slice(&1u16.to_be_bytes()); // id (+0x08)
    item[0x0e..0x10].copy_from_slice(&12u16.to_be_bytes()); // kind (+0x0c)
    item[0x1c..0x1e].copy_from_slice(&5i16.to_be_bytes()); // top (+0x1a)
    item[0x1e..0x20].copy_from_slice(&6i16.to_be_bytes()); // left
    item[0x20..0x22].copy_from_slice(&25i16.to_be_bytes()); // bottom
    item[0x22..0x24].copy_from_slice(&106i16.to_be_bytes()); // right
    item[0x26..0x28].copy_from_slice(&3u16.to_be_bytes()); // strlen (+0x24)
    item[0x28..0x2b].copy_from_slice(b"OK!");
    item[0x2b] = 0; // the odd-label pad byte
    d.extend_from_slice(&item);
    let pad_at = d.len() - 1;
    d[pad_at] = 1;
    assert!(bltd::decode(&d).is_err(), "nonzero pad byte rejected");
    d[pad_at] = 0;
    let tpl = bltd::decode(&d).expect("odd-label record decodes");
    assert_eq!(tpl.items[0].label, "OK!");

    // Truncated stream: cut the item's last byte.
    let mut d = one_item_record();
    d.pop();
    assert!(bltd::decode(&d).is_err(), "truncated item stream rejected");

    // Trailing junk after the item stream.
    let mut d = one_item_record();
    d.push(0);
    assert!(bltd::decode(&d).is_err(), "trailing junk rejected");

    // count > 255 (the app loader's cap).
    let mut d = one_item_record();
    d[4..6].copy_from_slice(&256u16.to_be_bytes());
    assert!(bltd::decode(&d).is_err(), "count > 255 rejected");
}
