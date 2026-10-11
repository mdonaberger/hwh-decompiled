/*
 * MAIN16.DLL — Actor/Character Sprite Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1058, 10b8, 10c0, 10d0, 10d8
 * (plus HH16.EXE segments 10f0/1020, where the actual blit renderer lives)
 *
 * Annotations corrected 2026-10-09 after assembly-level verification;
 * identities marked [VERIFY] remain speculative.
 *
 * Verified contents of this area:
 *   - Small vtable-based OOP objects: 10-byte and 15-byte constructors in
 *     segment 1058, a 0x1c-byte constructor in segment 10c0, and matching
 *     refcounted destructors (refcount lives at DS:0x10).
 *   - ActorToken fields +0x41/+0x43 hold a FAR POINTER (offset:segment)
 *     into the character database; several accessors return a pointer
 *     computed as DB_offset + 0x40 (byte offset 64 INTO the DB record).
 *   - Simple multi-field setters (e.g. FUN_10d0_1d7b: fields +0x23/+0x27).
 *
 * NOTE: the sprite blit engine is NOT in MAIN16.DLL — it lives in
 * HH16.EXE segments 10f0 (GDI renderer) and 1020 (on-screen ViewObj).
 * See "SEGMENT 10f0/1020 (HH16.EXE): the actual renderer" below.
 *
 * String references: none. The strings once listed here do NOT belong to
 * this area — "Actor__getExpression_failed" is referenced by
 * FUN_1190_0f4b (main16_raw.c:34350), "_becomes_visible" /
 * "_becomes_invisible" by FUN_1158_2daa (30237), "_faces" by
 * FUN_1138_1213 (22603), and "Pose_type_doesn_t_match_its_ID" by
 * FUN_1148_1e81 (25429). All four live outside the segments below.
 *
 * Raw Ghidra output: decomp/main16_raw.c (MAIN16.DLL),
 *                    decomp/hh16_raw.c (HH16.EXE)
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 10f0/1020 (HH16.EXE): the actual renderer
//
// The per-actor blit math. Pure translation — there is NO scaling and
// no StretchBlt anywhere in hh16_raw.c.
//
//   FUN_10f0_3e52 (hh16_raw.c:33546-33571) — dest-rect builder:
//       dest.left = viewobj_x + cache[0x14]
//       dest.top  = viewobj_y + cache[0x16]
//       width/height from cache[0x0c]/cache[0x10]; when cache[0x1a] != 0
//       a sub-rect (cache[0x18] x cache[0x1a]) is used instead.
//     Src-rect twins: hh16_raw.c:33681-33718.
//
//   FUN_10f0_3ef8 (hh16_raw.c:33609-33636) — animated variant:
//       dest = xy + cache[0x30]/cache[0x34] − cache[0x1c]/cache[0x20]
//
//   The blit itself pushes raster op 0xcc0020 (SRCCOPY family) immediately
//   before BITBLT (hh16_raw.c:21718-21756).
// ========================================================================

// ========================================================================
// SEGMENT 1058: Actor Token Management (35 functions)
//
// The core actor/character representation. Each character in a scene
// is represented as an ActorToken whose fields +0x41/+0x43 form a far
// pointer (offset:segment) into the character database. Several
// "property" accessors on this object are actually indexed lookups
// into far lists owned by that DB record.
// ========================================================================

// FUN_1058_025c @ 1058:025c — ActorToken: constructor [VERIFY]
//   Large function (~60 lines). Allocates and initializes actor token.

// FUN_1058_054d @ 1058:054d — ActorToken: destructor [VERIFY]
//   Large function (~70 lines). Cleans up actor resources.

// FUN_1058_0641 @ 1058:0641 — ActorToken: get sprite ID [VERIFY]
// FUN_1058_066b @ 1058:066b — ActorToken: set sprite ID [VERIFY]
// FUN_1058_069c @ 1058:069c — ActorToken: field getter at +0x45
// FUN_1058_06bc @ 1058:06bc — ActorToken: field getter at +0x45 (duplicate)
//   SUSPICIOUS: both bodies are the identical one-liner
//   `return *(undefined2*)((int)param_1+0x45);`
//   (main16_raw.c:11213 and 11227). Two same-body functions where the
//   old annotations claimed "get x"/"set x" — at most one can be a
//   setter, and neither writes anything. Likely both read the same
//   field (one may be a stale/virtual-slot thunk). [VERIFY]

// FUN_1058_06dc @ 1058:06dc — ActorToken: get y position [VERIFY]
// FUN_1058_06fc @ 1058:06fc — ActorToken: set y position [VERIFY]
// FUN_1058_071c @ 1058:071c — ActorToken: get z-order (depth) [VERIFY]

// FUN_1058_0740 @ 1058:0740 — ActorToken: set z-order [VERIFY]
// FUN_1058_0764 @ 1058:0764 — ActorToken: get orientation [VERIFY]
//   Returns left/right facing direction.

// FUN_1058_0784 @ 1058:0784 — ActorToken: set orientation [VERIFY]

// FUN_1058_07a4 @ 1058:07a4 — ActorToken: get character-DB list pointer
//   Body (main16_raw.c:11320-11330):
//       return *(int*)((int)param_1 + 0x41) + 0x40;
//   The old "+64 pixels" reading was WRONG. token+0x41/+0x43 is a FAR
//   POINTER (offset:segment) to a character-DB record; +0x40 is byte
//   offset 64 INTO that DB record, not a pixel value.
//   Proof: setter FUN_1058_0ad1 below passes (list_offset+0x40,
//   list_segment, index) to FUN_10b8_0ec1, and FUN_1018_1427
//   (main16_raw.c:7328-7343) dereferences this return value as a list
//   pointer. FUN_1058_1176 has the identical body (11459-11466).

// FUN_1058_0a2e @ 1058:0a2e — ActorToken: guarded far-list fetch [VERIFY]
//   (previously mis-annotated "set scale factor", then conflated with
//   FUN_1058_0ad1 below)
//   main16_raw.c:11334-11355. If *(int*)(this+0x17) != 0, calls
//   FUN_1068_10e1(*(u16*)(this+0x41), *(u16*)(this+0x43), param_2) —
//   the character-DB far pointer passed through UNBIASED (no +0x40) —
//   and caches the returned far pointer at +0x55/+0x57. Semantics of
//   the FUN_1068_10e1 fetch itself are unverified.

// FUN_1058_0ad1 @ 1058:0ad1 — ActorToken: set indexed DB-list entry
//   (previously mis-annotated "set scale factor", then "get expression")
//   main16_raw.c:11359-11380 (FUN_10b8_0ec1 call at 11375-11376).
//   Stores the index at +0x31, then calls
//   FUN_10b8_0ec1(*(int*)(this+0x41)+0x40, *(u16*)(this+0x43), index)
//   and caches the returned far pointer at +0x51/+0x53. This is the
//   proof that +0x41/+0x43 is a far pointer into the character DB and
//   that +0x40 is a byte offset INTO the DB record.

// FUN_1058_0b27 @ 1058:0b27 — ActorToken: two-field setter [VERIFY]
//   main16_raw.c:11384-11398. Writes the far pair param_2 to
//   +0x39/+0x3b and nothing else. Previously guessed "set expression";
//   the body shows no expression logic.

// FUN_1058_0b95 @ 1058:0b95 — ActorToken: read byte +0x3e [VERIFY]
//   main16_raw.c:11402-11412. One-liner getter. Previously guessed
//   "get visible flag", but +0x3e is the same field FUN_1058_1236
//   writes as the talking flag, so that guess is doubtful.

// FUN_1058_0bb1 @ 1058:0bb1 — ActorToken: bounds-checked indexed
//   DB-list getter
//   (previously mis-annotated "set visible flag")
//   main16_raw.c:11416-11437. Returns 0 unless
//   0 <= idx < *(u32*)(*(int*)(this+0x41) + 0x44); otherwise fetches
//   FUN_10b8_0ec1(*(int*)(this+0x41)+0x40, *(u16*)(this+0x43), idx).
//   The element count lives at DB_record+0x44 — further confirmation
//   of the far-pointer/DB-record layout.

// FUN_1058_1148 @ 1058:1148 — ActorToken: invalidate display [VERIFY]
//   Triggers redraw of the actor's visual representation.

// FUN_1058_1176 @ 1058:1176 — ActorToken: get character-DB list pointer
//   Identical body to FUN_1058_07a4 (main16_raw.c:11459-11466):
//       return *(int*)((int)param_1 + 0x41) + 0x40;
//   Far pointer into the character DB; +0x40 is a byte offset into the
//   DB record — NOT "position + 64 pixels" as previously annotated.
//   FUN_1018_1427 (main16_raw.c:7328-7343) uses the result as a list
//   pointer (element count at +4, elements via FUN_10b8_0f0e).

// FUN_1058_11df @ 1058:11df — ActorToken: get mouth position [VERIFY]
//   Returns *(offset + 0x37) — used for speech bubble placement.

// FUN_1058_11fb @ 1058:11fb — ActorToken: get eye position [VERIFY]
//   Returns *(offset + 0x35) — used for gaze direction.

// FUN_1058_1217 @ 1058:1217 — ActorToken: set mouth position [VERIFY]

// FUN_1058_1236 @ 1058:1236 — ActorToken: set talking state [VERIFY]
//   Sets offset 0x3E to the talking flag. If cleared, resets
//   mouth and eye positions to default (0xFC19).

// FUN_1058_1986 @ 1058:1986 — 10-byte object CONSTRUCTOR
//   (previously mis-annotated "render to scene")
//   main16_raw.c:11536. Allocates via FUN_1000_402a(10) at 11554 and
//   stores vtable pointers at 11559-11560. It draws nothing.

// FUN_1058_1a58 @ 1058:1a58 — ActorToken: update animation frame [VERIFY]
// FUN_1058_1a8e @ 1058:1a8e — ActorToken: advance animation [VERIFY]
// FUN_1058_1ac4 @ 1058:1ac4 — ActorToken: get animation state [VERIFY]
// FUN_1058_1b29 @ 1058:1b29 — ActorToken: set animation state [VERIFY]
// FUN_1058_1b6f @ 1058:1b6f — ActorToken: get animation speed [VERIFY]
// FUN_1058_1bb9 @ 1058:1bb9 — ActorToken: set animation speed [VERIFY]

// FUN_1058_1c58 @ 1058:1c58 — 15-byte object CONSTRUCTOR
//   (previously mis-annotated "complex render")
//   main16_raw.c:11728. Allocates via FUN_1000_402a(0xf) and stores
//   vtable pointers, like FUN_1058_1986 but for a 15-byte object.

// FUN_1058_1d01 @ 1058:1d01 — DESTRUCTOR
//   (previously mis-annotated "get bounding rect")
//   main16_raw.c:11769. Decrements the refcount at DS:0x10 (11779) and
//   conditionally frees the object. Returns nothing.

// FUN_1058_1e34 @ 1058:1e34 — ActorToken: hit test [VERIFY]
//   Large function (~30 lines). Tests if a point is within the actor.

// FUN_1058_1ea6 @ 1058:1ea6 — ActorToken: serialize to stream [VERIFY]


// ========================================================================
// SEGMENT 10b8: Actor Base Class (11 functions)
//
// Base class for all scene objects. Provides vtable management,
// reference counting, and basic lifecycle operations. FUN_10b8_0ec1 /
// FUN_10b8_0f0e are the indexed far-list accessors used with the
// character-DB pointers returned by FUN_1058_07a4 / FUN_1058_1176.
// ========================================================================

// FUN_10b8_0575 @ 10b8:0575 — ActorBase: constructor [VERIFY]
//   Large function (~50 lines). Initializes base actor properties.

// FUN_10b8_0727 @ 10b8:0727 — ActorBase: destructor [VERIFY]
// FUN_10b8_07a5 @ 10b8:07a5 — ActorBase: get vtable [VERIFY]
// FUN_10b8_0ad0 @ 10b8:0ad0 — ActorBase: set vtable [VERIFY]
// FUN_10b8_0c20 @ 10b8:0c20 — ActorBase: add reference [VERIFY]
// FUN_10b8_0c62 @ 10b8:0c62 — ActorBase: release reference [VERIFY]
// FUN_10b8_0cba @ 10b8:0cba — ActorBase: get reference count [VERIFY]
// FUN_10b8_0d20 @ 10b8:0d20 — ActorBase: initialize from resource [VERIFY]
//   Large function (~25 lines). Loads actor data from .RF resource.

// FUN_10b8_0d78 @ 10b8:0d78 — ActorBase: deep copy [VERIFY]
//   Large function (~25 lines). Clones actor properties.

// FUN_10b8_0ec1 @ 10b8:0ec1 — indexed far-list accessor
//   Takes (list_offset, list_segment, index) and returns a far pointer.
//   Called by FUN_1058_0ad1 and FUN_1058_0bb1 with the character-DB
//   base plus offset 0x40; role as indexed fetch is evidenced, exact
//   semantics [VERIFY].

// FUN_10b8_0f0e @ 10b8:0f0e — indexed far-list accessor [VERIFY]
//   Called by FUN_1018_1427 (main16_raw.c:7328-7343) with the list
//   pointer returned by FUN_1058_1176.


// ========================================================================
// SEGMENT 10c0: Character Positioning (9 functions)
//
// CAUTION: most identities in this segment are guesses from function
// names. Only FUN_10c0_02d8 (destructor) and FUN_10c0_0331 (0x1c-byte
// constructor) are assembly-verified. The "interpolate" and "snap to
// grid" annotations below are unverified speculation. [VERIFY]
// ========================================================================

// FUN_10c0_025c @ 10c0:025c — CharacterPos: constructor [VERIFY]
// FUN_10c0_02d8 @ 10c0:02d8 — DESTRUCTOR
//   (previously mis-annotated "get screen coordinates")
//   main16_raw.c:16867. Decrements the refcount at DS:0x10 and
//   conditionally frees via FUN_1000_3f8a. No coordinate math.

// FUN_10c0_0331 @ 10c0:0331 — 0x1c-byte CONSTRUCTOR
//   (previously mis-annotated "set screen coordinates")
//   main16_raw.c:16895. Allocates via FUN_1000_402a(0x1c) and stores
//   vtable pointers. Not a coordinate converter.

// FUN_10c0_0667 @ 10c0:0667 — CharacterPos: interpolate position [VERIFY]
//   UNVERIFIED speculation (name-derived). The body has not been checked
//   against any movement/interpolation behavior.

// FUN_10c0_0c55 @ 10c0:0c55 — CharacterPos: get facing direction [VERIFY]
// FUN_10c0_0dd0 @ 10c0:0dd0 — CharacterPos: set facing direction [VERIFY]
//   References: "_faces"

// FUN_10c0_0e7f @ 10c0:0e7f — CharacterPos: get movement bounds [VERIFY]
//   UNVERIFIED speculation (name-derived).

// FUN_10c0_0ff3 @ 10c0:0ff3 — CharacterPos: update position [VERIFY]
//   UNVERIFIED speculation (name-derived). Complex ~240-line function;
//   the "path interpolation, easing, boundary checking" description is
//   unconfirmed.

// FUN_10c0_136d @ 10c0:136d — CharacterPos: snap to grid [VERIFY]
//   UNVERIFIED speculation (name-derived).


// ========================================================================
// SEGMENT 10d0: Actor/Character Management (17 functions)
//
// High-level actor management. Identities are name-derived unless noted;
// only FUN_10d0_1d7b is assembly-verified. [VERIFY] on the rest.
// ========================================================================

// FUN_10d0_06d8 @ 10d0:06d8 — ActorManager: create character [VERIFY]
//   Large function (~30 lines). Creates a new character actor.

// FUN_10d0_075a @ 10d0:075a — ActorManager: destroy character [VERIFY]
//   Large function (~30 lines). Removes a character from the scene.

// FUN_10d0_0c6a @ 10d0:0c6a — ActorManager: get character by name [VERIFY]
// FUN_10d0_0cc2 @ 10d0:0cc2 — ActorManager: get character by index [VERIFY]

// FUN_10d0_12da @ 10d0:12da — ActorManager: load sprite resource [VERIFY]
//   Large function (~15 lines). Loads a sprite from ACTORS*.RF.

// FUN_10d0_1594 @ 10d0:1594 — ActorManager: get sprite frame count [VERIFY]
// FUN_10d0_1698 @ 10d0:1698 — ActorManager: get sprite frame [VERIFY]
//   Large function (~25 lines). Returns pixel data for a frame.

// FUN_10d0_1706 @ 10d0:1706 — ActorManager: set animation sequence [VERIFY]
//   Large function (~35 lines). Sets the actor's animation frames.

// FUN_10d0_18b2 @ 10d0:18b2 — ActorManager: get pose list [VERIFY]
//   Large function (~85 lines!). Returns available poses for a character.

// FUN_10d0_1968 @ 10d0:1968 — ActorManager: get expression list [VERIFY]
//   Large function (~340 lines!). THE LARGEST FUNCTION in this group.
//   The "returns all available expressions" reading is name-derived.

// FUN_10d0_1a18 @ 10d0:1a18 — ActorManager: get mood list [VERIFY]
// FUN_10d0_1a68 @ 10d0:1a68 — ActorManager: validate pose [VERIFY]
//   Name-derived. NOTE: the "Pose_type_doesn_t_match_its_ID" string is
//   NOT referenced here — it is used by FUN_1148_1e81 (an editor
//   recorder in segment 1148) at main16_raw.c:25429.

// FUN_10d0_1ae2 @ 10d0:1ae2 — ActorManager: complex sprite lookup [VERIFY]
//   Large function (~150 lines!). Name-derived; the "searches sprite
//   database" reading is unconfirmed.

// FUN_10d0_1c36 @ 10d0:1c36 — ActorManager: update all actors [VERIFY]
//   Large function (~30 lines). Name-derived.

// FUN_10d0_1c99 @ 10d0:1c99 — ActorManager: render all actors [VERIFY]
// FUN_10d0_1ce0 @ 10d0:1ce0 — ActorManager: get actor at point [VERIFY]
//   Large function (~25 lines). Name-derived.

// FUN_10d0_1d7b @ 10d0:1d7b — two-field setter
//   (previously mis-annotated "sort by z-order")
//   main16_raw.c:18014. Body is exactly:
//       *(undefined4*)((int)param_1 + 0x23) = param_2;
//       *(undefined4*)((int)param_1 + 0x27) = param_3;
//   Writes two 32-bit fields (likely a far pointer pair). No sorting.


// ========================================================================
// SEGMENT 10d8: Actor Utility (3 functions)
//
// All identities name-derived. [VERIFY]
// ========================================================================

// FUN_10d8_0039 @ 10d8:0039 — ActorUtils: calculate sprite bounds [VERIFY]
//   Large function (~25 lines). Computes bounding box from sprite data.

// FUN_10d8_02e2 @ 10d8:02e2 — ActorUtils: load sprite mask [VERIFY]
//   Note: the Im08 mask section this would parse is a per-row scan-span
//   list ((left,right) pairs, terminated by 0x7fff) — NOT a QuickDraw
//   region as the old notes claimed.

// FUN_10d8_0f96 @ 10d8:0f96 — ActorUtils: create sprite cache [VERIFY]
//   Large function (~25 lines). Name-derived.
