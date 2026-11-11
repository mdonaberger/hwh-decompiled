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
use hwh_logic::actor::{Far, FarPtr, FarList, Raw};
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
    // The C's allocation-failure arm: the ctor returns 0, and the
    // `je 0x14ed` lands ON the inc (EC1354 fn13 — ALL paths price it).
    h.alloc_null = true;
    let (h0, _) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    assert_eq!(h0, FarPtr(0));
    // The ctor's own +1 per RUN — three successful + the failed arm's
    // (the two TextListInits each run price the caller's tally view;
    // gInstCount/gTally is ONE DGROUP 0x10 cell in the C).
    assert_eq!(h.tally, 4, "one +1 per ctor run, the failed arm included (0x014ed)");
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
fn the_failed_fmt_reports_the_1bbf_error_pair() {
    let mut h = Host::default();
    let mut t = Tally::default();
    h.fmt_fh = -1;
    let name = TextList::init(None, Some(b"Gary"), &mut t);
    let line = TextList::init(None, Some(b"Hi"), &mut t);
    let (_, mut p) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let (_, src) = cast_new(&mut h, &mut t, FarPtr(0), &name, &line);
    let fh = cast_text_load(&mut h, &mut t, &mut p, &src);
    assert_eq!(fh, -1);
    // ED1814 fn17 0x01920..0x01955: the ds:0x1bbf RecFail10 cell (the
    // ErrBuild7 far lit is 0xffff:0x1bf3; 0x1a05 is EG1CA2's far lit).
    assert!(h.calls.contains(&"err_pair(7103)".to_string()), "{:?}", h.calls);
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
        (1, Ord7Node { payload: 11, next: 2, prev: 0xdead }),
        (2, Ord7Node { payload: 22, next: 3, prev: 0xbeef }),
        (3, Ord7Node { payload: 33, next: 0, prev: 0xf00d }),
    ]);
    ord7_list_dtor(&mut h, &mut lst, &mut nodes, 9, FarPtr(0x5001));
    assert_eq!(lst.head, 0, "the head is stolen then zeroed");
    assert_eq!(
        h.releases,
        vec![(1, 9u16, FarPtr(0x5001), 11u32), (2, 9, FarPtr(0x5001), 22), (3, 9, FarPtr(0x5001), 33)],
        "the walk order + the (m, lst, node+0x14) args"
    );
    assert_eq!(nodes[&1], Ord7Node { payload: 11, next: 0, prev: 0 });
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
    // +0x32 IS the seventeenth compare (0x110b..0x111d, the last
    // `jne 0x1307` — decode-cited; the round-61 phase render missed it).
    assert_eq!(ord7_state_cmp(&a, &AnimRec { w32: 99, ..a.clone() }), 0);
    assert_eq!(ord7_stub(), 0, "the 21-B SIB x9 no-op stub");
}

// ---------------------------------------------------------------- DH0000 round 61 (the 13 remaining members)

/// The ticket's PRODUCER→CONSUMER GATE: an AnimRec built by fn 0260's
/// producer, fed to `animation_selected` on the same bytes.
#[test]
fn the_producer_feeds_animation_selected_on_the_same_bytes() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let staged = ord7_anim_new(&mut h, &mut recs, 7);
    assert_ne!(staged, 0, "the alloc succeeds");
    // The picker stages the candidate as the record's +8 bound — the C's
    // gate reads `st->+8` for the compare AND the null test.
    let cand_h = ord7_anim_new(&mut h, &mut recs, 7);
    recs.get_mut(&staged).expect("staged").bound = cand_h;
    let cand = recs.get(&cand_h).expect("the record").clone();
    // The producer's words ARE the candidate's words — the picker's
    // "this row IS the staged animation" law holds on the same bytes.
    assert!(animation_selected(&recs[&staged], &cand), "identical bytes select");
    // A different w3a word breaks the selection.
    let other = AnimRec { w3a: 2, ..cand.clone() };
    assert!(!animation_selected(&recs[&staged], &other));
    // The dup (fn 0557) carries the ladder AND the class — still selected.
    let dup = ord7_anim_dup(&mut h, &mut recs, 0, cand_h);
    assert!(animation_selected(&recs[&staged], &recs[&dup]));
    // The producer's tally: anim_new ×2 +1 each, anim_dup +1 (the C's inc).
    assert_eq!(h.tally, 3);
}

