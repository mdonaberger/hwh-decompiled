/*
 * HH16.EXE — Animation Timer & Event Scheduling
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1068 (29 functions), 1120 (54 functions),
 *                  1128 (38 functions), 1038 (12 functions)
 *
 * The animation subsystem manages timer-based frame advancement,
 * event scheduling, sprite animation sequencing, and the main
 * engine tick loop. Key responsibilities:
 *   - Timer callback management (WM_TIMER processing)
 *   - Frame-by-frame animation advancement
 *   - Event queue processing (deferred actions)
 *   - Script callback scheduling
 *   - Idle-time animation (AnimateIdle)
 *   - Sound synchronization with animation frames
 *
 * NAMING PASS 2026-10-19 (wave 64, lane E) — evidence lines upgraded per
 * src/BCPP-STYLE.md §Naming. Sources: recomp/target/w64-rename-map.json,
 * recomp/PROGRESS.md ledger, recomp/target/w60-popup/FINDINGS.md. Laws
 * that overturned census glosses are flagged inline:
 *   - SEGMENT 1120 is the FAR-HEAP MEMORY MANAGER (16-byte headers, tags
 *     0x1111/0x2222/0x3333, next-fit cursor 0x8db4). The old "timer
 *     queue" premise was refuted and the fabricated queue.rs deleted
 *     (33r; ledger rows FUN_1120_0833/0ddd/0fe6). The census timer gloss
 *     below survives as the (wrong) historical record only.
 *   - SEGMENT 1068 is the TEXT ROPE (TextSegment 2-3-4 tree; ledger rows
 *     FUN_1068_0290/0ea7/2499/3cdd/4e4e + the rope_* map family). The
 *     "sprite animation sequencing" glosses were name-derived guesses.
 *   - FUN_1128_0000 allocates a CURSOR object (hh16_10f0.rs:573), not an
 *     event queue; the rest of the 1128 census is [VERIFY]-grade.
 *   - FUN_1038_00d0/0105/0131 are the Borland C++ exception-support trio
 *     (eh_test/eh_pop/eh_end; hh16_10f0.rs:617, hh16_1110.rs:437), not
 *     callback-table accessors.
 *
 * String references:
 *   "AnimateIdle_1" / "AnimateIdle"
 *   "callback_deleted__op____d__chan"
 *   "CallBack__d__lx___returns"
 *   "No_room_for_animation_record"
 *   "BEGIN_NEW" / "END_NEW"
 *   "BEGIN_SHOW" / "END_SHOW"
 *   "BEGIN_HIDE" / "END_HIDE"
 *   "BEGIN_DISPOSE" / "END_DISPOSE"
 *   "SetIdle_1"
 *   "FlushEvents"
 *   "Already_have_deferred_unload_in_e"
 *   "DeferredScriptUnload"
 *   "Dialog_timer_not_set"
 *
 * Raw Ghidra output: decomp/hh16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1120: Far-Heap Memory Manager (54 functions)
//
// (The law wins: ledger rows FUN_1120_0833/0ddd/0fe6 — "Seg 1120 is the
// far-heap memory manager ... the old 'timer queue' premise was refuted
// and the fabricated queue.rs deleted (33r)". The census called this the
// "Timer & Scheduled Event Management" segment; that reading is retired.)
// ========================================================================

// The far-heap allocator proper. 16-byte block headers, tags
// 0x1111/0x2222/0x3333, next-fit cursor at 0x8db4. Every engine
// subsystem pulls its far blocks from here — including the things the
// census once described as "timer nodes" and "scheduled callbacks".

// HeapFreeHandle @ 1120:0ddd (FUN_1120_0ddd) — dispose-handle: free via
//   handle slot + mark −1 (ledger: ported hwh-host::heap).
//   (the old "Timer: create timer node" label was wrong — the law wins.)

// HeapFree @ 1120:0833 (FUN_1120_0833) — far-heap free(ptr): validate,
//   dec stats, stamp 0x99999999, unlink (ledger: ported hwh-host::heap).
//   (the old "Timer: process tick" label was wrong — the law wins.)

// HeapDebugStub @ 1120:0fe6 (FUN_1120_0fe6) — EMPTY NDEBUG trace stub
//   (ledger row: status no-op).
//   (the old "Timer: add scheduled callback / wait 30 frames" gloss was
//   wrong — the law wins.)

// FUN_1120_00xx — remaining allocator primitives (census shorthand, no
//   single id): block split/coalesce, handle table get/set, size query,
//   heap walk, stats. [UNVERIFIED — census only]


// ========================================================================
// SEGMENT 1068: Text Rope — TextSegment 2-3-4 Tree (29 functions)
//
// (The law wins: ledger rows FUN_1068_0290/0ea7/2499/3cdd/4e4e — the
// hwh-host::rope ports — plus the rope_*/leaf/weight map family. The
// census called this "Animation Frame Sequencing"; every accessor gloss
// below was name-derived and is retired in favor of the rope law.)
// ========================================================================

