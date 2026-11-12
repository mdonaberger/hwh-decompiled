// law: THE LIVE PANE OPS gates (round 152) — the ord45 DispId45
// (NU05A9 fn10 0x05a9) driven through `hwh_editor::PaneOps` (the GUI
// Script pane's scroll-until-visible law). Pins: the di == 3
// TRIPLE-query in the pinned order [3, 0xf, 0x10] (0x05ff/0x0621/
// 0x0643) vs the single query for other di, the max ladder's signed
// arms (all zero → −1; q1 > q2 → q1; q2 > q3 → q2; TIES FALL TO q3 —
// NOT a true max), the bx = di − 2 WORD-wrap + the bx > 0x11 UNSIGNED
// Assert29(0x2c3a) arm, the five rendered heads routing the
// Ord24Get(+8, si) item INSIDE the case (bx 0 → 0x0942, 1 → 0x09b8,
// 2 → ord35 0x1536, 3 → 0x0b78, 4 → 0x091f), the [bp-6] result cell
// (`r`), and the Make-Visible law (id 3 = the TOP-align delta idx −
// top; q1 − q2 = fit − 1 makes the top-align arm the standing law —
// the row lands at the window top).

use hwh_editor::PaneOps;

#[test]
fn di3_is_the_triple_query_in_pinned_order() {
    // 0x05ff/0x0621/0x0643: ids 3, 0xf, 0x10 — the order is the law,
    // gated by the host's call census (the queue drains by id).
    let mut ops = PaneOps::default();
    ops.set_rows(20);
    ops.set_queue(vec![(0x10, 16), (0xf, 6), (3, 10)]); // shuffled load
    ops.op(3, 10, 0, 0); // the engine answers by id; the ORDER is the law
    assert_eq!(ops.qlog(), &[3, 0xf, 0x10], "the triple-query order");
    assert_eq!(ops.r(), 10, "q1 = 10 > q2 = 6 → r = q1");
}

#[test]
fn ladder_arms_are_the_signed_pin() {
    let mut ops = PaneOps::default();
    ops.set_rows(9);
    // all zero → −1 (the no-op arm):
    ops.set_queue(vec![(3, 0), (0xf, 0), (0x10, 0)]);
    ops.op(3, 4, 0, 0);
    assert_eq!(ops.r(), -1, "r1|r2|r3 all zero → −1");
    // q1 > q2 → q1:
    ops.set_queue(vec![(3, 5), (0xf, 2), (0x10, 3)]);
    ops.op(3, 4, 0, 0);
    assert_eq!(ops.r(), 5);
    // q2 > q3 (and q1 ≤ q2) → q2:
    ops.set_queue(vec![(3, 2), (0xf, 7), (0x10, 4)]);
    ops.op(3, 4, 0, 0);
    assert_eq!(ops.r(), 7);
    // ties fall to q3 (NOT a true max):
    ops.set_queue(vec![(3, 2), (0xf, 2), (0x10, 9)]);
    ops.op(3, 4, 0, 0);
    assert_eq!(ops.r(), 9, "q1 == q2 == q3 → the q3 cell wins");
    // single query for di != 3:
    ops.set_queue(vec![(5, 42)]);
    ops.op(5, 1, 0, 0);
    assert_eq!(ops.qlog(), &[5], "ONE query");
    assert_eq!(ops.r(), 42);
}

#[test]
fn heads_route_the_per_case_item() {
    // bx = di − 2: the five rendered heads fetch item = Ord24Get(+8, si)
    // INSIDE the case (0x070b/0x0736/0x0762/0x0797/0x07c1).
    let mut ops = PaneOps::default();
    ops.set_rows(12);
    for (di, off) in [(2u16, 0x0942u16), (3, 0x09b8), (5, 0x0b78), (6, 0x091f)] {
        ops.clear_log();
        ops.set_queue(vec![(di, 1), (0xf, 0), (0x10, 0)]);
        ops.op(di, 7, 0, 0);
        assert_eq!(ops.routed(), &[(off, 7)], "di {di} rides {off:#x}");
    }
    // bx 2 = the ord35 pair relay (0x0762 → 0x1536):
    ops.clear_log();
    ops.set_queue(vec![(4, 1), (0xf, 0), (0x10, 0)]);
    ops.op(4, 7, 0, 0);
    assert_eq!(ops.routed(), &[(0x1536, 7)], "the 0x1536 relay, item inside");
}

