//! hwh-host::heap — the HH16 seg-1120 FAR-HEAP MEMORY MANAGER (slice 33r).
//!
//! Seg 1120 is not a timer queue: it is the engine's far-heap allocator
//! (`FUN_1120_0000`..`FUN_1120_162f`; decomp hh16_raw.c:39452-40553; scout
//! disassembly /tmp/hh/scout1120). The model mirrors the binary's
//! bookkeeping; far32 pointers become `usize` indices and the GLOBALALLOC'd
//! pools become `Vec`s (indices are stable for the heap's lifetime, like far
//! pointers — freed blocks remain as `TAG_FREED` tombstones, never reused):
//!
//! * 16-byte block header: `+0x00` tag dword, `+0x04` total size incl.
//!   header, `+0x08` far32 next, `+0x0c` far32 prev; user data = header+0x10
//!   (payload bytes are not modeled — the far memmove `FUN_1120_103c` inside
//!   realloc/strdup is reflected in allocation sizes only). Tags:
//!   `0x11111111` suballocated, `0x33333333` own GLOBALALLOC,
//!   `0x22222222` realloc-produced; `free` stamps `0x99999999`.
//! * 8-byte handle slots in one 0xfff8-byte GLOBALALLOC table
//!   (`FUN_1120_0000`, filled with -1): `+0x00` far32 to the block header,
//!   `+0x04` dword size. Free slot = first dword `0xFFFFFFFF` (modeled
//!   `ptr: None`); the size dword is left STALE on free, as in the binary.
//! * Sentinel DS:0x8da0 (head DS:0x8da8, tail DS:0x8dac) anchors the
//!   allocated-block list; blocks are appended at the tail (`FUN_1120_0098`)
//!   — allocation order — and unlinked in place (`FUN_1120_00e6`).
//! * Next-fit free-slot scan cursor DS:0x8db4 (`FUN_1120_02ed`): persistent
//!   across calls, one wrap per scan, error 0xff94 when the table is full
//!   (modeled as `None`).
//! * Live-object stats: count DS:0x3bd6, bytes DS:0x3bda — incremented by
//!   the allocator family, decremented by `free` (`FUN_1120_0833`).
//!
//! No floats, no dependencies.

/// Block carved from the suballocator pool (`FUN_1120_0486` malloc).
pub const TAG_SUBALLOC: u32 = 0x1111_1111;
/// Block produced by realloc (`FUN_1120_0951`).
pub const TAG_REALLOC: u32 = 0x2222_2222;
/// Block with its own GLOBALALLOC (freed via GLOBALUNLOCK+GLOBALFREE,
/// `FUN_1120_0833` release path).
pub const TAG_OWN: u32 = 0x3333_3333;
/// Freed-block stamp written by `free` — 0x99999999, not 0x9999999A
/// (`FUN_1120_0833`).
pub const TAG_FREED: u32 = 0x9999_9999;

/// The GLOBALALLOC'd handle table size (`FUN_1120_0000`): 0xfff8 bytes.
pub const HANDLE_TABLE_BYTES: u32 = 0xfff8;
/// 8 bytes per slot → 8191 slots.
pub const SLOT_COUNT: usize = (HANDLE_TABLE_BYTES / 8) as usize;
/// Bytes the manager adds for the block header (`FUN_1120_0486`: size field
/// = requested + 0x10).
pub const HEADER_SIZE: u32 = 0x10;

/// 16-byte block header (seg 1120 block at header, user data at +0x10).
///
/// `next`/`prev` are far32 links in the binary; here they are indices into
/// [`FarHeap::blocks`]. A freed block stays in the `Vec` with
/// [`TAG_FREED`] — the tombstone is the observable freed-memory stamp.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct BlockHeader {
    /// `+0x00` — one of the `TAG_*` constants.
    pub tag: u32,
    /// `+0x04` — total block size INCLUDING this 16-byte header.
    pub size: u32,
    /// `+0x08` far32 next — index of the next live block (allocation order).
    pub next: Option<usize>,
    /// `+0x0c` far32 prev — index of the previous live block.
    pub prev: Option<usize>,
}

/// 8-byte handle slot (the 0xfff8-byte table, `FUN_1120_0000`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct HandleSlot {
    /// `+0x00` far32 to the block header. `None` = free slot (the binary's
    /// first dword `0xFFFFFFFF`).
    pub ptr: Option<usize>,
    /// `+0x04` — allocation size. Left STALE on free (the binary only
    /// clears the first dword).
    pub size: u32,
}

