/*
 * HH16.EXE — Sprite Renderer & GDI Drawing Primitives
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Wave-64 naming pass (2026-10-19). Evidence lines follow BCPP-STYLE.md:
 * `// <NewName> @ <seg>:<off> (FUN_<seg>_<off>)` — the FUN_ id is the
 * permanent crosswalk. Per the corrected contract, FUN_ ids are PER
 * BINARY: this file covers HH16.EXE only, every port name was validated
 * against hh16_*.rs modules (recomp/crates/hwh-host/src/), and fresh
 * body names come from decomp/hh16_raw.c marked
 * [NAMED 2026-10-19; body at hh16_raw.c:<line>].
 *
 * Two map candidates were MAIN-side junk under the per-binary rule and
 * fell to body evidence: blit_masked (framebuf.rs) for FUN_10f0_3ef8
 * and rects_reset_1118_0d34 (seg10a0.rs) for FUN_1118_0d34.
 *
 * FUN_10a8_030f/0378 and FUN_10f0_0021/02b6/0324 have NO body in
 * hh16_raw.c (census-only rows); their names come from the census role
 * and stay marked [CENSUS-ONLY].
 *
 * Raw Ghidra output: decomp/hh16_raw.c (HH16.EXE),
 *                    decomp/main16_raw.c (MAIN16.DLL)
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 10f0: Core GDI Rendering Engine (89 functions)
// ========================================================================

// The main drawing pipeline. Functions here handle all low-level
// GDI operations: bitmap creation, blitting, palette selection,
// DC management, and pixel-level manipulation.

// OffscreenBufferCreate @ 10f0:0021 (FUN_10f0_0021)
//   [CENSUS-ONLY — no decomp body in hh16_raw.c] census role kept (d).

//   census: FUN_10f0_0021 @ 10f0:0021 — Create offscreen buffer
//   Allocates an offscreen bitmap buffer with the specified size.
//   Returns a far pointer to the buffer handle.

// OffscreenBufferDestroy @ 10f0:0324 (FUN_10f0_0324)
//   [CENSUS-ONLY — no decomp body in hh16_raw.c] census role kept (d).

//   census: FUN_10f0_0324 @ 10f0:0324 — Destroy offscreen buffer
//   Releases an offscreen bitmap and its associated DC.

// PaletteSelectRealize @ 10f0:02b6 (FUN_10f0_02b6)
//   [CENSUS-ONLY — no decomp body in hh16_raw.c] census role kept (d).

//   census: FUN_10f0_02b6 @ 10f0:02b6 — Select palette into DC
//   Selects and realizes the 256-color palette in a DC.

// SpriteLoad @ 10f0:2a0f (FUN_10f0_2a0f)
//   Port name sprite_load_2a0f (hh16_10f0.rs — HH16-owned). Body
//   hh16_raw.c:33149. Census "get bitmap handle from sprite index"
//   was the map's loser candidate.

//   census: FUN_10f0_2a0f @ 10f0:2a0f — Get bitmap handle from sprite index
//   Looks up a sprite bitmap handle by its resource index.

// SpriteReady @ 10f0:2a32 (FUN_10f0_2a32)
//   Port name sprite_ready_2a32 (hh16_10f0.rs). Body hh16_raw.c:33164.

//   census: FUN_10f0_2a32 @ 10f0:2a32 — Create sprite bitmap
//   Creates a new bitmap for a sprite resource.

// SpriteDraw @ 10f0:1651 (FUN_10f0_1651)
//   Port name sprite_draw_1651 (hh16_1020_1018.rs). Body
//   hh16_raw.c:31954 — the BITBLT wrapper (per the src/sprite/
//   actor_manager.cpp 10f0/1020 law: raster op 0xcc0020 pushed
//   immediately before BITBLT).

//   census: FUN_10f0_1651 @ 10f0:1651 — BitBlt (copy bitmap region)
//   Large function (~30 lines). Core bitmap transfer operation.
//   Copies pixels from source DC to destination DC with optional
//   raster operation (SRCCOPY, SRCAND, SRCINVERT, etc.).

// BlitDest @ 10f0:3e52 (FUN_10f0_3e52)
//   Port name blit_dest_3e52 (hh16_10f0.rs). Body hh16_raw.c:33543 —
//   the documented dest-rect builder law (src/sprite/actor_manager.cpp):
//   dest.left/top = viewobj xy + cache[0x14]/[0x16]; w/h from
//   cache[0x0c]/[0x10]; cache[0x1a] != 0 selects the cache[0x18]x[0x1a]
//   sub-rect; src twins at hh16_raw.c:33681-33718.

//   census: FUN_10f0_3e52 @ 10f0:3e52 — Draw sprite at position
//   Draws a sprite bitmap at the specified (x,y) coordinates.
//   Handles transparent blitting using mask regions.

// BlitAnimated @ 10f0:3ef8 (FUN_10f0_3ef8)
//   [NAMED 2026-10-19; body at hh16_raw.c:33576] animated blit variant:
//   cache id +0x2c must match the 1020:0000 lookup, dest rect built via
//   FUN_10f0_3e52, then dest = xy + cache[0x30]/[0x34] - cache[0x1c]/
//   [0x20] (right/bottom via +0x38/+0x3c — the actor_manager.cpp law),
//   clipped against the dirty rect param_3; returns 0x100 when any part
//   is visible. The map candidate blit_masked belongs to MAIN16
//   (framebuf.rs) and was discarded under the per-binary rule.

//   census: FUN_10f0_3ef8 @ 10f0:3ef8 — Load and draw sprite from resource
//   Loads a sprite image from the resource file and renders it
//   immediately. Used for uncached sprite rendering.
//   References: "Attempt_to_load_sprite_image"
//   (wave-64: that string belongs to other functions — see
//   hh16_raw.c:21235/30608/32125/34691 — not this id.)

// StageVisible @ 10f0:4eed (FUN_10f0_4eed)
//   Port name stage_visible_4eed (hh16_1020_1018.rs, hh16_10f0.rs).
//   Body hh16_raw.c:33825. Census "get sprite image size" lost to the
//   map name.

//   census: FUN_10f0_4eed @ 10f0:4eed — Get sprite image size
//   Returns the dimensions (width, height) of a loaded sprite.

// [PLACEHOLDER — not decompiled ids] FUN_10f0_00xx — Additional GDI
//   functions (get/set pixel, line draw, flood fill, stretch blit,
//   palette operations, mask blitting, DC state save/restore, bitmap
//   info queries, etc.) — census survey block, kept for history.


// ========================================================================
// SEGMENT 10a8: Sprite Management (38 functions)
// ========================================================================

// Handles sprite lifecycle: creation, activation, text overlay,
// size changes, and resource management for individual sprites.

// SpriteCtor @ 10a8:030f (FUN_10a8_030f)
//   [CENSUS-ONLY — no decomp body in hh16_raw.c] census role kept (d).

//   census: FUN_10a8_030f @ 10a8:030f — Sprite: constructor
//   Large function (~30 lines). Initializes a new sprite object
//   with default properties (position, size, visibility).

// SpriteDtor @ 10a8:0378 (FUN_10a8_0378)
//   [CENSUS-ONLY — no decomp body in hh16_raw.c] census role kept (d).

//   census: FUN_10a8_0378 @ 10a8:0378 — Sprite: destructor
//   Releases sprite resources including bitmap handles and mask regions.

// ReallocA8 @ 10a8:03b1 (FUN_10a8_03b1)
//   Port name realloc_a8_03b1 (hh16_10f8.rs — HH16-owned, kept per map
//   priority). Body hh16_raw.c:24134 — three-argument api relay: HH16
//   stack check (1000:41cb), MAIN16 text/token band (1120:0e6c), then
//   1038:01fd; roles hint "size". The census claims (activate in scene,
//   "ActivateSprite__non_text_sprite" reference) belong to other ids —
//   that string is used at hh16_raw.c:34691, not here.

//   census: FUN_10a8_03b1 @ 10a8:03b1 — Sprite: activate in scene
//   Large function (~30 lines). Makes a sprite visible and active
//   in the current scene. Loads the sprite image if not cached.
//   References: "ActivateSprite__non_text_sprite"

// [PLACEHOLDER — not decompiled ids] FUN_10a8_0xxx — Sprite property
//   accessors: get/set image_id, position, size, scale, visible, text,
//   font, color, z-order, clip region, hit test, draw, etc. — census
//   survey block, kept for history.


// ========================================================================
// SEGMENT 1100: Rectangle Operations (9 functions)
// ========================================================================

// Rectangle arithmetic for dirty region tracking and hit testing.

// RectStore @ 1100:0073 (FUN_1100_0073)
//   Port name rect_store_0073 (hh16_1020_1018.rs — HH16-owned). Body
//   hh16_raw.c:34946 CONFIRMS the census RectUnion law: bounding-box
//   merge (min left/top, max right/bottom) with empty-rect handling —
//   an all-zero input rect copies the other rect instead.

//   census: FUN_1100_0073 @ 1100:0073 — RectUnion (merge two rectangles)
//   Computes the bounding rectangle that encloses both input rects.
//   Used to merge dirty regions for efficient repainting.

// [PLACEHOLDER — not decompiled ids] FUN_1100_00xx — Additional rect
//   operations: RectIntersect, RectSubtract, RectContains, RectIsEmpty,
//   RectOffset, RectCopy, RectSet, RectEqual — census survey block.


// ========================================================================
// SEGMENT 1118: Rectangle & Clipping Operations (12 functions)
//
// Wave-64 audit: the map's rects_* family (HH16-owned in
// hh16_1128_10c0.rs) shows these are plain RECT operations for the
// dirty-rectangle pipeline, not Win16 GDI RGNs; census labels kept as
// history where they differ.
// ========================================================================

// RectsInit @ 1118:0c32 (FUN_1118_0c32)
//   Port name rects_init_1118_0c32 (hh16_1128_10c0.rs). Body
//   hh16_raw.c:39075 (24 lines). Census "CreateRectRgn" kept below.

//   census: FUN_1118_0c32 @ 1118:0c32 — CreateRectRgn
//   Creates a rectangular GDI region.

// RectUnion @ 1118:0d34 (FUN_1118_0d34)
//   [NAMED 2026-10-19; body at hh16_raw.c:39143] bounding-box union of
//   two rects into an out rect (min left/top, max right/bottom). The
//   map candidate rects_reset_1118_0d34 belongs to MAIN16 (seg10a0.rs)
//   and was discarded under the per-binary rule; census "DeleteRgn"
//   was wrong.

//   census: FUN_1118_0d34 @ 1118:0d34 — DeleteRgn
//   Deletes a GDI region and frees its resources.

// RectsIntersect @ 1118:0de0 (FUN_1118_0de0)
//   Port name rects_intersect_1118_0de0 (hh16_1128_10c0.rs,
//   hh16_tails.rs). Body hh16_raw.c:39198 (62 lines, three rects) —
//   intersection test for the dirty-rect optimization.

//   census: FUN_1118_0de0 @ 1118:0de0 — RectInRegion (hit test)
//   Tests if a rectangle intersects with a region.
//   Used for dirty rectangle optimization — only redraw sprites
//   whose regions intersect the dirty area.

// RectsEmpty @ 1118:0ed5 (FUN_1118_0ed5)
//   Port name rects_empty_1118_0ed5 (hh16_1128_10c0.rs). Body
//   hh16_raw.c:39260 (24 lines, single rect; port tests pin signed
//   compares). Census "RectVisible" kept below.

//   census: FUN_1118_0ed5 @ 1118:0ed5 — RectVisible
//   Tests if any part of a rectangle is visible (not clipped).

// [PLACEHOLDER — not decompiled ids] FUN_1118_0xxx — Additional region
//   operations: CombineRgn, SetRectRgn, OffsetRgn, GetRgnBox, EqualRgn,
//   CreatePolyRgn, PtInRegion, etc. — census survey block.
