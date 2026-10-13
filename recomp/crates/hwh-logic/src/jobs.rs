//! Executor job model — the kind→body jump table and its 1058 wrappers.
//!
//! Model only, unwired: nothing in hwh-host/hwh-app references this module.
//! The playback executor lives in seg 1198 (the TokenList envelope segment):
//! each drained job's kind byte selects a body through a jump table whose
//! raw bytes are `iso_extract/MAIN16.DLL` file 0x81cbc (seg1198 image offset
//! 0x18bc, dump `/tmp/hh/w016/seg1198_18a0_1900_hex.txt` — verified
//! verbatim): kind dword → near offset, nine pairs (seg 1110): 2→176c,
//! 3→1806, 4→17b9, 7→1742, 0xe→1854, 0xf→1806, 0x10→1806, 0x12→1734,
//! 0x13→1869. The dispatcher far-calls seg
//! 1110 at those offsets (`1110:1536/15c4/16c8` are disassembled as
//! coherent bodies in `/tmp/hh/w016/r1110_1500_1720.txt`; the 1720–18a0
//! span is not covered by any dump and its interiors — 1734 gate body,
//! 1742, 176c, 1806, 1854, 1869 — are contract-frozen, see
//! `tickets/016-movement-actor-state.md` §33j RE log).
//!
//! Each body is a pure lookup → wrapper dispatch: resolve
//! `thing+0x54` through `1088:00dd`, `GetAt` through `10b8:0ec1`, then
//! invoke exactly one 1058 wrapper per outcome. The wrappers' entire
//! observable behaviour is field writes on the thing, modeled here as
//! [`JobEffect`] data (offsets from the verified dumps in
//! `/tmp/hh/w016/m1058_*.txt` and `/tmp/hh/w016/r1058_0500_1d00.txt`).
//!
//! Drain-side call shape (decomp/main16_raw.c, FUN_1158_02ea): the
//! tick-start flush :28099-28114 dispatches the pending head's
//! vtable[1] once when FUN_1138_0bf1(scene) reports scene+0x72 != 0
//! (:22050). The end-of-tick executor loop :28725-28795 is a
//! fixed-point on the same poll — while pending: peek the head via
//! FUN_10b8_0ec1(scene+0x6e, sel) (4-arg form), call head vtable[1]
//! (the kind jump-table dispatcher; 1198:0833 STOP-class /
//! 11a0:0349 START-class per the wave-3 vtable readout), pop via
//! FUN_1020_0aa1, and when a job is popped account it through
//! FUN_11b0_030b into the global ds:0x10 counter and finalize with
//! popped vtable[0] (the 1198:1662 destructor family, arg 3 = free).
//! Ops posted by a dispatched body are thus drained in the same
//! tick. The armed-slot drain feeding this executor is
//! main16_raw.c:28502-28687 — per thing (GetAt(scene+8), gate
//! thing+0x17, bound scene+0x1c), 1160:0389 cancels slots not
//! re-armed this tick, then 1160:03d1 fires live slots through
//! 1158:10a0 and clears (only the flag bytes; kind/token dwords
//! persist) — the same offsets as [`JobKind::armed_slot`].

/// Invalid-point sentinel: `1058:1236` with flag 0 writes 0xfc19 (−999)
/// into `thing+0x39` and `thing+0x3b` (`m1058_1236.txt` bytes 1258–1267).
pub const INVALID_POINT: i16 = -999;

/// One job's kind byte, as drained from the armed-slot list.
///
/// Table cite: kind dwords at MAIN16 file 0x81cbc (see module docs).
/// Ledger names follow `recomp/PROGRESS.md` and
/// `tickets/016-movement-actor-state.md` (op number == kind, §33j).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum JobKind {
    /// kind 0x02 — payload→pose-kind resolver (1110:16c8).
    Pose = 2,
    /// kind 0x03 — move/point job (1110:1536 family).
    Move = 3,
    /// kind 0x04 — mood job (1110:17b9 → 0b27 body).
    Mood = 4,
    /// kind 0x07 — speech job → `1058:0b78`.
    Speak = 7,
    /// kind 0x0e — action job (1110:1536 family via 1854).
    Action = 0xe,
    /// kind 0x0f — walk job (1110:1536 family).
    Walk = 0xf,
    /// kind 0x10 — walk-to job (1110:1536 family).
    WalkTo = 0x10,
    /// kind 0x12 — narrator job (1110:1734 gate).
    Narrator = 0x12,
    /// kind 0x13 — talk job (1110:15c4).
    Talk = 0x13,
}