/// The seg-1120 far heap: handle table + block list + persistent next-fit
/// cursor + live-object stats.
#[derive(Clone, Debug)]
pub struct FarHeap {
    /// The 0xfff8-byte GLOBALALLOC handle table (`FUN_1120_0000`).
    pub slots: Vec<HandleSlot>,
    /// Block pool. Index = the model's far pointer (stable; freed blocks
    /// stay as [`TAG_FREED`] tombstones).
    pub blocks: Vec<BlockHeader>,
    /// Sentinel DS:0x8da8 `next` = first live block (or None = empty list).
    pub head: Option<usize>,
    /// Sentinel DS:0x8dac `prev` = last live block (tail-append order).
    pub tail: Option<usize>,
    /// Next-fit scan cursor DS:0x8db4 (`FUN_1120_02ed`) — persistent.
    pub cursor: usize,
    /// Live block count, DS:0x3bd6.
    pub count: u32,
    /// Live bytes incl. headers, DS:0x3bda.
    pub bytes: u32,
    /// Unique-id counter (`FUN_1120_15d9`); the model starts it at 0.
    pub next_id: u32,
}

impl FarHeap {
    /// `FUN_1120_0000` (seg 1120:0x0000) — init: GLOBALALLOC the 0xfff8-byte
    /// handle table and fill with -1 (every slot free, both dwords), cursor
    /// = table base, sentinel (head/tail) empty, stats zeroed.
    pub fn new() -> FarHeap {
        FarHeap {
            slots: vec![
                HandleSlot { ptr: None, size: u32::MAX };
                SLOT_COUNT
            ],
            blocks: Vec::new(),
            head: None,
            tail: None,
            cursor: 0,
            count: 0,
            bytes: 0,
            next_id: 0,
        }
    }

    /// `FUN_1120_0486` (seg 1120:0x0486) — malloc: carve a block tagged
    /// [`TAG_SUBALLOC`], size = requested + 0x10 header, append at the tail
    /// of the allocated list (`FUN_1120_0098`), bump the stats. Returns the
    /// block index (the model's far pointer to the header; the +0x10 user
    /// offset is unmodeled). `None` only on size overflow — the binary
    /// returns 0/failure when GLOBALALLOC runs out.
    pub fn malloc(&mut self, size: u32) -> Option<usize> {
        self.alloc_block(size, TAG_SUBALLOC)
    }

    /// `FUN_1120_0833` (seg 1120:0x0833) — free(ptr): validate the block
    /// (exists, not already stamped), decrement the stats (count DS:0x3bd6,
    /// bytes DS:0x3bda) by the header size field, stamp [`TAG_FREED`],
    /// unlink (`FUN_1120_00e6`), then release: any block with
    /// tag != [`TAG_SUBALLOC`] — both [`TAG_OWN`] and [`TAG_REALLOC`] —
    /// resolves a GLOBAL handle via `FUN_1120_07aa` and releases via
    /// GLOBALUNLOCK+GLOBALFREE; [`TAG_SUBALLOC`] returns to the suballocator
    /// pool. The model keeps the stamped tombstone in place (indices never
    /// shift). `false` on a bad or double free.
    pub fn free(&mut self, ptr: usize) -> bool {
        let Some(block) = self.blocks.get(ptr) else {
            return false;
        };
        if block.tag == TAG_FREED {
            return false;
        }
        let size = block.size;
        self.count -= 1;
        self.bytes -= size;
        self.blocks[ptr].tag = TAG_FREED;
        self.unlink(ptr);
        true
    }

    /// `FUN_1120_0c7a` (seg 1120:0x0c7a) — alloc-handle: next-fit free-slot
    /// scan (`FUN_1120_02ed`, one wrap from the persistent cursor DS:0x8db4,
    /// `None` = the binary's 0xff94 when the table is full) + `malloc`
    /// (`FUN_1120_0486`) + fill the slot {header ptr, size}.
    pub fn alloc_handle(&mut self, size: u32) -> Option<usize> {
        let slot = self.next_free_slot()?;
        let block = self.malloc(size)?;
        self.slots[slot] = HandleSlot { ptr: Some(block), size };
        Some(slot)
    }

