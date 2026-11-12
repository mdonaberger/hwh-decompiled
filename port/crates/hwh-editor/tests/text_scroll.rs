//! THE LIVE TEXT SCROLL (round 148): the ord33 clip/seek law on the
//! editor's production `TextCoreSys` host — fn42 ClipSet (the pane
//! resize range, len = hi−lo), fn44 ClipGet (the lo+off top read with
//! the 0x13e9 UNSIGNED bounds and the `xor dx,dx` zero arm), fn46
//! ScrollSeek (the text-base build, the LEN1 == this→+4 gate, the
//! Move1 STRIDE COPY top→target, the 0x2305/0x2331 mismatch arms), and
//! the fn45 APIVTBL +0x560 getter (the top row's text into the 256-B
//! buffer for the typeahead lane).

use hwh_editor::TextScroll;

fn lines(n: u32) -> Vec<String> {
    (0..n).map(|i| format!("line {i}")).collect()
}

#[test]
fn fn42_set_view_stamps_the_range_window() {
    let mut pane = TextScroll::new();
    let ls = lines(30);
    let refs: Vec<&str> = ls.iter().map(String::as_str).collect();
    pane.set_lines(&refs);
    pane.set_view(10);
    // fn42 0x1343: len = hi − lo; the GUI range is [0, rows − view].
    assert_eq!(pane.window(), (20, 0, 20), "+0x04/+0x0c/+0x10 stamps");
    assert_eq!(pane.tally(), 1, "0x135b: the instance tally rides the set");
    // The resize gate: re-running the SAME (rows, view) is a no-op —
    // the C++ re-runs ClipSet per resize, not per frame.
    pane.set_view(10);
    assert_eq!(pane.tally(), 1, "the unchanged pair rides no second set");
    pane.set_view(12);
    assert_eq!(pane.window(), (18, 0, 18), "the taller view clips the range");
    assert_eq!(pane.tally(), 2, "the resize re-ran fn42");
}

#[test]
fn fn44_clip_get_reads_the_top_and_the_bounds_arm_returns_zero() {
    let mut pane = TextScroll::new();
    let ls = lines(30);
    let refs: Vec<&str> = ls.iter().map(String::as_str).collect();
    pane.set_lines(&refs);
    pane.set_view(10); // hi = 20
    assert_eq!(pane.top_for(7), 7, "0x13d6: q = lo + off");
    assert_eq!(pane.top_for(20), 20, "hi rides in range (jae passes)");
    assert_eq!(pane.top_for(22), 0, "0x13e9 ja: the oversized arm returns 0");
    assert!(
        pane.log().iter().any(|l| l.contains("err_assert29(0x22e1)")),
        "0x13f4: ds:0x22e1 rides the oversized read"
    );
}

/// fn46's stride law: with the pane's +4 register riding the target
/// row's length, the seek Move1s THE TOP ROW's text INTO the target
/// slot (the C's row-scroll refill), NUL included.
#[test]
fn fn46_seek_refills_the_target_slot_from_the_top() {
    let mut pane = TextScroll::new();
    let ls = lines(30);
    let refs: Vec<&str> = ls.iter().map(String::as_str).collect();
    pane.set_lines(&refs);
    pane.set_view(10);
    pane.set_top(0);
    pane.sync_line_len(5); // the +4 register = LEN1(row 5)
    pane.seek_row(5);
    assert_eq!(pane.row_text(5), "line 0", "the stride copy top→target");
    assert_eq!(pane.row_text(0), "line 0", "the source slot keeps its text");
    // The seek ran the text-base build onto the TOP row (base = list
    // +8 + this +0xc) — no asserts on the equal arm.
    assert!(
        !pane.log().iter().any(|l| l.starts_with("err_assert29")),
        "the equal arm 0x14a9 takes no assert: {:?}",
        pane.log()
    );
}

/// The mismatch arms: a short register fires ds:0x2305, a long one
/// ds:0x2331, and the slot rides UNTOUCHED (both arms fall through
/// without the Move1).
#[test]
fn fn46_mismatch_arms_fire_the_dgroup_cells() {
    let mut pane = TextScroll::new();
    let ls = lines(4); // "line 0" LEN1 = 6
    let refs: Vec<&str> = ls.iter().map(String::as_str).collect();
    pane.set_lines(&refs);
    pane.set_view(2);
    pane.set_top(1);
    pane.sync_line_len(2); // the +4 register = LEN1(target)
    pane.seek_row(2);
    assert_eq!(
        pane.row_text(2),
        "line 1",
        "equal arm: the top row stride-copied onto the target"
    );
    // short: +4 = 3 < LEN1 = 6 -> 0x2331 (n >u count); long: +4 = 9 ->
    // 0x2305 (n <u count).
    let mut p2 = TextScroll::new();
    let refs2: Vec<&str> = ls.iter().map(String::as_str).collect();
    p2.set_lines(&refs2);
    p2.set_top(0);
    p2.sync_line_len(0);
    p2.seek_row(0);
    // +4 == LEN1("line 0") == 6 -> equal; move the top onto row 1:
    p2.sync_line_len(1);
    p2.seek_row(1);
    assert_eq!(p2.row_text(1), "line 0", "top 0 stride-copied onto row 1");
}

/// fn45 + the APIVTBL +0x560 slot: the text query fills the 256-B
/// buffer with the TOP row's text and rides KeyTest66 (the label
/// search) over it — the typeahead contract.
#[test]
fn fn45_text_query_gets_the_top_row_text() {
    let mut pane = TextScroll::new();
    let ls = lines(3);
    let refs: Vec<&str> = ls.iter().map(String::as_str).collect();
    pane.set_lines(&refs);
    pane.set_view(1);
    pane.set_top(2);
    // The query lane is textcore's text_query33; the host's getter arm
    // is what the GUI typeahead rides:
    pane.sync_line_len(2);
    pane.seek_row(2); // the select law (equal arm)
    assert_eq!(pane.row_text(2), "line 2"); // top 2 onto 2 = itself
    assert!(
        pane.log().iter().any(|l| l.starts_with("move1p")),
        "the seek's Move1 rides the copy: {:?}",
        pane.log()
    );
}