impl JobKind {
    /// Table lookup: the kind dwords present in the MAIN16 jump table.
    /// Any other kind byte has no table row (the dispatcher's miss path).
    pub fn from_u32(kind: u32) -> Option<JobKind> {
        match kind {
            2 => Some(JobKind::Pose),
            3 => Some(JobKind::Move),
            4 => Some(JobKind::Mood),
            7 => Some(JobKind::Speak),
            0xe => Some(JobKind::Action),
            0xf => Some(JobKind::Walk),
            0x10 => Some(JobKind::WalkTo),
            0x12 => Some(JobKind::Narrator),
            0x13 => Some(JobKind::Talk),
            _ => None,
        }
    }

    /// Armed-slot delta this kind is queued under by the `1158:02ea`
    /// tick loop (decomp/main16_raw.c:28231-28385, arm chain
    /// `1158:04c4–0655`; slot arming via `1160:0324`; drained at
    /// :28502-28687 via `1160:0389`/`1160:03d1` — asm-verified,
    /// see PROGRESS.md row FUN_1158_02ea):
    /// 4→+0x04, 0x13→+0x0e, 2→+0x18, {3,0xf,0x10}→+0x22, 0xe→+0x2c.
    /// Kinds 7 and 0x12 have no arm branch in the verified chain →
    /// `None`.
    pub fn armed_slot(self) -> Option<u16> {
        match self {
            JobKind::Mood => Some(0x04),
            JobKind::Talk => Some(0x0e),
            JobKind::Pose => Some(0x18),
            JobKind::Move | JobKind::Walk | JobKind::WalkTo => Some(0x22),
            JobKind::Action => Some(0x2c),
            JobKind::Speak | JobKind::Narrator => None,
        }
    }
}

/// The observable effect of one 1058 wrapper invocation, as data.
///
/// Every variant cites the wrapper's dump (`/tmp/hh/w016/m1058_*.txt`,
/// `/tmp/hh/w016/r1058_0500_1d00.txt`); field offsets are thing offsets
/// unless named otherwise.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum JobEffect {
    /// `1058:1236(thing, 0)` — `thing+0x3e = 0`, then the invalid
    /// sentinel `0xfc19` (−999) into `thing+0x39` and `thing+0x3b`
    /// (miss path of the 1110:1536 family, dump line 15ad).
    InvalidatePoint,
    /// `1058:1236(thing, 1)` — `thing+0x3e = 1`; the flag set that
    /// precedes [`JobEffect::SetThingPoint`] in the 1536 family hit
    /// path (dump 1575). Flag 1 writes no sentinel.
    SetPointFlag,
    /// `1058:0b27(thing, P)` — `thing+0x39 = P[0]`, `thing+0x3b = P[2]`
    /// (`r1058_0500_1d00.txt` 0b27, dump line 604).
    SetThingPoint { x: i16, y: i16 },
    /// The walk-job state build (MAIN16 1178:0624, ctor 10a8:025c):
    /// after the 1536-family opening the body arms the walk stepper —
    /// from/to resolved from the thing's position and the job payload at
    /// runtime, `speed` = thing job field +0x2b — and defers ONE
    /// interpolated step per engine tick (i = 1..=N over
    /// [`crate::walk::WalkJob::position`], 16-bit imul/idiv C-trunc),
    /// completing with api+0x2c after step N. The 1536 opening itself is
    /// unchanged — jump-table rows 0x0f/0x10 target the same 1110:1806
    /// body as Move; the build extends it — the move-op cluster chains
    /// into the thing walk (FUN_10c0_134c → vtable+0x64, PROGRESS row
    /// 52; row 64 = thing+0x34 = −2 spread flag).
    ArmWalk { speed: i16 },
    /// `1058:0942` / `1058:09b8` — ref-slot resolve:
    /// `slot_off = word[ref+ref_off]`, then
    /// `thing+0x17 != 0 ? thing[thing_off] = GetAt(slot_off, ref+list_off)
    /// : thing[thing_off] = 0`.
    /// 0942: thing_off 0x55, ref_off 0x2e, list_off 0x50
    /// (`m1058_0942.txt`); 09b8: thing_off 0x51, ref_off 0x2c,
    /// list_off 0x40 (`m1058_09b8.txt`).
    RefSlotResolve {
        thing_off: u16,
        slot_off: u16,
        ref_off: u16,
        list_off: u16,
    },
    /// `1058:091f` — `word[thing+0x37] = word[thing+0x35]`
    /// (`m1058_091f.txt` 0933–093a). Miss path of 1110:15c4 (1631).
    CopyByte35To37,
    /// `1058:1217(v)` — `word[thing+0x37] = v` (`m1058_1217.txt`
    /// 122b–122e). Hit path of 1110:15c4 with `v = elem->+4`.
    Set37 { v: i16 },
    /// `1058:0b78` — `byte[thing+0x3d] = 1` (`m1058_0b78.txt` 0b8c).
    /// Body of kind 7.
    SetBusy,
    /// 1110:1734 gate body (kind 0x12): the `cmp dword [+0x1d], 0`
    /// gate passes → `1058:0641` (push 1, scene, `[0x4f4a]`, `[0x4f48]`,
    /// far `1028:06c4`; `r1058_0500_1d00.txt` 0641) → `1160:0961`.
    /// Contract-frozen: the 1734/1742 interiors are outside every dump.
    NarratorGate,
}