    /// `FUN_1120_0ddd` (seg 1120:0x0ddd) — dispose-handle: validate the
    /// slot, free the block it points at, then store -1 into the slot words
    /// (modeled `ptr: None`; the +0x04 size dword is left stale). Callers
    /// in the binary store timer handles here — dispose-handle is how those
    /// get released. `false` on a bad or already-free handle.
    pub fn dispose_handle(&mut self, handle: usize) -> bool {
        let Some(p) = self.slots.get(handle).and_then(|s| s.ptr) else {
            return false;
        };
        let ok = self.free(p);
        self.slots[handle].ptr = None;
        ok
    }

    /// `FUN_1120_0e33` (seg 1120:0x0e33) — size-of: the live handle slot's
    /// `+0x04` size dword. `None` for a free/invalid handle.
    pub fn size_of(&self, handle: usize) -> Option<u32> {
        match self.slots.get(handle) {
            Some(slot) if slot.ptr.is_some() => Some(slot.size),
            _ => None,
        }
    }

    /// `FUN_1120_0e6c` (seg 1120:0x0e6c) / `FUN_1120_0951` (seg
    /// 1120:0x0951) — realloc-handle: validate the slot, allocate a
    /// replacement block tagged [`TAG_REALLOC`] (far memmove
    /// `FUN_1120_103c` of the payload — size-only in this model), free the
    /// old block, update the slot {new ptr, new size}. On failure (`None`)
    /// the old block and slot are untouched, as in the binary.
    pub fn realloc(&mut self, handle: usize, size: u32) -> Option<usize> {
        let old = self.slots.get(handle)?.ptr?;
        let new = self.alloc_block(size, TAG_REALLOC)?;
        let ok = self.free(old);
        debug_assert!(ok, "live slot pointed at an unlinked block");
        self.slots[handle] = HandleSlot { ptr: Some(new), size };
        Some(handle)
    }

    /// `FUN_1120_153d` (seg 1120:0x153d) — strdup: alloc-handle of
    /// len+1 (NUL included) and far-copy the bytes. Payload bytes are not
    /// modeled; the copy is reflected in the allocation size. Returns the
    /// handle.
    pub fn strdup(&mut self, s: &[u8]) -> Option<usize> {
        let len = u32::try_from(s.len()).ok()?.checked_add(1)?;
        self.alloc_handle(len)
    }

    /// `FUN_1120_15d9` (seg 1120:0x15d9) — unique-id: return the dword
    /// counter and increment it (wrapping, like the binary's dword).
    pub fn unique_id(&mut self) -> u32 {
        let id = self.next_id;
        self.next_id = self.next_id.wrapping_add(1);
        id
    }

    /// Shared allocator body: total size = requested + 0x10 header, tag,
    /// tail-append (`FUN_1120_0098`), stats.
    fn alloc_block(&mut self, size: u32, tag: u32) -> Option<usize> {
        let total = size.checked_add(HEADER_SIZE)?;
        let idx = self.blocks.len();
        self.blocks.push(BlockHeader { tag, size: total, next: None, prev: None });
        // FUN_1120_0098: splice onto the sentinel tail (DS:0x8da8/0x8dac).
        self.blocks[idx].prev = self.tail;
        if let Some(t) = self.tail {
            self.blocks[t].next = Some(idx);
        } else {
            self.head = Some(idx);
        }
        self.tail = Some(idx);
        self.count += 1;
        self.bytes += total;
        Some(idx)
    }

    /// `FUN_1120_00e6` (seg 1120:0x00e6) — unlink a live block from the
    /// allocated list (prev.next = next; next.prev = prev; fix the
    /// sentinel DS:0x8da8/0x8dac). The model clears the freed block's
    /// next/prev links, whereas the binary leaves them stale — only the
    /// tag dword is stamped 0x99999999.
    fn unlink(&mut self, idx: usize) {
        let (prev, next) = (self.blocks[idx].prev, self.blocks[idx].next);
        match prev {
            Some(p) => self.blocks[p].next = next,
            None => self.head = next,
        }
        match next {
            Some(n) => self.blocks[n].prev = prev,
            None => self.tail = prev,
        }
        self.blocks[idx].next = None;
        self.blocks[idx].prev = None;
    }