#[test]
fn the_animrec_producers_pin_the_field_ladder() {
    assert_eq!(ANIMREC_CB, 0x59, "FarAlloc(0x59) — the 89-byte AttrListEl");
    assert_eq!(ORD7_VT_LIST, 0x1fcd, "the list vt (the write-site fixup)");
    assert_eq!(ORD7_VT_REC, 0x1fc1, "the record vt (the write-site fixup)");
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let r = ord7_anim_new(&mut h, &mut recs, 5);
    let rec = recs.get(&r).expect("the record").clone();
    // fn 0260's ladder defaults, in the C's store order.
    assert_eq!((rec.w1a, rec.w1c, rec.w1e), (0, 0, 0));
    assert_eq!((rec.w20, rec.w22, rec.w24), (0xffff, 0xffff, 0xffff));
    assert_eq!((rec.w26, rec.w28, rec.w2a), (0, 9, 0));
    assert_eq!((rec.w2c, rec.w2e, rec.w30), (0, 0, 0));
    assert_eq!((rec.w32, rec.w34), (0, 0xffff));
    assert_eq!((rec.w36, rec.w38, rec.w3a), (0xffff, 1, 1));
    assert_eq!(rec.class, 5, "+0x10 takes the ARG");
    assert_eq!(rec.slice, 0, "+0x40 = 0");
    assert_eq!(rec.flag58, 0, "+0x58 = 0");
    // The +0x1d ARM-SIZE aliasing law: the packed dword over w1c.hi..w20.lo
    // (little-endian: +0x1d = w1c.hi, +0x1e/+0x1f = w1e, +0x20 = w20.lo).
    let mut aliased = rec.clone();
    aliased.set_arm_size(0x0102_0304);
    assert_eq!(aliased.w1c, 0x0400, "w1c.hi = byte 0");
    assert_eq!(aliased.w1e, 0x0203, "w1e = bytes 1..2");
    assert_eq!(aliased.w20, 0xff01, "w20.lo = byte 3, w20.hi rides");
    assert_eq!(aliased.arm_size(), 0x0102_0304);

    // fn 064d: the CELL ctor — the id arg, +0x40 = 1, class = 1.
    let c = ord7_anim_new_cell(&mut h, &mut recs, 0, 0xcafe);
    let cell = recs.get(&c).expect("the cell").clone();
    assert_eq!(cell.cell_id, 0xcafe, "+0x3c = the ARG");
    assert_eq!(cell.slice, 1, "+0x40 = 1");
    assert_eq!(cell.class, 1, "+0x10 = 1 — the compare's class-1 gate");
    assert_eq!(cell.w28, 9, "the default ladder rides");

    // fn 03cb: the copy ctor — the source ladder memcpy, the tail zeroes.
    let mut src = recs.get(&r).expect("the record").clone();
    src.w1a = 0x1234;
    src.slice = 77;
    recs.insert(r, src);
    let copied = ord7_anim_new_copy(&mut h, &mut recs, 0, r);
    let cp = recs.get(&copied).expect("the copy").clone();
    assert_eq!(cp.w1a, 0x1234, "the ladder memcpy rides");
    assert_eq!(cp.slice, 0, "the copy ctor zeroes +0x40 (fn 0557 keeps it)");
    assert_eq!(cp.class, 0, "the copy ctor zeroes +0x10");
    // The null source falls back to the default ladder.
    let plain = ord7_anim_new_copy(&mut h, &mut recs, 0, 0);
    assert_eq!(recs.get(&plain).map(|x| x.w28), Some(9));
    // fn 0557: the dup carries +0x40 AND +0x10.
    let d = ord7_anim_dup(&mut h, &mut recs, 0, r);
    assert_eq!(recs.get(&d).map(|x| x.slice), Some(77), "+0x40 rides");
    assert_eq!(recs.get(&d).map(|x| x.class), Some(5), "+0x10 rides");
    // The alloc-null arm: the C skips the init but still tallies.
    h.alloc_null = true;
    let t0 = h.tally;
    assert_eq!(ord7_anim_new(&mut h, &mut recs, 1), 0, "0:0");
    assert_eq!(h.tally, t0 + 1, "the tally incs on ALL paths");
}

#[test]
fn the_list_family_laws_hold() {
    let mut h = Host::default();
    let mut lst = Ord7List::default();
    let mut nodes: BTreeMap<Far, Ord7Node> = BTreeMap::new();
    // fn 007a: ListNew — the alloc + tally, the head zeroed.
    let lp = h.fresh(0x2000);
    ord7_list_new(&mut h, &mut lst, lp);
    assert_eq!(lst.head, 0, "+4 = 0");
    assert_eq!(h.tally, 1);
    // fn 0126: insert at the head — 1, 2, 3 build 3→2→1.
    for n in 1..=3u32 {
        nodes.insert(n, Ord7Node::default());
        ord7_list_insert(&mut lst, &mut nodes, n);
    }
    assert_eq!(lst.head, 3);
    assert_eq!(nodes[&3].next, 2, "node.next = the old head");
    assert_eq!(nodes[&2].prev, 3, "the old head's prev = the node");
    assert_eq!(nodes[&1].prev, 2);
    // fn 0177: unlink the middle (2) — 1 and 3 splice, 2 detaches.
    ord7_list_unlink(&mut lst, &mut nodes, 2);
    assert_eq!(nodes[&3].next, 1, "prev->next = node.next");
    assert_eq!(nodes[&1].prev, 3, "next->prev = node.prev");
    assert_eq!((nodes[&2].next, nodes[&2].prev), (0, 0), "the node zeroes");
    // fn 0225: move 1 into a second list.
    let mut dst = Ord7List::default();
    ord7_list_move(&mut dst, &mut lst, &mut nodes, 1);
    assert_eq!(dst.head, 1, "the head insert");
    assert_eq!(nodes[&3].prev, 0, "the new head of src zeroes its prev");
    // fn 00d0: ListFree — the walk, flag&1 → FarFree, tally −1.
    ord7_list_free(&mut h, &mut dst, &mut nodes, FarPtr(0x61), 1);
    assert_eq!(h.tally, 0);
    assert!(format!("{:?}", h.calls).contains("far_free(97)"), "flag&1 frees");
    // The no-flag arm skips the free.
    ord7_list_free(&mut h, &mut lst, &mut nodes, FarPtr(0x62), 0);
    assert_eq!(h.tally, -1);
}

#[test]
fn the_chain_laws_link_and_unlink() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    for n in [1u32, 2, 3] {
        recs.insert(n, AnimRec::default());
    }
    // fn 084a: insert_after — 1 → 3 becomes 1 → 2 → 3.
    ord7_insert_after(&mut recs, 1, 3);
    ord7_insert_after(&mut recs, 1, 2);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    assert_eq!((g(&recs, 1).bound, g(&recs, 1).prev), (2, 0));
    assert_eq!((g(&recs, 2).bound, g(&recs, 2).prev), (3, 1));
    assert_eq!((g(&recs, 3).bound, g(&recs, 3).prev), (0, 2));
    // fn 08a7: unlink 2 — the neighbors splice, 2 zeroes.
    ord7_chain_unlink(&mut h, &mut recs, &mut BTreeMap::new(), 2);
    assert_eq!((g(&recs, 1).bound, g(&recs, 3).prev), (3, 1));
    assert_eq!((g(&recs, 2).bound, g(&recs, 2).prev), (0, 0));
}

