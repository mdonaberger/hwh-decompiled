//! Cast-roster gates (src2 wave 2 lane D): the cast-MEMBER family (band
//! MAIN16 0x10c8 — `EC1354` fn13-16, `ED1814` fn17, `EG1CA2` fn25,
//! `EB0B10` fn09), the cast-LIST roster (band 0x10f8 — `HH025C` fn03/04 +
//! the fn27/28/29 cell table, `HI03CC` fn05/06, `HO0978` fn14), the
//! animation band (HH16 0x1030 `DH0000` fn [0x0000,0x007a)/[0x0f3e,0x1305)/
//! [0x1f4f,0x1f64)), and the DERIVED filmstrip/flip/picker laws the GUI
//! consumes — driven against the real ACTORS RF corpus.
//!
//! The C's externs run through the `Host` mock below (the wave-1 seam
//! convention), so every gate asserts the ported CALL ORDER and the field
//! arithmetic, not just the return values.
#![allow(dead_code, clippy::field_reassign_with_default)]

mod common;

use common::repo_root;
use hwh_assets::cast::CastDb;
use hwh_assets::Assets;
use hwh_logic::actor::{Far, FarPtr, FarList};
use hwh_logic::roster::*;
use hwh_logic::textlist::{TextList, Tally};
use std::collections::BTreeMap;

/// The process-wide asset store (the sibling rigs' LazyLock shape).
static ASSETS: std::sync::LazyLock<Assets> =
    std::sync::LazyLock::new(|| Assets::open(&repo_root()).expect("assets"));

/// The real cast database (the four ACTORS RFs), loaded once.
static DB: std::sync::LazyLock<CastDb> = std::sync::LazyLock::new(|| hwh_assets::cast::load(&ASSETS));

// ---------------------------------------------------------------- the filmstrip

#[test]
fn the_filmstrip_bands_the_four_authored_poses_of_every_design() {
    // The strip's wells are the design's authored POSE rows; the icon art
    // is the mini figure at design*1000 + x*50 + 56 (+57 = the red band).
    let db = &*DB;
    assert!(db.misses.is_empty(), "cast load: {:?}", db.misses);
    for design in 1..=22u32 {
        let f0 = facing0(db, design).unwrap_or_else(|| panic!("ACTR row {design}"));
        let strip = filmstrip(db, design, f0 as i16);
        assert_eq!(strip.len(), 4, "design {design} pose wells");
        assert_eq!(strip.len(), POSE_WELLS);
        for (i, icon) in strip.iter().enumerate() {
            assert_eq!(icon.pose as usize, i, "design {design} pose order");
            assert_eq!(
                icon.cel,
                design * 1000 + icon.x * 50 + 56,
                "design {design} pose {} icon",
                icon.pose
            );
            assert_eq!(icon.selected_cel, icon.cel + 1, "the +57 red band twin");
            assert_eq!(icon.x, icon.pose as u32 + 1, "the corpus x = pose + 1 law");
            assert!(!icon.name.is_empty(), "design {design} pose {i} carries its prose name");
            assert!(!icon.flipped, "at facing0 the strip is UNMIRRORED (design {design})");
        }
    }
}

#[test]
fn every_strip_icon_resolves_in_the_rf_both_arms() {
    // 22 designs x 4 poses x (plain, red band) = 176 mini figures, plus the
    // mirrored twin: the strip's art is real RF art on both arms.
    let db = &*DB;
    let mut cels = hwh_logic::CelResolver::new(&ASSETS);
    for design in 1..=22u32 {
        let f0 = facing0(db, design).expect("ACTR") as i16;
        for icon in filmstrip(db, design, f0) {
            for (flipped, label) in [(false, "plain"), (true, "mirrored")] {
                let img = cels
                    .pose_thumb_sel(design, icon.pose, flipped, false)
                    .unwrap_or_else(|| panic!("design {design} pose {} {label} icon", icon.pose));
                assert_eq!(img.width, 50, "the 50-wide mini figure");
                assert!(
                    [48u32, 49].contains(&img.height),
                    "the per-design THUMB art is 48 or 49 rows: {design} pose {}",
                    icon.pose
                );
                let sel = cels
                    .pose_thumb_sel(design, icon.pose, flipped, true)
                    .unwrap_or_else(|| panic!("design {design} pose {} {label} red band", icon.pose));
                // The RED SELECTION BAND is the +56 cel: same 50-wide strip,
                // its own authored row count (48/49).
                assert_eq!(sel.width, 50, "design {design} pose {} {label} red band", icon.pose);
                assert!([48u32, 49].contains(&sel.height), "{design} pose {}", icon.pose);
            }
        }
    }
}

