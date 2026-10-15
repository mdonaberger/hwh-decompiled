//! ACTN action-program runner (face-asm/FINDINGS.md §5-6).
//!
//! A mood op whose (body, mood) has an ACTN record runs the authored op
//! stream on that actor, per the seg-1178 runner law (actn.rs cites):
//! one op per tick; op 0 SetCel swaps the whole-body cel to the authored
//! absolute Im08 id; op 1 = the face verb (the talk-family decade
//! selector — already carried by the state-op fire's `talk_family`, so
//! the runner records it but the selector consumes `talk_family`); op 3
//! Wait holds N ticks. Program end clears the cel override and the
//! actor returns to the family/frame selection law.

use hwh_assets::actn::{ActnOp, RunnerTag, runner_tag};

pub struct ActionRun {
    pub ops: Vec<ActnOp>,
    pub pc: usize,
    pub wait: u32,
}

impl ActionRun {
    /// Advance one tick. Returns the authored cel id to draw this tick
    /// (the last SetCel), if the program is running.
    pub fn tick(&mut self) -> Option<i32> {
        if self.wait > 0 {
            self.wait -= 1;
            return None; // hold: the caller keeps the last cel
        }
        while self.pc < self.ops.len() {
            let op = self.ops[self.pc];
            self.pc += 1;
            match runner_tag(op.op) {
                Some(RunnerTag::SetCel) => return Some(op.arg as i32),
                Some(RunnerTag::Face) => {} // the decade selector: talk_family already set
                Some(RunnerTag::Wait) => {
                    self.wait = op.arg.saturating_sub(1) as u32;
                    return None;
                }
                Some(RunnerTag::Halt) | Some(RunnerTag::Stop) | None => {
                    self.pc = self.ops.len();
                    return None;
                }
            }
        }
        None
    }

    pub fn finished(&self) -> bool {
        self.pc >= self.ops.len() && self.wait == 0
    }
}