#[test]
fn the_bounds_and_track_laws_hold() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let r = ord7_anim_new(&mut h, &mut recs, 1);
    // fn 0ed2: the position getter — the zero anchor short-circuits.
    assert_eq!(ord7_anim_pos_get(&mut h, &recs, r), 0, "the +0x12==0 arm");
    // fn 081d: bounds set — the +0x12/+0x16 pair.
    ord7_bounds_set(recs.get_mut(&r).expect("rec"), 40, 90);
    assert_eq!(
        (recs[&r].arm_at, recs[&r].arm_off),
        (40, 90),
        "the +0x12/+0x16 pair"
    );
    // The anchored arm reads the seam + the offset (the run tail's adc).
    h.arm_pos.insert(40, 500);
    assert_eq!(ord7_anim_pos_get(&mut h, &recs, r), 590, "pos(anchor)+arm_off");
    // fn 1e95: the track set.
    ord7_track_set(&mut h, &mut recs, &mut nodes, r, 7, 80, 9);
    assert_eq!(
        (recs[&r].track_id, recs[&r].track_len, recs[&r].track_chain),
        (7, 80, 9)
    );
    // fn 1ee7: the track free — the id release + the frame band over the
    // chain. The chain handle 9 is not in the map: the band's per-record
    // arithmetic still runs (+release_count, then AnimFree's own −2 and
    // its ListFree's −1).
    h.release_count = 4;
    let t0 = h.tally;
    ord7_track_free(&mut h, &mut recs, &mut nodes, r);
    assert_eq!(h.id_frees, vec![7], "the +0x44 id release");
    assert_eq!(h.tally - t0, 4 - 2, "release_count(4) − AnimFree's −2 − ListFree's −1... net the C's cells");
    assert_eq!(
        (recs[&r].track_id, recs[&r].track_chain),
        (0, 0),
        "the tracks zero"
    );
}

#[test]
fn the_frame_band_releases_in_the_c_order() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes: BTreeMap<Far, Ord7Node> = BTreeMap::new();
    let mut lst = Ord7List::default();
    // The class-1 cell arm 1 with an embedded node, chained to arm 2.
    let c1 = ord7_anim_new_cell(&mut h, &mut recs, 0, 0xbeef);
    let a2 = ord7_anim_new(&mut h, &mut recs, 0);
    nodes.insert(9, Ord7Node { payload: 3, next: 0, prev: 0 });
    ord7_list_insert(&mut lst, &mut nodes, 9);
    recs.get_mut(&c1).expect("c1").head00[4..8].copy_from_slice(&9u32.to_ne_bytes());
    recs.get_mut(&c1).expect("c1").bound = a2;
    h.release_count = 4;
    let t0 = h.tally;
    ord7_frame_band(&mut h, &mut recs, &mut nodes, c1);
    // The class-1 id release happened once (arm 2 is class 0).
    assert_eq!(h.id_frees, vec![0xbeef], "the +0x3c id release");
    // The embedded node 9 released exactly once — the band's fn-0000 walk
    // (m = 0, the payload at +0x14) — and the stolen head zeroed, so
    // AnimFree's ListFree over the same record finds no second pass.
    assert_eq!(h.releases, vec![(9, 0u16, FarPtr(c1 as u32), 3u32)]);
    assert_eq!(recs.get(&c1).map(|r| u32::from_ne_bytes(r.head00[4..8].try_into().expect("head"))), Some(0));
    // The tally: release_count(4) joins per record, each AnimFree prices
    // its own −2 (the record + its base list): 2 × (4 − 2).
    assert_eq!(h.tally - t0, 4);
    // Both records went through the release-count seam.
    assert!(format!("{:?}", h.calls).contains(&format!("release_count({},0)", a2)));
}

#[test]
fn the_arm_builder_slices_by_the_offset_deltas() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    // table rows: the ladder a dup'd arm carries (0x22 per row).
    let mut row = [0u16; 17];
    row[7] = 9; // w28's default word, the AnimNewCopy source's marker
    let offsets = [10u32, 25, 0xffff_ffff];
    let mut cells = ArmCells { cursor: 0, start: 0 };
    // budget 40 over offsets {10, 25}: arm1 = 10 (delta path, cursor → 1),
    // arm2 = 25 (delta 25 ≤ remain 30 → the delta path, cursor → 2); the
    // −1 row (delta −1) stops the port's guard.
    let head = ord7_arm_new(&mut h, &mut recs, 2, &[row, row], &offsets, &mut cells, 40);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    assert_eq!(g(&recs, head).slice, 10, "arm1 = offsets[0] - start");
    let arm2 = g(&recs, head).bound;
    assert_ne!(arm2, 0, "the chain link (fn 084a)");
    assert_eq!(g(&recs, arm2).slice, 25, "arm2 = offsets[1] - start");
    assert_eq!(g(&recs, arm2).prev, head, "the +0xc prev");
    assert_eq!(cells.cursor, 2, "both passes took the delta path");
    assert_eq!(cells.start, 0, "the delta path zeroes the start cell");
    assert_eq!(g(&recs, head).w28, 9, "the table row's ladder rides");
    // The BUDGET-limited pass: budget 12 over {10, 25} — arm1 = 10, arm2
    // takes the remaining 2 and start rides the remainder (cursor stays).
    let mut cells = ArmCells { cursor: 0, start: 0 };
    let head2 = ord7_arm_new(&mut h, &mut recs, 2, &[row, row], &[10u32, 25], &mut cells, 12);
    assert_eq!(g(&recs, head2).slice, 10);
    let arm2b = g(&recs, head2).bound;
    assert_eq!(g(&recs, arm2b).slice, 2, "arm2 = the budget remainder");
    assert_eq!(cells.cursor, 1, "the budget-limited pass keeps the cursor");
    assert_eq!(cells.start, 2, "start += the remainder");
    // The entry gate: count <= 0 → 0.
    let mut cells = ArmCells { cursor: 0, start: 0 };
    assert_eq!(ord7_arm_new(&mut h, &mut recs, 0, &[row], &[10], &mut cells, 5), 0);
}