    /// `FUN_1120_02ed` (seg 1120:0x02ed) — next-fit free-slot scan: walk
    /// forward from the persistent cursor (DS:0x8db4), one wrap, error
    /// 0xff94 (here `None`) when every slot is taken. On success the cursor
    /// advances past the claimed slot; on failure it is untouched.
    fn next_free_slot(&mut self) -> Option<usize> {
        for step in 0..SLOT_COUNT {
            let idx = (self.cursor + step) % SLOT_COUNT;
            if self.slots[idx].ptr.is_none() {
                self.cursor = (idx + 1) % SLOT_COUNT;
                return Some(idx);
            }
        }
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn init_fills_table_with_free_slots_at_base_cursor() {
        let h = FarHeap::new();
        assert_eq!(h.slots.len(), SLOT_COUNT, "0xfff8 / 8 = 8191 slots");
        assert!(h.slots.iter().all(|s| *s == HandleSlot { ptr: None, size: u32::MAX }),
            "init fills the table with -1 (both dwords)");
        assert_eq!(h.cursor, 0, "cursor starts at the table base");
        assert_eq!((h.head, h.tail, h.count, h.bytes), (None, None, 0, 0));
    }

    #[test]
    fn malloc_tags_header_and_appends_at_tail() {
        let mut h = FarHeap::new();
        let a = h.malloc(0x100).unwrap();
        let b = h.malloc(0x20).unwrap();
        assert_eq!(h.blocks[a], BlockHeader {
            tag: TAG_SUBALLOC, size: 0x110, next: Some(b), prev: None,
        });
        assert_eq!(h.blocks[b], BlockHeader {
            tag: TAG_SUBALLOC, size: 0x30, next: None, prev: Some(a),
        });
        assert_eq!((h.head, h.tail), (Some(a), Some(b)), "allocation order");
        assert_eq!((h.count, h.bytes), (2, 0x110 + 0x30));
    }

    #[test]
    fn malloc_rejects_size_overflow() {
        let mut h = FarHeap::new();
        assert_eq!(h.malloc(u32::MAX), None, "size + 0x10 must not wrap");
    }

    #[test]
    fn free_stamps_unlinks_and_decrements_stats() {
        let mut h = FarHeap::new();
        let a = h.malloc(0x100).unwrap();
        let b = h.malloc(0x20).unwrap();
        assert!(h.free(b));
        assert_eq!(h.blocks[b].tag, TAG_FREED, "0x99999999 stamp");
        assert_eq!(h.blocks[a].next, None, "b unlinked: a is now the tail");
        assert_eq!((h.head, h.tail), (Some(a), Some(a)));
        assert_eq!((h.count, h.bytes), (1, 0x110));
        assert!(!h.free(b), "double free rejected");
        assert!(h.free(a));
        assert_eq!((h.head, h.tail, h.count, h.bytes), (None, None, 0, 0));
        assert_eq!(h.blocks[a].tag, TAG_FREED, "tombstone stays put");
    }

    #[test]
    fn free_rejects_out_of_range_indices() {
        let mut h = FarHeap::new();
        assert!(!h.free(0), "empty heap has no blocks");
        h.malloc(8).unwrap();
        assert!(!h.free(999));
    }

    #[test]
    fn free_stamps_and_decrements_stats_for_a_realloc_block() {
        let mut h = FarHeap::new();
        let slot = h.alloc_handle(0x40).unwrap();
        h.realloc(slot, 0x80).unwrap();
        let block = h.slots[slot].ptr.unwrap();
        assert_eq!(h.blocks[block].tag, TAG_REALLOC, "0x22222222 realloc-produced");
        assert!(h.free(block));
        assert_eq!(h.blocks[block].tag, TAG_FREED, "0x99999999 stamp");
        assert_eq!((h.count, h.bytes), (0, 0), "stats decremented");
    }

    #[test]
    fn alloc_handle_scans_next_fit_from_the_persistent_cursor() {
        let mut h = FarHeap::new();
        let s0 = h.alloc_handle(0x10).unwrap();
        let s1 = h.alloc_handle(0x10).unwrap();
        assert_eq!((s0, s1), (0, 1), "scan starts at the base");
        assert_eq!(h.cursor, 2, "cursor advances past the claimed slot");
        // Free an EARLY slot: next-fit does NOT revisit it until the cursor
        // wraps back around — the next claim continues FORWARD from the
        // cursor.
        assert!(h.dispose_handle(s1));
        assert_eq!(h.alloc_handle(0x10).unwrap(), 2);
        // Walk the cursor to the end of the table (it wraps past 8190 to 0).
        for _ in 3..SLOT_COUNT {
            h.alloc_handle(0x10).unwrap();
        }
        assert_eq!(h.cursor, 0);
        assert!(h.dispose_handle(2));
        assert_eq!(h.alloc_handle(0x10).unwrap(), 1, "reclaims in scan order");
        assert_eq!(h.alloc_handle(0x10).unwrap(), 2);
    }

    #[test]
    fn alloc_handle_fails_with_ff94_when_the_table_is_full() {
        let mut h = FarHeap::new();
        for _ in 0..SLOT_COUNT {
            assert!(h.alloc_handle(8).is_some());
        }
        assert_eq!(h.alloc_handle(8), None, "error 0xff94: table full");
    }

    #[test]
    fn failed_full_table_scan_leaves_the_cursor_untouched() {
        let mut h = FarHeap::new();
        for _ in 0..SLOT_COUNT {
            h.alloc_handle(8).unwrap();
        }
        h.cursor = 1234;
        assert_eq!(h.alloc_handle(8), None, "0xff94: table full");
        assert_eq!(h.cursor, 1234, "failed scan does not move the cursor");
    }

    #[test]
    fn dispose_handle_frees_and_leaves_the_size_dword_stale() {
        let mut h = FarHeap::new();
        let slot = h.alloc_handle(0x20).unwrap();
        let block = h.slots[slot].ptr.unwrap();
        assert!(h.dispose_handle(slot));
        assert_eq!(h.slots[slot], HandleSlot { ptr: None, size: 0x20 },
            "first dword -> -1, +0x04 size left STALE");
        assert_eq!(h.blocks[block].tag, TAG_FREED, "0ddd frees through the slot");
        assert_eq!((h.count, h.bytes), (0, 0));
        assert!(!h.dispose_handle(slot), "double dispose rejected");
        assert!(!h.dispose_handle(SLOT_COUNT), "out-of-range handle rejected");
    }

    #[test]
    fn size_of_reads_the_live_slot_dword() {
        let mut h = FarHeap::new();
        let slot = h.alloc_handle(0x1234).unwrap();
        assert_eq!(h.size_of(slot), Some(0x1234));
        assert!(h.dispose_handle(slot));
        assert_eq!(h.size_of(slot), None, "free handle has no size");
        assert_eq!(h.size_of(SLOT_COUNT), None);
    }

    #[test]
    fn realloc_retags_updates_the_slot_and_frees_the_old_block() {
        let mut h = FarHeap::new();
        let slot = h.alloc_handle(0x100).unwrap();
        let old = h.slots[slot].ptr.unwrap();
        assert_eq!(h.realloc(slot, 0x200), Some(slot));
        let new = h.slots[slot].ptr.unwrap();
        assert_ne!(new, old);
        assert_eq!(h.blocks[new].tag, TAG_REALLOC, "0x22222222 realloc-produced");
        assert_eq!(h.blocks[new].size, 0x210);
        assert_eq!(h.blocks[old].tag, TAG_FREED, "old block released");
        assert_eq!(h.size_of(slot), Some(0x200));
        let live: u32 = h.blocks.iter().filter(|b| b.tag != TAG_FREED).map(|b| b.size).sum();
        assert_eq!((h.count, h.bytes), (1, live), "stats netted alloc+free");
        assert!(h.dispose_handle(slot));
        assert_eq!(h.realloc(slot, 8), None, "dead handle untouched");
    }

    #[test]
    fn realloc_size_overflow_leaves_the_slot_and_old_block_untouched() {
        let mut h = FarHeap::new();
        let slot = h.alloc_handle(0x100).unwrap();
        let old = h.slots[slot].ptr.unwrap();
        assert_eq!(h.realloc(slot, u32::MAX), None, "0x10 header must not wrap");
        assert_eq!(h.slots[slot], HandleSlot { ptr: Some(old), size: 0x100 });
        assert_eq!(h.blocks[old].tag, TAG_SUBALLOC, "old block not freed");
        assert_eq!((h.count, h.bytes), (1, 0x110));
    }

    #[test]
    fn strdup_allocates_len_plus_terminator() {
        let mut h = FarHeap::new();
        let slot = h.strdup(b"Hello").unwrap();
        assert_eq!(h.size_of(slot), Some(6), "5 chars + NUL");
    }

    #[test]
    fn strdup_empty_string_still_allocates_the_nul() {
        let mut h = FarHeap::new();
        let slot = h.strdup(b"").unwrap();
        assert_eq!(h.size_of(slot), Some(1));
    }

    #[test]
    fn unique_id_counts_up_from_zero() {
        let mut h = FarHeap::new();
        assert_eq!((h.unique_id(), h.unique_id(), h.unique_id()), (0, 1, 2));
    }
}