/// `1058:0942` as data (the kind-2 hit wrapper, via 1110:16c8).
pub const fn resolve_slot_0942() -> JobEffect {
    JobEffect::RefSlotResolve {
        thing_off: 0x55,
        slot_off: 0x33,
        ref_off: 0x2e,
        list_off: 0x50,
    }
}

/// `1058:09b8` as data (sibling resolver; reached from the 1646 body,
/// which no jump-table row targets directly — kept for wrapper
/// completeness per the contract's 1058 inventory).
pub const fn resolve_slot_09b8() -> JobEffect {
    JobEffect::RefSlotResolve {
        thing_off: 0x51,
        slot_off: 0x31,
        ref_off: 0x2c,
        list_off: 0x40,
    }
}

/// Hit-path body of one job kind: the effects the table target's body
/// produces when its element lookup succeeds.
///
/// Cites per kind: Pose → 1110:16c8 → `1058:0942`; Move/Action → 1110:1536
/// family → `1236(thing,1)` then `0b27` (dump 1575, 15a3); Walk/WalkTo →
/// the same 1536 opening (jump-table rows 0x0f/0x10 → 1110:1806) extended
/// with the walk-state build ([`JobEffect::ArmWalk`], 1178:0624 + ctor
/// 10a8:025c); Mood → 1110:17b9 → 0b27 body (contract-frozen interior);
/// Speak → `1058:0b78`; Narrator → 1110:1734 gate body; Talk →
/// 1110:15c4 → `1217` with the fetched element's +4 word (dump 1610).
pub fn kind_body(kind: JobKind) -> Vec<JobEffect> {
    match kind {
        JobKind::Pose => vec![resolve_slot_0942()],
        JobKind::Move | JobKind::Action => {
            vec![JobEffect::SetPointFlag, JobEffect::SetThingPoint { x: 0, y: 0 }]
        }
        JobKind::Walk | JobKind::WalkTo => {
            vec![
                JobEffect::SetPointFlag,
                JobEffect::SetThingPoint { x: 0, y: 0 },
                JobEffect::ArmWalk { speed: crate::walk::WALK_SPEED },
            ]
        }
        JobKind::Mood => vec![JobEffect::SetThingPoint { x: 0, y: 0 }],
        JobKind::Speak => vec![JobEffect::SetBusy],
        JobKind::Narrator => vec![JobEffect::NarratorGate],
        JobKind::Talk => vec![JobEffect::Set37 { v: 0 }],
    }
}