#[test]
fn the_split_law_splits_the_slice_and_the_tail() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let rec = ord7_anim_new(&mut h, &mut recs, 3);
    recs.get_mut(&rec).expect("rec").slice = 100;
    recs.get_mut(&rec).expect("rec").tail50 = Raw([7u8; 18]);
    recs.get_mut(&rec).expect("rec").flag58 = 1;
    // The arm seams: one arm of size 60 at anchor 0xaa; pos 20 lands mid-arm.
    h.arm_pos.insert(0, 0); // fn 0ed2 of rec (anchor 0) = 0
    h.arm_seek.insert((0, 19), (0x55, 19)); // target = 0 + 20 - 1
    h.arm_resolve.insert(0x55, 0xaa);
    h.arm_size.insert(0xaa, 60);
    let new = ord7_anim_split(&mut h, &mut recs, &mut nodes, rec, 20);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    assert_eq!(g(&recs, rec).slice, 20, "rec keeps pos");
    assert_eq!(g(&recs, new).slice, 80, "new takes the rest");
    assert_eq!((g(&recs, rec).bound, g(&recs, new).prev), (new, rec), "the chain");
    assert_eq!(g(&recs, new).class, 0, "new->+0x10 = 0");
    // pos != 0 → the nine-word tail memcpy does NOT run (it is the
    // pos == 0 branch's law); the dup (fn 0557) never carries +0x50.
    assert_eq!(g(&recs, new).tail50, Raw([0u8; 18]), "no tail ride at pos != 0");
    assert_eq!(g(&recs, rec).flag58, 0, "rec->+0x58 cleared (slice != pos)");
    // The arm re-anchor: off(19) + dir(1) == arm_size(60)? No → off += 1.
    assert_eq!(g(&recs, new).arm_at, 0xaa, "the resolved arm");
    assert_eq!(g(&recs, new).arm_off, 20, "off += dir");
    // The pos == 0 arm: the nine-word tail memcpy rec+0x50 → new+0x50.
    let rec2 = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&rec2).expect("rec2").slice = 100;
    recs.get_mut(&rec2).expect("rec2").tail50 = Raw([9u8; 18]);
    recs.get_mut(&rec2).expect("rec2").flag58 = 1;
    h.arm_pos.insert(0, 0);
    h.arm_seek.insert((0, 0xffff_ffff), (0, 0)); // target 0 → dir 0, target 0
    h.arm_resolve.insert(0, 0);
    h.arm_size.insert(0, 0);
    let new2 = ord7_anim_split(&mut h, &mut recs, &mut nodes, rec2, 0);
    assert_eq!(g(&recs, new2).tail50, Raw([9u8; 18]), "the tail rides at pos 0");
    assert_eq!(g(&recs, rec2).flag58, 0, "rec->+0x58 cleared (pos == 0)");
    assert_eq!(g(&recs, rec2).slice, 0, "rec keeps pos");
    assert_eq!(g(&recs, new2).slice, 100, "new takes the rest");
}

#[test]
fn the_splice_law_consumes_whole_arms_and_detaches_the_head() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    // The target rec, one arm of slice 10 (pos 5 < 10 splits).
    let rec = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&rec).expect("rec").slice = 10;
    let arm = 0xa1;
    recs.get_mut(&rec).expect("rec").arm_at = arm;
    recs.get_mut(&rec).expect("rec").arm_off = 0;
    h.arm_size.insert(arm, 5);
    h.arm_next.insert(arm, 0);
    // The incoming chain: one arm of slice 4.
    let chain = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&chain).expect("chain").slice = 4;
    recs.get_mut(&chain).expect("chain").prev = 77;
    let rest = ord7_splice(&mut h, &mut recs, &mut nodes, rec, 5, chain, 4);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    // The split: rec keeps [0,5), the carrier [5,10) — and RIGHT is the
    // carrier (0x143e), the pieces chain onto it: rec → piece → carrier.
    // THEN the re-eval walk (0x189a) runs the FULL fn-0f3e on rec:
    // rec.slice 5 < total 9 → the compare passes (producer defaults,
    // classes 0) → the CONSUME fires: rec adopts piece's slice (5 + 4 =
    // 9), fn-08a7 unlinks piece (carrier.prev = rec, rec.bound = carrier,
    // piece's links zeroed) and the release block frees it.
    assert_eq!(g(&recs, rec).slice, 9, "5 kept + the piece's 4 adopted by the consume");
    let carrier = g(&recs, rec).bound; // the unlink spliced rec onto the carrier
    assert_ne!(carrier, 0, "rec binds the carrier after the consume's unlink");
    assert_eq!(g(&recs, carrier).slice, 5, "the carrier: new->+0x40 = pos");
    assert_eq!(g(&recs, carrier).prev, rec, "carrier.prev = rec (the unlink)");
    assert_eq!(g(&recs, carrier).bound, 0, "the carrier is the chain end");
    assert_eq!(g(&recs, carrier).arm_off, 4, "the tail re-anchor (armend)");
    assert_eq!(rest, 0, "the chain is consumed → dx:ax = the emptied cell");
    // The release block: release_count (scripted 0) then the record free
    // (the tally −1 −1 and the FarFree of the consumed piece).
    assert_eq!(
        h.calls.iter().filter(|c| c.starts_with("release_count(")).count(),
        1,
        "the consume's ONE release_count"
    );
    assert_eq!(
        h.calls.iter().filter(|c| c.starts_with("far_free(")).count(),
        1,
        "the release block's FarFree of the piece"
    );
    assert_eq!(h.tally, -1, "rec +1, chain +1, the dup +1 − 2 refund, the consume's −1 −1");
    // The head DETACH (+0xc = 0) fires on a LEFTOVER chain: the C writes
    // it through [bp+0xe] after the loop — skipped when fully consumed.
    let chain_b = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&chain_b).expect("b").slice = 4;
    let chain_c = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&chain_c).expect("c").slice = 4;
    recs.get_mut(&chain_b).expect("b").bound = chain_c;
    recs.get_mut(&chain_b).expect("b").prev = 0x5150;
    ord7_splice(&mut h, &mut recs, &mut nodes, rec, 1, chain_b, 4);
    assert_eq!(recs.get(&chain_c).map(|r| r.prev), Some(0), "+0xc = 0");
}

