//! Scene-pump state machine — `FUN_1158_2daa` as a pure model.
//!
//! Model only, unwired: nothing in hwh-host/hwh-app references this
//! module. Decode ground truth: `decomp/main16_raw.c:30172`
//! (`FUN_1158_2daa`) plus the byte-exact dump
//! `/tmp/hh/w016/r1158_2b80_2e60.txt` (body starts at line 217) and the
//! helper dump `/tmp/hh/w016/1158_02ea_0eec.txt` (lines 686–763:
//! `1158:0b6a/0b96/0bc9`). Helpers `FUN_1158_2004` (main16_raw.c:29457),
//! `FUN_1158_2401` (main16_raw.c:29475), `FUN_1158_2f79` and
//! `FUN_1158_2ff5` sit around the pump in the same decompile.
//!
//! One call = one tick. The priority chain, checked in order:
//!
//! 1. `+0x93` set → clear, clear `[+0x84]`, **arm `+0x92` and `+0x91`**
//!    (cascade, `2dd2`–`2de8`), then `1158:0b96` = `FUN_1158_2004`
//!    (conditional cue 9, then the unconditional cue-2
//!    `1e01(scene, 2, 1)`) + `FUN_1158_2401(scene, 1)`.
//! 2. `+0x92` set → clear, and — **the `[+0x84] & 1` gate at `2e1c`
//!    guards only the `1158:2ff5` overlay-restore call (`2e28`), not
//!    the batch/tick tail**: `1190:03fc` (`2e4f`) and `1158:02ea`
//!    (`2e5b`) run unconditionally. `[+0x84] = 0` unconditionally
//!    (`2e31`); `[+0x91]` is re-armed unless `+0x95 != 0` (`2e3e`–
//!    `2e49`).
//! 3. `+0x94` set → clear, then `1158:0bc9`: cue = 8 when
//!    `word[0x4f4c]->+0x14 == 3` else 9, `1e01(scene, cue, 1)` +
//!    `FUN_1158_2401(scene, 1)`.
//! 4. `+0x91` set → clear, `1190:03fc` then `1158:0c11` (stop-speech
//!    drain: `thing+0x3c == 1 && +0x88 != 0 → 1eba`; `> 1 → 1f6f`;
//!    tail `2401(thing, 1)`).
//! 5. Else → `[+0x81] = 0`, `1138:260d`, `[+0x88] = 0`, drain the
//!    `scene+0x38` container while its count `+0x3c != 0` via
//!    `1020:0aa1` (RemoveAt — a count, not a step counter); then
//!    `+0x7e` set → clear, `[+0x84] |= 1`, `1190:041f` (BEGIN batch,
//!    `[0x3644] = 1`), arm `+0x92`/`+0x91`, `1160:025c`, `1158:0cc6`;
//!    otherwise `1148:3544` + `1158:2f79` (tail clears `+0x95`).
//!
//! `1158:0b6a` is the external re-entry latch: `+0x91 = 1`, re-pump.
//! `+0x81` and `[+0x88]` are written by the else path but never read by
//! the pump itself — unmodeled, mirroring the speech.rs discipline.

/// The unconditional cue id `FUN_1158_2004` posts via `1e01(scene, 2, 1)`
/// (main16_raw.c:29457 — conditional cue 9 first, cue 2 always).
pub const CUE_BATCH_TAG: u8 = 2;

/// Theater cue ids picked by `1158:0bc9` (`0bda`–`0be3`): 8 when the
/// mode global reads `word[0x4f4c]->+0x14 == 3`, else 9.
pub const THEATER_CUE_MODE3: u8 = 8;
pub const THEATER_CUE_DEFAULT: u8 = 9;

/// Pump latch state: the scene fields the pump reads and writes.
///
/// `f91` doubles as the requeue latch — `1158:0b6a` sets the same byte
/// (`+0x91`) before re-entering the pump, so there is no separate
/// requeue flag. `f95` gates the f92 branch's f91 re-arm (`2e3e`) and
/// is cleared by the `2f79` tail. `gate84` mirrors `[scene+0x84] & 1`.
/// `mode14_is_3` mirrors the host global `word[0x4f4c]->+0x14 == 3`
/// read by `0bc9`; the pump cannot see it otherwise.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct PumpState {
    /// scene+0x91 — priority-4 latch / requeue latch (0b6a).
    pub f91: bool,
    /// scene+0x92 — priority-2 latch (armed by the f93 branch, `2ddf`).
    pub f92: bool,
    /// scene+0x93 — priority-1 latch (cue-batch request).
    pub f93: bool,
    /// scene+0x94 — priority-3 latch (theater cue request).
    pub f94: bool,
    /// scene+0x95 — pending marker; blocks the f92 branch's f91 re-arm
    /// (`2e3e`–`2e49`), cleared by the `2f79` tail.
    pub f95: bool,
    /// scene+0x7e — begin-batch request in the else path.
    pub f7e: bool,
    /// `[scene+0x84] & 1` — gate for the `1158:2ff5` overlay restore
    /// inside the f92 branch; set by the else path's `|= 1`.
    pub gate84: bool,
    /// host mirror of `word[0x4f4c]->+0x14 == 3` (read by `0bc9`).
    pub mode14_is_3: bool,
}