#[test]
fn the_flip_law_is_the_designs_authored_facing() {
    // ACTORS1 (designs 1..10) author ONE facing per design and it is the
    // facing0 complement (the corpus census: facing + facing0 = 3): staged at
    // facing0 the strip draws the authored art, staged at the authored facing
    // every well arms the +50 mirror band.
    let db = &*DB;
    for design in 1..=10u32 {
        let f0 = facing0(db, design).expect("ACTR");
        let authored = db.poses.get(&(design, 0)).expect("POSE").facing;
        assert_eq!(authored + f0, 3, "the facing+facing0=3 census (design {design})");
        let at_rest = filmstrip(db, design, f0 as i16);
        assert!(
            at_rest.iter().all(|i| !i.flipped),
            "design {design}: staged at facing0 {} the strip IS the authored art",
            f0
        );
        let mirrored = filmstrip(db, design, authored as i16);
        assert!(
            mirrored.iter().all(|i| i.flipped),
            "design {design}: staged at the authored facing {} every well mirrors",
            authored
        );
        assert_eq!(
            at_rest.iter().map(|i| i.cel).collect::<Vec<_>>(),
            mirrored.iter().map(|i| i.cel).collect::<Vec<_>>(),
            "the flip keeps the strip's cels (the twin lives at +50)"
        );
    }
    // ACTORS2-4 (designs 11..22) author facing 0 on poses 0-2 and facing 2 on
    // pose 3 (Lilly 14 / Baby 19 author 0 there) — the flip is per-pose.
    for design in 11..=22u32 {
        let f0 = facing0(db, design).expect("ACTR");
        for (key, row) in db.poses.iter().filter(|(k, _)| k.0 == design) {
            let icon = pose_icon(db, design, key.1 as i16, row.facing as i16).expect("icon");
            assert_eq!(icon.flipped, row.facing != f0, "design {design} pose {}", key.1);
        }
    }
    // Lilly (design 12, facing0 2): poses 0-2 mirror, the pose-3 well
    // (facing 2 = facing0) draws the authored art — the owner's witness.
    let lilly: Vec<bool> = (0..4i16)
        .map(|pose| {
            let row = db.poses.get(&(12, pose as u16)).expect("POSE");
            pose_icon(db, 12, pose, row.facing as i16).expect("icon").flipped
        })
        .collect();
    assert_eq!(
        lilly,
        vec![true, true, true, false],
        "Lilly (facing0 2): poses 0-2 (facing 0) mirror, pose 3 (facing 2) draws the authored art"
    );
    // Gary (design 16, facing0 1): every well mirrors at facing0.
    let gary: Vec<bool> = (0..4i16)
        .map(|pose| {
            let row = db.poses.get(&(16, pose as u16)).expect("POSE");
            pose_icon(db, 16, pose, row.facing as i16).expect("icon").flipped
        })
        .collect();
    assert!(gary.iter().all(|i| *i), "Gary (facing0 1): facing 0 and facing 2 both mirror");
    // The flip button toggles the arm in place: same cels, mirrored art.
    let f0 = facing0(db, 16).expect("ACTR");
    let mut strip = filmstrip(db, 16, f0 as i16);
    let before: Vec<u32> = strip.iter().map(|i| i.cel).collect();
    flip(&mut strip, 0, f0);
    assert_eq!(before, strip.iter().map(|i| i.cel).collect::<Vec<u32>>());
    assert!(strip.iter().all(|i| i.flipped), "facing 0 != facing0 1 arms the mirror band");
}

// ---------------------------------------------------------------- EC1354 fns 13-16

#[test]
fn the_cast_member_ctor_carries_the_lists_the_fmt_and_the_clamp() {
    let mut h = Host::default();
    let mut t = Tally::default();
    h.fmt.insert(DG_FMT_SPACE as u32, b" ".to_vec());
    // No trailing space: the ds:0x1e40 fmt string rides on.
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Hey there"), &mut t);
    let (handle, p) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    assert_eq!(handle, FarPtr(0x1001), "the seam's FarAlloc(0x64) handle");
    assert!(h.calls.contains(&"far_alloc(100)".to_string()));
    assert!(h.calls.contains(&"cast_init(4097,17,0)".to_string()), "{:?}", h.calls);
    assert_eq!(p.base.vt, CAST_VT0 as u32, "the list-base vt (+0 = 0x1f93)");
    assert_eq!(p.vt18, FarPtr(CAST_VT18 as u32), "the +0x18 vt cell");
    // The C's fmt-string append (ds:0x1e40): the length law. The port's +0xc
    // carries the C's cap = len + 1, so a one-byte append into a 4-byte list
    // lands on the terminator slot (textlist's Grow fires only above cap).
    assert_eq!(p.name.len, 5, "name + the appended fmt byte (the C's length law)");
    assert!(h.calls.contains(&"fmt_bytes(7744)".to_string()), "{:?}", h.calls);
    assert_eq!(p.line.len, 9);
    assert_eq!(&p.line.buf[..9], b"Hey there");
    assert_eq!(p.dirty41, 0, "the +0x41 clean byte");
    // The author's own trailing space skips the append (no fmt cell read).
    let spaced = TextList::init(None, Some(b"Susan "), &mut t);
    h.calls.clear();
    let (_, p2) = cast_new(&mut h, &mut t, FarPtr(0), &spaced, &line);
    assert_eq!(p2.name.len, 6, "the space-skip law");
    assert!(!h.calls.iter().any(|c| c.starts_with("fmt_bytes")), "{:?}", h.calls);
    // The 30-entry clamp: byte 30 becomes the terminator, SyncLen re-derives.
    let long = TextList::init(None, Some(&[b'x'; 40]), &mut t);
    let (_, p3) = cast_new(&mut h, &mut t, FarPtr(0), &name, &long);
    assert_eq!(p3.line.len, 30, "the 0x1e clamp");
    // The C's allocation-failure arm: the ctor returns 0.
    h.alloc_null = true;
    let (h0, _) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    assert_eq!(h0, FarPtr(0));
    // The ctor's own +1 (the two TextListInits it runs price the caller's
    // tally; gInstCount/gTally is ONE DGROUP 0x10 cell in the C).
    assert_eq!(h.tally, 3, "one +1 per successful ctor (three ran)");
}