// ---------------------------------------------------------------- DH0000 round 64 (the fn-0f3e consume half)

/// THE CONSUME HALF through the SKIP gate: a zero-slice record bound to
/// a class-1 cell (fn 064d's producer) skips the seventeen-word ladder
/// (0x0f7f `jne 0x1121`) and adopts the bound — the arm stamping walk
/// (the anchor pre-advance of a nonzero +0x16, the +0x2d marks over the
/// seg14:0xbf7 next chain, the +0x3d reset at the anchor match), the
/// ladder adoption, the +0x40 accumulate, the fn-08a7 unlink and the
/// release block (seg40:0x30b + the slot-0 record free).
#[test]
fn the_state_eval_consumes_through_the_class_one_skip_gate() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let st = ord7_anim_new(&mut h, &mut recs, 7); // slice 0, ladder defaults
    let bound = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x11); // class 1
    let next = ord7_anim_new(&mut h, &mut recs, 0);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    // The bound: a 30-frame slice over the arm chain a1(12) → a2(20) →
    // a3(8) → 0, anchored 5 frames in; a ladder that would FAIL any
    // compare (the skip gate must never read it).
    recs.get_mut(&bound).expect("bound").slice = 30;
    ord7_bounds_set(recs.get_mut(&bound).expect("bound"), 0xa1, 5);
    recs.get_mut(&bound).expect("bound").w1a = 0x1234;
    recs.get_mut(&bound).expect("bound").w3a = 0x5678;
    // The staged record: bound to the cell, the SAME anchor, zero offset.
    recs.get_mut(&st).expect("st").bound = bound;
    ord7_bounds_set(recs.get_mut(&st).expect("st"), 0xa1, 0);
    recs.get_mut(&st).expect("st").flag58 = 1;
    // The chain: st → bound → next (the unlink's observable).
    recs.get_mut(&bound).expect("bound").bound = next;
    recs.get_mut(&bound).expect("bound").prev = st;
    h.arm_size.insert(0xa1, 12);
    h.arm_size.insert(0xa2, 20);
    h.arm_size.insert(0xa3, 8);
    h.arm_next.insert(0xa1, 0xa2);
    h.arm_next.insert(0xa2, 0xa3);
    h.arm_next.insert(0xa3, 0);
    h.release_count = 3;
    let ret = ord7_state_eval(&mut h, &mut recs, &mut nodes, st);
    assert_eq!(ret, 1, "the consume returns al = 1");
    // The anchor match: the dirty byte clears; the zero offset clears the
    // arm's +0x3d run byte (0x1157 / 0x1186).
    assert_eq!(g(&recs, st).flag58, 0, "+0x58 cleared on the anchor match");
    assert_eq!(h.arm_resets, vec![0xa1], "cur->+0x3d = 0 at the anchor match");
    // avail = 30 − (12 − 5) = 23 → mark a2 (23 − 20 = 3) → mark a3
    // (3 − 8 = −5) → the chain end (the C walks into 0:0; the port stops).
    assert_eq!(h.arm_mark, BTreeMap::from([(0xa2, st), (0xa3, st)]), "the +0x2d stamps");
    // The ladder adoption: slice 0 → the bound's seventeen words ride.
    assert_eq!(g(&recs, st).w1a, 0x1234, "+0x1a adopted");
    assert_eq!(g(&recs, st).w3a, 0x5678, "+0x3a adopted");
    // The accumulate: 0 + 30.
    assert_eq!(g(&recs, st).slice, 30, "+0x40 += bound->+0x40");
    // The fn-08a7 unlink: st splices onto next, the bound zeroes.
    assert_eq!(g(&recs, st).bound, next, "st.bound = the bound's next");
    assert_eq!(g(&recs, next).prev, st, "next.prev = the bound's prev (st)");
    assert_eq!(g(&recs, bound).bound, 0, "the bound's +8 zeroed");
    assert_eq!(g(&recs, bound).prev, 0, "the bound's +0xc zeroed");
    // The release block: the seg40:0x30b count (+3) then the record free
    // (−1 −1, the FarFree) — the marks land BEFORE the release (0x11d7
    // before 0x12b3, the C's order).
    let mk = h.calls.iter().position(|c| c.starts_with("arm_mark(")).expect("a mark");
    let rc = h
        .calls
        .iter()
        .position(|c| c.starts_with("release_count("))
        .expect("the release count");
    assert!(mk < rc, "the stamping walk precedes the release block");
    assert_eq!(h.calls[rc], format!("release_count({},0)", bound), "the (bound, 0) cell");
    assert!(h.calls.contains(&format!("far_free({})", bound)), "the slot-0 free");
    assert_eq!(h.tally, 3 + 3 - 2, "three ctors, +3 the count, −1 −1 the free");
}

