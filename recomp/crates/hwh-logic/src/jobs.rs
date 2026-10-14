//! Executor job model — the kind→body jump table and its 1058 wrappers.
//!
//! Wave-22 SlotPort: the armed-slot machinery is WIRED — [`SlotDrain`]
//! executes the seg-1160 arm/clear/fire cycle (FUN_1160_0324/0389/03d1)
//! per pump re-entry, and `hwh-app::play_hhi` drives it at every tick
//! crossing (dispatch feeds the guards; the fire commits carry the op
//! back to the Player surface). The wrapper table below remains the
//! contract model for the unwired executor.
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

    /// Index into the five-slot drain order ([`DRAIN_KINDS`]) this kind
    /// arms under; `None` for the unslotted kinds (7, 0x12).
    pub fn drain_slot(self) -> Option<usize> {
        let off = self.armed_slot()?;
        DRAIN_OFFSETS.iter().position(|&o| o == off)
    }

    /// The HHI state-op → armed-slot job-kind map (ScoutOp12 decode,
    /// decomp/main16_raw.c:28231-28385 — the kind switch at record+4
    /// drives which of the five slots the record arms into): op-2 mood →
    /// kind 4 (+0x04), op-4 "Facing" (a pose in disguise) → kind 2
    /// (+0x18), op-12 slot-state/act-family → kind 3 — the SHARED
    /// +0x22 slot (kinds {3,0xf,0x10}).
    pub fn from_state_op(op: i32) -> Option<JobKind> {
        match op {
            2 => Some(JobKind::Mood),
            4 => Some(JobKind::Pose),
            12 => Some(JobKind::Move),
            _ => None,
        }
    }
}

/// The five armed slots in the `FUN_1158_02ea` drain order, keyed by the
/// job kind dword each slot fires under (main16_raw.c:28530-28690 — the
/// `FUN_1160_0389` clear calls at 0x816/0x847/0x878/0x8ab/0x8de, then the
/// `FUN_1160_03d1` fire calls at 0x919/0x94f/0x985/0x9bb/0x9f1).
pub const DRAIN_KINDS: [u32; 5] = [4, 0x13, 2, 3, 0xe];

/// The matching state-record slot offsets (the arm chain's GetAt
/// containers, main16_raw.c:28244-28385: record+4, +0xe, +0x18, +0x22,
/// +0x2c).
pub const DRAIN_OFFSETS: [u16; 5] = [0x04, 0x0e, 0x18, 0x22, 0x2c];

/// One armed-slot record — the MAIN16 seg-1160 slot layout (PROGRESS.md
/// slot-record note, asm base file 0x6f000): +0 armed record dword
/// (`*slot`), +4 payload dword, +8 armed byte, +9 fresh-this-tick byte.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct ArmSlot {
    /// `*slot` — the armed record handle; 0 = the slot rests.
    pub record: i32,
    /// `slot+4` — the payload long the tick-loop arm always writes 0
    /// into (asm 1160:0324: `mov eax,[bp+0x12]` = the pushed 0); the
    /// live payload lives in the record object the handle names, which
    /// [`SlotDrain`] models as its record registry.
    pub payload: i32,
    /// `slot+8` — armed / finish-pending byte.
    pub armed: bool,
    /// `slot+9` — fresh-this-tick byte.
    pub fresh: bool,
}

impl ArmSlot {
    /// FUN_1160_0324 (decomp/main16_raw.c:31955-31980; asm-verified
    /// capstone on seg 1160 @ file 0x6f000+0x324):
    /// `if (*slot != record && slot+9 == 0) { *slot = record;
    /// slot+4 = 0; slot+8 = 1; 047c(kind); } slot+9 = 1;`
    /// Returns true when the arm body ran (the caller performs the
    /// `FUN_1160_047c` kind merge).
    pub fn arm(&mut self, record: i32) -> bool {
        let body = self.record != record && !self.fresh;
        if body {
            self.record = record;
            self.payload = 0;
            self.armed = true;
        }
        self.fresh = true;
        body
    }

