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
 * NAMING PASS 2026-10-19 (wave 64, lane E) — evidence lines upgraded per
 * src/BCPP-STYLE.md §Naming. Sources: recomp/target/w64-rename-map.json,
 * recomp/PROGRESS.md ledger, recomp/target/w60-popup/FINDINGS.md, and
 * the HH16-native port hh16_1080.rs / ledger rows. The FUN_ id namespace
 * is PER BINARY: the ids in this file are HH16.EXE (raw:
 * decomp/hh16_raw.c) EXCEPT the SEGMENT 10c0 block, whose ids are
 * MAIN16.DLL functions (grep-proved absent from hh16_raw.c; they carry
 * the same names as src/sprite/actor_manager.cpp — one id, one name,
 * WITHIN one binary). Laws that overturned census glosses are flagged
 * inline:
 *   - FUN_1020_22e7 is the ring-order recomposite (ledger row 215: "the
 *     1020:22e7 ring-order recomposite"), not a sound integration body.
 *   - FUN_1018_15a1/15f9/11f7 are the hotspot trio (map hot_at/hot_count/
 *     hot_iter; hh16_10f0.rs:667 shows FUN_1018_15a1 probing the 'Hot#'
//     fourcc), not font-metric accessors.
 *   - The 10a0 map family (layers_reset_01c9 / ui_begin_0378 /
 *     cursor_get_16cf / cursor_set_1745) supersedes the census ctor/dtor
 *     glosses where they disagree.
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
// SEGMENT 1020: Scene Rendering Pipeline (29 functions)  [HH16]
// ========================================================================

// The main scene rendering pipeline. Manages the linked list of
// scene objects and the dirty rectangle system for efficient updates.

// GetFrameCounter @ 1020:0000 (FUN_1020_0000) — returns the frame
//   counter (*(0xff0)); incremented each redraw (census role; consumed
//   by BlitMasked FUN_10f0_3ef8 as the queued-frame stamp).

// SceneObjectDraw @ 1020:01b0 (FUN_1020_01b0) — draws one scene object:
//   BlitDest (FUN_10f0_3e52) for the image, RectsIntersect
//   (FUN_1118_0de0) for the clip (census role).

// SceneObjectDrawSized @ 1020:020e (FUN_1020_020e) — draws and verifies
//   the size matches expectations. References: "Sizes_are_different".

// AddRect @ 1020:03da (FUN_1020_03da) — (map add_rect_03da; the census
//   "rect containment test" role is kept as the open question. [VERIFY])

// MarkDirty @ 1020:0779 (FUN_1020_0779) — sets the dirty flag at +0x2E
//   and increments the scene's dirty counter (map mark_dirty; census
//   role agrees).

// SetCel @ 1020:07bc (FUN_1020_07bc) — sets the object's cel/position,
//   marking it dirty (map setcel_07bc; the census "set position" is the
//   same reading).

// SetCelChecked @ 1020:083c (FUN_1020_083c) — updates position and
//   triggers redraw only when the position actually changed (census
//   role; the map's load_anim_idempotent test name records the same
//   idempotency).

// MoveCel @ 1020:08ae (FUN_1020_08ae) — moves by (dx, dy) relative to
//   current position (census role). [VERIFY]

// SetCelFromImage @ 1020:08e4 (FUN_1020_08e4) — sets position from
//   coordinates stored in the object's image data (census role).
//   [VERIFY]

// Paint @ 1020:0c15 (FUN_1020_0c15) — generic property/draw dispatch by
//   object type (map paint_0c15; the popup registry announces through
//   it — w60-popup §2.4 cites 1020:0c15; the census "get property
//   (generic)" role is kept).

// ClearDirty @ 1020:0c86 (FUN_1020_0c86) — clears the dirty counter
//   after all objects are redrawn (census role). [VERIFY]

// DirtyRectAdd @ 1020:0ca3 (FUN_1020_0ca3) — adds/merges a dirty
//   rectangle; caps at 100 before raising
//   "Too_many_rects_in_one_time_slice" (census role).

// IdlePump @ 1020:0eb7 (FUN_1020_0eb7) — the render pass: dirty/
//   frame-stamp predicate, damage-rect accumulation, ring-order flush
//   (map idle_pump_0eb7; ledger row 215: recomp full-redraws every
//   frame; the 22e7 ring-order recomposite is not modeled).

// SceneRender @ 1020:10b0 (FUN_1020_10b0) — public entry; calls
//   IdlePump (census role). [VERIFY]

// LayersSync @ 1020:10c9 (FUN_1020_10c9) — layer-table init via
//   api+0x48 — N<=10 generic MAIN16-queried layers (map layers_sync_10c9;
//   ledger row 216: engine layers are generic, root sync FUN_1020_1321;
//   draw order = the 0x5648 ring walk, hh16_raw.c:6820-6906 + 7940-7979;
//   the census "background/actor/text layer" gloss was the recomp's
//   3-layer model).

// LayersRender @ 1020:128c (FUN_1020_128c) — renders all sprite layers
//   with visibility/clipping checks (census role). [VERIFY]

// DirtyRectBound @ 1020:1321 (FUN_1020_1321) — computes the minimum
//   bounding region over all dirty rects for the final blit (census
//   role; a "GetPopupId returned invalid id" trace site per w60-popup
//   §2.4, hh16_raw.c:7136).

// SceneObjectAdd @ 1020:13c3 (FUN_1020_13c3) — adds to the scene's
//   linked list (census role). [VERIFY]

// SceneObjectRemove @ 1020:13f3 (FUN_1020_13f3) — removes from the
//   scene's linked list (census role). [VERIFY]

// FUN_1020_1412 — AnimateIdle thing-VM (ledger row 223); not a census
//   entry in this file — crosswalk only.

// SceneRectsIntersect @ 1020:1f10 (FUN_1020_1f10) — rect intersection
//   test, 1 if overlap (census role; ledger row 215 uses it as the
//   stage clip = SCENE_CLIP; name keeps clear of RectsIntersect
//   (FUN_1118_0de0)).

// SceneObjectDispose @ 1020:201e (FUN_1020_201e) — removes from scene,
//   frees bitmap/region/callback; writes "anim" (0x6d696e61) at +8 as
//   the freed sentinel (census role).

// SceneObjectListRemove @ 1020:206c (FUN_1020_206c) — removes from the
//   doubly-linked list (census role). [VERIFY]

// SceneDisposeFlagged @ 1020:211d (FUN_1020_211d) — disposes objects
//   with the "needs disposal" flag at +0x2D (census role).

// SceneDisposeAll @ 1020:217f (FUN_1020_217f) — disposes ALL objects and
//   clears the list head (0x5648) on scene transition (census role).

// SceneObjectUnlink @ 1020:21e9 (FUN_1020_21e9) — low-level prev/next
//   unlink (census role). [VERIFY]

// SceneObjectGetImage @ 1020:2271 (FUN_1020_2271) — returns the far
//   pointer to the object's sprite image data (census role). [VERIFY]

// SceneObjectDrawHit @ 1020:22aa (FUN_1020_22aa) — draws and tests
//   intersection with another rect (census role). [VERIFY]

// SceneRecomposite @ 1020:22e7 (FUN_1020_22e7) — ring-order recomposite
//   (ledger row 215: "the 1020:22e7 ring-order recomposite"; map
//   redraw_thing_2542/invalidate_thing_2586 callers). (the old "sound
//   playback integration" label was wrong — the law wins; the qwave
//   strings cited in the census do not belong to this body.)


// ========================================================================
// SEGMENT 10a0: Scene Object Management (52 functions)  [HH16]
// ========================================================================

// Manages the lifecycle and properties of objects in a scene.
// Each object has: type, position, size, z-order, image, region,
// callbacks, and type-specific data.

// SceneObjectCtor @ 10a0:030f (FUN_10a0_030f) — initializes a scene
//   object (census role; map hh16_030f placeholder only).

// UiBegin @ 10a0:0378 (FUN_10a0_0378) — (map ui_begin_0378; the census
//   "constructor (with DC)" role is kept as the open question. [VERIFY])

// LayersReset @ 10a0:01c9 (FUN_10a0_01c9) — (map layers_reset_01c9; the
//   census "destructor — releases all resources" role is kept as the
//   open question; the two readings agree that this is the teardown.)
//   [VERIFY]

// CursorGet @ 10a0:16cf (FUN_10a0_16cf) — (map cursor_get_16cf; the
//   census "get next free slot" role is kept as the open question.)
//   [VERIFY]

// CursorSet @ 10a0:1745 (FUN_10a0_1745) — (map cursor_set_1745; the
//   census "set font by ID" role is kept as the open question. [VERIFY])

// FUN_10a0_00xx — property accessors (census shorthand, no single id):
//   type, position, size, z-order, visible, enabled, image, region,
//   mask, font, text, color, callback, user data, bounds, dirty flag,
//   parent, children, etc. [UNVERIFIED — census only]


// ========================================================================
// SEGMENT 10b0: Background Layer Management (35 functions)  [HH16]
// ========================================================================

// Manages background images in a scene. Backgrounds are static
// sprite layers that form the lowest z-order in the scene.
// Handles: background loading, parallax scrolling, color table
// adjustment, and background caching.

// FUN_10b0_00xx — background functions (census shorthand, no single id):
//   constructor, destructor, load from resource, draw, resize,
//   scroll offset, color table management, caching, hit test, etc.
//   References: "AdjustColorTable_indicates_ctbl_a",
//               "Too_many_backgrounds__Increase_k"
//   (Per-binary note: UNLOCK.EXE also has a segment 10b0 — the
//   LoadLibraryUsingPath / GetProcAddress loader pair, ledger rows
//   265-266. Different binary, different functions, no ids shared with
//   this census block.) [UNVERIFIED — census only]


// ========================================================================
// SEGMENT 10c0 (census block) — MAIN16.DLL ids + one HH16 id
//
// (Per-binary note, verified 2026-10-19 by grep: FUN_10c0_025c/02d8/
// 0331/0667/0c55/0dd0/0e7f/0ff3/136d exist ONLY in decomp/main16_raw.c —
// they are MAIN16's editor list-control/menu-item segment (w60-popup
// §2.3), NOT HH16. FUN_10c0_134c is the reverse: HH16-only (the walk
// move-op entry, ledger row 229). The census filed the whole block under
// HH16 "Character/Actor Positioning"; that binary attribution was wrong.
// The MAIN16 names here are the same spellings used in
// src/sprite/actor_manager.cpp — one id, one name within MAIN16.)
// ========================================================================

// MenuItemBaseCtor @ 10c0:025c (FUN_10c0_025c) — MAIN16. menu-item base
//   constructor (w60-popup §2.3 "025c/02d8 menu-item base ctors"; census
//   "CharacterPos: constructor" kept as the role). [VERIFY]

// MenuItemDtor @ 10c0:02d8 (FUN_10c0_02d8) — MAIN16. assembly-verified:
//   decrements the refcount at DS:0x10 and conditionally frees via
//   FUN_1000_3f8a; no coordinate math (main16_raw.c:16867). (the old
//   "get screen coordinates" label was wrong — the census correction
//   stands.)

// MenuItemCtor @ 10c0:0331 (FUN_10c0_0331) — MAIN16. assembly-verified:
//   0x1c-byte constructor, allocates via FUN_1000_402a(0x1c) and stores
//   vtable pointers (main16_raw.c:16895). (the old "set screen
//   coordinates" label was wrong — the census correction stands.)

// ResProxyLoad @ 10c0:0667 (FUN_10c0_0667) — MAIN16. ResProxy::load
//   registry dispatch: 12-fourcc compare chain @10c0:0b5c (VOX snd MOOD
//   ROLE SCNE POSE sndF ACTN EXPR ACTR AMBT HBBY) + 13-word handler
//   table @0b8c; no-match -> "Bad proxy type" (ledger row 228, wave-24
//   capstone). (the old "interpolate position" label was wrong — the
//   law wins.)

// BufInit @ 10c0:0c55 (FUN_10c0_0c55) — MAIN16 (map buf_init_10c0_0c55).
//   (the census "get facing direction" was name-derived speculation.)
//   [VERIFY]

// ObjLoad @ 10c0:0dd0 (FUN_10c0_0dd0) — MAIN16 (map obj_load_10c0_0dd0).
//   (the census "set facing direction / _faces" was name-derived.)
//   [VERIFY]

// BufSave @ 10c0:0e7f (FUN_10c0_0e7f) — MAIN16 (map
//   buf_save_10c0_0e7f_2/_3). (the census "get movement bounds" was
//   name-derived.) [VERIFY]

// ProxyLoad @ 10c0:0ff3 (FUN_10c0_0ff3) — MAIN16 (map
//   proxy_load_10c0_0ff3). (the census "update position" and its
//   "path interpolation, easing" description were unconfirmed.) [VERIFY]

// WalkEntry @ 10c0:134c (FUN_10c0_134c) — HH16. walk: set mode global,
//   call active-thing vt+0x64 with (x,y) — move-op cluster entry
//   (ledger row 229; wave-13 cadence/collapse laws). (the census
//   "create walk animation" role is kept as the same reading.)

// ResRelease @ 10c0:136d (FUN_10c0_136d) — MAIN16 (map
//   res_release_10c0_136d). (the census "snap to grid" was
//   name-derived.) [VERIFY]

// FUN_10c0_00xx — additional positioning functions (census shorthand,
//   no single id): the census's get/set x, y, z, scale, depth glosses.
//   [UNVERIFIED — census only; MAIN16 ids per the block note above]


// ========================================================================
// SEGMENT 10d0: Animation/Expression State (27 functions)  [HH16?]
//
// (Per-binary note: this census block carries no specific ids — the
// MAIN16 segment 10d0 is the pose/verb popup family, fully named in
// src/sprite/actor_manager.cpp (w60-popup §2.1). Whatever HH16's own
// segment 10d0 contains, this census never id'd it.)
// ========================================================================

// FUN_10d0_00xx — animation state functions (census shorthand, no
//   single id): get/set current animation, expression, mood, pose,
//   talking state, advance frame, reset, etc. [UNVERIFIED — census only]


// ========================================================================
// SEGMENT 1018: Scene Querying, Hotspots & Font Configuration (19
// functions)  [HH16]
//
// (Per-binary note: MAIN16 also has a segment 1018 — the pose/verb
// menu builders and roster fetchers (FUN_1018_0ded/0f2b/1274/1427/23d0;
// ledger rows 238-240). Same seg number, different binary, different
// functions.)
// ========================================================================

// Gate @ 1018:06ff (FUN_1018_06ff) — engine state gate byte (*(0x508A))
//   (map gate_06ff; census role agrees).

// GetFontId @ 1018:0e30 (FUN_1018_0e30) — current default font resource
//   id (*(0xF74)) (census role). [VERIFY]

// SetFontId @ 1018:0e48 (FUN_1018_0e48) — sets the default font
//   resource id at 0xF74 (census role). [VERIFY]

// StringsEqual @ 1018:11a4 (FUN_1018_11a4) — far-string equality, both
//   NULL -> 1 (census role; consumed by HotIter's bit-4 name match).

// HotIter @ 1018:11f7 (FUN_1018_11f7) — hotspot/thing iterator (map
//   hot_iter_11f7): walks the list at DGROUP:0xf76 by default, matching
//   on a criteria bitmask — bit 0: type match or null type; bit 1:
//   exact type; bit 2: z-order range; bit 3: exact z-order; bit 4: name
//   string via StringsEqual (body hh16_raw.c:5961-6001 — the census's
//   bitmask description was right; its "scene object" framing is the
//   hotspot list per the 'Hot#' law).

// CreateSceneObject @ 1018:13a3 (FUN_1018_13a3) — creates a scene object
//   and assigns its font (census role). [VERIFY]

// SetObjectFont @ 1018:1406 (FUN_1018_1406) — sets the font by resource
//   id (census role). [VERIFY]

// FontConfigure @ 1018:1429 (FUN_1018_1429) — GPort font config
//   Monaco -> Helvetica (ledger row 237: the caption atlas is TNR-14
//   glyphs with golden-carved advances; the GDI config chain is
//   superseded by design in the headless recomp; census "load font
//   resource" role kept; references BEGIN_NEW/END_SHOW/END_DISPOSE,
//   AdjustColorTable).

// FontModuleConfigure @ 1018:14d8 (FUN_1018_14d8) — configures the font
//   rendering module (census role; references "ConfigureGPortModule",
//   "Monaco", "Helvetica"). [VERIFY]

// FontLoadAlternate @ 1018:152b (FUN_1018_152b) — loads the fallback
//   font (Helvetica) when Monaco is unavailable (census role). [VERIFY]

// HotAt @ 1018:15a1 (FUN_1018_15a1) — hotspot-at probe (map hot_at_15a1;
//   hh16_10f0.rs:667 — called with the 'Hot#' fourcc). (the old "Get
//   font height" label was wrong — the law wins.)

// HotCount @ 1018:15f9 (FUN_1018_15f9) — hotspot count (map
//   hot_count_15f9). (the old "Set font height" label was wrong — the
//   law wins.)

// FontGetAscent @ 1018:1648 (FUN_1018_1648) — census role. [VERIFY]

// FontGetDescent @ 1018:165d (FUN_1018_165d) — census role. [VERIFY]

// FontTextWidth @ 1018:177a (FUN_1018_177a) — pixel width of a string in
//   the current font (census role). [VERIFY]

// FontAllocResources @ 1018:1b5d (FUN_1018_1b5d) — allocates font data
//   via RosterNew (FUN_10f8_0021) (census role). [VERIFY]

// FontFreeResources @ 1018:1b99 (FUN_1018_1b99) — releases font data via
//   RosterDispose (FUN_10f8_0324) (census role). [VERIFY]

// FontPreRender @ 1018:1bf0 (FUN_1018_1bf0) — pre-renders character
//   bitmaps for fast text drawing (census role). [VERIFY]

// FontGetGlyph @ 1018:1c51 (FUN_1018_1c51) — far pointer to a
//   pre-rendered character glyph (census role). [VERIFY]