// Piece-tree text storage: pieces hold (offset, length, text far, line
// rect); interior 2-3-4 nodes carry weights and per-line rects. The
// caption/editor text machinery walks this tree; FUN_1030_0ed2 and
// FUN_1068_138a are its offset walkers.

// RopeNodeCtor @ 1068:0000 (FUN_1068_0000) — tree-node constructor
//   (map node_ctor). (the old "Animation: constructor" label was wrong —
//   the rope law wins.)

// RopeNodeSplit @ 1068:0290 (FUN_1068_0290) — TextSegment tree-node
//   split/rebalance (2-3-4 overflow, weight>=4); wave-23 1:1 port
//   (hh16_raw.c:10924-11049) including the left-link sever asymmetry
//   (:10989-10993) — ledger. (the old "Animation: advance frame" label
//   was wrong — the law wins.)

// RopeNodeGet @ 1068:0623 (FUN_1068_0623) — node field fetch (map roles:
//   node). (the old "get current frame index" gloss was name-derived;
//   no decoded body contradicts or confirms a narrower role.) [VERIFY]

// RopeNodeOffset @ 1068:07de (FUN_1068_07de) — node offset (map
//   node_offset_138a_prefix_sum_and_16bit_wrap: prefix sum with 16-bit
//   wrap). (the old "set current frame index" gloss was name-derived.)
//   [VERIFY]

// RopeDetach @ 1068:0a46 (FUN_1068_0a46) — tree detach (map detach;
//   roles node/flag). (the old "get frame count" gloss was name-derived.)
//   [VERIFY]

// RopeRootOf @ 1068:0b6d (FUN_1068_0b6d) — root-of walk (map root_of).
//   (the old "set frame count" gloss was name-derived.) [VERIFY]

// RopeNearestContent @ 1068:0bad (FUN_1068_0bad) — nearest content
//   ancestor (map nearest_content_ancestor/rope_0bad). (the old "get
//   frame rate" gloss was name-derived.) [VERIFY]

// RopeAdvanceLeaf @ 1068:0bf7 (FUN_1068_0bf7) — advance content leaf
//   (map advance_content_leaf). (the old "set frame rate" gloss was
//   name-derived.) [VERIFY]

// RopeNextLeaf @ 1068:0c92 (FUN_1068_0c92) — next leaf (map next_leaf /
//   rope_0c92). (the old "get loop mode" gloss was name-derived.)
//   [VERIFY]

// RopePrevLeaf @ 1068:0d30 (FUN_1068_0d30) — prev leaf (map prev_leaf;
//   roles next_leaf). (the old "set loop mode" gloss was name-derived.)
//   [VERIFY]

// RopeInsertAfter @ 1068:0ea7 (FUN_1068_0ea7) — tree insert-after, RIGHT
//   sibling (gloss corrected from the body — ledger): parent count bump +
//   RopeNodeSplit on overflow; fresh node weighs 0; OOM returns NIL
//   (noted divergence — the binary would fault). Wave-23 1:1
//   (hh16_raw.c:11467-11517).
//   (the old "Animation: tick (advance if due)" label was wrong — the
//   law wins.)

// RopeInsert @ 1068:0f9a (FUN_1068_0f9a) — insert (map insert_after +
//   FUN_1068_0290/FUN_1068_0a46 mentions). (the old "get tick counter"
//   gloss was name-derived.) [VERIFY]