    /// FUN_1160_0389 (decomp/main16_raw.c:31982-32003):
    /// `if (slot+9 == 0 && *slot != 0) { *slot = 0; slot+4 = 0;
    /// slot+8 = 1; }` — the cancel: a slot not re-armed this tick fires
    /// once more at this drain with an EMPTY record, then rests. The
    /// drain calls this for all five slots of every thing
    /// (main16_raw.c:28530-28690).
    pub fn clear(&mut self) -> bool {
        let canceled = !self.fresh && self.record != 0;
        if canceled {
            self.record = 0;
            self.payload = 0;
            self.armed = true;
        }
        canceled
    }

    /// FUN_1160_03d1 (decomp/main16_raw.c:32005-32039):
    /// `if (slot+8 armed) { FUN_1158_10a0(..., *slot, ..., slot+4,
    /// kind, thing); if (*slot == 0) { 047c(kind); } 0536(re-add); }
    /// slot+8 = 0; slot+9 = 0;` — FIRES ONCE per arming. Returns
    /// `Some(record)` when an armed record fired (the caller resolves
    /// its payload through the record registry — the port of the
    /// `1158:10a0` → `1198:15da`/`14e7` record-object fetch,
    /// main16_raw.c:29132-29172 / :35487-35616); `None` when the slot
    /// rested or a cancel fired empty — the `*slot == 0` case, whose
    /// `047c(kind)` merge this performs itself.
    pub fn fire(&mut self, pending: &mut SlotPending, kind_label: u32) -> Option<i32> {
        let fired = self.armed.then_some(self.record).filter(|&r| r != 0);
        if self.armed && self.record == 0 {
            pending.merge(kind_label as i32);
        }
        self.armed = false;
        self.fresh = false;
        fired
    }
}

/// The scene's pending-update marker (`scene+0x88`), maintained by
/// FUN_1160_047c (decomp/main16_raw.c:32041-32075) at every slot arm
/// and at every fire of an empty slot. Values: 0 = nothing pending, a
/// thing index (or a small kind dword — the engine overloads them),
/// -1 = several distinct, -2 = several with the 0x12 narrator kind.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct SlotPending {
    value: i32,
}

impl SlotPending {
    /// The narrator/stage-record kind the merge special-cases.
    pub const NARRATOR: i32 = 0x12;
    /// `0xfffffffe` — several, including the narrator kind.
    pub const MULTI_NARRATOR: i32 = -2;
    /// `0xffffffff` — several distinct.
    pub const MULTI: i32 = -1;

    /// The merged marker value.
    pub fn value(&self) -> i32 {
        self.value
    }

    /// FUN_1160_047c verbatim (main16_raw.c:32041-32075): non-negative
    /// marker absorbs equal/zero, degrades to -2 when either side is
    /// the 0x12 kind, else -1; a negative marker only degrades to -2
    /// through the 0x12 kind and takes the minimum otherwise.
    pub fn merge(&mut self, value: i32) {
        if self.value >= 0 {
            if self.value == 0 || self.value == value {
                self.value = value;
            } else if self.value == Self::NARRATOR || value == Self::NARRATOR {
                self.value = Self::MULTI_NARRATOR;
            } else {
                self.value = Self::MULTI;
            }
            return;
        }
        if self.value == Self::NARRATOR || value == Self::NARRATOR {
            self.value = Self::MULTI_NARRATOR;
        }
        if value < self.value {
            self.value = value;
        }
    }
}

/// The five slots of one thing's state record (the scene+0x18 container
/// element), cycled in the exact `FUN_1158_02ea` order.
#[derive(Clone, Copy, Debug, Default)]
pub struct ArmSlotSet {
    slots: [ArmSlot; 5],
}

impl ArmSlotSet {
    /// The arm pass for one record: [`ArmSlot::arm`] into the kind's
    /// slot, with the `FUN_1160_047c` kind merge the arm body performs.
    /// Returns true when the arm body ran.
    pub fn arm(&mut self, kind: JobKind, record: i32, pending: &mut SlotPending) -> bool {
        let Some(slot) = kind.drain_slot() else {
            return false;
        };
        let body = self.slots[slot].arm(record);
        if body {
            pending.merge(DRAIN_KINDS[slot] as i32);
        }
        body
    }

