/*
 * MAIN16.DLL — Scene Management
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1020, 1028, 1030, 1038, 1040, 1060, 1068, 10e8, 10f0, 1100,
 *                  1148, 1150, 1158, 1160, 1168, 1170, 1178, 1180, 1188
 *
 * This is the scene composition and management subsystem — the core gameplay
 * engine for Hollywood High. It handles:
 *   - Scene background loading and composition
 *   - Scene transitions and rendering pipeline
 *   - Scene token management (the "script" objects)
 *   - Event tokens for character actions (enter, exit, speak, move)
 *   - Action sequences and instruction processing
 *   - Character positioning, orientation, mood, and pose within scenes
 *   - Text buffer management for script editing
 *   - Parameter token handling for character properties
 *
 * The scene system is built on a token-based architecture:
 *   SceneToken → contains characters, setting, and action sequences
 *   EventToken → individual character events (speak, move, enter, exit)
 *   ParaToken  → parameter tokens for character properties
 *   ActionSet  → sequences of instructions for character animation
 *   SubString  → text fragments within the script buffer
 *
 * Key classes represented here:
 *   - SceneToken (constructors, destructors, accessors)
 *   - EventToken (character action events)
 *   - ParaToken (parameter/property tokens)
 *   - ActionSet/ActionSequence (animation instruction sets)
 *   - DynArray/RefArrayBase (collection containers)
 *   - SubString (text range management)
 *   - Map (key-value storage for scene properties)
 *
 * String references reveal the scene operations:
 *   "_enters_from_offstage_left"  / "_enters_from_offstage_right"
 *   "_exits_right" / "_faces"
 *   "_becomes_visible" / "_becomes_invisible"
 *   "Trying_to_set_the_position_of_an_offstage_character"
 *   "Trying_to_set_the_Orientation_of..."
 *   "Trying_to_set_the_pose_of_a_nil_character"
 *   "Trying_to_set_the_mood_of_a_nil_character"
 *   "Trying_to_put_an_onstage_character_offstage"
 *   "More_active_characters_than_the_scene_can_handle"
 *
 * Raw Ghidra output: decomp/main16_raw.c
 */

#include <stdint.h>

// ========================================================================
// Global State
// ========================================================================

namespace SceneGlobals {
    uint32_t& engineDispatch = *reinterpret_cast<uint32_t*>(0x11c0 + 0x4f0c);
    uint16_t& sceneWidth     = *reinterpret_cast<uint16_t*>(0x11c0 + 0x4f48);
    uint16_t& sceneHeight    = *reinterpret_cast<uint16_t*>(0x11c0 + 0x4f4a);
}


// ========================================================================
// SEGMENT 1020: Scene Token Constructors (8 functions)
// ========================================================================

// FUN_1020_06cc @ 1020:06cc — SceneToken constructor
//   Allocates 0x10 bytes, initializes from base class (10b8),
//   sets vtable to "scriptmode" + 10, type tag 0xD92.
//   Allocates an array of 16 elements (param_6 * 4 bytes).

// FUN_1020_07e8 @ 1020:07e8 — SceneToken destructor
//   Cleans up via base destructor (10b8), optionally frees memory.

// FUN_1020_090e @ 1020:090e — SceneToken copy/init with stack params
//   Non-standard stack frame. Initializes scene token from parameters.

// FUN_1020_095b @ 1020:095b — SceneToken accessor
//   Returns a field value from the scene token structure.

// FUN_1020_09c9 @ 1020:09c9 — SceneToken count accessor
//   Returns the number of items in the scene token's internal array.

// FUN_1020_0aa1 @ 1020:0aa1 — SceneToken get item
//   Returns the item at a given index from the scene's internal array.

// FUN_1020_0b5b @ 1020:0b5b — SceneToken set item
//   Sets an item at a given index in the scene's internal array.

// FUN_1020_0bc3 @ 1020:0bc3 — SceneToken resize
//   Resizes the scene token's internal array.


// ========================================================================
// SEGMENT 1028: Scene Resource Management (23 functions)
// ========================================================================