// RopeReset @ 1068:10a6 (FUN_1068_10a6) — reset (no map name; census
//   "reset tick counter" was name-derived). [VERIFY]

// RopeInsertFirst @ 1068:1180 (FUN_1068_1180) — insert first (map
//   insert_first). (the old "is complete" gloss was name-derived.)
//   [VERIFY]

// RopeNodeDetach @ 1068:123d (FUN_1068_123d) — node detach (map detach;
//   roles node). (the old "get on-complete callback" gloss was
//   name-derived.) [VERIFY]

// FUN_1068_138a — RopeOffsetWalk @ 1068:138a (FUN_1068_138a) — rope
//   offset walk (map rope_138a; the walker behind RopeOffsetAt,
//   FUN_1030_0ed2). Not listed as its own census entry; cited by the
//   window-manager lane.

// RopeUnlockLeaf @ 1068:141c (FUN_1068_141c) — leaf-out unlock (map
//   unlock_1068_15f6_leaf_out). (the old "get sprite reference" gloss
//   was name-derived.) [VERIFY]

// RopeAncestorHop @ 1068:14ba (FUN_1068_14ba) — ancestor hop (map
//   rope_14ba / compose_rect_1980_ancestor_hop). (the old "set sprite
//   reference" gloss was name-derived.) [VERIFY]

// RopeUnlockInterior @ 1068:15f6 (FUN_1068_15f6) — interior unlock (map
//   rope_15f6 / unlock_1068_15f6_interior). (the old "serialize to
//   stream" gloss was name-derived.) [VERIFY]

// RopeWeight1Set @ 1068:17b8 (FUN_1068_17b8) — weight1 set (map
//   weight1_set). (the old "get resource ID" gloss was name-derived.)

// RopeWeight2Set @ 1068:1818 (FUN_1068_1818) — weight2 set (map
//   weight2_set/y_set). (the old "set resource ID" gloss was
//   name-derived.)

// RopeWeight2SetDirty @ 1068:1878 (FUN_1068_1878) — weight2 set with
//   dirty (map weight2_set_dirty). (the old "get animation name" gloss
//   was name-derived.)

// RopeYSet @ 1068:18e0 (FUN_1068_18e0) — y set (map y_set). (the old
//   "set animation name" gloss was name-derived.)

// RopeY2Set @ 1068:1930 (FUN_1068_1930) — y2 set (map y2_set). (the old
//   "get animation type" gloss was name-derived.)

// RopeComposeRect @ 1068:1980 (FUN_1068_1980) — compose rect via
//   ancestor hops that skip synthetic layers (map rope_1980 /
//   compose_rect_1980_ancestor_hop_skips_synthetic_layers; roles node).
//   (the old "set animation type" gloss was name-derived.)

// RopeWrapScan @ 1068:232f (FUN_1068_232f) — wrap scan: forward skip and
//   backward break (map wrap_scan_232f_forward_skip_and_backward_break).
//   (the old "load from resource" gloss was name-derived.)

// FUN_1068_10e1 — SpeedTable @ 1068:10e1 (FUN_1068_10e1) — speed-table
//   fetch (map speed_table_10e1); consumed by SetSpeedTable
//   (FUN_1058_0a2e) in the sprite lane. Referenced here for crosswalk
//   only; entry lives in src/sprite/actor_manager.cpp's law set.

// RopeLineInsert @ 1068:2499 (FUN_1068_2499) — piece-tree line insert
//   (CR-terminated) + per-line rect alloc; wave-23 port from
//   hh16_raw.c:12193-14043 (decomp frame broken — arg surface recovered
//   from callee stack reads: piece@+4, len@+8 in/out, text@+0xc,
//   off@+0x10, spot@+0x14, extent@+0x18) — ledger.
//   (the old "play sound at frame" label was wrong — the law wins.)

// RopeSplitAt @ 1068:3cdd (FUN_1068_3cdd) — rope node split-at-byte-
//   offset; wave-23 1:1 (hh16_raw.c:14044-14325): fresh piece, tail block
//   copy, FUN_1068_17b8 resplit, per-line rect alloc with retry, off==0
//   span-owner inherit, span re-point + empty-span law — ledger.
//   (the old "deserialize from stream" label was wrong — the law wins.)

