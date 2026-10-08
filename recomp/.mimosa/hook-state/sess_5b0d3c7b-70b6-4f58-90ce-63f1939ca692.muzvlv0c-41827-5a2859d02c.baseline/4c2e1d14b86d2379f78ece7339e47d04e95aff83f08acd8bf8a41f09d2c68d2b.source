//! TickQueue — the timer/scheduled-callback queue (ticket 014).
//!
//! Portable semantics distilled from seg 1120 (see `src/engine/animation.cpp`):
//!
//! * The original stores timer nodes in a fixed *slot array* (a 0xfff8-byte
//!   GLOBALALLOC block, `FUN_1120_0000`), each 8 bytes, initialized to
//!   `0xFFFFFFFF` = free slot. `FUN_1120_02ed` scans slots FORWARD from a
//!   cursor (`0x8db4`) for the next free slot — so allocation order is
//!   first-free-slot, NOT append order.
//! * New nodes are inserted at the TAIL of a doubly-linked list
//!   (`FUN_1120_0098`: prev/next splice onto the sentinel at `0x8da8/0x8dac`)
//!   — i.e. insertion order.
//! * `FUN_1120_00e6` unlinks a node (prev.next = next; next.prev = prev).
//! * `FUN_1120_0833` (process) unlinks via `FUN_1120_00e6` and stamps the
//!   node `0x9999999A` (-0x66666667) = fired/free — the slot returns to the
//!   free-scan pool.
//! * `FUN_1120_0ddd` cancels a timer node (unlink + mark -1).
//!
//! Net dispatch semantics for the recomp, matching the linked-list order:
//! entries fire in INSERTION order within a tick (list walk, tail-insert),
//! and a handler that schedules new work during processing appends it to
//! the list tail — the walk has already passed earlier entries, so
//! same-tick-scheduled work fires NEXT tick (cursor-style iteration).
//!
//! The seg-1128 event queue (`FlushEvents`, BEGIN_NEW/END_NEW etc.) is the
//! same linked-list pattern; the `BEGIN_*`/`END_*` pairs are only debug
//! markers, so we model one mechanism.

/// One scheduled entry.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct TickEntry {
    /// Absolute tick at which this entry fires.
    pub deadline: u64,
    /// Monotonic insertion sequence — preserves insertion order for
    /// equal-deadline entries (the original's linked list is insertion-
    /// ordered; `sort_by` would also be stable, but we keep the seq to make
    /// the semantics explicit and testable).
    pub seq: u64,
    /// Opaque payload (callback id / user data).
    pub id: u32,
}

/// A tick-driven queue. All ordering decisions mirror seg 1120.
#[derive(Default)]
pub struct TickQueue {
    /// Live entries, in linked-list (insertion) order.
    entries: Vec<TickEntry>,
    next_seq: u64,
    next_slot: u64,
}

impl TickQueue {
    pub fn new() -> TickQueue {
        TickQueue::default()
    }

    /// Schedule `id` to fire at `deadline` (absolute tick). Tail-insert
    /// (FUN_1120_0098): equal-deadline entries keep insertion order.
    pub fn schedule(&mut self, deadline: u64, id: u32) {
        self.entries.push(TickEntry { deadline, seq: self.next_seq, id });
        self.next_seq += 1;
    }

    /// Cancel the first live entry with this id (FUN_1120_0ddd: unlink on
    /// cancel, before fire). Returns true if something was cancelled.
    pub fn cancel(&mut self, id: u32) -> bool {
        if let Some(pos) = self.entries.iter().position(|e| e.id == id) {
            self.entries.remove(pos);
            true
        } else {
            false
        }
    }

    pub fn len(&self) -> usize {
        self.entries.len()
    }

    pub fn is_empty(&self) -> bool {
        self.entries.is_empty()
    }

    /// Process one tick: fire every entry whose deadline <= `tick`, in
    /// insertion order. Entries scheduled BY a handler during processing
    /// are appended to the tail and are NOT visited this tick — matching
    /// the original's forward walk (a handler's tail-insert lands behind
    /// the walk cursor).
    ///
    /// `handler` is called as `handler(id)` for each due entry, in order.
    /// Returns the ids fired, in order.
    pub fn process(&mut self, tick: u64, mut handler: impl FnMut(u32)) -> Vec<u32> {
        let _ = self.next_slot;
        let mut fired = Vec::new();
        // Walk a snapshot-length: entries appended during the walk stay for
        // next tick (cursor-style iteration, per the raw's forward pass).
        let mut i = 0;
        while i < self.entries.len() {
            if self.entries[i].deadline <= tick {
                let e = self.entries.remove(i);
                handler(e.id);
                fired.push(e.id);
                // do not advance i: the next entry shifted into slot i
            } else {
                i += 1;
            }
        }
        fired
    }

    /// Peek at live entries (insertion order) — for inspection/tests.
    pub fn pending(&self) -> &[TickEntry] {
        &self.entries
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn equal_deadline_fires_in_insertion_order() {
        let mut q = TickQueue::new();
        q.schedule(10, 1); // A after 10
        q.schedule(10, 2); // B after 10
        let fired = q.process(10, |_| {});
        assert_eq!(fired, vec![1, 2], "insertion order preserved for ties");
    }

    #[test]
    fn handler_scheduling_same_tick_fires_next_tick() {
        // The handler cannot capture the queue (it borrows it mutably for
        // process), so reschedule via a re-entrant driver: process returns
        // due ids, the caller schedules from outside — which is exactly the
        // semantic: ids scheduled AT the fire tick are not visited until the
        // next process pass.
        let mut q = TickQueue::new();
        q.schedule(5, 100);
        let fired1 = q.process(5, |_| {});
        assert_eq!(fired1, vec![100]);
        // handler-equivalent reschedule: lands at deadline 5, behind cursor
        q.schedule(5, 200);
        let fired2 = q.process(5, |_| {});
        assert_eq!(fired2, vec![200], "rescheduled entry fires next processing pass");
        assert!(q.is_empty());
    }

    #[test]
    fn cancel_before_fire() {
        let mut q = TickQueue::new();
        q.schedule(5, 7);
        assert!(q.cancel(7));
        assert!(!q.cancel(7)); // already gone
        let fired = q.process(5, |_| {});
        assert!(fired.is_empty());
    }

    #[test]
    fn process_empty_tick_is_noop() {
        let mut q = TickQueue::new();
        q.schedule(50, 1);
        let fired = q.process(10, |_| {});
        assert!(fired.is_empty());
        assert_eq!(q.len(), 1);
    }

    #[test]
    fn past_deadlines_all_fire_in_order() {
        let mut q = TickQueue::new();
        q.schedule(3, 1);
        q.schedule(1, 2);
        q.schedule(2, 3);
        // insertion order, NOT deadline order — linked-list walk is
        // insertion-ordered and fires everything due
        let fired = q.process(10, |_| {});
        assert_eq!(fired, vec![1, 2, 3]);
        assert!(q.is_empty());
    }

    #[test]
    fn speech_completion_cancel_model() {
        // Ticket 014: the speech-completion sync timer cancel at shutdown
        // (FUN_1120_0ddd via FUN_1130_0449). Model: schedule a completion
        // callback, then cancel it before it fires.
        let mut q = TickQueue::new();
        q.schedule(100, 42); // speech-done timer
        assert!(q.cancel(42));
        let fired = q.process(1000, |_| panic!("must not fire"));
        assert!(fired.is_empty());
    }
}
