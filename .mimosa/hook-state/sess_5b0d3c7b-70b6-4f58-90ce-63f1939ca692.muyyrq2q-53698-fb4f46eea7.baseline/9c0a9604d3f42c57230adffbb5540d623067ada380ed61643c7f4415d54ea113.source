/*
 * MAIN16.DLL — Actor/Character Sprite Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1058, 10b8, 10c0, 10d0, 10d8
 *
 * This subsystem manages the actor/character sprites that appear in
 * Hollywood High scenes. It handles:
 *   - Actor construction and destruction (vtable-based OOP)
 *   - Sprite animation frame management
 *   - Character positioning (x/y coordinates within the scene)
 *   - Character orientation (facing left/right)
 *   - Character mood and expression state
 *   - Actor visibility and on/off-stage state
 *   - Sprite resource loading from ACTORS*.RF files
 *   - Animation timer callbacks for frame advancement
 *
 * String references:
 *   "Actor__getExpression_failed"
 *   "_becomes_visible" / "_becomes_invisible"
 *   "_faces"
 *   "Pose_type_doesn_t_match_its_ID"
 *
 * Raw Ghidra output: decomp/main16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1058: Actor Token Management (35 functions)
//
// The core actor/character representation. Each character in a scene
// is represented as an ActorToken with properties for position,
// orientation, mood, pose, and expression.
// ========================================================================

// FUN_1058_025c @ 1058:025c — ActorToken: constructor
//   Large function (~60 lines). Allocates and initializes actor token.

// FUN_1058_054d @ 1058:054d — ActorToken: destructor
//   Large function (~70 lines). Cleans up actor resources.

// FUN_1058_0641 @ 1058:0641 — ActorToken: get sprite ID
// FUN_1058_066b @ 1058:066b — ActorToken: set sprite ID
// FUN_1058_069c @ 1058:069c — ActorToken: get x position
// FUN_1058_06bc @ 1058:06bc — ActorToken: set x position
// FUN_1058_06dc @ 1058:06dc — ActorToken: get y position
// FUN_1058_06fc @ 1058:06fc — ActorToken: set y position
// FUN_1058_071c @ 1058:071c — ActorToken: get z-order (depth)

// FUN_1058_0740 @ 1058:0740 — ActorToken: set z-order
// FUN_1058_0764 @ 1058:0764 — ActorToken: get orientation
//   Returns left/right facing direction.

// FUN_1058_0784 @ 1058:0784 — ActorToken: set orientation
// FUN_1058_07a4 @ 1058:07a4 — ActorToken: get scale factor
//   Returns the actor's visual scale (zoom level).

// FUN_1058_0a2e @ 1058:0a2e — ActorToken: set scale factor
// FUN_1058_0ad1 @ 1058:0ad1 — ActorToken: get expression
//   Large function (~20 lines). Gets the current facial expression.
//   References: "Actor__getExpression_failed"

// FUN_1058_0b27 @ 1058:0b27 — ActorToken: set expression
// FUN_1058_0b95 @ 1058:0b95 — ActorToken: get visible flag
// FUN_1058_0bb1 @ 1058:0bb1 — ActorToken: set visible flag
//   References: "_becomes_visible", "_becomes_invisible"

// FUN_1058_1148 @ 1058:1148 — ActorToken: invalidate display
//   Triggers redraw of the actor's visual representation.

// FUN_1058_1176 @ 1058:1176 — ActorToken: get screen Y offset
//   Returns *(offset + 0x41) + 0x40 (position + 64 pixels).

// FUN_1058_11df @ 1058:11df — ActorToken: get mouth position
//   Returns *(offset + 0x37) — used for speech bubble placement.

// FUN_1058_11fb @ 1058:11fb — ActorToken: get eye position
//   Returns *(offset + 0x35) — used for gaze direction.

// FUN_1058_1217 @ 1058:1217 — ActorToken: set mouth position

// FUN_1058_1236 @ 1058:1236 — ActorToken: set talking state
//   Sets offset 0x3E to the talking flag. If cleared, resets
//   mouth and eye positions to default (0xFC19).

// FUN_1058_1986 @ 1058:1986 — ActorToken: render to scene
//   Large function (~45 lines). Draws the actor sprite at its position.

// FUN_1058_1a58 @ 1058:1a58 — ActorToken: update animation frame
// FUN_1058_1a8e @ 1058:1a8e — ActorToken: advance animation
// FUN_1058_1ac4 @ 1058:1ac4 — ActorToken: get animation state
// FUN_1058_1b29 @ 1058:1b29 — ActorToken: set animation state
// FUN_1058_1b6f @ 1058:1b6f — ActorToken: get animation speed
// FUN_1058_1bb9 @ 1058:1bb9 — ActorToken: set animation speed
// FUN_1058_1c58 @ 1058:1c58 — ActorToken: complex render
//   Large function (~40 lines). Full render with expression and animation.

// FUN_1058_1d01 @ 1058:1d01 — ActorToken: get bounding rect
//   Large function (~30 lines). Returns the actor's screen bounds.

// FUN_1058_1e34 @ 1058:1e34 — ActorToken: hit test
//   Large function (~30 lines). Tests if a point is within the actor.

// FUN_1058_1ea6 @ 1058:1ea6 — ActorToken: serialize to stream


// ========================================================================
// SEGMENT 10b8: Actor Base Class (11 functions)
//
// Base class for all scene objects. Provides vtable management,
// reference counting, and basic lifecycle operations.
// ========================================================================

// FUN_10b8_0575 @ 10b8:0575 — ActorBase: constructor
//   Large function (~50 lines). Initializes base actor properties.

// FUN_10b8_0727 @ 10b8:0727 — ActorBase: destructor
// FUN_10b8_07a5 @ 10b8:07a5 — ActorBase: get vtable
// FUN_10b8_0ad0 @ 10b8:0ad0 — ActorBase: set vtable
// FUN_10b8_0c20 @ 10b8:0c20 — ActorBase: add reference
// FUN_10b8_0c62 @ 10b8:0c62 — ActorBase: release reference
// FUN_10b8_0cba @ 10b8:0cba — ActorBase: get reference count
// FUN_10b8_0d20 @ 10b8:0d20 — ActorBase: initialize from resource
//   Large function (~25 lines). Loads actor data from .RF resource.

// FUN_10b8_0d78 @ 10b8:0d78 — ActorBase: deep copy
//   Large function (~25 lines). Clones actor properties.

// FUN_10b8_0ec1 @ 10b8:0ec1 — ActorBase: serialize
// FUN_10b8_0f0e @ 10b8:0f0e — ActorBase: deserialize


// ========================================================================
// SEGMENT 10c0: Character Positioning (9 functions)
// ========================================================================

// FUN_10c0_025c @ 10c0:025c — CharacterPos: constructor
// FUN_10c0_02d8 @ 10c0:02d8 — CharacterPos: get screen coordinates
//   Large function (~25 lines). Converts scene coords to screen coords.

// FUN_10c0_0331 @ 10c0:0331 — CharacterPos: set screen coordinates
// FUN_10c0_0667 @ 10c0:0667 — CharacterPos: interpolate position
//   Large function (~60 lines). Smooth movement interpolation between
//   two positions over a given number of frames.

// FUN_10c0_0c55 @ 10c0:0c55 — CharacterPos: get facing direction
// FUN_10c0_0dd0 @ 10c0:0dd0 — CharacterPos: set facing direction
//   References: "_faces"

// FUN_10c0_0e7f @ 10c0:0e7f — CharacterPos: get movement bounds
//   Large function (~25 lines). Returns valid movement area.

// FUN_10c0_0ff3 @ 10c0:0ff3 — CharacterPos: update position
//   Large function (~240 lines!). Complex position update with
//   path interpolation, easing, and boundary checking.

// FUN_10c0_136d @ 10c0:136d — CharacterPos: snap to grid


// ========================================================================
// SEGMENT 10d0: Actor/Character Management (17 functions)
//
// High-level actor management: creating characters, loading sprites,
// managing the character roster, and handling character state transitions.
// ========================================================================

// FUN_10d0_06d8 @ 10d0:06d8 — ActorManager: create character
//   Large function (~30 lines). Creates a new character actor.

// FUN_10d0_075a @ 10d0:075a — ActorManager: destroy character
//   Large function (~30 lines). Removes a character from the scene.

// FUN_10d0_0c6a @ 10d0:0c6a — ActorManager: get character by name
// FUN_10d0_0cc2 @ 10d0:0cc2 — ActorManager: get character by index

// FUN_10d0_12da @ 10d0:12da — ActorManager: load sprite resource
//   Large function (~15 lines). Loads a sprite from ACTORS*.RF.

// FUN_10d0_1594 @ 10d0:1594 — ActorManager: get sprite frame count
// FUN_10d0_1698 @ 10d0:1698 — ActorManager: get sprite frame
//   Large function (~25 lines). Returns pixel data for a frame.

// FUN_10d0_1706 @ 10d0:1706 — ActorManager: set animation sequence
//   Large function (~35 lines). Sets the actor's animation frames.

// FUN_10d0_18b2 @ 10d0:18b2 — ActorManager: get pose list
//   Large function (~85 lines!). Returns available poses for a character.

// FUN_10d0_1968 @ 10d0:1968 — ActorManager: get expression list
//   Large function (~340 lines!). THE LARGEST FUNCTION in this group.
//   Returns all available expressions for a character, including
//   neutral, happy, sad, angry, surprised, etc.

// FUN_10d0_1a18 @ 10d0:1a18 — ActorManager: get mood list
// FUN_10d0_1a68 @ 10d0:1a68 — ActorManager: validate pose
//   References: "Pose_type_doesn_t_match_its_ID"

// FUN_10d0_1ae2 @ 10d0:1ae2 — ActorManager: complex sprite lookup
//   Large function (~150 lines!). Searches sprite database for
//   the correct resource based on character, pose, and expression.

// FUN_10d0_1c36 @ 10d0:1c36 — ActorManager: update all actors
//   Large function (~30 lines). Advances animation for all characters.

// FUN_10d0_1c99 @ 10d0:1c99 — ActorManager: render all actors
// FUN_10d0_1ce0 @ 10d0:1ce0 — ActorManager: get actor at point
//   Large function (~25 lines). Hit test across all actors.

// FUN_10d0_1d7b @ 10d0:1d7b — ActorManager: sort by z-order


// ========================================================================
// SEGMENT 10d8: Actor Utility (3 functions)
// ========================================================================

// FUN_10d8_0039 @ 10d8:0039 — ActorUtils: calculate sprite bounds
//   Large function (~25 lines). Computes bounding box from sprite data.

// FUN_10d8_02e2 @ 10d8:02e2 — ActorUtils: load sprite mask
//   Large function (~25 lines). Loads the transparency mask for a sprite.

// FUN_10d8_0f96 @ 10d8:0f96 — ActorUtils: create sprite cache
//   Large function (~25 lines). Creates a cached bitmap for fast rendering.