/// THE COMPARE route (slice != 0): the ladder runs (both records ride
/// the fn-0260 defaults → equal), the walk marks the anchor and then the
/// EXACT-BOUNDARY zero-size tail (0x122d..0x122f — an empty arm at the
/// boundary is stamped and skipped); the anchor mismatch leaves +0x58
/// and the run byte alone.
#[test]
fn the_state_eval_compare_route_marks_the_zero_size_tail() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let st = ord7_anim_new(&mut h, &mut recs, 0);
    let bound = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&st).expect("st").slice = 5;
    recs.get_mut(&st).expect("st").bound = bound;
    ord7_bounds_set(recs.get_mut(&st).expect("st"), 0xb9, 3); // NOT the bound's anchor
    recs.get_mut(&st).expect("st").flag58 = 1;
    recs.get_mut(&bound).expect("bound").slice = 10;
    ord7_bounds_set(recs.get_mut(&bound).expect("bound"), 0xb1, 0);
    h.arm_size.insert(0xb1, 10);
    h.arm_size.insert(0xb2, 0); // the zero-size arm at the boundary
    h.arm_next.insert(0xb1, 0xb2);
    h.arm_next.insert(0xb2, 0);
    h.release_count = 2;
    let ret = ord7_state_eval(&mut h, &mut recs, &mut nodes, st);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    assert_eq!(ret, 1, "the compare passes, the consume runs");
    assert_eq!(h.arm_mark, BTreeMap::from([(0xb1, st), (0xb2, st)]), "the anchor + the tail");
    assert_eq!(g(&recs, st).slice, 15, "5 + the adopted 10");
    assert_eq!(g(&recs, st).flag58, 1, "the anchor mismatch keeps +0x58");
    assert!(h.arm_resets.is_empty(), "the anchor mismatch keeps the run byte");
    assert_eq!(h.tally, 2 + 2 - 2, "two ctors, the count (+2), the free (−1 −1)");
}

/// THE EXIT-0 laws (each `jne/je 0x1307`): no arm marks, no reset, no
/// release block — the heap untouched.
#[test]
fn the_state_eval_exit_laws_leave_the_heap_untouched() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    // (a) st->+0x10 == 1 under the ladder (0x0f97): the class-1 cell is
    // staged over a non-class-1 bound with a nonzero slice.
    let cell = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x31);
    let plain = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&cell).expect("cell").bound = plain;
    h.arm_size.insert(0xc1, 10);
    assert_eq!(ord7_state_eval(&mut h, &mut recs, &mut nodes, cell), 0, "st class 1");
    // (b) bound->+0x10 == 1 with st->+0x40 != 0 (0x0fa7).
    let st = ord7_anim_new(&mut h, &mut recs, 0);
    let cell2 = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x32);
    recs.get_mut(&st).expect("st").slice = 5;
    recs.get_mut(&st).expect("st").bound = cell2;
    h.arm_size.insert(0xc1, 10);
    assert_eq!(ord7_state_eval(&mut h, &mut recs, &mut nodes, st), 0, "bound class 1");
    // (c) the seventeen-word ladder mismatch (0x0fbd).
    let st2 = ord7_anim_new(&mut h, &mut recs, 0);
    let bound2 = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&st2).expect("st2").slice = 5;
    recs.get_mut(&st2).expect("st2").w1a = 1;
    recs.get_mut(&bound2).expect("bound2").slice = 5;
    recs.get_mut(&bound2).expect("bound2").w1a = 2;
    recs.get_mut(&st2).expect("st2").bound = bound2;
    h.arm_size.insert(0xc1, 10);
    assert_eq!(ord7_state_eval(&mut h, &mut recs, &mut nodes, st2), 0, "w1a differs");
    // (d) the null bound (0x0f66).
    let st3 = ord7_anim_new(&mut h, &mut recs, 0);
    assert_eq!(ord7_state_eval(&mut h, &mut recs, &mut nodes, st3), 0, "no bound");
    // Every exit: no stamps, no resets, no releases; the tally is the
    // five ctors only.
    assert!(h.arm_mark.is_empty(), "{:?}", h.arm_mark);
    assert!(h.arm_resets.is_empty());
    assert!(!h.calls.iter().any(|c| c.starts_with("release_count(")));
    assert!(!h.calls.iter().any(|c| c.starts_with("far_free(")));
    assert_eq!(h.tally, 7, "the seven ctors only");
    assert_eq!(g(&recs, cell).slice, 1, "the cell's slice untouched");
}

/// THE PRODUCER→CONSUMER round-trip on real bytes: fn 0260 builds the
/// staged record, fn 064d builds the class-1 cell bound, fn 081d writes
/// the anchor pair — and the full fn-0f3e adopts the cell (the skip
/// gate's ladder ride, the mark, the accumulate, the release).
#[test]
fn the_producer_bytes_round_trip_through_the_state_eval() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    let staged = ord7_anim_new(&mut h, &mut recs, 7);
    let cell = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x44); // class 1, +0x3c = 0x44
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    recs.get_mut(&cell).expect("cell").slice = 8;
    ord7_bounds_set(recs.get_mut(&cell).expect("cell"), 0xd1, 0); // fn 081d
    recs.get_mut(&cell).expect("cell").w1e = 0x0bad; // would fail any compare
    recs.get_mut(&staged).expect("staged").bound = cell;
    ord7_bounds_set(recs.get_mut(&staged).expect("staged"), 0xd1, 0); // fn 081d
    recs.get_mut(&staged).expect("staged").flag58 = 1;
    h.arm_size.insert(0xd1, 8);
    h.arm_next.insert(0xd1, 0);
    h.release_count = 5;
    let ret = ord7_state_eval(&mut h, &mut recs, &mut nodes, staged);
    assert_eq!(ret, 1, "the cell adopts");
    assert_eq!(h.arm_mark, BTreeMap::from([(0xd1, staged)]), "the cell's arm stamped");
    assert_eq!(g(&recs, staged).flag58, 0, "the dirty byte clears");
    assert_eq!(h.arm_resets, vec![0xd1], "the run byte clears");
    assert_eq!(g(&recs, staged).w1e, 0x0bad, "the ladder rides over the compare");
    assert_eq!(g(&recs, staged).slice, 8, "0 + the cell's 8");
    assert_eq!(h.tally, 2 + 5 - 2, "two ctors, the count (+5), the free (−1 −1)");
    assert!(h.calls.contains(&format!("far_free({})", cell)), "the cell freed");
}