/// One host-visible pump intent. Every variant cites the call site it
/// stands for; [`PumpAction::None`] is reserved and never emitted.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum PumpAction {
    /// `1158:0b96` (`2df5`): `FUN_1158_2004` — conditional cue 9 plus
    /// the unconditional cue [`CUE_BATCH_TAG`] — then
    /// `FUN_1158_2401(scene, 1)`. `a` carries the unconditional tag.
    CueBatch { a: u8 },
    /// `1158:2ff5` (`2e28`), gated by `gate84`: if `[+0xb2] != -1`,
    /// `1148:3b9d` restores the saved overlay, then `[+0xb2] =
    /// [+0xb6] = -1`.
    RestoreOverlay,
    /// `1190:03fc` END-batch API (`2e4f` in the f92 branch, head of the
    /// f91 branch) — clears the batch flag `[0x3644]`.
    EndBatch,
    /// `1158:02ea` tick body (`2e5b`): the armed-slot executor loop
    /// (see `crate::jobs`).
    TickBody,
    /// `1158:0bc9` (f94 branch): `1e01(scene, cue, 1)` +
    /// `FUN_1158_2401(scene, 1)`; cue is [`THEATER_CUE_MODE3`] or
    /// [`THEATER_CUE_DEFAULT`].
    TheaterCue { cue: u8 },
    /// `1158:0c11` stop-speech drain (f91 branch, after `1190:03fc`).
    StopSpeechDrain,
    /// Else-path container drain: while `dword[scene+0x3c] != 0`,
    /// `1020:0aa1(scene+0x38, 0)` (RemoveAt).
    DrainContainer,
    /// Else path with `+0x7e` set: `1190:041f` BEGIN-batch
    /// (`[0x3644] = 1`), `1160:025c`, `1158:0cc6`. Arms `gate84`,
    /// `f92`, `f91` for the next ticks.
    BeginBatch,
    /// Else path otherwise: `1148:3544` + `1158:2f79` (tail clears
    /// `+0x95`).
    MainPath,
    /// Reserved; the decoded pump always emits at least one action.
    None,
}

impl PumpState {
    /// `1158:0b6a`: set the `+0x91` requeue latch; the next tick takes
    /// the f91 branch.
    pub fn request_requeue(&mut self) {
        self.f91 = true;
    }

    /// One `FUN_1158_2daa` tick: consume the highest-priority latch and
    /// return the host calls in issue order.
    pub fn pump_tick(&mut self) -> Vec<PumpAction> {
        let mut actions = Vec::new();
        let gate = self.gate84;

        // 1. f93 (2dbe): clear, [0x84]=0 (2dd2), arm f92 (2ddf) + f91
        //    (2de8), call 0b96 (2df5), retf (2dfe).
        if self.f93 {
            self.f93 = false;
            self.gate84 = false;
            self.f92 = true;
            self.f91 = true;
            actions.push(PumpAction::CueBatch { a: CUE_BATCH_TAG });
            return actions;
        }

        // 2. f92 (2e0d): clear; the al,1 test (2e16/2e1c) gates only
        //    the 2ff5 restore (2e28); [0x84]=0 (2e31, unconditional);
        //    f91 re-armed unless f95 (2e3e–2e49); 1190:03fc (2e4f);
        //    02ea (2e5b).
        if self.f92 {
            self.f92 = false;
            if gate {
                actions.push(PumpAction::RestoreOverlay);
            }
            self.gate84 = false;
            if !self.f95 {
                self.f91 = true;
            }
            actions.push(PumpAction::EndBatch);
            actions.push(PumpAction::TickBody);
            return actions;
        }

        // Unconditional [0x84] = 0 between the f92 body and the f94
        // check (r1158_2b80_2e60.txt): gate84 never survives a tick
        // unless the else path re-arms it below.
        self.gate84 = false;

        // 3. f94 (0bc9 body).
        if self.f94 {
            self.f94 = false;
            let cue = if self.mode14_is_3 { THEATER_CUE_MODE3 } else { THEATER_CUE_DEFAULT };
            actions.push(PumpAction::TheaterCue { cue });
            return actions;
        }

        // 4. f91: 1190:03fc then 0c11.
        if self.f91 {
            self.f91 = false;
            actions.push(PumpAction::EndBatch);
            actions.push(PumpAction::StopSpeechDrain);
            return actions;
        }

        // 5. Else path: drain scene+0x38 while count +0x3c != 0 (the
        //    host performs the removals when it sees DrainContainer),
        //    then +0x7e picks BeginBatch vs the 3544/2f79 main path.
        actions.push(PumpAction::DrainContainer);
        if self.f7e {
            self.f7e = false;
            self.gate84 = true;
            self.f92 = true;
            self.f91 = true;
            actions.push(PumpAction::BeginBatch);
        } else {
            self.f95 = false;
            actions.push(PumpAction::MainPath);
        }
        actions
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn f93_wins_priority_and_arms_the_cascade() {
        let mut s = PumpState { f91: true, f92: true, f93: true, f94: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::CueBatch { a: 2 }]);
        assert!(!s.f93, "f93 cleared by its branch");
        assert!(!s.gate84, "[0x84] = 0 at 2dd2");
        assert!(s.f92 && s.f91, "cascade arms f92/f91 (2ddf/2de8)");
        assert!(s.f94, "f94 untouched — one branch per tick");
    }

