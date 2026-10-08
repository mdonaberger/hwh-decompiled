//! Animation records — ticket 015 (re-scoped: behavioral port).
//!
//! Evidence status (see tickets/015-animation-records.md + LEARNINGS):
//! the seg-1068/10c0 raw decomp is mis-recovered (balanced-tree container,
//! prologue string artifacts), so semantics here are distilled from (a) the
//! real play payloads (`<< 15 char dx dy mode >>`, `<< 3 char x y >>`),
//! (b) the original-bioclass recording (placements produce NO visible
//! interpolated motion — positions snap; no actor visibly walks in the
//! entire 3691-frame capture), and (c) the ActorToken field notes.
//! Exact-integer arithmetic only (PLAN.md: all timing is integer tick math).
//!
//! Known op-15 payloads: demo `<< 15 3 237 54 0 >>` (mode 0),
//! bioclass `<< 15 1 -88 50 1 >>` (mode 1). Mode meanings beyond
//! {0 = one-shot, 1 = loop} are not pinned by any on-disk oracle.

/// Pool size for animation records. NOT decomp-recoverable (the
/// `No_room_for_animation_record` string has no enforceable check site in the
/// raw); chosen non-limiting and documented. Exhaustion is still behavior —
/// the verbatim string is pinned by test.
pub const RECORD_POOL: usize = 64;
/// Verbatim exhaustion error from the binary's string table.
pub const ERR_POOL_FULL: &str = "No_room_for_animation_record";

/// Cycle wrap semantics. op-15 mode field maps: 0 → OneShot, 1 → Loop.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum CycleMode {
    /// Hold the last frame when the range is exhausted.
    OneShot,
    /// Wrap to `first` after `last`.
    Loop,
}

/// A sprite-frame cycling record: frames `first..=last`, one frame per
/// `ticks_per_frame` ticks. Exact-integer phase accounting — a slow rate
/// accumulates fractional frames in `phase`, never in floats.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Cycle {
    pub first: u8,
    pub last: u8,
    pub ticks_per_frame: u32,
    pub mode: CycleMode,
    pub frame: u8,
    phase: u32,
    /// Set once a OneShot has held its final frame.
    pub finished: bool,
}

impl Cycle {
    /// Panics if the range is empty or the rate is zero — both are caller
    /// bugs, not runtime states the original can express.
    pub fn new(first: u8, last: u8, ticks_per_frame: u32, mode: CycleMode) -> Self {
        assert!(first <= last, "empty frame range");
        assert!(ticks_per_frame > 0, "zero ticks_per_frame");
        Cycle {
            first,
            last,
            ticks_per_frame,
            mode,
            frame: first,
            phase: 0,
            finished: false,
        }
    }

    /// Advance one tick; returns the frame VISIBLE during this tick, so
    /// every frame displays for exactly `ticks_per_frame` ticks (the first
    /// included) and a OneShot latches `finished` after holding its last.
    pub fn tick(&mut self) -> u8 {
        let shown = self.frame;
        if !self.finished {
            self.phase += 1;
            if self.phase >= self.ticks_per_frame {
                self.phase = 0;
                if self.frame == self.last {
                    match self.mode {
                        CycleMode::OneShot => self.finished = true,
                        CycleMode::Loop => self.frame = self.first,
                    }
                } else {
                    self.frame += 1;
                }
            }
        }
        shown
    }
}

/// An interpolation of an actor's position, in VIEW coordinates
/// (x from the view's left, y from its bottom — the op-3 convention), with
/// exact-integer sampling: `from + delta * elapsed / total`, each axis
/// rounded toward the target (asymptotic to `to`; the player snaps to `to`
/// at completion so no endpoint error can accumulate).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MovePath {
    pub from: (i32, i32),
    pub to: (i32, i32),
    pub start_tick: u64,
    pub total: u64,
}

impl MovePath {
    /// Walk speed is NOT pinned by any on-disk oracle (the bioclass
    /// recording shows no visible walk; no demo capture exists). The player
    /// passes the rate; this type only fixes the sampling arithmetic.
    pub fn new(from: (i32, i32), to: (i32, i32), start_tick: u64, total: u64) -> Self {
        assert!(total > 0, "zero-length move");
        MovePath { from, to, start_tick, total }
    }

    /// True when `t` is at/after the arrival tick.
    pub fn done(&self, t: u64) -> bool {
        t >= self.start_tick + self.total
    }

    /// Exact position at tick `t` (before snapping). `t < start` ⇒ `from`.
    pub fn position_at(&self, t: u64) -> (i32, i32) {
        if t <= self.start_tick {
            return self.from;
        }
        if self.done(t) {
            return self.to;
        }
        let elapsed = (t - self.start_tick) as i64;
        let total = self.total as i64;
        let lerp = |a: i32, b: i32| -> i32 {
            // integer lerp rounding half toward the target (asymptotic to b)
            let d = (b - a) as i64;
            let r = a as i64 + (d * elapsed + d.signum() * (total / 2)) / total;
            r as i32
        };
        (lerp(self.from.0, self.to.0), lerp(self.from.1, self.to.1))
    }
}

/// One slot in the record pool.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Record {
    Cycle(Cycle),
    Move(MovePath),
}

