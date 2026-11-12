//! THE LIVE SAVE TABLE (round 147): the editor's production `SaveSys`
//! host over the ported ord-32 farm — fn13 HN08B6's flush-slot arms,
//! the +0x14 dirty law (fn22 store / fn08 clear / fn09 any), the
//! five-well cell spread (`di = slot mod 5`, the OrdPut5 append law),
//! and the doc lane: import stages CLEAN, cast edits mark dirty, the
//! Save path's flush streams di-then-si with the ds:0x221d tail LAST.

mod common;

use common::repo_root;
use hwh_editor::{FlushArm, PlayDoc, SaveTable};

fn parse(path: &std::path::Path) -> hwh_hhi::Play {
    let bytes = std::fs::read(path).expect("read play");
    hwh_hhi::Play::parse(&bytes).expect("parse play")
}

/// The flush law over a staged table: hits in di-then-si order, the
/// tail LAST, and FLUSH DOES NOT CLEAR (the HN08B6 law) — the clear is
/// fn08, a separate stream.
#[test]
fn the_flush_streams_dirty_cells_in_di_si_order() {
    let mut t = SaveTable::new();
    t.stage(0);
    t.stage(1);
    t.stage(7); // cell 2 (7 mod 5)
    assert!(!t.any_dirty(), "staged members start CLEAN (fn09)");
    t.set_dirty(7);
    t.set_dirty(1);
    assert!(t.any_dirty(), "the +0x14 byte rides (fn09 early exit)");
    let arms = t.flush();
    assert_eq!(
        arms,
        vec![
            FlushArm::Hit { si: 0, di: 1 },
            FlushArm::Hit { si: 0, di: 2 },
            FlushArm::End,
        ],
        "0x0940 hits in di order, the 0x0967 tail LAST"
    );
    assert_eq!(t.dirty_slots(), vec![1, 7], "the walk resolves key12");
    assert_eq!(t.flush(), arms, "flush leaves the dirty bytes set");
    t.clear_dirty();
    assert!(!t.any_dirty(), "fn08 cleared every payload");
    assert_eq!(t.flush(), vec![FlushArm::End], "the clear leaves the tail alone");
}

/// THE FIVE-WELL SPREAD: slots 0..4 ride cells 0..4; slot 5 WRAPS to
/// cell 0 (the OrdPut5 append puts it at si 1).
#[test]
fn the_sixth_slot_wraps_to_the_first_well() {
    let mut t = SaveTable::new();
    for s in 0..6 {
        t.stage(s);
        t.set_dirty(s);
    }
    let arms = t.flush();
    assert_eq!(
        arms,
        vec![
            FlushArm::Hit { si: 0, di: 0 },
            FlushArm::Hit { si: 1, di: 0 },
            FlushArm::Hit { si: 0, di: 1 },
            FlushArm::Hit { si: 0, di: 2 },
            FlushArm::Hit { si: 0, di: 3 },
            FlushArm::Hit { si: 0, di: 4 },
            FlushArm::End,
        ],
        "slot 5 rides cell 0 at si 1 (the count law)"
    );
    assert_eq!(t.dirty_slots(), vec![0, 5, 1, 2, 3, 4]);
}

/// THE DOC LANE: the import stages the cast CLEAN (demo's tail restage
/// = slot 6); the move/stance edits mark the slot's payload (the fn22
/// +0x14 store); the cast-popup `stage_cast_slot` rides DIRTY; the
/// Save-path flush streams the touched wells (6 → cell 1, 9 → cell 4)
/// with the ds:0x221d tail LAST.
#[test]
fn the_doc_lane_marks_cast_edits_dirty() {
    let play = parse(&repo_root().join("demo.hhi"));
    let mut doc = PlayDoc::from_play(&play);
    assert_eq!(doc.cast.len(), 1, "demo's tail restage stages slot 6");
    assert!(!doc.save.any_dirty(), "the import is the disk state = CLEAN");
    doc.move_member(6, 100, 100).expect("demo stages slot 6");
    assert!(doc.save.is_dirty(6), "the POSITION lane marks +0x14");
    doc.set_member_stance(6, 1, 1, 1).expect("demo stages slot 6");
    doc.stage_cast_slot(9); // the cast-popup lane: new = dirty
    assert!(doc.save.is_dirty(9), "the popup lane stages DIRTY");
    assert_eq!(
        doc.dirty_cast_slots(),
        vec![6, 9],
        "the walk streams the touched wells in cell order"
    );
    let arms = doc.flush_save_table();
    assert_eq!(
        arms,
        vec![
            FlushArm::Hit { si: 0, di: 1 },
            FlushArm::Hit { si: 0, di: 4 },
            FlushArm::End,
        ],
        "the save path rides fn13 verbatim: 0x0940 ×2, 0x0967 LAST"
    );
}
