//! Pending state ops (SLICE 33e) — shared state-op vocabulary.
//!
//! Wave 33l (M2): moved verbatim from `hwh-host/src/player.rs` — pure code
//! motion, same types, same tables, same behavior. hwh-logic is the shared
//! home so the dispatcher seam (`dispatcher::ParaHooks::arm_state_op`) and
//! the player (`player::Player::pending_state_ops`) both own these types;
//! player.rs imports them back via `use hwh_logic::state_ops::…`.

/// Which pending state op a scheduled job carries (SLICE 33e). op-2's
/// payload is BOTH the mood value and a 1-BASED pose-list index; op-4's
/// ("Facing" in the parser — a legacy misnomer) payload is a 1-based
/// pose-list index only. The index addresses the roster's ACTN list
/// (`pose_list[p]` = ACTN id `roster*100 + p`; hwh-assets::actn).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum StateOpKind {
    Mood,
    Facing,
}

/// A scheduled state op awaiting its caption-page boundary (33e). The
/// engine arms the op into a per-kind slot of the actor's state
/// record — one record per thing in the scene+0x18 container
/// (GetAt(scene+0x18, sel, thing_idx); record layout: +0 armed kind,
/// +4 armed token, +8 finish-pending byte, +9 fresh-this-tick byte),
/// not directly into scene fields. Kind→record offset: 2→+0x18,
/// 4→+0x04, 0x13→+0x0e, {3,0xf,0x10}→+0x22, 0xe→+0x2c (arm chain
/// FUN_1158_02ea :28231-28385 via 1160:0324). The same tick's drain
/// pass (:28502-28687) cancels stale slots via 1160:0389 (kind/token
/// zeroed when not re-armed this tick) and fires live slots through
/// 1160:03d1 → FUN_1158_10a0, clearing the flag bytes — firing once.
#[derive(Clone, Copy, Debug)]
pub struct PendingStateOp {
    /// Absolute golden tick of the boundary that fires this op.
    pub fire_tick: u64,
    pub kind: StateOpKind,
    pub char_id: i32,
    pub payload: i32,
}

/// SLICE 33e POSE-LIST MAPS — the MEASURED per-roster payload→art-family
/// table (TICKET-33e-RE + the /tmp/s38_art_timeline.json instrument).
/// op-2/op-4 payloads are 1-BASED PER-CHARACTER POSE-LIST INDICES, not
/// family numbers — the same payload maps differently per roster.
///
/// SLICE 33p: the list ORDER is serialized — ACTN resources
/// (`pose_list[p]` = ACTN id `roster*100 + p`, decoded by
/// hwh-assets::actn). Verified identities: (15,2)→1502 "laugh",
/// (15,3)→1503 "get angry", (16,1)→1601 "open a book", (16,4)→1604
/// "growl", (20,2)→2002 "cry". The art-FAMILY column, though, has no
/// serialized source anywhere (absent from ACTN/EXPR/POSE/mood/ACTR;
/// consumers ×100 at decomp:12660/12715/12949; built by the
/// undecompiled Borland streamable loader — seg-1088 vtable vfuncs),
/// so the six measured pairs below remain the family source.
pub fn pose_list_family(roster: u32, payload: i32) -> Option<i32> {
    match (roster, payload) {
        (20, 2) => Some(3), // Stella `<< 4 10 2 >>` @1637 → 20352+20354 @~1671
        (15, 3) => Some(3), // Susan `<< 2 5 3 >>` @1143 → 15352 @~1176
        (15, 2) => Some(1), // Susan `<< 4 5 2 >>` @1206 → revert 15152 @~1376
        (16, 1) => Some(2), // Gary  `<< 4 6 1 >>` @988  → 16252 @~1000
        (16, 4) => Some(3), // Gary  `<< 2 6 4 >>` @1049 → pointing 16352 @~1072
        (13, 1) => Some(2), // Matt  `<< 4 3 1 >>` → 13252 turn-away during
                            // his face-1 span (VM: school windows 3660-4830
                            // fit M.52 ≈ 0.80-0.81, M.02 ≈ 0.30 —
                            // tools/l2_cel_timeline.py cel truth)
        _ => None,          // unobserved (e.g. Susan `<< 4 5 0 >>` neutral
                            // entry fires art-invisible at her para clear)
    }
}