// FUN_1028_025c @ 1028:025c — Scene resource constructor
//   Allocates 0x18 bytes, initializes scene resource from base class.

// FUN_1028_0498 @ 1028:0498 — Scene resource destructor

// FUN_1028_05a0 @ 1028:05a0 — Get scene resource property
//   Returns a field from the scene resource structure.

// FUN_1028_0602 @ 1028:0602 — Set scene resource property

// FUN_1028_06c4 @ 1028:06c4 — Scene resource: get count

// FUN_1028_0726 @ 1028:0726 — Scene resource: get item at index

// FUN_1028_07cd @ 1028:07cd — Scene resource: render/compose
//   Large function (~50 lines). Calls into engine dispatch for rendering.

// FUN_1028_090a @ 1028:090a — Scene resource: update
//   Updates scene resource state. Iterates through scene elements.

// FUN_1028_09cb @ 1028:09cb — Scene resource: add element
//   Adds an element to the scene's element array.

// FUN_1028_0b04 @ 1028:0b04 — Scene resource: remove element

// FUN_1028_0b7c @ 1028:0b7c — Scene resource: find element

// FUN_1028_0cbc @ 1028:0cbc — Scene resource: load from file

// FUN_1028_0dcb @ 1028:0dcb — Scene resource: save to file

// FUN_1028_0e3e @ 1028:0e3e — Scene resource: invalidate/update display
//   Called when scene needs redraw. Triggers render pipeline.

// FUN_1028_0fdd @ 1028:0fdd — Scene resource: set dimensions

// FUN_1028_1207 @ 1028:1207 — Scene resource: get width

// FUN_1028_1280 @ 1028:1280 — Scene resource: get height

// FUN_1028_132c @ 1028:132c — Scene resource: complex rendering
//   Large function (~170 lines). Handles background rendering,
//   character positioning, and scene composition.

// FUN_1028_14fa @ 1028:14fa — Scene resource: transition effect
//   Handles scene transition animations.

// FUN_1028_155f @ 1028:155f — Scene resource: fade in

// FUN_1028_15fe @ 1028:15fe — Scene resource: fade out

// FUN_1028_1626 @ 1028:1626 — Scene resource: transition state accessor

// FUN_1028_16a8 @ 1028:16a8 — Scene resource: transition state setter


// ========================================================================
// SEGMENT 1030: Scene Background/Setting Objects (15 functions)
// ========================================================================

// FUN_1030_025c @ 1030:025c — SceneSetting constructor
//   Allocates 0x16 bytes. Initializes with:
//     vtable = "You_can_view..." + 2, type tag = 0x862
//     dimensions = 0x32 x 0x32, visibility flag = 1

// FUN_1030_0303 @ 1030:0303 — SceneSetting destructor

// FUN_1030_035c @ 1030:035c — SceneSetting: render
//   Calls engine dispatch at offset 0x3E0 to draw the scene setting.

// FUN_1030_0461 @ 1030:0461 — SceneSetting: get background ID

// FUN_1030_04db @ 1030:04db — SceneSetting: set background ID

// FUN_1030_0520 @ 1030:0520 — SceneSetting: get scene dimensions

// FUN_1030_0584 @ 1030:0584 — SceneSetting: set scene dimensions

// FUN_1030_06ab @ 1030:06ab — SceneSetting: get position

// FUN_1030_0876 @ 1030:0876 — SceneSetting: update display

// FUN_1030_0913 @ 1030:0913 — SceneSetting: load setting from resource

// FUN_1030_0ca8 @ 1030:0ca8 — SceneSetting: complex property access
//   Large function (~70 lines). Reads multiple fields from setting object.

// FUN_1030_12dc @ 1030:12dc — SceneSetting: compare settings

// FUN_1030_13ae @ 1030:13ae — SceneSetting: initialize from parent
//   Copies scene setting properties from a parent scene token.

// FUN_1030_1406 @ 1030:1406 — SceneSetting: deep copy

// FUN_1030_16c8 @ 1030:16c8 — SceneSetting: serialize
//   Large function (~85 lines). Writes scene setting to stream.