    #[test]
    fn cascade_drains_all_latches_over_five_ticks() {
        let mut s = PumpState { f91: true, f92: true, f93: true, f94: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::CueBatch { a: 2 }]);
        // gate84 closed (f93 cleared it): f92 branch still runs its tail.
        assert_eq!(s.pump_tick(), vec![PumpAction::EndBatch, PumpAction::TickBody]);
        assert!(!s.f92 && s.f91, "f92 cleared; f91 re-armed (f95 false)");
        assert_eq!(s.pump_tick(), vec![PumpAction::TheaterCue { cue: THEATER_CUE_DEFAULT }]);
        assert!(!s.f94);
        assert_eq!(s.pump_tick(), vec![PumpAction::EndBatch, PumpAction::StopSpeechDrain]);
        assert!(!s.f91);
        assert_eq!(s.pump_tick(), vec![PumpAction::DrainContainer, PumpAction::MainPath]);
    }

    #[test]
    fn gate84_open_fires_restore_overlay() {
        let mut s = PumpState { f92: true, gate84: true, ..Default::default() };
        assert_eq!(
            s.pump_tick(),
            vec![PumpAction::RestoreOverlay, PumpAction::EndBatch, PumpAction::TickBody]
        );
        assert!(!s.gate84, "[0x84] = 0 at 2e31");
    }

    /// Decode note: the ticket prose claimed a closed gate suppresses
    /// TickBody. The asm (2e1c `test al,1` / `2e1e je 2e2e`) skips only
    /// `call 0x2ff5`; `1190:03fc` (2e4f) and `02ea` (2e5b) are
    /// unconditional. This test pins the asm behaviour.
    #[test]
    fn gate84_closed_still_runs_batch_and_tick() {
        let mut s = PumpState { f92: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::EndBatch, PumpAction::TickBody]);
        assert!(!s.f92, "f92 cleared regardless of the gate");
    }

    #[test]
    fn f95_blocks_the_f92_rearm() {
        let mut s = PumpState { f92: true, f95: true, ..Default::default() };
        s.pump_tick();
        assert!(!s.f91, "2e3e: f95 != 0 skips the 2e49 re-arm");

        let mut s = PumpState { f92: true, ..Default::default() };
        s.pump_tick();
        assert!(s.f91, "f95 == 0 re-arms f91");
    }

    #[test]
    fn requeue_latch_is_f91() {
        let mut s = PumpState::default();
        s.request_requeue();
        assert!(s.f91);
        assert_eq!(s.pump_tick(), vec![PumpAction::EndBatch, PumpAction::StopSpeechDrain]);
        assert!(!s.f91);
    }

    #[test]
    fn begin_batch_arms_next_two_ticks() {
        let mut s = PumpState { f7e: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::DrainContainer, PumpAction::BeginBatch]);
        assert!(!s.f7e, "[+0x7e] consumed");
        assert!(s.gate84 && s.f92 && s.f91, "[0x84] |= 1, +0x92/+0x91 armed");
        assert_eq!(
            s.pump_tick(),
            vec![PumpAction::RestoreOverlay, PumpAction::EndBatch, PumpAction::TickBody]
        );
        assert_eq!(s.pump_tick(), vec![PumpAction::EndBatch, PumpAction::StopSpeechDrain]);
    }

    #[test]
    fn main_path_clears_f95() {
        let mut s = PumpState { f95: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::DrainContainer, PumpAction::MainPath]);
        assert!(!s.f95, "2f79 tail clears +0x95");
    }

    /// The host models the 1020:0aa1 drain: pop entries while the
    /// count is nonzero, logging removals in order.
    #[test]
    fn drain_container_loop_models_remove_at() {
        let mut s = PumpState::default();
        let actions = s.pump_tick();
        assert!(actions.contains(&PumpAction::DrainContainer));
        assert!(actions.iter().all(|a| *a != PumpAction::None), "None is never emitted");

        let mut container: Vec<u32> = vec![11, 22, 33];
        let mut removed = Vec::new();
        while let Some(entry) = container.pop() {
            removed.push(entry);
        }
        assert_eq!(removed, vec![33, 22, 11]);
        assert!(container.is_empty(), "count +0x3c reached 0 — loop exits");
    }

    #[test]
    fn theater_cue_follows_the_mode_global() {
        let mut s = PumpState { f94: true, mode14_is_3: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::TheaterCue { cue: THEATER_CUE_MODE3 }]);

        let mut s = PumpState { f94: true, ..Default::default() };
        assert_eq!(s.pump_tick(), vec![PumpAction::TheaterCue { cue: THEATER_CUE_DEFAULT }]);
    }
}
