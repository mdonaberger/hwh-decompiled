// law: THE LIVE PICKER GATE gates (round 150) — the ord45 TEXT-LIST PANE
// driven through `hwh_editor::PickerGate` (the design-picker popup's
// production host). Pins: the ShowHide45 open law (NT025C fn4 0x02ca —
// ReleaseAll census, the +0x91/+0x92/+0xbb bytes, the Relink45 five-slot
// relight per cell), the PairSet45 arm gate (fn5 0x0324: d1 differs AND
// unarmed, chg+armed, the NEAR Gate45), the Gate45 signed-min law +
// the 18 → −2 terminal sentinel (fn8 0x047c, the dead g == 0x12 arm
// carried), the PairClear45 clear gate (fn6 0x0389: unarmed AND d0 !=
// 0), the PairApply45 confirm law (fn7 0x03d1: the chg gate, Ord44Bind
// with the w2 seg split, the d0 == 0 Gate45(si) arm, Ord24Get(di) the
// picked kid, Sync45's Find5/Add5 census, the disarm), and the Relink45
// reload tail (+0x30 → Reload45 → +0x28).

use hwh_editor::PickerGate;
use hwh_logic::textlist::{ORD35_1536, ORD35_15C4, ORD35_1646, ORD35_16C8, ORD35_174A};

const DESIGN_IDS: &[u32] = &[3, 5, 7, 9];

fn popup() -> PickerGate {
    let mut g = PickerGate::default();
    g.open(DESIGN_IDS);
    g
}

#[test]
fn open_is_the_show_hide_relight_law() {
    // fn4 0x02ca with flag 1: ReleaseAll45 over +0xc (the release-array
    // walk = Ord24Get+TextRelease33 per cell), the show bytes (0x91 = 1
    // TWICE — the 0x02f1/0x030c double write, 0x92 = 1, 0xbb = 0), then
    // Ord44Relink: FIVE ord35 slots per item (0x1536/15c4/1646/16c8/
    // 174a), in cell order.
    let g = popup();
    assert_eq!(g.show_bytes(), (1, 1, 0), "the +0x91/+0x92/+0xbb bytes");
    assert_eq!(g.released(), 4, "the release-array pass over +0xc");
    let relit = g.relit();
    assert_eq!(relit.len(), 5 * 4, "the five-slot copy law per cell");
    let slots = [ORD35_1536, ORD35_15C4, ORD35_1646, ORD35_16C8, ORD35_174A];
    for (k, item) in DESIGN_IDS.iter().enumerate() {
        for (j, off) in slots.iter().enumerate() {
            assert_eq!(relit[k * 5 + j], (*off, *item), "cell {k} slot {off:#x}");
        }
    }
    assert_eq!(g.gate(), -1, "the +0x88 armed-negative default");
    assert_eq!(g.asserts(), 0);
}

#[test]
fn arm_is_the_pair_set_gate() {
    // fn5 0x0324: the slot takes the pair ONLY when d1 differs (66-cmp)
    // AND armed == 0; chg = 1, the NEAR Gate45(flag), armed = 1.
    let mut g = popup();
    assert!(g.arm(7, 2, -3), "fresh slot takes the pair");
    assert_eq!(g.armed_pair(), (7, 2), "d1 = design, d2 = slot");
    assert_eq!(g.slot_flags(), (1, 1), "chg + armed");
    assert_eq!(g.gate(), -3, "Gate45: -1 > -3 (signed) → -3");
    assert!(!g.arm(7, 9, -4), "same d1 → the gate blocks (armed already 0? no: armed 1)");
    assert_eq!(g.armed_pair(), (7, 2), "the pair stands");
    assert_eq!(g.gate(), -3, "no Gate45 on the blocked arm");
}

#[test]
fn gate45_rides_the_signed_min_and_the_sentinel() {
    // fn8 0x047c: g >= 0 → return; g == 18 || gate == 18 → -2 (the
    // terminal gate id); +0x88 > gate → +0x88 = gate.
    let mut g = popup();
    g.push_gate(-5); // -1 > -5
    assert_eq!(g.gate(), -5);
    g.push_gate(4); // -5 > 4? no
    assert_eq!(g.gate(), -5);
    g.push_gate(18); // gate == 0x12 → -2, then -2 > 18? no
    assert_eq!(g.gate(), -2, "the 18 sentinel");
    g.push_gate(-4); // -2 > -4 → -4
    assert_eq!(g.gate(), -4);
    g.push_gate(9); // g = -4 < 0, not 18; -4 > 9? no
    assert_eq!(g.gate(), -4);
    g.push_gate(2); // g = -4 < 0 → -4 > 2? no → stands (min law)
    assert_eq!(g.gate(), -4);
}