/// Fixed-size record pool with the original's exhaustion behavior
/// (verbatim error; freed ids are reusable). Ids are stable across frees
/// (slot-indexed, mirroring the seg-1120 slot-array allocator style).
pub struct RecordPool {
    slots: Vec<Option<Record>>,
}

impl RecordPool {
    pub fn new(capacity: usize) -> Self {
        RecordPool { slots: vec![None; capacity] }
    }

    /// Allocate the first free slot; the verbatim error on exhaustion.
    pub fn alloc(&mut self, rec: Record) -> Result<usize, &'static str> {
        match self.slots.iter().position(|s| s.is_none()) {
            Some(i) => {
                self.slots[i] = Some(rec);
                Ok(i)
            }
            None => Err(ERR_POOL_FULL),
        }
    }

    pub fn free(&mut self, id: usize) {
        if id < self.slots.len() {
            self.slots[id] = None;
        }
    }

    pub fn get(&self, id: usize) -> Option<&Record> {
        self.slots.get(id).and_then(|s| s.as_ref())
    }

    pub fn get_mut(&mut self, id: usize) -> Option<&mut Record> {
        self.slots.get_mut(id).and_then(|s| s.as_mut())
    }

    pub fn len(&self) -> usize {
        self.slots.iter().filter(|s| s.is_some()).count()
    }

    pub fn is_empty(&self) -> bool {
        self.len() == 0
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn loop_cycle(rate: u32) -> Cycle {
        Cycle::new(1, 5, rate, CycleMode::Loop)
    }

    #[test]
    fn cycle_loop_wraps_at_end() {
        let mut c = loop_cycle(1);
        let seq: Vec<u8> = (0..7).map(|_| c.tick()).collect();
        // each frame one tick at rate 1: 1..5 then wrap — no off-by-one
        assert_eq!(seq, vec![1, 2, 3, 4, 5, 1, 2]);
    }

    #[test]
    fn cycle_oneshot_holds_last_without_double_fire() {
        let mut c = Cycle::new(2, 4, 1, CycleMode::OneShot);
        let mut seq = Vec::new();
        for _ in 0..6 {
            seq.push((c.tick(), c.finished));
        }
        // shows 2,3,4 (each once); finished latches the tick the last frame
        // has been shown
        assert_eq!(seq, vec![(2, false), (3, false), (4, true), (4, true), (4, true), (4, true)]);
    }

    #[test]
    fn cycle_rate_gives_full_run_lengths() {
        let mut c = Cycle::new(1, 3, 3, CycleMode::Loop);
        let seq: Vec<u8> = (0..9).map(|_| c.tick()).collect();
        // every frame (including the first) is visible exactly 3 ticks
        assert_eq!(seq, vec![1, 1, 1, 2, 2, 2, 3, 3, 3]);
    }

    #[test]
    fn pool_exhaustion_is_verbatim_and_slots_are_reusable() {
        let mut pool = RecordPool::new(2);
        assert!(pool.is_empty());
        let a = pool.alloc(Record::Cycle(loop_cycle(1))).unwrap();
        let b = pool.alloc(Record::Cycle(loop_cycle(2))).unwrap();
        assert_eq!(pool.len(), 2);
        let err = pool.alloc(Record::Cycle(loop_cycle(1))).unwrap_err();
        assert_eq!(err, ERR_POOL_FULL);
        pool.free(a);
        assert!(pool.get(a).is_none());
        let c = pool.alloc(Record::Cycle(loop_cycle(1))).unwrap();
        assert_eq!(c, a, "first free slot is reused");
        let _ = b;
    }

    #[test]
    fn move_path_lands_exactly_and_samples_integers() {
        let m = MovePath::new((0, 0), (100, 50), 0, 4);
        assert_eq!(m.position_at(0), (0, 0));
        assert_eq!(
            m.position_at(2),
            (50, 25),
            "half-point is exact for even totals"
        );
        assert_eq!(m.position_at(4), (100, 50), "arrival is the exact target");
        assert!(m.done(4));
        // monotone toward the target, never past it
        let (ex, ey) = m.position_at(1);
        assert!((0..=100).contains(&ex) && (0..=50).contains(&ey));
        let (ex, ey) = m.position_at(3);
        assert!((50..=100).contains(&ex) && (25..=50).contains(&ey));
    }

    #[test]
    fn real_op15_payloads_decode() {
        // The only two op-15 records on disk, from the plays themselves.
        // (Parsed upstream in hwh-hhi; pinned here as the record contract.)
        let demo = parse15("<< 15 3 237 54 0 >>").unwrap();
        assert_eq!(demo, (3, 237, 54, 0));
        let bio = parse15("<< 15 1 -88 50 1 >>").unwrap();
        assert_eq!(bio, (1, -88, 50, 1));
    }

    /// Minimal op-15 field parse (the play-text contract): 4 signed fields.
    fn parse15(s: &str) -> Option<(i32, i32, i32, i32)> {
        let inner = s.trim().trim_start_matches("<<").trim_end_matches(">>").trim();
        let mut it = inner.split_whitespace();
        if it.next()? != "15" {
            return None;
        }
        let mut nums = Vec::new();
        for t in it {
            nums.push(t.parse::<i32>().ok()?);
        }
        if nums.len() < 4 {
            return None;
        }
        Some((nums[0], nums[1], nums[2], nums[3]))
    }
}