    /// One drain pass — clear all five (FUN_1160_0389), then fire all
    /// five in [`DRAIN_KINDS`] order (FUN_1160_03d1), the call order of
    /// main16_raw.c:28530-28690. Returns `(slot index, record, kind
    /// label)` per fired slot; a canceled slot (fired empty) merges its
    /// kind label into `pending` and is NOT returned (no record object
    /// exists for the applier).
    pub fn drain_pass(&mut self, pending: &mut SlotPending) -> Vec<(usize, i32, u32)> {
        let mut canceled = [false; 5];
        for (i, slot) in self.slots.iter_mut().enumerate() {
            canceled[i] = slot.clear();
        }
        let mut fired = Vec::new();
        for (i, slot) in self.slots.iter_mut().enumerate() {
            let record = slot.fire(pending, DRAIN_KINDS[i]);
            if canceled[i] {
                debug_assert_eq!(record, None, "a canceled slot fires empty");
            } else if let Some(record) = record {
                fired.push((i, record, DRAIN_KINDS[i]));
            }
        }
        fired
    }

    /// Read access for tests/inspection.
    pub fn slot(&self, index: usize) -> &ArmSlot {
        &self.slots[index]
    }
}

/// When a record's guard clicks — the queue-surface projection of the
/// `record+0x48` vtable guard the arm chain consults per tick
/// (main16_raw.c:28290-28295).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum SlotGuard {
    /// A caption-boundary cue (op-2/op-4): the pump re-entry whose
    /// crossing reaches this absolute golden tick.
    AtTick(u64),
    /// op-12/kind-3 (ScoutOp12): the first speech-stop re-entry
    /// STRICTLY after `after` (the dispatch tick) — the `FUN_1158_0c11`
    /// speech-completion pump path (scene+0x3c phase → stop → advance)
    /// is the re-entry class that acknowledges the guard; the shared
    /// boundary-tick falsifier (jjfood op@2685 NOT by 2691) pins the
    /// strict `>`.
    NextStopAfter { after: u64 },
}

/// One fired record, carried back to the consumer surface.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct SlotCommit {
    pub char_id: i32,
    pub kind: JobKind,
    pub payload: i32,
    /// The pump re-entry tick the fire committed at.
    pub tick: u64,
}

#[derive(Clone, Copy, Debug)]
struct GuardedRecord {
    record: i32,
    char_id: i32,
    kind: JobKind,
    payload: i32,
    guard: SlotGuard,
}

#[derive(Default)]
struct ThingSlots {
    char_id: i32,
    set: ArmSlotSet,
}

/// The queue-surface drain — the port of the MAIN16 armed-slot
/// machinery (seg 1160) for the state-op records. The arm side enqueues
/// guarded records at dispatch; every pump re-entry runs the guard
/// clicks through full arm→clear→fire passes (FUN_1160_0324/0389/03d1),
/// maintains the `scene+0x88` pending marker (FUN_1160_047c), and
/// emits one [`SlotCommit`] per fired record.
///
/// Records of the same (thing, slot) clicking at the same re-entry run
/// as SEQUENTIAL collapsed passes — the walk's boundary granularity
/// collapses the engine's per-tick guard spread the same way the walk
/// charge law collapses short walks (play_hhi `apply_animate`); the
/// last-write-wins outcome is the engine's convergence (FacingMeasure
/// §1 record 15: `12 8 2` last write at the 4740 stop).
#[derive(Default)]
pub struct SlotDrain {
    things: Vec<ThingSlots>,
    guards: Vec<GuardedRecord>,
    records: Vec<(i32, i32, JobKind, i32)>,
    pending: SlotPending,
    next_record: i32,
    trace: Vec<String>,
}

impl SlotDrain {
    /// Enqueue one state-op record: allocates its record handle (the
    /// `*slot` token) and parks it until its guard clicks.
    pub fn enqueue(&mut self, char_id: i32, kind: JobKind, payload: i32, guard: SlotGuard) -> i32 {
        self.next_record += 1;
        let record = self.next_record;
        self.records.push((record, char_id, kind, payload));
        self.guards.push(GuardedRecord { record, char_id, kind, payload, guard });
        record
    }