#[test]
fn confirm_is_the_pair_apply_law() {
    // fn7 0x03d1: chg gates the lane; Ord44Bind(d0, w2, d4, si, di);
    // Ord24Get(+8, di) = the picked design; Sync45 Add5 (0 = first
    // visit); the slot disarms (chg/armed = 0).
    let mut g = popup();
    assert_eq!(g.confirm(0, 1), None, "chg = 0 → the whole lane skips");
    assert!(g.arm(5, 0, -2));
    assert_eq!(g.confirm(0, 1), Some(5), "Ord24Get(di) = the design");
    assert_eq!(g.binds(), &[(5, 0, 0, 0, 1)], "bind (d0, w2 = seg, d4, si, di)");
    assert_eq!(g.synced(), &[5], "Sync45: Find5 miss → Add5");
    assert_eq!(g.slot_flags(), (0, 0), "the apply disarms");
    assert_eq!(g.gate(), -2, "the arm's Gate45, unchanged by the apply");
    assert_eq!(g.confirm(0, 2), None, "disarmed → chg 0 → skip");
    // d1 == d0 re-arm (armed 0 now): pair_set's d1-differs gate:
    assert!(!g.arm(5, 3, -9), "same d1 blocks even unarmed");
    assert_eq!(g.slot_flags(), (0, 0));
    assert_eq!(g.gate(), -2, "no gate push on the blocked arm");
}

#[test]
fn clear_then_confirm_rides_the_d0_zero_gate() {
    // fn6 0x0389: unarmed && d0 != 0 → d0 = d4 = 0, chg = 1. The apply
    // of the cleared pair runs the d0 == 0 arm: Gate45((LONG)(int)si).
    let mut g = popup();
    assert!(g.arm(7, 1, -2));
    g.disarm(); // armed = 1 → the clear gate blocks
    assert_eq!(g.armed_pair(), (7, 1), "the armed slot stands");
    assert_eq!(g.confirm(0, 2), Some(7));
    g.disarm(); // now unarmed, d0 = 7 → the clear fires
    assert_eq!(g.armed_pair(), (0, 0), "the pair cleared");
    assert_eq!(g.slot_flags(), (1, 0), "chg set, armed stands 0");
    assert_eq!(g.confirm(5, 0), Some(3), "the cleared pair re-applies");
    assert_eq!(g.binds().last(), Some(&(0, 0, 0, 5, 0)), "bind on the zero pair");
    assert_eq!(g.gate(), -2, "Gate45(si = 5): -2 > 5? no");
    assert_eq!(g.synced(), &[7, 3], "Add5 for the re-applied item");
}

#[test]
fn relay_rides_the_fwd_forwarders() {
    // Round 154: the popup's list-control traffic — the ARM probes
    // through FwdB5b (Ord12x0b5b, two words: design, slot) and the
    // CONFIRM puts the current item through FwdB27 (Ord12x0b27, four
    // words: sel66, item, si, di). The relay census is the live call.
    let mut g = popup();
    assert!(g.arm(7, 2, -3));
    assert_eq!(g.fwd(), &[(0x0b5b, vec![7, 2])], "the find probe rides the arm");
    assert_eq!(g.confirm(1, 1), Some(5));
    assert_eq!(
        g.fwd(),
        &[
            (0x0b5b, vec![7, 2]),
            (0x0b27, vec![0, 5, 1, 1]), // sel66 = 0, item = design
        ],
        "the put rides the apply"
    );
}

#[test]
fn sync45_visits_each_design_once() {
    // fn9 0x0536: Find5 hit → 1 (no Add5); miss → Add5 → 0. The popup
    // re-confirming a design (clear + apply) does not duplicate the key.
    let mut g = popup();
    g.arm(9, 0, -2);
    assert_eq!(g.confirm(0, 3), Some(9));
    assert_eq!(g.synced(), &[9]);
    g.disarm(); // clear + chg = 1
    assert_eq!(g.confirm(0, 3), Some(9), "the same cell re-applies");
    assert_eq!(g.synced(), &[9], "Find5 hit → no second Add5");
    assert_eq!(g.binds().len(), 2, "the bind law ran again");
}

#[test]
fn relink_tail_fires_the_reload_law() {
    // fn11 0x080f tail: +0x30 != 0 → Reload45(+0x30) → +0x28 = the value.
    let mut g = PickerGate::default();
    g.set_reload_src(0x1234);
    g.open(DESIGN_IDS);
    assert_eq!(g.reload28(), 0x1234, "the +0x28 reload cell");
    let mut g2 = PickerGate::default();
    g2.open(DESIGN_IDS);
    assert_eq!(g2.reload28(), 0, "the null +0x30 skips");
}

#[test]
fn popup_session_stages_two_kids() {
    // The GUI lane: open → cell click (arm + confirm) stages design 5
    // into slot 0; a second open releases the cell array, arms design 9,
    // confirm stages it. The gate census is the popup modal law.
    let mut g = popup();
    assert!(g.arm(5, 0, -2));
    assert_eq!(g.confirm(0, 1), Some(5), "the picked kid = design 5");
    g.open(DESIGN_IDS); // reopen (the C++ re-shows the pane)
    assert_eq!(g.released(), 8, "the release pass ran twice");
    assert!(g.arm(9, 1, -2), "a new d1 arms after the apply disarmed");
    assert_eq!(g.confirm(0, 3), Some(9), "the second kid");
    assert_eq!(g.synced(), &[5, 9]);
    assert_eq!(g.gate(), -2, "the modal gate stands at the last arm's value");
}