#[test]
fn the_dup_runs_the_ctor_and_refunds_the_priced_ctor() {
    let mut h = Host::default();
    let mut t = Tally::default();
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Yo"), &mut t);
    let (this, p) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let before = t.0;
    // The src-given arm: the slot IS the record (no ctor, no refund).
    let (res, copy) = cast_dup(&mut h, &mut t, &p, this, this);
    assert_eq!(res, this, "the C's slot IS the result");
    assert_eq!(copy.name.len, p.name.len, "the adopt law");
    assert_eq!(copy.line.len, p.line.len);
    assert!(h.calls.contains(&"cast_bind(4097,4097)".to_string()), "{:?}", h.calls);
    assert_eq!(t.0, before, "the src arm prices no ctor");
    // The alloc arm: the ctor runs off this record's own lists, then the
    // arm refunds 0x15.
    let before = t.0;
    let (res, copy) = cast_dup(&mut h, &mut t, &p, this, FarPtr(0));
    assert_eq!(res, FarPtr(0x1002), "FarAlloc(0x64) — the second handle");
    assert!(h.calls.contains(&"cast_init(4098,17,0)".to_string()), "{:?}", h.calls);
    assert_eq!(
        t.0 - before,
        4 - 0x15,
        "the ctor (+1, three list inits +1 each) minus the 0x15 refund"
    );
    assert_eq!(copy.name.len, p.name.len);
}

#[test]
fn the_field_set_appends_the_scratch_into_both_lists() {
    let mut h = Host::default();
    let mut t = Tally::default();
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Yo"), &mut t);
    let (_, mut p) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let (_, mut src) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let l1 = TextList::init(None, Some(b"!"), &mut t);
    cast_field_set(&mut h, &mut t, &mut p, &mut src, &l1);
    // The C appends the cell into the SOURCE's name first, then into this
    // record's own list base, then releases the base.
    assert_eq!(
        h.calls[h.calls.len() - 2..],
        ["release(2)".to_string(), "add_tally(0)".to_string()],
        "EntryRelease(p, 2) then the ObjDrop price closes the law: {:?}",
        h.calls
    );
    assert_eq!(src.name.len, 5);
    // The base started EMPTY (cap 1): the C's len law lands; the byte rides
    // the terminator slot (textlist's Grow fires only above cap).
    assert_eq!(p.base.len, 1, "the record IS-A text list (its len grew)");
    assert!(h.calls.contains(&"release(2)".to_string()), "{:?}", h.calls);
}

// ---------------------------------------------------------------- ED1814 fn17

#[test]
fn the_display_text_joins_the_line_then_the_name() {
    let mut h = Host::default();
    let mut t = Tally::default();
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Hi"), &mut t);
    let (_, mut selfp) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let (_, src) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let fh = cast_text_load(&mut h, &mut t, &mut selfp, &src);
    assert_eq!(fh, 3, "the seam's fh (the C's RecFmt return)");
    // The C fetches +0x44 (the NAME) first, then +0x54 (the LINE) — and
    // pushes the LINE first into RecFmt.
    let fetched: Vec<String> = h
        .calls
        .iter()
        .filter(|c| c.starts_with("fetch("))
        .cloned()
        .collect();
    assert_eq!(fetched, ["fetch(Gary)", "fetch(Hi)"], "{:?}", h.calls);
    assert!(h.calls.contains(&"rec_fmt(7746,17,Hi,Gary)".to_string()), "{:?}", h.calls);
    // The formatted pair lands in the record's OWN list base (+0): the base
    // started empty, so the join's bytes AND the C's length law both land.
    assert_eq!(s(&selfp.base.buf), "Hi, Gary");
    assert_eq!(selfp.base.len, 8, "the C's len += src.len arithmetic");
    assert!(h.calls.iter().any(|c| c == "release(2)"), "{:?}", h.calls);
    // The fetched objects are ObjDrop'd (the tally) and deleted.
    assert_eq!(h.calls.iter().filter(|c| c.starts_with("obj_drop(")).count(), 2);
    assert_eq!(h.calls.iter().filter(|c| c.starts_with("delete(")).count(), 2);
}

#[test]
fn the_failed_fmt_reports_the_1a05_error_pair() {
    let mut h = Host::default();
    let mut t = Tally::default();
    h.fmt_fh = -1;
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Hi"), &mut t);
    let (_, mut p) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let (_, src) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let fh = cast_text_load(&mut h, &mut t, &mut p, &src);
    assert_eq!(fh, -1);
    assert!(h.calls.contains(&"err_pair(6661)".to_string()), "{:?}", h.calls);
}

// ---------------------------------------------------------------- EG1CA2 fn25

#[test]
fn the_scene_import_scans_three_fields_into_the_two_lists() {
    let mut h = Host::default();
    let mut t = Tally::default();
    h.tmpl_a = b"ActorName".to_vec();
    h.tmpl_b = b"LineText".to_vec();
    h.scan_nf = 3;
    let rec = RecWord8 { w8: 0x1234 };
    let (handle, p) = cast_import(&mut h, &mut t, FarPtr(0), &rec);
    assert_eq!(handle, FarPtr(0x1001), "the ctor's FarAlloc(0x64)");
    assert!(h.calls.contains(&"scan_fields(4660,7762)".to_string()), "{:?}", h.calls);
    // The templates' (scanned) bytes are adopted into the two lists, then
    // the C re-fetches and re-adopts (the normalize-then-refetch law).
    assert_eq!(p.name.len, 9 + 5, "the A template + the scan's fill");
    assert_eq!(&p.name.buf[..9], b"ActorName");
    assert_eq!(p.line.len, 8 + 5, "the B template + the scan's fill");
    assert_eq!(p.dirty41, 0, "the ctor's clean byte");
    assert!(!h.calls.iter().any(|c| c.starts_with("err_pair")), "{:?}", h.calls);
    // nf != 3 → the ds:0x19d1 pair (the C continues with the scanned rows).
    h.scan_nf = 2;
    let (_, p2) = cast_import(&mut h, &mut t, FarPtr(0), &rec);
    assert!(h.calls.contains(&"err_pair(6609)".to_string()), "{:?}", h.calls);
    assert_eq!(p2.dirty41, 0);
}

// ---------------------------------------------------------------- EB0B10 fn09