// ========================================================================
// SEGMENT 1038: Scene Utility (6 functions)
// ========================================================================

// FUN_1038_025c @ 1038:025c — Scene utility: constructor
// FUN_1038_1550 @ 1038:1550 — Scene utility: get bounding rect
// FUN_1038_190f @ 1038:190f — Scene utility: set bounding rect
// FUN_1038_193d @ 1038:193d — Scene utility: get visible flag
// FUN_1038_196e @ 1038:196e — Scene utility: set visible flag
// FUN_1038_1998 @ 1038:1998 — Scene utility: compare/update


// ========================================================================
// SEGMENT 1040: Scene Stub (1 function)
// ========================================================================

// FUN_1040_09ac @ 1040:09ac — Scene stub
//   Single function, likely a factory or dispatch for scene objects.


// ========================================================================
// SEGMENT 1060: Scene Setup/Composition (10 functions)
// ========================================================================

// FUN_1060_0186 @ 1060:0186 — SceneComposer: constructor
//   Large function (~30 lines). Initializes scene composition state.

// FUN_1060_023e @ 1060:023e — SceneComposer: add character to scene
//   Complex function (~50 lines). Validates character slot availability,
//   checks "More_active_characters_than_the_scene_can_handle".

// FUN_1060_0315 @ 1060:0315 — SceneComposer: remove character from scene

// FUN_1060_034b @ 1060:034b — SceneComposer: get character count

// FUN_1060_0381 @ 1060:0381 — SceneComposer: set character position
//   Validates character is on-stage before setting position.
//   References: "Trying_to_set_the_position_of_an_offstage_character"

// FUN_1060_040f @ 1060:040f — SceneComposer: set character orientation
//   References: "Trying_to_set_the_orientation_of..."
//   "Trying_to_set_the_Orientation_of_..."

// FUN_1060_046c @ 1060:046c — SceneComposer: set character pose
//   References: "Trying_to_set_the_pose_of_a_nil_character"
//   "Trying_to_set_the_pose_of_an_offstage_character"

// FUN_1060_04f1 @ 1060:04f1 — SceneComposer: set character mood
//   References: "Trying_to_set_the_mood_of_a_nil_character"
//   "Trying_to_set_the_mood_of_an_offstage_character"

// FUN_1060_0563 @ 1060:0563 — SceneComposer: character action
//   References: "Trying_to_put_an_onstage_character_offstage"
//   "Trying_to_take_an_offstage_character_..."

// FUN_1060_05f0 @ 1060:05f0 — SceneComposer: update scene
//   Triggers scene redraw after character property changes.


// ========================================================================
// SEGMENT 1068: Scene Helper (6 functions)
// ========================================================================

// FUN_1068_02d3 @ 1068:02d3 — Scene helper: validate scene state
// FUN_1068_085a @ 1068:085a — Scene helper: get scene property
//   Large function (~85 lines). Complex property access with validation.
// FUN_1068_0dfc @ 1068:0dfc — Scene helper: set scene property
// FUN_1068_0e28 @ 1068:0e28 — Scene helper: notify scene changed
// FUN_1068_10e1 @ 1068:10e1 — Scene helper: compare scene states
// FUN_1068_19f3 @ 1068:19f3 — Scene helper: allocate scene buffer


// ========================================================================
// SEGMENT 10e8: Scene State Management (6 functions)
// ========================================================================

// FUN_10e8_0c3a @ 10e8:0c3a — SceneState: get current state
// FUN_10e8_11aa @ 10e8:11aa — SceneState: set current state
// FUN_10e8_16b2 @ 10e8:16b2 — SceneState: push state onto stack
// FUN_10e8_16ec @ 10e8:16ec — SceneState: pop state from stack
// FUN_10e8_1c3f @ 10e8:1c3f — SceneState: compare states
//   Large function (~40 lines).
// FUN_10e8_1c73 @ 10e8:1c73 — SceneState: clone state


// ========================================================================
// SEGMENT 10f0: Scene Utility 2 (2 functions)
// ========================================================================