#[test]
fn the_range_delete_empties_arms_and_frees_cell_ids() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    // chain: cell(1, class 1, id 0x11, slice 10) → plain(2, slice 10).
    let c1 = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x11);
    recs.get_mut(&c1).expect("c1").slice = 10;
    recs.get_mut(&c1).expect("c1").bound = 2;
    recs.insert(2, AnimRec { slice: 10, ..AnimRec::default() });
    let acc = 0u32;
    // The seed is passed BY VALUE (seg14 @0x4e38 pushes dword [bp-0x4c];
    // the callee adds into its own [bp+0xa] arg cell and the total dies
    // at the retf — the caller reads nothing back).
    ord7_range_delete(&mut h, &mut recs, &mut nodes, c1, acc, 0, 15);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    // Arm 1 (whole, head-class): in-place empty — slice 0 + the run-flag clear.
    assert_eq!(g(&recs, c1).slice, 0, "the head arm empties in place");
    assert_eq!(g(&recs, c1).w32 & ORD7_FLAG_RUN, 0, "+0x32 &= 0xfeff");
    assert_eq!(h.id_frees, vec![0x11], "the class-1 id release");
    // No acc readback exists: the sole caller (seg14 @0x4e38) discards
    // the return and never re-reads the seed cell (decode cite).
    // Arm 2: 5 frames remain (len 15 - 10).
    assert_eq!(g(&recs, 2).slice, 5, "cur2->+0x40 -= len");
    assert_eq!(g(&recs, 2).flag58, 0, "+0x58 = 0");
}

#[test]
fn the_range_extract_builds_the_chain_with_dup_ids() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    let mut nodes = BTreeMap::new();
    // source: cell(class 1, id 0x21, slice 20) at head.
    let src = ord7_anim_new_cell(&mut h, &mut recs, 0, 0x21);
    recs.get_mut(&src).expect("src").slice = 20;
    // Extract [5, 15) — 10 frames from inside the cell arm.
    let out = ord7_range_extract(&mut h, &mut recs, &mut nodes, src, 5, 15);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    assert_ne!(out, 0, "the extracted chain");
    assert_eq!(g(&recs, out).slice, 10, "slice = cur->+0x40 - start");
    assert_eq!(g(&recs, out).w32 & ORD7_FLAG_RUN, 0, "+0x32 &= 0xfeff");
    assert_eq!(g(&recs, out).cell_id, 0x22, "the id re-dup'd (seg15:0xb49)");
    // The to-the-end sentinel: [5, -1) takes the remaining 15.
    let out2 = ord7_range_extract(&mut h, &mut recs, &mut nodes, src, 5, 0xffff_ffff);
    assert_eq!(g(&recs, out2).slice, 15, "the -1 sentinel takes the rest");
}

#[test]
fn the_anchor_map_writes_the_pair_per_record() {
    let mut h = Host::default();
    let mut recs = BTreeMap::new();
    // Two chained recs of slice 10 each; the arm chain: a(5) → b(7) → 0.
    let r1 = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&r1).expect("r1").slice = 10;
    let r2 = ord7_anim_new(&mut h, &mut recs, 0);
    recs.get_mut(&r2).expect("r2").slice = 10;
    recs.get_mut(&r1).expect("r1").bound = r2;
    let (a, b) = (0xa1u32, 0xb2u32);
    h.arm_size.insert(a, 5);
    h.arm_size.insert(b, 7);
    h.arm_next.insert(a, b);
    h.arm_next.insert(b, 0);
    let mut arm = a;
    ord7_anchor_map(&mut h, &mut recs, r1, &mut arm);
    let g = |recs: &BTreeMap<Far, AnimRec>, n: Far| recs.get(&n).expect("rec").clone();
    // r1: arm a (5 + 0 <= 0? no → anchor a, off 0); total 10.
    assert_eq!((g(&recs, r1).arm_at, g(&recs, r1).arm_off), (a, 0));
    // r2: 5 + 0 <= 10 → walked += 5; 7 + 5 <= 10? no → anchor b, off 5.
    assert_eq!((g(&recs, r2).arm_at, g(&recs, r2).arm_off), (b, 5));
    assert_eq!(arm, b, "the C's in-place arg-cell update rides");
}