#[test]
fn the_cache_loader_walks_the_tag_the_flags_and_the_scene_arm() {
    let mut h = Host::default();
    // The scene record handle is [0x4f50]+0x66 (the FAR66 law).
    h.scene_handle = FarPtr(0x4f50_4f52);
    h.seek = (0x1000, 0); // (hi, pos) — the window fits
    h.record[0] = 0xfa; // the tag byte (the signed-char compare vs 0xfffa)
    h.record[1] = b'G';
    h.record[2] = b'a';
    h.found = FarPtr(0x2001);
    h.found_type = FOUND_TYPE11;
    h.rec_size = 8;
    h.ctor_bytes = b"rec".to_vec();
    h.str_bytes = b"line".to_vec();
    h.has_chars = true;
    h.drop_value = 2; // the ObjDrop return IS the tally delta (the ladder)
    let mut st = CacheLoad::default();
    let cell = cache_load(&mut h, &mut st, 0);
    // Flags: the window fits (1); pos != hi (no 2); the record is typed (no
    // 4); l2 carries characters, so FL_EMPTY (8) stays CLEAR.
    assert_eq!(st.flags, FL_SIZE);
    assert_eq!(st.wrapped, 1, "the [bp-0x6d] byte cell");
    assert_eq!(st.hi, 0x1d, "hi = pos + 0x1d");
    // The tag run: the typed record appends its two strings, the plain
    // bytes go into l2 THEN l1 (the C's order).
    assert_eq!(s(&st.l1.buf), "reclineGa", "the ctor string, then the plain bytes");
    assert_eq!(s(&st.l2.buf), "lineGa", "the line string, then the same plain bytes");
    assert_eq!(st.stop, 0, "the loop stopped on the NUL");
    // flags != 0 → the 0x26 SceneObj arm, the in-arm -7 refund.
    assert!(h.calls.contains(&"scene_new(210,1)".to_string()), "{:?}", h.calls);
    assert!(h.calls.contains(&"add_tally(-7)".to_string()));
    // The gCache arithmetic: put, drop (+2), the armed delete, the zeroing
    // — so the usual return is 0.
    assert!(h.calls.contains(&"cache_put(32769)".to_string()), "{:?}", h.calls);
    assert!(h.calls.contains(&"delete(32769)".to_string()));
    assert_eq!(cell, FarPtr(0), "the C returns gCache (zeroed)");
    assert_eq!(h.tally, -7 + 2);
    // The scope-end dtors: l2 first, then l1 (reverse completion). The two
    // tag-run temporaries release inside the loop.
    let rel: Vec<&String> = h.calls.iter().filter(|c| c.starts_with("release(")).collect();
    assert_eq!(rel.len(), 4, "two temporaries + the two scope dtors: {:?}", rel);
    assert_eq!(
        h.calls[h.calls.len() - 2..],
        ["release(2)".to_string(), "release(2)".to_string()],
        "the dtor pair closes the law: {:?}",
        h.calls
    );
}

#[test]
fn the_cache_loader_thingref_arm_needs_zero_flags() {
    let mut h = Host::default();
    h.seek = (5, 0); // pos + 0x1e > hi → no window flag
    h.record[0] = 0xfa;
    h.record[1] = b'x'; // a non-tag byte: both lists get a character
    h.found = FarPtr(0x2001);
    h.found_type = FOUND_TYPE11;
    h.rec_size = 0;
    h.ctor_bytes = Vec::new();
    h.str_bytes = Vec::new();
    h.has_chars = true;
    let mut st = CacheLoad::default();
    let cell = cache_load(&mut h, &mut st, 0);
    assert_eq!(st.flags, 0, "no window, chars present, typed record");
    assert_eq!(String::from_utf8_lossy(&st.l1.buf), "x");
    assert!(h.calls.contains(&"thing_ref_new(209,0)".to_string()), "{:?}", h.calls);
    assert!(h.calls.contains(&"add_tally(-11)".to_string()), "the in-arm -0xb");
    // The seam's ThingRef cell handle is non-null → the gCache dance runs.
    assert!(h.calls.contains(&"cache_put(32768)".to_string()), "{:?}", h.calls);
    assert_eq!(cell, FarPtr(0));
    // The RecFind miss arm: MsgSend29(ds:0x1dec) and the empty-list flag.
    // pos == hi (2) + l2 empty (8); the type flag stays clear (found == 0).
    let mut h2 = Host::default();
    h2.seek = (5, 5); // pos == hi → flag 2
    h2.record[0] = 0xfa;
    h2.found = FarPtr(0);
    let mut st2 = CacheLoad::default();
    cache_load(&mut h2, &mut st2, 0);
    assert!(h2.calls.contains(&"msg_send29(7660)".to_string()), "{:?}", h2.calls);
    assert_eq!(st2.flags, FL_SEEK2 | FL_EMPTY, "pos == hi, l2 empty");
    // An untyped found record: flag 4 + the loop stops.
    let mut h3 = Host::default();
    h3.seek = (5, 0);
    h3.record[0] = 0xfa;
    h3.record[1] = b'z';
    h3.found = FarPtr(0x2001);
    h3.found_type = 0x22;
    let mut st3 = CacheLoad::default();
    cache_load(&mut h3, &mut st3, 0);
    assert_eq!(st3.flags, FL_TYPE | FL_EMPTY);
    assert_eq!(s(&st3.l1.buf), "", "the untyped arm adds no chars");
    // The 0xfa tag is the SIGNED compare: byte 0xfa only.
    let mut h4 = Host::default();
    h4.seek = (5, 0);
    h4.record[0] = 0x06; // (WORD)(int)(signed char)0x06 = 6, not 0xfffa
    let mut st4 = CacheLoad::default();
    cache_load(&mut h4, &mut st4, 0);
    assert_eq!(String::from_utf8_lossy(&st4.l1.buf), "\x06", "a plain tag-run byte");
}

// ---------------------------------------------------------------- HH025C