// FUN_10f0_025c @ 10f0:025c — Scene utility: serialize scene
//   Large function (~47 lines). Writes scene data to output stream.
// FUN_10f0_04c1 @ 10f0:04c1 — Scene utility: deserialize scene


// ========================================================================
// SEGMENT 1100: Scene Display (12 functions)
// ========================================================================

// FUN_1100_028e @ 1100:028e — SceneDisplay: constructor
// FUN_1100_049e @ 1100:049e — SceneDisplay: destructor
// FUN_1100_055d @ 1100:055d — SceneDisplay: render frame
// FUN_1100_0af5 @ 1100:0af5 — SceneDisplay: get viewport rect
// FUN_1100_0b98 @ 1100:0b98 — SceneDisplay: set viewport rect
// FUN_1100_0bb6 @ 1100:0bb6 — SceneDisplay: get zoom level
// FUN_1100_0bd4 @ 1100:0bd4 — SceneDisplay: set zoom level
// FUN_1100_0f82 @ 1100:0f82 — SceneDisplay: scroll to position
// FUN_1100_12a8 @ 1100:12a8 — SceneDisplay: get display mode
// FUN_1100_136b @ 1100:136b — SceneDisplay: set display mode
// FUN_1100_1aeb @ 1100:1aeb — SceneDisplay: invalidate region
// FUN_1100_1b5d @ 1100:1b5d — SceneDisplay: update display


// ========================================================================
// SEGMENT 1148: Scene Token Operations (26 functions) — THE BIG ONE
//
// This segment contains the core scene token logic: constructing events,
// managing character actions, and processing the scene's action sequences.
// String refs: "needed_to_construct_a_EventToken", "_enters_from_offstage_left",
// "_enters_from_offstage_right", "_exits_right", "nonactive_chracter_in_scenetoken",
// "Attempting_to_insert_a_nil_token", "Bad_instruction_type_in_ActionSe",
// "Trying_perform_a_flip_with_a_nil", "Attempt_to_speak_an_empty_string"
// ========================================================================

// FUN_1148_02f8 @ 1148:02f8 — SceneToken: main constructor
//   Large function (~880 lines!). Creates the complete scene token
//   including all sub-tokens, characters, settings, and action sequences.
//   This is one of the largest functions in the entire DLL.

// FUN_1148_11e1 @ 1148:11e1 — SceneToken: get document info
//   References: "Hollywood_High_Help"

// FUN_1148_133e @ 1148:133e — SceneToken: save document
//   Handles file save workflow with error checking.

// FUN_1148_14a0 @ 1148:14a0 — SceneToken: open/load document
//   Handles file open workflow, checks for locked files.

// FUN_1148_15ab @ 1148:15ab — SceneToken: save-as document
//   Creates a new file from the current scene.

// FUN_1148_169b @ 1148:169b — SceneToken: insert event token
//   Large function (~160 lines). Inserts an event token into the scene's
//   action sequence at the correct position.

// FUN_1148_1796 @ 1148:1796 — SceneToken: remove event token

// FUN_1148_1829 @ 1148:1829 — SceneToken: get event token at index

// FUN_1148_196e @ 1148:196e — SceneToken: create event token
//   Large function (~180 lines). Constructs an EventToken for a
//   character action. References: "needed_to_construct_a_EventToken"

// FUN_1148_1b16 @ 1148:1b16 — EventToken: full constructor
//   Large function (~300 lines). Builds a complete EventToken with
//   character enter/exit actions, speech, and movement.
//   References: "_enters_from_offstage_left", "_enters_from_offstage_right"

// FUN_1148_1db5 @ 1148:1db5 — EventToken: speech handler
//   Large function (~60 lines). Processes speech events.

// FUN_1148_1e81 @ 1148:1e81 — EventToken: render
//   Large function (~150 lines). Renders the event's visual representation.
//   References: "The_selection_can_not_be_spoken_by_the_default..."

// FUN_1148_22ee @ 1148:22ee — EventToken: update state
//   Large function (~190 lines). Updates event token state.