// RopeLocate @ 1068:4e4e (FUN_1068_4e4e) — char-index -> (x,y,
//   line-height) layout mapper; wave-23 from hh16_raw.c:14326-14501 —
//   ledger. (the old "deep copy" label was wrong — the law wins.)


// ========================================================================
// SEGMENT 1128: Cursors, Regions & Event Surfaces (38 functions)
//
// CAUTION (naming pass): FUN_1128_0000 is a cursor-object allocator
// (hh16_10f0.rs:573 — "allocate a cursor object"; map cursor_alloc_0000),
// not an event queue. The census "Event Queue & Dispatch" header is
// doubtful for the segment as a whole; per-entry identities below remain
// census-grade. [VERIFY]
// ========================================================================

// CursorAlloc @ 1128:0000 (FUN_1128_0000) — allocate a cursor object,
//   returns dx:ax (map cursor_alloc_0000/rgn_0000; ported
//   hh16_10f0.rs:573). (the old "EventQueue: constructor" label was
//   wrong — the law wins.)

// FUN_1128_00xx — remaining functions (census shorthand, no single id):
//   the census's enqueue/dequeue/peek/flush glosses and per-type event
//   handlers. References: "FlushEvents". [UNVERIFIED — census only]


// ========================================================================
// SEGMENT 1038: Callback Table + Borland EH Support (12 functions)
//
// CAUTION (naming pass): FUN_1038_00d0/0105/0131 are the exception-
// active test / eh-pop / eh-end trio (map eh_*; hh16_10f0.rs:617
// "exception-active test", hh16_1110.rs:437 "exception-pending check")
// — the Borland C++ exception machinery lives here alongside whatever
// callback table the census described. The all-callback reading is
// therefore incomplete rather than wholly wrong.
// ========================================================================

// ZeroSlot @ 1038:0000 (FUN_1038_0000) — zero a 10-byte table slot
//   ({word, dword, dword} = 0; map zero_slot_1038_0000; body
//   hh16_raw.c:9010-9038). (the old "Callback: register" label was
//   wrong — the body wins.)

// Invoke @ 1038:0035 (FUN_1038_0035) — ZeroSlot + FUN_1080_0619 dispatch
//   (map invoke_1038_0035; body hh16_raw.c:9040-9054).
//   (the old "Callback: unregister" label was wrong — the body wins.)

// CallbackInvoke @ 1038:0066 (FUN_1038_0066) — traced invoke:
//   FUN_1000_480f trace ("AppEventMessage" format), FUN_1080_0619,
//   ZeroSlot (body hh16_raw.c:9056-9074; census role).

// EhTest @ 1038:00d0 (FUN_1038_00d0) — exception-active test (map
//   eh_test_00d0/exc_check_00d0; ports hh16_10f0.rs:617, hh16_1110.rs:437).
//   (the old "get callback info" label was wrong — the law wins.)

// EhPop @ 1038:0105 (FUN_1038_0105) — exception frame pop (map
//   eh_pop_0105/exc_clear_0105). (the old "set callback info" label was
//   wrong — the law wins.)

// EhEnd @ 1038:0131 (FUN_1038_0131) — exception block end (map
//   eh_end_0131). (the old "get user data" label was wrong — the law
//   wins.)

// GetUserData @ 1038:0167 (FUN_1038_0167) — census role. [VERIFY]

// CallbackValidate @ 1038:01d7 (FUN_1038_01d7) — census role: validates
//   that a callback ID is still registered and hasn't been deleted.
//   References: "callback_deleted__op____d__chan". [VERIFY]

// CallbackEnumerate @ 1038:01fd (FUN_1038_01fd) — census role: iterates
//   all registered callbacks of a given type. References:
//   "CallBack__d__lx___returns". [VERIFY]

// CallbackCount @ 1038:022a (FUN_1038_022a) — census role. [VERIFY]

// CallbackPurge @ 1038:0289 (FUN_1038_0289) — census role: removes all
//   expired callbacks from the table. [VERIFY]

// CallbackDispatch @ 1038:0323 (FUN_1038_0323) — census role: dispatches
//   all pending callbacks of the specified type. [VERIFY]