#[test]
fn bx_range_rides_the_word_wrap_and_the_unsigned_ja() {
    // bx = di − 2 (WORD): di 1 → bx 0xffff > 0x11 → Assert29, return;
    // di 0x14 → bx 0x12 → assert; di 0x13 → bx 0x11 → NO assert (the
    // 18-case table's shared default arm).
    let mut ops = PaneOps::default();
    ops.set_rows(4);
    ops.set_queue(vec![(1, 0), (0xf, 0), (0x10, 0)]);
    ops.op(1, 0, 0, 0);
    assert_eq!(ops.asserts(), 1, "di 1 wraps past the table");
    assert!(ops.routed().is_empty(), "the assert arm returns");
    ops.clear_log();
    ops.op(0x14, 0, 0, 0);
    assert_eq!(ops.asserts(), 2, "di 0x14 = bx 0x12 > 0x11");
    ops.clear_log();
    ops.op(0x13, 2, 0, 0);
    assert_eq!(ops.asserts(), 2, "di 0x13 = bx 0x11 is IN range");
    assert!(ops.routed().is_empty(), "the default arm routes no head");
}

#[test]
fn make_visible_is_the_top_align_law() {
    // The GUI lane: q1 = idx − top (id 3), q2 = idx + 1 − fit − top
    // (0xf), q3 = the sum; q1 > q2 is always true (q1 − q2 = fit − 1)
    // → the standing law = THE TOP-ALIGN: r = idx − top, top' = idx.
    let mut ops = PaneOps::default();
    ops.set_rows(20);
    // row below the window:
    assert_eq!(ops.make_visible(10, 0, 5), Some(10), "delta = idx − top");
    assert_eq!(ops.qlog(), &[3, 0xf, 0x10], "the triple-query order");
    // row above the window:
    assert_eq!(ops.make_visible(1, 6, 5), Some(-5), "upward delta");
    // row at the top (fit > 1): delta 0 = the no-scroll law:
    assert_eq!(ops.make_visible(6, 6, 5), Some(0));
    // the all-zero −1 arm (fit == 1, row at top):
    assert_eq!(ops.make_visible(6, 6, 1), None, "all-zero → −1");
    // the routed head (bx 1 → 0x09b8) rode every op with the row's item:
    assert_eq!(ops.routed(), &[(0x09b8, 6)], "the last op's head, item = si");
}

#[test]
fn gui_lane_scrolls_the_selection_to_the_top() {
    // The composed lane: top' = top + r (the delta law) — the GUI clamp
    // rides the op, then the fn44 ClipGet (top_for) stamps the view.
    let mut ops = PaneOps::default();
    ops.set_rows(40);
    let (idx, top, fit) = (23usize, 4usize, 8usize);
    let r = ops.make_visible(idx, top, fit).unwrap();
    assert_eq!(top as i32 + r, idx as i32, "the row lands at the pane top");
    // no-op: already at the top:
    ops.clear_log();
    let r = ops.make_visible(idx, idx, fit).unwrap();
    assert_eq!(r, 0, "no scroll");
    assert_eq!(ops.qlog(), &[3, 0xf, 0x10]);
}

#[test]
fn relight_is_the_five_slot_copy_law_with_the_pair() {
    // Relink45 (fn11 0x080f): pair = Find42(0), then per item the FIVE
    // slots (0x1536/15c4/1646/16c8/174a) with the pair carried, item =
    // Ord24Get(+8, si) — the GUI pane redraw law.
    let mut ops = PaneOps::default();
    ops.set_rows(3);
    ops.set_selection(Some(2));
    ops.relight();
    let relit = ops.relit();
    assert_eq!(relit.len(), 5 * 3, "five slots per row");
    for (row, group) in relit.chunks(5).enumerate() {
        let slots = [0x1536u16, 0x15c4, 0x1646, 0x16c8, 0x174a];
        for (j, s) in slots.iter().enumerate() {
            assert_eq!(group[j], (*s, row as u32, 2), "row {row} slot {s:#x}");
        }
    }
    // no selection → the pair LONG is the −1 sentinel:
    ops.set_selection(None);
    ops.relight();
    assert_eq!(ops.relit()[0].2, u32::MAX, "the (dx:ax) pair = −1");
    // the census rides the LAST relight:
    ops.set_rows(1);
    ops.relight();
    assert_eq!(ops.relit().len(), 5);
}