// FUN_1148_24cb @ 1148:24cb — ActionSet: process instructions
//   Large function (~160 lines). Processes action sequence instructions.
//   References: "Trying_to_set_the_position_of_an_offstage_character",
//   "Trying_to_set_the_Orientation_of...", "Trying_to_set_the_pose_of_an_off_..."

// FUN_1148_27d6 @ 1148:27d6 — ActionSet: character movement
//   Large function (~160 lines). Processes character movement instructions.
//   References: "Trying_to_set_the_mood_of_an_off_...",
//   "Trying_to_put_an_onstage_charact_...", "Trying_to_take_an_offstage_chara_..."

// FUN_1148_2b64 @ 1148:2b64 — ActionSet: character animation
//   Large function (~270 lines!). Processes animation frame instructions.
//   References: "Trying_to_set_the_pose_of_a_nil_c_...",
//   "Trying_update_a_nil_character", "nonactive_chracter_in_scenetoken"

// FUN_1148_2dee @ 1148:2dee — ActionSet: instruction dispatch
//   Large function (~160 lines). Dispatches action instructions by type.
//   References: "Trying_perform_an_action_with_a_n_...",
//   "Trying_perform_a_move_with_a_nil_...",
//   "Trying_perform_a_flip_with_a_nil_..."

// FUN_1148_3051 @ 1148:3051 — ActionSet: get instruction count

// FUN_1148_33a6 @ 1148:33a6 — ActionSet: get instruction at index
//   Large function (~190 lines). Returns instruction details.
//   References: "Bad_instruction_type_in_ActionSe"

// FUN_1148_3502 @ 1148:3502 — ActionSet: set instruction at index

// FUN_1148_3544 @ 1148:3544 — ActionSet: update display

// FUN_1148_391e @ 1148:391e — ActionSet: resize instruction array
//   Large function (~240 lines). Resizes and reorganizes instructions.
//   References: "Attempt_to_speak_an_empty_string"

// FUN_1148_3b4b @ 1148:3b4b — ActionSet: clear all instructions
// FUN_1148_3b9d @ 1148:3b9d — ActionSet: begin iterator
// FUN_1148_3be5 @ 1148:3be5 — ActionSet: end iterator
// FUN_1148_3c46 @ 1148:3c46 — ActionSet: find instruction
//   Large function (~100 lines). Searches for a specific instruction.
// FUN_1148_3ca1 @ 1148:3ca1 — ActionSet: validate sequence
//   Large function (~100 lines). Validates action sequence integrity.
// FUN_1148_3d8d @ 1148:3d8d — ActionSet: serialize


// ========================================================================
// SEGMENT 1150: Token Management (7 functions)
// ========================================================================

// FUN_1150_0362 @ 1150:0362 — Token: base constructor
// FUN_1150_045b @ 1150:045b — Token: base destructor
// FUN_1150_04ed @ 1150:04ed — Token: compare
// FUN_1150_057f @ 1150:057f — Token: get type
// FUN_1150_071a @ 1150:071a — Token: set type
// FUN_1150_07bc @ 1150:07bc — Token: clone
// FUN_1150_091e @ 1150:091e — Token: serialize


// ========================================================================
// SEGMENT 1158: Token/Scene Operations (26 functions)
//
// String refs: "defaultCharacter == nil in demo",
// "defaultCharacter == nil in getCurrent", "Silence",
// "Trouble_with_PrepareToSpeakText", "Trouble_with_StopSpeech",
// "Token_is_not_in_textbuffer", "Attempting_to_insert_a_nil_token"
// ========================================================================

// FUN_1158_025c @ 1158:025c — ParaToken: constructor
//   Initializes parameter token for character properties.

// FUN_1158_02ea @ 1158:02ea — ParaToken: large constructor
//   Large function (~540 lines!). Complex token initialization.

// FUN_1158_0b6a @ 1158:0b6a — ParaToken: get character name
// FUN_1158_0b96 @ 1158:0b96 — ParaToken: get character mood
// FUN_1158_0bc9 @ 1158:0bc9 — ParaToken: get character pose
//   References: "missing_Setting_token_for_pose"

