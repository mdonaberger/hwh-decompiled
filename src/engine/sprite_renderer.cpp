/*
 * HH16.EXE — Sprite Renderer & GDI Drawing Primitives
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 10f0 (89 functions), 10a8 (38 functions),
 *                  1100 (9 functions), 1118 (12 functions)
 *
 * The sprite rendering subsystem handles all GDI-based drawing
 * operations for Hollywood High. This includes:
 *   - Bitmap loading and caching (sprite image management)
 *   - Sprite blitting (transparent bitmap copying)
 *   - Region-based clipping (dirty rectangle optimization)
 *   - Palette management (256-color indexed)
 *   - Image scaling and transformation
 *
 * Segment 10f0 is the largest — the core GDI rendering engine.
 * Segment 10a8 handles sprite-specific operations (activation,
 * text overlay, size management).
 * Segment 1100 provides rectangle arithmetic operations.
 * Segment 1118 handles region/clip operations.
 *
 * String references:
 *   "ActivateSprite__non_text_sprite"
 *   "ReplaceSpriteText__non_text_sprite"
 *   "ConvertSpriteTextRange__non_text"
 *   "SetSpriteSize__non_text_sprite"
 *   "SpriteDoCmd__non_text_sprite"
 *   "FreeSpriteCache"
 *   "Attempt_to_load_sprite_image"
 *   "UpdateSpriteRgnFromImage__sprite"
 *   "AllocateCacheData_sufficient_cache"
 *   "Refresh_gFinal___Causes_Refresh_Window"
 *   "ScanRgnRects"
 *
 * Raw Ghidra output: decomp/hh16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 10f0: Core GDI Rendering Engine (89 functions)
// ========================================================================

// The main drawing pipeline. Functions here handle all low-level
// GDI operations: bitmap creation, blitting, palette selection,
// DC management, and pixel-level manipulation.

// FUN_10f0_0021 @ 10f0:0021 — Create offscreen buffer
//   Allocates an offscreen bitmap buffer with the specified size.
//   Returns a far pointer to the buffer handle.

// FUN_10f0_0324 @ 10f0:0324 — Destroy offscreen buffer
//   Releases an offscreen bitmap and its associated DC.

// FUN_10f0_02b6 @ 10f0:02b6 — Select palette into DC
//   Selects and realizes the 256-color palette in a DC.

// FUN_10f0_2a0f @ 10f0:2a0f — Get bitmap handle from sprite index
//   Looks up a sprite bitmap handle by its resource index.

// FUN_10f0_2a32 @ 10f0:2a32 — Create sprite bitmap
//   Creates a new bitmap for a sprite resource.

// FUN_10f0_1651 @ 10f0:1651 — BitBlt (copy bitmap region)
//   Large function (~30 lines). Core bitmap transfer operation.
//   Copies pixels from source DC to destination DC with optional
//   raster operation (SRCCOPY, SRCAND, SRCINVERT, etc.).

// FUN_10f0_3e52 @ 10f0:3e52 — Draw sprite at position
//   Draws a sprite bitmap at the specified (x,y) coordinates.
//   Handles transparent blitting using mask regions.

// FUN_10f0_3ef8 @ 10f0:3ef8 — Load and draw sprite from resource
//   Loads a sprite image from the resource file and renders it
//   immediately. Used for uncached sprite rendering.
//   References: "Attempt_to_load_sprite_image"

// FUN_10f0_4eed @ 10f0:4eed — Get sprite image size
//   Returns the dimensions (width, height) of a loaded sprite.

// FUN_10f0_00xx — Additional GDI functions (get/set pixel, line draw,
//   flood fill, stretch blit, palette operations, mask blitting,
//   DC state save/restore, bitmap info queries, etc.)
//   Total: ~89 functions covering the full GDI rendering pipeline.


// ========================================================================
// SEGMENT 10a8: Sprite Management (38 functions)
// ========================================================================

// Handles sprite lifecycle: creation, activation, text overlay,
// size changes, and resource management for individual sprites.

// FUN_10a8_030f @ 10a8:030f — Sprite: constructor
//   Large function (~30 lines). Initializes a new sprite object
//   with default properties (position, size, visibility).

// FUN_10a8_0378 @ 10a8:0378 — Sprite: destructor
//   Releases sprite resources including bitmap handles and mask regions.

// FUN_10a8_03b1 @ 10a8:03b1 — Sprite: activate in scene
//   Large function (~30 lines). Makes a sprite visible and active
//   in the current scene. Loads the sprite image if not cached.
//   References: "ActivateSprite__non_text_sprite"

// FUN_10a8_0xxx — Sprite property accessors:
//   get/set image_id, get/set position, get/set size, get/set scale,
//   get/set visible, get/set text, get/set font, get/set color,
//   get/set z-order, get/set clip region, hit test, draw, etc.


// ========================================================================
// SEGMENT 1100: Rectangle Operations (9 functions)
// ========================================================================

// Rectangle arithmetic for dirty region tracking and hit testing.

// FUN_1100_0073 @ 1100:0073 — RectUnion (merge two rectangles)
//   Computes the bounding rectangle that encloses both input rects.
//   Used to merge dirty regions for efficient repainting.

// FUN_1100_00xx — Additional rect operations:
//   RectIntersect, RectSubtract, RectContains, RectIsEmpty,
//   RectOffset, RectCopy, RectSet, RectEqual.


// ========================================================================
// SEGMENT 1118: Region & Clipping Operations (12 functions)
// ========================================================================

// Win16 region management for sprite transparency and clipping.

// FUN_1118_0c32 @ 1118:0c32 — CreateRectRgn
//   Creates a rectangular GDI region.

// FUN_1118_0d34 @ 1118:0d34 — DeleteRgn
//   Deletes a GDI region and frees its resources.

// FUN_1118_0de0 @ 1118:0de0 — RectInRegion (hit test)
//   Tests if a rectangle intersects with a region.
//   Used for dirty rectangle optimization — only redraw sprites
//   whose regions intersect the dirty area.

// FUN_1118_0ed5 @ 1118:0ed5 — RectVisible
//   Tests if any part of a rectangle is visible (not clipped).

// FUN_1118_0xxx — Additional region operations:
//   CombineRgn, SetRectRgn, OffsetRgn, GetRgnBox, EqualRgn,
//   CreatePolyRgn, PtInRegion, etc.