#[test]
fn geometry_cells_ride_the_ord42_engine() {
    // Extents = (first visible, count) — the viewport; Sync counts the
    // resync cell; the reload tail (+0x30 → +0x28) rides relink.
    let mut ops = PaneOps::default();
    ops.set_rows(10);
    ops.set_geometry(4, 6);
    assert_eq!(ops.geometry(), (4, 6));
    assert_eq!(ops.selection(), -1, "no selection = the −1 pair");
    ops.set_selection(Some(7));
    ops.relight();
    assert_eq!(ops.selection(), 7);
    // the relink's tail: the reload law fires with a live +0x30 (the
    // picker lane gates the value; here: the tail runs and stays).
    ops.relight();
    assert_eq!(ops.relit().len(), 50, "ten rows, five slots");
}

#[test]
fn scene_edit_relights_the_new_rows() {
    // Round 155: the scene well's restage rewrite EDITS pane content —
    // the frame relinks after the edit: set_rows takes the new count,
    // the geometry stamp (the viewport the edit scroll chose) sticks,
    // and the five-slot law re-lights EVERY new row with the live
    // selection pair.
    let mut ops = PaneOps::default();
    ops.set_rows(6);
    ops.set_selection(Some(2));
    ops.set_geometry(1, 4);
    ops.relight();
    assert_eq!(ops.relit().len(), 30, "six rows light first");
    ops.set_rows(8); // the rewrite grew the script
    ops.relight();
    assert_eq!(ops.relit().len(), 40, "the new row count re-lights");
    assert_eq!(ops.geometry(), (1, 4), "the edit's viewport stands");
    let pair = ops.selection() as u32;
    assert!(ops.relit().iter().all(|(_, _, p)| *p == pair), "pair carried");
}

#[test]
fn cell_click_arms_and_applies_the_pair() {
    // PairSet45 (NT025C fn5 0x0324): the slot takes the pair ONLY
    // when d0 differs and it is unarmed — Gate45 rides the arm.
    // PairApply45 (fn7 0x03d1): chg gates, Ord24Get fetches the
    // clicked row's item, Sync45 keys it, the slot disarms.
    let mut ops = PaneOps::default();
    ops.set_rows(5);
    assert!(ops.cell_click(2, 0, -2), "the first click arms");
    assert_eq!(ops.slot_flags(), (1, 1), "chg + armed set");
    assert_eq!(ops.armed_pair(), (2, 0), "pair = (row id, slot idx)");
    assert_eq!(ops.gate(), -2, "Gate45(−2) rides the arm");
    assert!(!ops.cell_click(4, 1, -2), "the armed slot blocks");
    assert_eq!(ops.armed_pair(), (2, 0), "the blocked arm leaves the slot");
    assert_eq!(ops.pair_confirm(0, 2), Some(2), "the apply fetches the row");
    assert_eq!(ops.slot_flags(), (0, 0), "the slot disarms");
    assert_eq!(ops.pair_confirm(0, 2), None, "nothing armed, nothing applied");
    // re-arm on the same id now the slot is free (PairClear45 first):
    ops.disarm();
    assert_eq!(ops.armed_pair(), (0, 0), "the clear zeroes the pair");
    assert_eq!(ops.pair_confirm(1, 0), Some(0), "the cleared pair applies (d0 == 0 arm)");
    assert!(ops.cell_click(3, 0, 5), "re-arm takes the freed slot");
    assert_eq!(ops.armed_pair(), (3, 0));
}

#[test]
fn forwarder_relay_forwards_the_exact_words() {
    // NU05A9 fn13 0x0982 / fn14 0x09a8 / fn16 0x09f7 (38 B, 3 words,
    // add sp,6) and fn18 0x0a40 (35 B, 2 words): each leaf is a pure
    // forwarder — the census must show ONE call onto the pinned ord12
    // target with the words UNTOUCHED, in the caller's order.
    let mut ops = PaneOps::default();
    ops.fwd94(1, 2, 3);
    ops.fwd_ad1(4, 5, 6);
    ops.fwd_217(7, 8, 9);
    ops.fwd_b78(10, 11);
    assert_eq!(
        ops.fwd_calls(),
        &[
            (0x0a2e, vec![1, 2, 3]),
            (0x0ad1, vec![4, 5, 6]),
            (0x1217, vec![7, 8, 9]),
            (0x0b78, vec![10, 11]),
        ],
        "the relay forwards target + words verbatim, in order"
    );
}

#[test]
fn forwarder_census_rides_the_per_op_log_clear() {
    // The GUI runs one lane event per op: clear_log drops the relay
    // census with the qlog/routed/queue (the one-event law).
    let mut ops = PaneOps::default();
    ops.fwd_b78(1, 2);
    ops.clear_log();
    assert!(ops.fwd_calls().is_empty(), "the relay census clears per op");
    ops.fwd94(9, 9, 9);
    assert_eq!(ops.fwd_calls().len(), 1, "and refills from empty");
}