#[test]
fn the_cast_list_carries_five_wells_and_five_rows() {
    let mut h = Host::default();
    let (handle, p) = cast_list_new(&mut h, FarPtr(0));
    assert_eq!(handle, FarPtr(0x1001), "FarAlloc(0x37)");
    assert!(h.calls.contains(&"far_alloc(55)".to_string()), "{:?}", h.calls);
    assert!(h.calls.contains(&"cast_clear19".to_string()));
    assert_eq!(p.vt, FarPtr(CASTLIST_VT as u32), "the (0x1990, sel) vt pair");
    // THE FIVE WELLS: CastSubNew(+0x17, 5L) → HAlloc1(5*16 + 4).
    assert_eq!(p.cells.count, 5);
    assert_eq!(p.cells.cells.len(), 5);
    // The wells' data block is the SECOND allocation (the roster object is 0x1001).
    assert_eq!(p.cells.handle, FarPtr(0x3002), "the HAlloc1 data block");
    assert!(h.calls.contains(&"halloc1(84)".to_string()), "n*16+4 = 0x54");
    assert!(
        h.calls
            .contains(&format!("hinit1({},16,5,533,840)", p.cells.handle.0)),
        "{:?}",
        h.calls
    );
    // The five-row list, then the ctor's two stores.
    assert!(h.calls.contains(&"list_new33(5)".to_string()));
    assert_eq!(p.flags23, 0x80);
    assert_eq!(p.word15, 0);
    assert_eq!(h.tally, 2, "CastListNew's +1 plus CastSubNew's +1");
    // The failed data-block allocation trips the 0x2285 assert (fn29).
    let mut h2 = Host::default();
    h2.halloc_null = true;
    let (_, p2) = cast_list_new(&mut h2, FarPtr(0));
    assert!(h2.calls.contains(&"assert(8837)".to_string()), "{:?}", h2.calls);
    assert!(p2.cells.cells.is_empty());
}

#[test]
fn the_cast_list_dtor_walks_the_five_wells_then_the_lists() {
    let mut h = Host::default();
    let (handle, mut p) = cast_list_new(&mut h, FarPtr(0));
    h.calls.clear();
    h.tally = 0;
    cast_list_free(&mut h, &mut p, handle, 3);
    // The di<5 walk: every well's slot-0 release runs.
    assert_eq!(
        h.calls.iter().filter(|c| c.starts_with("cell_v00(")).count(),
        5,
        "every well's slot-0 release: {:?}",
        h.calls
    );
    assert!(h.calls.iter().any(|c| c.starts_with("rows_v00(")), "{:?}", h.calls);
    assert!(h.calls.contains(&"list_release33(2)".to_string()));
    // CastSubRelease(+0x17, 2): the HFree1 tail + Release51.
    assert!(
        h.calls
            .contains(&format!("hfree1({},6,16,0,29,565)", p.cells.handle.0)),
        "{:?}",
        h.calls
    );
    assert!(h.calls.contains(&"release51(2)".to_string()));
    assert!(h.calls.contains(&"cast_release19(0)".to_string()));
    assert!(h.calls.contains(&"far_free(4097)".to_string()), "flag bit 1");
    assert_eq!(h.tally, -2, "CastListFree's -1 plus CastSubRelease's -1");
    // The null arm: the walk is skipped entirely.
    let mut h2 = Host::default();
    cast_list_free(&mut h2, &mut CastList::default(), FarPtr(0), 1);
    assert!(!h2.calls.iter().any(|c| c.starts_with("cell_v00")));
}

#[test]
fn cell_get_keeps_the_c_assert_polarity_and_the_stride() {
    let mut h = Host::default();
    let (handle, mut p) = cast_list_new(&mut h, FarPtr(0));
    let _ = handle;
    // The C's 66-`ja` form: the assert fires while count > idx.
    assert!(cast_cell_get(&mut h, &mut p.cells, 2).is_some());
    assert!(h.calls.iter().any(|c| c == "assert(8852)"), "{:?}", h.calls);
    h.calls.clear();
    assert!(cast_cell_get(&mut h, &mut p.cells, 5).is_none());
    assert!(!h.calls.iter().any(|c| c.starts_with("assert")), "count > idx gates");
    // The cells are distinct slots (the 16-byte stride).
    p.cells.cells[0].count = 11;
    p.cells.cells[4].count = 22;
    assert_eq!(cast_cell_get(&mut h, &mut p.cells, 0).unwrap().count, 11);
    assert_eq!(cast_cell_get(&mut h, &mut p.cells, 4).unwrap().count, 22);
}

// ---------------------------------------------------------------- HI03CC / HO0978

#[test]
fn the_script_window_handle_round_trips_on_kind_four() {
    let mut h = Host::default();
    h.script_handle = FarPtr(0x4f48_4f4a);
    h.script_get = 0x1234;
    assert_eq!(script_id_get(&mut h), 0x1234);
    assert!(h.calls.contains(&"script_get6(4,1330138954)".to_string()), "{:?}", h.calls);
    script_id_put(&mut h, 7);
    assert!(h.calls.contains(&"script_put6(4,7,1330138954)".to_string()), "{:?}", h.calls);
}