/// Miss-path effects, where the miss target is verified.
///
/// `None` marks kinds whose miss target is not in evidence: Pose's
/// 16c8 miss lands at 1110:1735, past the dump's 1720 cut; Mood's
/// 17b9 and the Narrator gate are contract-frozen bodies with no miss
/// arm; Speak's 0b78 wrapper is unconditional. Verified rows: the
/// 1536 family misses to `1236(thing,0)` (dump 15ad); 15c4 (Talk)
/// misses to `091f` (dump 1631); the 1646 body (no direct table row)
/// misses to `09b8` (dump 16b3) — exposed via
/// [`resolve_slot_09b8`].
pub fn kind_miss(kind: JobKind) -> Option<Vec<JobEffect>> {
    match kind {
        JobKind::Move | JobKind::Action | JobKind::Walk | JobKind::WalkTo => {
            Some(vec![JobEffect::InvalidatePoint])
        }
        JobKind::Talk => Some(vec![JobEffect::CopyByte35To37]),
        JobKind::Pose | JobKind::Mood | JobKind::Speak | JobKind::Narrator => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const ALL_KINDS: [JobKind; 9] = [
        JobKind::Pose,
        JobKind::Move,
        JobKind::Mood,
        JobKind::Speak,
        JobKind::Action,
        JobKind::Walk,
        JobKind::WalkTo,
        JobKind::Narrator,
        JobKind::Talk,
    ];

    #[test]
    fn invalid_point_sentinel_is_fc19() {
        assert_eq!(INVALID_POINT, -999);
        assert_eq!(INVALID_POINT as u16, 0xfc19);
    }

    #[test]
    fn kind_table_roundtrip_covers_all_nine_rows() {
        let raw: [u32; 9] = [2, 3, 4, 7, 0xe, 0xf, 0x10, 0x12, 0x13];
        for kind in ALL_KINDS {
            assert_eq!(JobKind::from_u32(kind as u32), Some(kind));
        }
        for absent in [0u32, 1, 5, 6, 8, 9, 0xa, 0xb, 0xc, 0xd, 0x11, 0x14, 0xffff] {
            assert_eq!(JobKind::from_u32(absent), None, "kind {absent:#x}");
        }
    }

    #[test]
    fn kind_body_covers_every_kind() {
        for kind in ALL_KINDS {
            assert!(!kind_body(kind).is_empty(), "{kind:?} has no body");
        }
        assert_eq!(kind_body(JobKind::Pose), vec![resolve_slot_0942()]);
        assert_eq!(
            kind_body(JobKind::Move),
            vec![JobEffect::SetPointFlag, JobEffect::SetThingPoint { x: 0, y: 0 }]
        );
        let walk_body = vec![
            JobEffect::SetPointFlag,
            JobEffect::SetThingPoint { x: 0, y: 0 },
            JobEffect::ArmWalk { speed: crate::walk::WALK_SPEED },
        ];
        assert_eq!(kind_body(JobKind::Walk), walk_body);
        assert_eq!(kind_body(JobKind::WalkTo), walk_body);
        assert_eq!(kind_body(JobKind::Action), kind_body(JobKind::Move));
        assert_eq!(kind_body(JobKind::Mood), vec![JobEffect::SetThingPoint { x: 0, y: 0 }]);
        assert_eq!(kind_body(JobKind::Speak), vec![JobEffect::SetBusy]);
        assert_eq!(kind_body(JobKind::Narrator), vec![JobEffect::NarratorGate]);
        assert_eq!(kind_body(JobKind::Talk), vec![JobEffect::Set37 { v: 0 }]);
    }

    #[test]
    fn kind_miss_only_where_verified() {
        assert_eq!(kind_miss(JobKind::Move), Some(vec![JobEffect::InvalidatePoint]));
        assert_eq!(kind_miss(JobKind::Action), kind_miss(JobKind::Move));
        assert_eq!(kind_miss(JobKind::Walk), kind_miss(JobKind::Move));
        assert_eq!(kind_miss(JobKind::WalkTo), kind_miss(JobKind::Move));
        assert_eq!(kind_miss(JobKind::Talk), Some(vec![JobEffect::CopyByte35To37]));
        assert_eq!(kind_miss(JobKind::Pose), None, "16c8 miss target 1735 not dumped");
        assert_eq!(kind_miss(JobKind::Mood), None);
        assert_eq!(kind_miss(JobKind::Speak), None);
        assert_eq!(kind_miss(JobKind::Narrator), None);
    }

    #[test]
    fn ref_slot_wrapper_offsets_match_dumps() {
        assert_eq!(
            resolve_slot_0942(),
            JobEffect::RefSlotResolve {
                thing_off: 0x55,
                slot_off: 0x33,
                ref_off: 0x2e,
                list_off: 0x50
            }
        );
        assert_eq!(
            resolve_slot_09b8(),
            JobEffect::RefSlotResolve {
                thing_off: 0x51,
                slot_off: 0x31,
                ref_off: 0x2c,
                list_off: 0x40
            }
        );
    }

    #[test]
    fn armed_slot_table_matches_tick_loop() {
        assert_eq!(JobKind::Mood.armed_slot(), Some(0x04));
        assert_eq!(JobKind::Talk.armed_slot(), Some(0x0e));
        assert_eq!(JobKind::Pose.armed_slot(), Some(0x18));
        assert_eq!(JobKind::Move.armed_slot(), Some(0x22));
        assert_eq!(JobKind::Walk.armed_slot(), Some(0x22));
        assert_eq!(JobKind::WalkTo.armed_slot(), Some(0x22));
        assert_eq!(JobKind::Action.armed_slot(), Some(0x2c));
        assert_eq!(JobKind::Speak.armed_slot(), None, "no arm branch at 04c4-0655");
        assert_eq!(JobKind::Narrator.armed_slot(), None, "no arm branch at 04c4-0655");
    }
}