// FUN_1158_0c11 @ 1158:0c11 — ParaToken: get character position
//   Large function (~80 lines). References: "missing_Setting_token_for_position"
//   "missing_Setting_token_for_mood", "missing_Setting_token_for_orient"

// FUN_1158_0cc6 @ 1158:0cc6 — ParaToken: set character name
// FUN_1158_0eec @ 1158:0eec — ParaToken: set character mood
// FUN_1158_0f84 @ 1158:0f84 — ParaToken: set character pose
//   Large function (~50 lines).

// FUN_1158_10a0 @ 1158:10a0 — ParaToken: set character position
// FUN_1158_11fa @ 1158:11fa — ParaToken: get/set orientation
//   References: "missing_Setting_token_for_orientation"

// FUN_1158_1c24 @ 1158:1c24 — ParaToken: speech preparation
//   Large function (~85 lines). References: "Silence",
//   "Trouble_with_PrepareToSpeakText"

// FUN_1158_1e01 @ 1158:1e01 — ParaToken: start speaking
//   Large function (~90 lines). References: "defaultCharacter == nil in getCurrent"

// FUN_1158_1eba @ 1158:1eba — ParaToken: stop speaking
//   References: "Trouble_with_StopSpeech"

// FUN_1158_1f6f @ 1158:1f6f — ParaToken: speak text
// FUN_1158_2004 @ 1158:2004 — ParaToken: get speech text

// FUN_1158_2401 @ 1158:2401 — ParaToken: large update
//   Large function (~540 lines!). Complex update processing.
//   References: "atempt reset maintain nil charac...",
//   "unexpected_token_type_in_maintai..."

// FUN_1158_24f1 @ 1158:24f1 — ParaToken: text buffer management
//   Large function (~640 lines!). THE LARGEST FUNCTION.
//   Manages text buffer operations for the script editor.
//   References: "token_is_not_in_textbuffer",
//   "Attempting_to_insert_a_nil_token",
//   "Attempting_to_insert_beyond_end_of_D"

// FUN_1158_2a1c @ 1158:2a1c — ParaToken: update character state
// FUN_1158_2daa @ 1158:2daa — ParaToken: validate character
//   Large function (~160 lines).

// FUN_1158_2f79 @ 1158:2f79 — ParaToken: get speech duration
// FUN_1158_2ff5 @ 1158:2ff5 — ParaToken: get speech progress
// FUN_1158_3080 @ 1158:3080 — ParaToken: update speech state
//   Large function (~260 lines). References: "_No_update_was_requested",
//   "_Update_requested_before_prev..."

// FUN_1158_3365 @ 1158:3365 — ParaToken: render character
//   Large function (~380 lines!). Complex rendering.

// FUN_1158_39be @ 1158:39be — ParaToken: large update 2
//   Large function (~240 lines).

// FUN_1158_3c10 @ 1158:3c10 — ParaToken: finalize update
//   Large function (~290 lines).


// ========================================================================
// SEGMENT 1160: String/Token Utility (11 functions)
// ========================================================================

// FUN_1160_025c @ 1160:025c — String utility: constructor
// FUN_1160_02ca @ 1160:02ca — String utility: get length
// FUN_1160_0324 @ 1160:0324 — String utility: get character at index
// FUN_1160_0389 @ 1160:0389 — String utility: set character at index
// FUN_1160_03d1 @ 1160:03d1 — String utility: compare
// FUN_1160_047c @ 1160:047c — String utility: concatenate
// FUN_1160_0536 @ 1160:0536 — String utility: substring
// FUN_1160_0961 @ 1160:0961 — String utility: find character
// FUN_1160_0982 @ 1160:0982 — String utility: find substring
// FUN_1160_09a8 @ 1160:09a8 — String utility: tokenize
// FUN_1160_09f7 @ 1160:09f7 — String utility: detokenize


// ========================================================================
// SEGMENT 1168: Array Utility (3 functions)
// ========================================================================