#[test]
fn the_dump_flushes_the_picker_rows() {
    let mut h = Host::default();
    let mut cast = CastList::default();
    cast.rows.count = 2;
    cast.rows.cells = vec![7, 9];
    cast.row_recs.insert(7, RowRec { word0: 0, len: 4, start: 10 });
    cast.row_recs.insert(9, RowRec { word0: 0, len: 1, start: 0 });
    let rows = cast_dump(&mut h, &cast);
    // The head literal, one flush per row (len, end, start, index), tail.
    assert_eq!(h.flushes.len(), 4, "{:?}", h.calls);
    assert_eq!(h.flushes[0], Flush::Head(FarPtr(DG_DUMP_A)));
    assert_eq!(h.flushes[1], Flush::Row(4, 13, 10, 0, FarPtr(DG_DUMP_B)));
    assert_eq!(h.flushes[2], Flush::Row(1, 0, 0, 1, FarPtr(DG_DUMP_B)));
    assert_eq!(h.flushes[3], Flush::Tail(FarPtr(DG_DUMP_C)));
    assert_eq!(rows, picker_rows(&cast), "the same law, materialized");
    assert_eq!(rows[0], PickerRow { index: 0, start: 10, len: 4, end: 13 });
}

// ---------------------------------------------------------------- DH0000

#[test]
fn the_list_dtor_walk_clears_and_releases_each_node() {
    let mut h = Host::default();
    let mut lst = Ord7List { head: 1 };
    let mut nodes: BTreeMap<Far, Ord7Node> = BTreeMap::from([
        (1, Ord7Node { payload: 11, next: 2, w1b: 0xdead }),
        (2, Ord7Node { payload: 22, next: 3, w1b: 0xbeef }),
        (3, Ord7Node { payload: 33, next: 0, w1b: 0xf00d }),
    ]);
    ord7_list_dtor(&mut h, &mut lst, &mut nodes, 9, FarPtr(0x5001));
    assert_eq!(lst.head, 0, "the head is stolen then zeroed");
    assert_eq!(
        h.releases,
        vec![(1, 9u16, FarPtr(0x5001), 11u32), (2, 9, FarPtr(0x5001), 22), (3, 9, FarPtr(0x5001), 33)],
        "the walk order + the (m, lst, node+0x14) args"
    );
    assert_eq!(nodes[&1], Ord7Node { payload: 11, next: 0, w1b: 0 });
    assert_eq!(nodes[&3].next, 0);
}

#[test]
fn the_state_compare_gates_on_the_bound_record_then_the_seventeen_words() {
    let a = AnimRec {
        bound: 1,
        class: 1,
        w1a: 2,
        w1c: 3,
        w30: 4,
        w34: 5,
        w36: 6,
        w38: 7,
        w3a: 8,
        ..Default::default()
    };
    assert_eq!(ord7_state_cmp(&a, &a), 1, "all seventeen equal");
    assert!(animation_selected(&a, &a));
    assert_eq!(ord7_state_cmp(&AnimRec::default(), &a), 0, "the null bound");
    for (name, b) in [
        ("class", AnimRec { class: 2, ..a.clone() }),
        ("w1a", AnimRec { w1a: 9, ..a.clone() }),
        ("w20", AnimRec { w20: 1, ..a.clone() }),
        ("w34", AnimRec { w34: 0, ..a.clone() }),
        ("w3a", AnimRec { w3a: 0, ..a.clone() }),
        ("w38", AnimRec { w38: 0, ..a.clone() }),
    ] {
        assert_eq!(ord7_state_cmp(&a, &b), 0, "{name} differs");
        assert!(!animation_selected(&a, &b));
    }
    // The +0x32 word is never compared (the C's field list skips it).
    assert_eq!(ord7_state_cmp(&a, &AnimRec { w32: 99, ..a.clone() }), 1);
    assert_eq!(ord7_stub(), 0, "the 21-B SIB x9 no-op stub");
}

// ---------------------------------------------------------------- the mock host

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Flush {
    Head(FarPtr),
    Row(i32, i32, i32, i32, FarPtr),
    Tail(FarPtr),
}

/// The C's extern table, recorded. The knobs are the environment the
/// 1996 code reads (the DGROUP cells, the resource record, the allocator).
struct Host {
    calls: Vec<String>,
    tally: i32,
    g_cache: FarPtr,
    /// Forces every allocation to return 0 (the C's 0:0 arm).
    alloc_null: bool,
    alloc_seq: u32,
    fmt: BTreeMap<u32, Vec<u8>>,
    fmt_fh: i16,
    tmpl_a: Vec<u8>,
    tmpl_b: Vec<u8>,
    scan_nf: u16,
    scene_handle: FarPtr,
    /// (hi, pos) — the RecSeek out slots.
    seek: (i32, i32),
    record: [u8; REC_CB],
    found: FarPtr,
    found_type: u32,
    rec_size: u16,
    ctor_bytes: Vec<u8>,
    str_bytes: Vec<u8>,
    /// `RecIsEmpty`'s value law: non-zero = the list carries characters.
    has_chars: bool,
    thing_ref_cell: FarPtr,
    scene_cell: FarPtr,
    drop_value: u16,
    halloc_null: bool,
    script_handle: FarPtr,
    script_get: u16,
    flushes: Vec<Flush>,
    releases: Vec<(Far, u16, FarPtr, u32)>,
}

/// The C's NUL-terminated view of a list buffer (the log/assert view).
fn s(bytes: &[u8]) -> String {
    String::from_utf8_lossy(bytes).trim_end_matches('\0').to_string()
}

impl Default for Host {
    fn default() -> Self {
        let mut fmt = BTreeMap::new();
        // The two DGROUP fmt cells the ports read: the space (ds:0x1e40) and
        // the pair grammar (ds:0x1e42, unpinned — the mock renders ", ").
        fmt.insert(DG_FMT_SPACE as u32, b" ".to_vec());
        fmt.insert(DG_FMT_TEXT as u32, b", ".to_vec());
        Self {
            calls: Vec::new(),
            tally: 0,
            g_cache: FarPtr(0),
            alloc_null: false,
            alloc_seq: 0,
            fmt,
            fmt_fh: 3,
            tmpl_a: Vec::new(),
            tmpl_b: Vec::new(),
            scan_nf: 3,
            scene_handle: FarPtr(0),
            seek: (0, 0),
            record: [0; REC_CB],
            found: FarPtr(0),
            found_type: 0,
            rec_size: 0,
            ctor_bytes: Vec::new(),
            str_bytes: Vec::new(),
            has_chars: true,
            thing_ref_cell: FarPtr(0),
            scene_cell: FarPtr(0),
            drop_value: 0,
            halloc_null: false,
            script_handle: FarPtr(0x4f48_4f4a),
            script_get: 7,
            flushes: Vec::new(),
            releases: Vec::new(),
        }
    }
}