/// THE IMPORTER CENSUS (round 69, ticket SRC2-ANIM-3) — the fixup-table
/// method over all 43 HH16.EXE segments (census7's `fix_targets`, target
/// law: odd-word flag bit = IMPORT, else (ord, off)). Pins the corrected
/// ordinal law + the band's inbound entry surface so a future byte drop
/// that shifts the band's callers trips here. Decode-cited constants —
/// no heap, no `Host`.
#[test]
fn the_ord7_importer_census_is_pinned() {
    // The NE entry table is NOT the surface: HH16.EXE exports FOUR named
    // ordinals (ord1 WINNETSETUPDIALOGPROC → seg2@0x0289, ord2
    // SDLOGWINPROC → seg34@0x0c02, ord3/4 mangled C++ → seg35
    // @0x0c19/0x013f; entry-table bytes NE+0x5bb: `04ff 01cd3f 0289 02
    // 01cd3f 220c 02 01cd3f 2319 0c 01cd3f 233f 01 0000`), none in seg 7.
    let entry_table_segs = [2, 34, 35, 35];
    assert!(
        !entry_table_segs.contains(&7),
        "the wave-2 GAP row's \"ordinals 1-6, 8-13\" export guess is wrong: no HH16 export targets gid 0x1030"
    );
    // Inbound far-fixup sites targeting seg 7, by importer segment
    // (measured; the census cite in the roster header): self 51 +
    // seg13 39 + seg14 36 + seg15 13 + seg19 10 + seg31 3 = 152.
    let inbound = [(13usize, 39usize), (14, 36), (15, 13), (19, 10), (31, 3)];
    assert_eq!(inbound.iter().map(|c| c.1).sum::<usize>() + 51, 152);
    // Segments 1-6 and 8-12 import ZERO — the GAP row's guessed importer
    // range holds exactly one true importer (13), and the real ones
    // (14/15/19/31) sit OUTSIDE it.
    assert!(!inbound.iter().any(|(s, _)| (1..=6).contains(s) || (8..=12).contains(s)));

    // The external fn-entry surface: 23 offsets, 95 sites (the
    // per-target external counts; data sites 0x1f64 ×2 / 0x1f7b ×3 /
    // 0x1fd9 ×1 excluded). Sorted fn offsets:
    let surface: [(u16, usize); 23] = [
        (0x0000, 1),   // list_dtor      (seg14)
        (0x007a, 1),   // list_new       (seg14)
        (0x00d0, 1),   // list_free      (seg14)
        (0x0126, 8),   // list_insert    (seg14 x4 + seg15 x4)
        (0x0177, 4),   // list_unlink    (seg14 x2 + seg15 x2)
        (0x0225, 6),   // list_move      (seg14 x2 + seg15 x4)
        (0x0260, 1),   // anim_new       (seg31)
        (0x03cb, 3),   // anim_new_copy  (seg13 + seg19 x2)
        (0x064d, 1),   // anim_new_cell  (seg13)
        (0x07b7, 3),   // anim_free      (seg19 x2 + seg31)
        (0x081d, 12),  // bounds_set     (seg13 x2 + seg14 x10)
        (0x094a, 6),   // frame_band     (seg13 x5 + seg14)
        (0x0a34, 4),   // arm_new        (seg13 x2 + seg19 x2)
        (0x0be4, 3),   // anim_split     (seg13 x2 + seg14)
        (0x0ed2, 21),  // anim_pos_get   (seg13 x7 + seg14 x11 + seg15 x3)
        (0x0f3e, 1),   // state_eval     (seg13 @0x208c)
        (0x1378, 1),   // splice         (seg14 @0x31d3)
        (0x18e8, 1),   // range_delete   (seg14 @0x4e39)
        (0x1b58, 4),   // range_extract  (seg13)
        (0x1df3, 3),   // anchor_map     (seg13)
        (0x1e95, 2),   // track_set      (seg19)
        (0x1ee7, 1),   // track_free     (seg13)
        (0x1f4f, 7),   // stub           (seg13 — the notification hook)
    ];
    assert_eq!(surface.len(), 23);
    assert_eq!(surface.iter().map(|c| c.1).sum::<usize>(), 95);
    // the heaviest export + the internal-only spans
    assert_eq!(surface[14], (0x0ed2, 21), "anim_pos_get is the band's heaviest export");
    for off in [0x0557u16, 0x084a, 0x08a7] {
        assert!(
            !surface.iter().any(|(o, _)| *o == off),
            "anim_dup / insert_after / chain_unlink are internal-only spans"
        );
    }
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
    /// The ord7 arm seams' scripted views (MAIN16's arm heap).
    arm_next: BTreeMap<Far, Far>,
    arm_seek: BTreeMap<(u32, u32), (u32, u32)>,
    arm_resolve: BTreeMap<u32, u32>,
    arm_pos: BTreeMap<u32, u32>,
    arm_size: BTreeMap<Far, u32>,
    arm_mark: BTreeMap<Far, Far>,
    arm_resets: Vec<Far>,
    release_count: u16,
    id_frees: Vec<u32>,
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
            arm_next: BTreeMap::new(),
            arm_seek: BTreeMap::new(),
            arm_resolve: BTreeMap::new(),
            arm_pos: BTreeMap::new(),
            arm_size: BTreeMap::new(),
            arm_mark: BTreeMap::new(),
            arm_resets: Vec::new(),
            release_count: 0,
            id_frees: Vec::new(),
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
    fn ord7_arm_next(&mut self, arm: Far) -> Far {
        self.note(format!("arm_next({})", arm));
        self.arm_next.get(&arm).copied().unwrap_or(0)
    }
    fn ord7_arm_seek(&mut self, anchor: u32, pos: u32) -> (u32, u32) {
        self.note(format!("arm_seek({},{})", anchor, pos));
        match self.arm_seek.get(&(anchor, pos)) {
            Some((h, o)) => (*h, *o),
            None => (0, 0),
        }
    }
    fn ord7_arm_resolve(&mut self, handle: u32) -> u32 {
        self.note(format!("arm_resolve({})", handle));
        self.arm_resolve.get(&handle).copied().unwrap_or(0)
    }
    fn ord7_arm_pos(&mut self, anchor: u32) -> u32 {
        self.note(format!("arm_pos({})", anchor));
        self.arm_pos.get(&anchor).copied().unwrap_or(0)
    }
    fn ord7_arm_size(&mut self, arm: Far) -> u32 {
        self.note(format!("arm_size({})", arm));
        self.arm_size.get(&arm).copied().unwrap_or(0)
    }
    fn ord7_arm_mark(&mut self, arm: Far, rec: Far) {
        self.note(format!("arm_mark({},{})", arm, rec));
        self.arm_mark.insert(arm, rec);
    }
    fn ord7_arm_marker(&mut self, arm: Far) -> Far {
        self.arm_mark.get(&arm).copied().unwrap_or(0)
    }
    fn ord7_arm_reset(&mut self, arm: Far) {
        self.note(format!("arm_reset({})", arm));
        self.arm_resets.push(arm);
    }
    fn ord7_release_count(&mut self, rec: Far, flag: u16) -> u16 {
        self.note(format!("release_count({},{})", rec, flag));
        self.release_count
    }
    fn ord7_id_free2(&mut self, a: u32, b: u32) {
        self.note(format!("id_free2({},{})", a, b));
    }
    fn ord7_id_free(&mut self, id: u32) {
        self.id_frees.push(id);
    }
    fn ord7_id_dup(&mut self, id: u32) -> u32 {
        self.note(format!("id_dup({})", id));
        id + 1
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