// FUN_1168_025c @ 1168:025c — DynArray: constructor
//   Large function (~100 lines). Dynamic array initialization.

// FUN_1168_070b @ 1168:070b — DynArray: get element at index
// FUN_1168_0cb3 @ 1168:0cb3 — DynArray: set element at index


// ========================================================================
// SEGMENT 1170: Scene Token Operations 2 (22 functions)
// String refs: "nonactive_chracter_in_scenetoken", "defaultCharacter == nil in load",
// "No__positions_does_not_match_no_", "HobbyObjectPlural"
// ========================================================================

// FUN_1170_0a60 @ 1170:0a60 — SceneToken: get character count
// FUN_1170_0b88 @ 1170:0b88 — SceneToken: get character at index
//   Large function (~180 lines). Complex character access with validation.

// FUN_1170_0d16 @ 1170:0d16 — SceneToken: add character
// FUN_1170_0e01 @ 1170:0e01 — SceneToken: remove character
// FUN_1170_1087 @ 1170:1087 — SceneToken: find character by name
// FUN_1170_1355 @ 1170:1355 — SceneToken: get active characters
// FUN_1170_154f @ 1170:154f — SceneToken: set active character
//   Large function (~40 lines).

// FUN_1170_164a @ 1170:164a — SceneToken: process character events
//   Large function (~170 lines).

// FUN_1170_1838 @ 1170:1838 — SceneToken: get default character
// FUN_1170_1876 @ 1170:1876 — SceneToken: get setting token
// FUN_1170_1897 @ 1170:1897 — SceneToken: set setting token
// FUN_1170_18f9 @ 1170:18f9 — SceneToken: get scene property
//   Large function (~70 lines).

// FUN_1170_1b03 @ 1170:1b03 — SceneToken: set scene property
// FUN_1170_1bfa @ 1170:1bfa — SceneToken: get header info
// FUN_1170_1c5b @ 1170:1c5b — SceneToken: set header info
// FUN_1170_1c97 @ 1170:1c97 — SceneToken: validate
//   Large function (~75 lines).

// FUN_1170_1d5a @ 1170:1d5a — SceneToken: serialize
//   Large function (~50 lines).

// FUN_1170_1e55 @ 1170:1e55 — SceneToken: update display
//   Large function (~60 lines).

// FUN_1170_2010 @ 1170:2010 — SceneToken: get title
// FUN_1170_203d @ 1170:203d — SceneToken: set title
// FUN_1170_2101 @ 1170:2101 — SceneToken: get author
// FUN_1170_2122 @ 1170:2122 — SceneToken: set author


// ========================================================================
// SEGMENT 1178: Token Validation (9 functions)
// ========================================================================

// FUN_1178_09d2 @ 1178:09d2 — TokenValidator: validate scene
// FUN_1178_0a42 @ 1178:0a42 — TokenValidator: validate character
// FUN_1178_105f @ 1178:105f — TokenValidator: validate action
// FUN_1178_108d @ 1178:108d — TokenValidator: validate speech
// FUN_1178_1c38 @ 1178:1c38 — TokenValidator: validate position
//   Large function (~30 lines).
// FUN_1178_1cd0 @ 1178:1cd0 — TokenValidator: validate orientation
// FUN_1178_1d29 @ 1178:1d29 — TokenValidator: validate pose
// FUN_1178_1d4a @ 1178:1d4a — TokenValidator: validate mood
// FUN_1178_1d80 @ 1178:1d80 — TokenValidator: validate name


// ========================================================================
// SEGMENT 1180: Timer/Callback (2 functions)
// ========================================================================

// FUN_1180_0786 @ 1180:0786 — Timer: start animation timer
//   Large function (~130 lines). Sets up a timer callback for
//   animation frame updates.

// FUN_1180_0f9c @ 1180:0f9c — Timer: stop animation timer


// ========================================================================
// SEGMENT 1188: Exception Handler (2 functions)
// ========================================================================

// FUN_1188_0e6e @ 1188:0e6e — Exception: catch handler
// FUN_1188_1941 @ 1188:1941 — Exception: throw handler