impl Host {
    fn note(&mut self, s: impl Into<String>) {
        self.calls.push(s.into());
    }
    /// The next synthetic far handle (0x1001, 0x2001, … — never 0).
    fn fresh(&mut self, base: u32) -> FarPtr {
        self.alloc_seq += 1;
        FarPtr(base | self.alloc_seq)
    }
}

impl RosterSys for Host {
    // ---- seg1
    fn far_alloc(&mut self, cb: u16) -> FarPtr {
        self.note(format!("far_alloc({})", cb));
        if self.alloc_null {
            return FarPtr(0);
        }
        self.fresh(0x1000)
    }
    fn far_free(&mut self, p: FarPtr) {
        self.note(format!("far_free({})", p.0));
    }
    fn halloc1(&mut self, cb: u32) -> FarPtr {
        self.note(format!("halloc1({})", cb));
        if self.halloc_null {
            return FarPtr(0);
        }
        self.fresh(0x3000)
    }
    fn hinit1(&mut self, h: FarPtr, esize: u16, n: u16, tag: u16, lit: FarPtr) {
        self.note(format!("hinit1({},{},{},{},{})", h.0, esize, n, tag, lit.0));
    }
    fn hfree1(&mut self, h: FarPtr, a: u16, b: u16, c: u16, d: u16, lit: FarPtr) {
        self.note(format!("hfree1({},{},{},{},{},{})", h.0, a, b, c, d, lit.0));
    }
    fn rec_fmt(&mut self, fmt: u16, tag: u16, first: &[u8], second: &[u8]) -> (Vec<u8>, i16) {
        self.note(format!("rec_fmt({},{},{},{})", fmt, tag, s(first), s(second)));
        // The C's grammar string is ds:0x1e42 (unpinned); the port's law is
        // the ARG ORDER — the mock renders (line, name) joined by the cell.
        let mut out = s(first).into_bytes();
        out.extend_from_slice(self.fmt.get(&(fmt as u32)).map(Vec::as_slice).unwrap_or(b""));
        out.extend_from_slice(s(second).as_bytes());
        (out, self.fmt_fh)
    }
    fn scan_fields(&mut self, key: i32, fmt: u16, out: &mut [u8; 14], r1: &mut Rec31, r2: &mut Rec31) -> u16 {
        self.note(format!("scan_fields({},{})", key, fmt));
        // The scan FILLS the two template records (the scene block's rows).
        fill(r1, b"-fill");
        fill(r2, b"-fill");
        out[0] = 0;
        self.scan_nf
    }
    fn err_pair(&mut self, lit: u16) {
        self.note(format!("err_pair({})", lit));
    }
    fn fmt_bytes(&mut self, cell: u32) -> Vec<u8> {
        self.note(format!("fmt_bytes({})", cell));
        match cell {
            DG_TMPL_A => self.tmpl_a.clone(),
            DG_TMPL_B => self.tmpl_b.clone(),
            _ => self.fmt.get(&cell).cloned().unwrap_or_default(),
        }
    }

    // ---- seg21
    fn cast_init(&mut self, this: FarPtr, tag: u16, n: i16) {
        self.note(format!("cast_init({},{},{})", this.0, tag, n));
    }
    fn cast_drop(&mut self, this: FarPtr, flag: u16) {
        self.note(format!("cast_drop({},{})", this.0, flag));
    }
    fn cast_bind(&mut self, res: FarPtr, src: FarPtr) {
        self.note(format!("cast_bind({},{})", res.0, src.0));
    }
    fn cast_count(&mut self) -> i16 {
        self.note("cast_count");
        0
    }

    // ---- seg34
    fn entry_release(&mut self, _l: &mut TextList, flag: u16) {
        self.note(format!("release({})", flag));
    }
    fn dyn_list_fetch(&mut self, l: &TextList) -> (FarPtr, Vec<u8>) {
        self.note(format!("fetch({})", s(&l.buf)));
        (self.fresh(0x4000), l.buf.clone())
    }

    // ---- seg2
    fn scene_rec_handle(&mut self) -> FarPtr {
        self.note("scene_rec_handle");
        self.scene_handle
    }
    fn rec_seek(&mut self, handle: FarPtr) -> (i32, i32) {
        self.note(format!("rec_seek({})", handle.0));
        self.seek
    }
    fn rec_read(&mut self, handle: FarPtr, pos: i32, hi: i32, rec: &mut [u8; REC_CB]) {
        self.note(format!("rec_read({},{},{})", handle.0, pos, hi));
        for (i, b) in self.record.iter().take(REC_CB).enumerate() {
            rec[i] = *b;
        }
    }
    fn rec_find(&mut self, handle: FarPtr, pos: i32) -> FarPtr {
        self.note(format!("rec_find({},{})", handle.0, pos));
        self.found
    }
    fn rec_type(&mut self, found: FarPtr) -> u32 {
        self.note(format!("rec_type({})", found.0));
        self.found_type
    }
    fn rec_size10(&mut self, found: FarPtr) -> u16 {
        self.note(format!("size10({})", found.0));
        self.rec_size
    }
    fn rec_ctor(&mut self, r34: &Rec34, buf: &mut Vec<u8>) {
        self.note(format!("rec_ctor({})", r34.0[7]));
        buf.clear();
        buf.extend_from_slice(&self.ctor_bytes);
    }
    fn rec_assign14(&mut self, found: FarPtr, buf: &mut Vec<u8>) {
        self.note(format!("assign14({})", found.0));
        buf.extend_from_slice(&self.str_bytes);
    }
    fn rec_delete(&mut self, found: FarPtr) {
        self.note(format!("delete({})", found.0));
    }
    fn rec_is_empty(&mut self, l: &TextList) -> u16 {
        let _ = self.has_chars;
        u16::from(!l.buf.iter().all(|&b| b == 0))
    }

