/*
 * HH16.EXE — Scene Composition & Object Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1020 (29 functions), 10a0 (52 functions),
 *                  10b0 (35 functions), 10c0 (34 functions),
 *                  10d0 (27 functions), 1018 (19 functions)
//
 * The scene composition engine manages the visual scene hierarchy
 * in Hollywood High. A scene contains:
 *   - Background layers (static images)
 *   - Actor sprites (animated characters with expressions)
 *   - Text overlays (speech bubbles, labels)
 *   - Spot resources (clickable hotspots)
 *
 * The engine maintains a linked list of scene objects, each with
 * position, size, z-order, visibility, and type-specific properties.
 * On each frame, it:
 *   1. Processes the dirty rectangle list
 *   2. Redraws affected scene objects in z-order
 *   3. Composites the result to the offscreen buffer
 *   4. Flips the buffer to the window
 *
 * String references:
 *   "Too_many_rects_in_one_time_slice"
 *   "No_room_for_animation_record"
 *   "AdjustColorTable_indicates_ctbl_a"
 *   "Couldn_t_find_spot_resource"
 *   "Couldn_t_find_preloaded_spot"
 *   "ShowSpriteAtSpot_2"
 *   "FindSpot_1" / "FindNearestSpot_1"
 *   "BEGIN_NEW/END_NEW", "BEGIN_SHOW/END_SHOW"
 *   "BEGIN_HIDE/END_HIDE", "BEGIN_DISPOSE/END_DISPOSE"
 *   "Monaco", "Helvetica" (font configuration)
 *   "Sizes_are_different"
 *   "0123456789ABCDEFid_hd"
 *
 * Raw Ghidra output: decomp/hh16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1020: Scene Rendering Pipeline (29 functions)
// ========================================================================

// The main scene rendering pipeline. Manages the linked list of
// scene objects and the dirty rectangle system for efficient updates.

// FUN_1020_0000 @ 1020:0000 — Scene: get frame counter
//   Returns the current frame counter (*(0xff0)). Incremented each
//   time the scene is redrawn.

// FUN_1020_01b0 @ 1020:01b0 — SceneObject: draw
//   Large function. Draws a single scene object at its position.
//   Calls FUN_10f0_3e52 (sprite render) for the object's image,
//   then FUN_1118_0de0 (clip check) for the object's mask.

// FUN_1020_020e @ 1020:020e — SceneObject: draw with size check
//   Draws an object and verifies the size matches expected dimensions.
//   References: "Sizes_are_different"

// FUN_1020_03da @ 1020:03da — SceneObject: rect containment test
//   Tests if one scene object's rect is fully contained in another.
//   Used for z-order clipping optimization.

// FUN_1020_0779 @ 1020:0779 — SceneObject: mark dirty
//   Marks the object as needing redraw. Sets the dirty flag at
//   offset 0x2E and increments the scene's dirty counter.

// FUN_1020_07bc @ 1020:07bc — SceneObject: set position
//   Sets the object's screen position, marking it dirty.

// FUN_1020_083c @ 1020:083c — SceneObject: set position (with redraw)
//   Large function. Updates position and triggers redraw if the
//   position actually changed (avoids redundant redraws).

// FUN_1020_08ae @ 1020:08ae — SceneObject: move by offset
//   Moves the object by (dx, dy) pixels relative to current position.

// FUN_1020_08e4 @ 1020:08e4 — SceneObject: set position from image
//   Sets position using coordinates stored in the object's image data.

// FUN_1020_0c15 @ 1020:0c15 — SceneObject: get property (generic)
//   Large function (~70 lines). Generic property accessor. Uses the
//   object type to dispatch to the correct property getter.

// FUN_1020_0c86 @ 1020:0c86 — SceneObject: reset dirty flag
//   Clears the dirty counter after all objects have been redrawn.

// FUN_1020_0ca3 @ 1020:0ca3 — DirtyRect: add/update rectangle
//   Large function (~80 lines). Adds a dirty rectangle to the tracking
//   list. If the rectangle overlaps an existing one, merges them.
//   Limits to 100 rectangles before raising:
//   "Too_many_rects_in_one_time_slice"

// FUN_1020_0eb7 @ 1020:0eb7 — Scene: full render pass
//   Large function (~200 lines). The main rendering pipeline:
//     1. Initialize dirty rect list
//     2. Walk scene object linked list
//     3. For each dirty object: redraw to offscreen buffer
//     4. Merge dirty rects to minimize blit operations
//     5. Blit dirty regions from gFinal to window
//   This is called every frame from the timer callback.

// FUN_1020_10b0 @ 1020:10b0 — Scene: render (public entry)
//   Public entry point for scene rendering. Calls FUN_1020_0eb7.

// FUN_1020_10c9 @ 1020:10c9 — Scene: initialize sprite layers
//   Large function (~90 lines). Creates the sprite layer structure
//   for a scene. Sets up background layers, actor layers, and
//   text overlay layers. Allocates offscreen buffers per layer.

// FUN_1020_128c @ 1020:128c — Scene: render all layers
//   Large function (~20 lines). Renders all sprite layers, checking
//   visibility and clipping before drawing each layer.

// FUN_1020_1321 @ 1020:1321 — DirtyRect: compute bounding region
//   Large function (~80 lines). Computes the minimum bounding
//   rectangle that covers all dirty regions. Used for the final
//   BitBlt from offscreen buffer to window.

// FUN_1020_13c3 @ 1020:13c3 — Scene: add scene object
//   Adds a new object to the scene's linked list.

// FUN_1020_13f3 @ 1020:13f3 — Scene: remove scene object
//   Removes an object from the scene's linked list.

// FUN_1020_1412 @ 1020:1412 — Scene: reorder by z-depth
//   Large function (~250 lines). Sorts the scene object linked list
//   by z-depth (painter's algorithm). Objects with higher z-order
//   are drawn later (on top). Very large due to linked list sorting.

// FUN_1020_1f10 @ 1020:1f10 — SceneObject: rect intersection
//   Computes the intersection of two scene object rectangles.
//   Returns 1 if they overlap, 0 if disjoint.

// FUN_1020_201e @ 1020:201e — SceneObject: dispose
//   Large function. Removes an object from the scene, frees its
//   resources (bitmap, region, callback). Writes "anim" (0x6d696e61)
//   to offset 8 as a "freed" sentinel.

// FUN_1020_206c @ 1020:206c — SceneObject: remove from list
//   Removes a scene object from the doubly-linked list.

// FUN_1020_211d @ 1020:211d — Scene: dispose all flagged objects
//   Iterates through the scene list and disposes any objects
//   that have the "needs disposal" flag set at offset 0x2D.

// FUN_1020_217f @ 1020:217f — Scene: dispose all objects
//   Disposes ALL scene objects and clears the list head (0x5648).
//   Called during scene transition (loading a new scene).

// FUN_1020_21e9 @ 1020:21e9 — SceneObject: unlink from list
//   Low-level linked list removal. Updates prev/next pointers.

// FUN_1020_2271 @ 1020:2271 — SceneObject: get image handle
//   Returns the far pointer to the object's sprite image data.

// FUN_1020_22aa @ 1020:22aa — SceneObject: draw + intersection test
//   Draws an object and tests if it intersects with another rect.

// FUN_1020_22e7 @ 1020:22e7 — Scene: sound playback integration
//   Large function (~130 lines). Integrates with the sound system
//   to play audio associated with scene objects. Handles:
//     - Wave audio device opening/closing
//     - Sound buffer management
//     - Playback synchronization with animation
//   References: "qwaveBlockDone", "waveOutUnprepareHeader",
//               "qwaveMMClose", "engine_soundsw_c"


// ========================================================================
// SEGMENT 10a0: Scene Object Management (52 functions)
// ========================================================================

// Manages the lifecycle and properties of objects in a scene.
// Each object has: type, position, size, z-order, image, region,
// callbacks, and type-specific data.

// FUN_10a0_030f @ 10a0:030f — SceneObject: constructor
//   Large function (~30 lines). Initializes a scene object.

// FUN_10a0_0378 @ 10a0:0378 — SceneObject: constructor (with DC)
//   Initializes a scene object with a device context for drawing.

// FUN_10a0_01c9 @ 10a0:01c9 — SceneObject: destructor
//   Releases all resources associated with a scene object.

// FUN_10a0_16cf @ 10a0:16cf — SceneObject: get next free slot
//   Returns the next available slot index in the scene object array.

// FUN_10a0_1745 @ 10a0:1745 — SceneObject: set font by ID
//   Sets the font for a scene object based on a resource ID.

// FUN_10a0_00xx — SceneObject property accessors (get/set pairs):
//   type, position, size, z-order, visible, enabled, image,
//   region, mask, font, text, color, callback, user data,
//   bounds, dirty flag, parent, children, etc.


// ========================================================================
// SEGMENT 10b0: Background Layer Management (35 functions)
// ========================================================================

// Manages background images in a scene. Backgrounds are static
// sprite layers that form the lowest z-order in the scene.
// Handles: background loading, parallax scrolling, color table
// adjustment, and background caching.

// FUN_10b0_00xx — Background functions:
//   constructor, destructor, load from resource, draw, resize,
//   scroll offset, color table management, caching, hit test, etc.
//   References: "AdjustColorTable_indicates_ctbl_a",
//               "Too_many_backgrounds__Increase_k"


// ========================================================================
// SEGMENT 10c0: Character/Actor Positioning (34 functions)
// ========================================================================

// Manages actor position, orientation, and movement within a scene.
// Handles smooth interpolation between positions for walk animations.

// FUN_10c0_025c @ 10c0:025c — CharacterPos: constructor
// FUN_10c0_02d8 @ 10c0:02d8 — CharacterPos: get screen coordinates
// FUN_10c0_0331 @ 10c0:0331 — CharacterPos: set screen coordinates
// FUN_10c0_0667 @ 10c0:0667 — CharacterPos: interpolate position
//   Large function (~60 lines). Smooth movement interpolation
//   between two positions over a given number of frames.

// FUN_10c0_0c55 @ 10c0:0c55 — CharacterPos: get facing direction
// FUN_10c0_0dd0 @ 10c0:0dd0 — CharacterPos: set facing direction
// FUN_10c0_134c @ 10c0:134c — CharacterPos: create walk animation
//   Creates an animation sequence for walking between two points.

// FUN_10c0_00xx — Additional positioning functions:
//   get/set x, get/set y, get/set z, get/set scale, get/set depth


// ========================================================================
// SEGMENT 10d0: Animation/Expression State (27 functions)
// ========================================================================

// Manages the current animation state and expression for actors.
// Each actor can be in one of: idle, walking, talking, expressing.

// FUN_10d0_00xx — Animation state functions:
//   get/set current animation, get/set expression, get/set mood,
//   get/set pose, get/set talking state, advance frame, reset, etc.


// ========================================================================
// SEGMENT 1018: Scene Querying & Font Configuration (19 functions)
// ========================================================================

// Helper functions for querying scene objects by criteria and
// managing font resources.

// FUN_1018_06ff @ 1018:06ff — Get engine state flag
//   Returns *(0x508A) — a global engine state byte.

// FUN_1018_0e30 @ 1018:0e30 — Get current font ID
//   Returns *(0xF74) — the current default font resource ID.

// FUN_1018_0e48 @ 1018:0e48 — Set current font ID
//   Sets the default font resource ID at 0xF74.

// FUN_1018_11a4 @ 1018:11a4 — String equality test (far pointer)
//   Returns 1 if two far strings are equal (both NULL → 1).

// FUN_1018_11f7 @ 1018:11f7 — Find scene object by criteria
//   Large function (~40 lines). Searches the scene object linked
//   list using a bitmask of criteria flags:
//     bit 0: match by type or null type
//     bit 1: match by exact type
//     bit 2: match by z-order range
//     bit 3: match by exact z-order
//     bit 4: match by name string
//   Returns the first matching object, or NULL.

// FUN_1018_13a3 @ 1018:13a3 — Create scene object with font
//   Large function (~25 lines). Creates a scene object and assigns
//   the appropriate font based on the object's configuration.

// FUN_1018_1406 @ 1018:1406 — Set font for scene object
//   Sets the font by resource ID.

// FUN_1018_1429 @ 1018:1429 — Load font resource
//   Large function (~90 lines). Loads a font from the resource
//   file. Tries "Monaco" first, falls back to "Helvetica".
//   References: "BEGIN_NEW", "END_SHOW", "END_DISPOSE",
//               "AdjustColorTable"

// FUN_1018_14d8 @ 1018:14d8 — Configure font module
//   Large function (~40 lines). Configures the font rendering
//   module for a specific font.
//   References: "ConfigureGPortModule", "Monaco", "Helvetica"

// FUN_1018_152b @ 1018:152b — Load alternate font
//   Loads the fallback font (Helvetica) if Monaco is unavailable.

// FUN_1018_15a1 @ 1018:15a1 — Get font height
// FUN_1018_15f9 @ 1018:15f9 — Set font height
// FUN_1018_1648 @ 1018:1648 — Get font ascent
// FUN_1018_165d @ 1018:165d — Get font descent

// FUN_1018_177a @ 1018:177a — Font: get text width
//   Calculates the pixel width of a string in the current font.

// FUN_1018_1b5d @ 1018:1b5d — Allocate font resources
//   Large function. Allocates memory for font data structures
//   using FUN_10f8_0021 (offscreen buffer allocator).

// FUN_1018_1b99 @ 1018:1b99 — Free font resources
//   Releases font data using FUN_10f8_0324 (buffer deallocator).

// FUN_1018_1bf0 @ 1018:1bf0 — Font: pre-render characters
//   Pre-renders character bitmaps for fast text drawing.

// FUN_1018_1c51 @ 1018:1c51 — Font: get character glyph
//   Returns a far pointer to a pre-rendered character glyph.