    /// The accumulated drain receipts (slot_trace.tsv rows).
    pub fn trace(&self) -> &[String] {
        &self.trace
    }

    /// The pending-update marker (`scene+0x88`) after the last re-entry.
    pub fn pending(&self) -> i32 {
        self.pending.value()
    }

    fn thing_index(&mut self, char_id: i32) -> usize {
        if let Some(i) = self.things.iter().position(|t| t.char_id == char_id) {
            return i;
        }
        self.things.push(ThingSlots { char_id, set: ArmSlotSet::default() });
        self.things.len() - 1
    }

    /// One pump re-entry at `tick`: fire every guard that clicks here
    /// (arm pass → clear pass → fire pass, FUN_1160_0324/0389/03d1) and
    /// return the commits. `speech_stop` marks the re-entry class that
    /// acknowledges [`SlotGuard::NextStopAfter`] guards — the
    /// para-span-end crossings, where `speak_stop` runs.
    pub fn reentry(&mut self, tick: u64, speech_stop: bool) -> Vec<SlotCommit> {
        let mut commits = Vec::new();
        let mut i = 0;
        while i < self.guards.len() {
            let hit = match self.guards[i].guard {
                SlotGuard::AtTick(t) => t == tick,
                SlotGuard::NextStopAfter { after } => speech_stop && tick > after,
            };
            if !hit {
                i += 1;
                continue;
            }
            let g = self.guards.remove(i);
            let ti = self.thing_index(g.char_id);
            let ThingSlots { set, .. } = &mut self.things[ti];
            if set.arm(g.kind, g.record, &mut self.pending) {
                self.trace.push(format!(
                    "arm\t{tick}\t{}\tkind {:#x}\tslot {:#x}\trecord {}",
                    g.char_id,
                    DRAIN_KINDS[g.kind.drain_slot().unwrap()],
                    g.kind.armed_slot().unwrap_or(0),
                    g.record
                ));
            }
            for (slot, record, kind_label) in set.drain_pass(&mut self.pending) {
                let payload = self
                    .records
                    .iter()
                    .find(|(r, _, _, _)| *r == record)
                    .map(|(_, _, _, p)| *p)
                    .unwrap_or(0);
                let char_id = g.char_id;
                self.trace.push(format!(
                    "fire\t{tick}\t{char_id}\tkind {kind_label:#x}\tslot {:#x}\tpayload {payload}",
                    DRAIN_OFFSETS[slot]
                ));
                let kind = JobKind::from_u32(kind_label).expect("drain kind is a table row");
                commits.push(SlotCommit { char_id, kind, payload, tick });
            }
            if self.pending.value() != 0 {
                self.trace
                    .push(format!("pending\t{tick}\t{}\t{}", g.char_id, self.pending.value()));
            }
        }
        commits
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
                JobEffect::ArmWalk { speed: crate::walk::DEFAULT_THING_SPEED },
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
            JobEffect::ArmWalk { speed: crate::walk::DEFAULT_THING_SPEED },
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

    #[test]
    fn drain_order_matches_1158_02ea_call_sequence() {
        // main16_raw.c:28530-28690 — the FUN_1160_0389 clears at
        // 0x816/0x847/0x878/0x8ab/0x8de and the FUN_1160_03d1 fires at
        // 0x919/0x94f/0x985/0x9bb/0x9f1, per thing: kinds
        // 4, 0x13, 2, 3, 0xe on slots +0x04,+0x0e,+0x18,+0x22,+0x2c.
        assert_eq!(DRAIN_KINDS, [4, 0x13, 2, 3, 0xe]);
        assert_eq!(DRAIN_OFFSETS, [0x04, 0x0e, 0x18, 0x22, 0x2c]);
        for (i, &kind_dword) in DRAIN_KINDS.iter().enumerate() {
            let kind = JobKind::from_u32(kind_dword).unwrap();
            assert_eq!(kind.drain_slot(), Some(i), "kind {kind_dword:#x}");
            assert_eq!(kind.armed_slot(), Some(DRAIN_OFFSETS[i]));
        }
        // The state-op map (ScoutOp12): op-2→kind 4, op-4→kind 2,
        // op-12→kind 3 (the SHARED +0x22 slot).
        assert_eq!(JobKind::from_state_op(2), Some(JobKind::Mood));
        assert_eq!(JobKind::from_state_op(4), Some(JobKind::Pose));
        assert_eq!(JobKind::from_state_op(12), Some(JobKind::Move));
        assert_eq!(JobKind::from_state_op(3), None);
    }

    #[test]
    fn arm_is_fun_1160_0324() {
        // decomp/main16_raw.c:31955-31980 (asm 1160:0324 @ file
        // 0x6f000+0x324): `if (*slot != record && slot+9 == 0)
        // { *slot = record; slot+4 = 0; slot+8 = 1; 047c; } slot+9 = 1;`
        let mut pending = SlotPending::default();
        let mut set = ArmSlotSet::default();
        // First arm: body runs, the kind merges into scene+0x88.
        assert!(set.arm(JobKind::Mood, 7, &mut pending));
        assert_eq!(pending.value(), 4, "the arm body merges the kind dword");
        let slot = set.slot(0);
        assert_eq!((slot.record, slot.payload), (7, 0), "*slot = record; slot+4 = 0");
        assert!(slot.armed && slot.fresh);
        // Re-arm a DIFFERENT record while fresh: the body is skipped
        // (the slot+9 guard), only the unconditional `slot+9 = 1` runs.
        assert!(!set.arm(JobKind::Mood, 9, &mut pending));
        assert_eq!(set.slot(0).record, 7, "the fresh byte guards the body");
        assert_eq!(pending.value(), 4, "no merge when the body skips");
        // Re-arm the SAME record: `*slot == record` also skips.
        assert!(!set.arm(JobKind::Mood, 7, &mut pending));
    }

    #[test]
    fn clear_then_fire_is_fun_1160_0389_then_03d1() {
        // Arm at one re-entry (FUN_1160_0324), let the flags clear at
        // its fire (03d1 clears +8/+9; the record dword PERSISTS — see
        // the module drain note), then the NEXT drain pass must CANCEL
        // the stale slot (0389: `slot+9 == 0 && *slot != 0` → zeroed,
        // +8 = 1) and fire it EMPTY (03d1's `*slot == 0` branch merges
        // the kind label; no record object exists → no commit).
        let mut pending = SlotPending::default();
        let mut set = ArmSlotSet::default();
        assert!(set.arm(JobKind::Move, 42, &mut pending));
        let fired = set.drain_pass(&mut pending);
        assert_eq!(fired, vec![(3, 42, 3)], "kind 3 fires from slot +0x22");
        assert!(!set.slot(3).armed && !set.slot(3).fresh);
        assert_eq!(set.slot(3).record, 42, "only the flag bytes clear");

        // The next pass: fresh is down, the record persists → the clear
        // cancels, and the fire is EMPTY (kind-label merge only).
        let fired = set.drain_pass(&mut pending);
        assert!(fired.is_empty(), "a canceled slot fires with no record");
        assert_eq!(pending.value(), 3, "03d1's *slot == 0 branch merged the kind label");
        assert_eq!(set.slot(3).record, 0, "0389 zeroed the stale record");

        // And the pass after: the slot rests entirely.
        let pending_before = pending.value();
        assert!(set.drain_pass(&mut pending).is_empty());
        assert_eq!(pending.value(), pending_before, "a resting slot merges nothing");
    }

    #[test]
    fn fire_once_per_arming() {
        // FUN_1160_03d1 (main16_raw.c:32005-32039): the fire clears
        // +8/+9 — a record that stays current re-arms WITHOUT the body
        // (`*slot == record`) and never fires twice.
        let mut pending = SlotPending::default();
        let mut set = ArmSlotSet::default();
        assert!(set.arm(JobKind::Pose, 11, &mut pending));
        assert_eq!(set.drain_pass(&mut pending).len(), 1);
        assert!(!set.arm(JobKind::Pose, 11, &mut pending), "same record re-arm skips");
        assert!(set.drain_pass(&mut pending).is_empty(), "no second fire");
        // A NEW record re-arms with the body and fires again.
        assert!(set.arm(JobKind::Pose, 12, &mut pending));
        assert_eq!(set.drain_pass(&mut pending), vec![(2, 12, 2)]);
    }

    #[test]
    fn pending_merges_like_fun_1160_047c() {
        // decomp/main16_raw.c:32041-32075: non-negative marker absorbs
        // 0/equal, degrades to -2 through the 0x12 kind, else -1; a
        // negative marker only degrades to -2 and takes the minimum.
        let mut p = SlotPending::default();
        assert_eq!(p.value(), 0, "scene+0x88 starts at 0");
        p.merge(3);
        assert_eq!(p.value(), 3);
        p.merge(3);
        assert_eq!(p.value(), 3, "equal values keep the marker");
        p.merge(0x12);
        assert_eq!(p.value(), -2, "0x12 against a distinct value marks MULTI_NARRATOR");
        p.merge(-1);
        assert_eq!(p.value(), -2, "-2 wins the minimum once marked");
        let mut q = SlotPending::default();
        q.merge(5);
        q.merge(9);
        assert_eq!(q.value(), -1, "two distinct thing marks degrade to MULTI");
        q.merge(-2);
        assert_eq!(q.value(), -2, "MULTI takes the minimum (MULTI_NARRATOR)");
        let mut r = SlotPending::default();
        r.merge(0x12);
        assert_eq!(r.value(), 0x12, "0x12 alone is absorbed from 0");
        r.merge(0x12);
        assert_eq!(r.value(), 0x12);
    }

    #[test]
    fn guards_click_like_the_record_48_vtable() {
        // The queue-surface guard projection: AtTick fires exactly at
        // the boundary crossing; NextStopAfter fires only on the
        // speech-stop re-entry class and STRICTLY after the dispatch
        // tick (the jjfood op@2685 NOT-by-2691 falsifier).
        let mut d = SlotDrain::default();
        d.enqueue(6, JobKind::Pose, 1, SlotGuard::AtTick(997));
        assert!(d.reentry(996, false).is_empty());
        let commits = d.reentry(997, false);
        assert_eq!(commits.len(), 1);
        assert_eq!((commits[0].char_id, commits[0].kind, commits[0].payload, commits[0].tick),
            (6, JobKind::Pose, 1, 997));
        assert!(d.reentry(997, false).is_empty(), "guards click once");

        let mut d = SlotDrain::default();
        d.enqueue(8, JobKind::Move, 1, SlotGuard::NextStopAfter { after: 2685 });
        assert!(d.reentry(2685, true).is_empty(), "the stop AT dispatch never fires it");
        assert!(d.reentry(2740, false).is_empty(), "non-stop re-entries never fire it");
        let commits = d.reentry(2955, true);
        assert_eq!(commits.len(), 1);
        assert_eq!(commits[0].tick, 2955);
    }

    #[test]
    fn same_slot_pileup_resolves_last_write_wins() {
        // FacingMeasure §1 record 15: jjfood's @4590 pair (8,1)+(8,2)
        // collapses into sequential pump passes at the shared 4740 stop;
        // BOTH fire (the engine converges across the collapsed ticks)
        // and the LAST commit carries the render-facing state.
        let mut d = SlotDrain::default();
        d.enqueue(8, JobKind::Move, 1, SlotGuard::NextStopAfter { after: 4590 });
        d.enqueue(8, JobKind::Move, 2, SlotGuard::NextStopAfter { after: 4590 });
        let commits = d.reentry(4740, true);
        assert_eq!(
            commits.iter().map(|c| (c.payload, c.tick)).collect::<Vec<_>>(),
            vec![(1, 4740), (2, 4740)],
            "both records fire; last write wins"
        );
        assert!(matches!(commits[1].kind, JobKind::Move), "op-12 rides kind 3");
        // The slots rest afterwards; the record dwords persist until the
        // next cancel pass.
        assert!(d.reentry(4935, true).is_empty());
    }
}