    // ---- seg4
    fn thing_ref_add(&mut self, found: FarPtr) -> i16 {
        self.note(format!("thing_ref_add({})", found.0));
        // The C's ThingRefAdd hands back the line's BYTE width; the caller
        // adds the terminator.
        self.str_bytes.len() as i16
    }
    fn thing_str_copy(&mut self, found: FarPtr, buf: &mut Vec<u8>, n: i32) {
        self.note(format!("thing_str_copy({},{})", found.0, n));
        buf.clear();
        buf.extend_from_slice(&self.str_bytes[..self.str_bytes.len().min(n.max(0) as usize)]);
    }
    fn thing_ref_new(&mut self, tag: u16, l1: &mut TextList, l2: &mut TextList, flags: i32) -> FarPtr {
        self.note(format!("thing_ref_new({},{})", tag, flags));
        let _ = (&*l1, &*l2);
        if self.thing_ref_cell.0 == 0 {
            self.thing_ref_cell = FarPtr(0x8000);
        }
        self.thing_ref_cell
    }
    fn scene_new(&mut self, tag: u16, flags: i32) -> FarPtr {
        self.note(format!("scene_new({},{})", tag, flags));
        if self.scene_cell.0 == 0 {
            self.scene_cell = FarPtr(0x8001);
        }
        self.scene_cell
    }

    // ---- seg23 / seg29
    fn cache_put(&mut self, p: FarPtr) {
        self.note(format!("cache_put({})", p.0));
    }
    fn obj_drop(&mut self, p: FarPtr, _flag: u16) -> u16 {
        self.note(format!("obj_drop({})", p.0));
        self.drop_value
    }
    fn msg_send29(&mut self, lit: u16) {
        self.note(format!("msg_send29({})", lit));
    }
    fn err_assert29(&mut self, lit: FarPtr) {
        self.note(format!("assert({})", lit.0));
    }

    // ---- seg19 / seg33 / seg51 / seg24
    fn cast_clear19(&mut self, _l: &mut FarList) {
        self.note("cast_clear19");
    }
    fn cast_release19(&mut self, _l: &mut FarList, flag: u16) {
        self.note(format!("cast_release19({})", flag));
    }
    fn list_new33(&mut self, l: &mut FarList, n: i32) {
        self.note(format!("list_new33({})", n));
        l.cells = (0..n.max(0)).map(|i| 0x6000 + i as u32).collect();
        l.count = l.cells.len() as u32;
    }
    fn list_release33(&mut self, _l: &mut FarList, flag: u16) {
        self.note(format!("list_release33({})", flag));
    }
    fn list_init33(&mut self, s: &mut SubCell, n: i32) {
        self.note(format!("list_init33({})", n));
        s.count = n.max(0) as u32;
    }
    fn release51(&mut self, _s: &mut SubCell, flag: u16) {
        self.note(format!("release51({})", flag));
    }
    fn cell_v00(&mut self, cell: FarPtr) {
        self.note(format!("cell_v00({})", cell.0));
    }
    fn rows_v00(&mut self, l: FarPtr) {
        self.note(format!("rows_v00({})", l.0));
    }
    fn list_fetch24b(&mut self, l: &FarList, r: i32) -> FarPtr {
        self.note(format!("list_fetch24b({})", r));
        FarPtr(l.cells.get(r.max(0) as usize).copied().unwrap_or(0))
    }

    // ---- seg6
    fn script_get6(&mut self, kind: u16, h: FarPtr) -> u16 {
        self.note(format!("script_get6({},{})", kind, h.0));
        self.script_get
    }
    fn script_put6(&mut self, kind: u16, v: u16, h: FarPtr) {
        self.note(format!("script_put6({},{},{})", kind, v, h.0));
    }
    fn script_h(&mut self) -> FarPtr {
        self.script_handle
    }

    // ---- the APIVTBL flush slot
    fn flush_head(&mut self, lit: FarPtr) {
        self.flushes.push(Flush::Head(lit));
    }
    fn flush_tail(&mut self, lit: FarPtr) {
        self.flushes.push(Flush::Tail(lit));
    }
    fn flush_row(&mut self, len: i32, end: i32, start: i32, r: i32, lit: FarPtr) {
        self.flushes.push(Flush::Row(len, end, start, r, lit));
    }

    // ---- HH16 0x1030
    fn ord7_release(&mut self, node: Far, m: u16, lst: FarPtr, payload: u32) {
        self.releases.push((node, m, lst, payload));
    }

    // ---- DGROUP 0x10 / gCache
    fn tally(&mut self) -> i32 {
        self.tally
    }
    fn add_tally(&mut self, delta: i32) {
        self.note(format!("add_tally({})", delta));
        self.tally += delta;
    }
    fn g_cache(&mut self) -> FarPtr {
        self.g_cache
    }
    fn set_g_cache(&mut self, p: FarPtr) {
        self.g_cache = p;
    }
}

/// The mock's ScanFields fill (the scene block's row text appended).
fn fill(r: &mut Rec31, extra: &[u8]) {
    let n = r.0.iter().position(|&b| b == 0).unwrap_or(REC31_CB);
    let add = extra.len().min(REC31_CB - n);
    r.0[n..n + add].copy_from_slice(&extra[..add]);
}
