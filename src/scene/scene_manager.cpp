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

// ListInit @ 1020:06cc (FUN_1020_06cc)
//   (the old "SceneToken constructor" label was wrong — seg-1020 list-record shell ctor (rope.rs))
//   Allocates 0x10 bytes, initializes from base class (10b8),
//   sets vtable to "scriptmode" + 10, type tag 0xD92.
//   Allocates an array of 16 elements (param_6 * 4 bytes).

// ListDtor @ 1020:07e8 (FUN_1020_07e8)
//   (list-record dtor (rope.rs list-record family))
//   Cleans up via base destructor (10b8), optionally frees memory.

// SceneToken::CopyInit @ 1020:090e (FUN_1020_090e)
//   Non-standard stack frame. Initializes scene token from parameters.

// ListInsert @ 1020:095b (FUN_1020_095b)
//   (the old "accessor" label was wrong — list insert (rope.rs))
//   Returns a field value from the scene token structure.

// SceneToken::Count @ 1020:09c9 (FUN_1020_09c9)
//   Returns the number of items in the scene token's internal array.

// ListRemove @ 1020:0aa1 (FUN_1020_0aa1)
//   (the old "get item" label was wrong — list remove (PROGRESS row PumpTick (FUN_1158_2daa): container drained via ListRemove (FUN_1020_0aa1) RemoveAt))
//   Returns the item at a given index from the scene's internal array.

// ListLookup @ 1020:0b5b (FUN_1020_0b5b)
//   (the old "set item" label was wrong — key-pair probe (rope.rs find by key pair))
//   Sets an item at a given index in the scene's internal array.

// Grow @ 1020:0bc3 (FUN_1020_0bc3)
//   Resizes the scene token's internal array.


// ========================================================================
// SEGMENT 1028: Scene Resource Management (23 functions)
// ========================================================================

// ShowfileCtor @ 1028:025c (FUN_1028_025c)
//   Allocates 0x18 bytes, initializes scene resource from base class.

// PreloadAll @ 1028:0498 (FUN_1028_0498)
//   Scene resource destructor

// SoundApply @ 1028:05a0 (FUN_1028_05a0)
//   Returns a field from the scene resource structure.

// SoundQuery @ 1028:0602 (FUN_1028_0602)
//   Set scene resource property

// SoundPlay @ 1028:06c4 (FUN_1028_06c4)
//   Scene resource: get count

// CursorProxy @ 1028:0726 (FUN_1028_0726)
//   Scene resource: get item at index

// ElementsCreate @ 1028:07cd (FUN_1028_07cd)
//   Large function (~50 lines). Calls into engine dispatch for rendering.

// ShowOpen @ 1028:090a (FUN_1028_090a)
//   Updates scene resource state. Iterates through scene elements.

// ShowClose @ 1028:09cb (FUN_1028_09cb)
//   Adds an element to the scene's element array.

// Close @ 1028:0b04 (FUN_1028_0b04)
//   Scene resource: remove element

// ReleaseAll @ 1028:0b7c (FUN_1028_0b7c)
//   Scene resource: find element

// SceneBuild @ 1028:0cbc (FUN_1028_0cbc)
//   Scene resource: load from file

// Open @ 1028:0dcb (FUN_1028_0dcb)
//   Scene resource: save to file

// SoundStop @ 1028:0e3e (FUN_1028_0e3e)
//   Called when scene needs redraw. Triggers render pipeline.

// SceneRelease @ 1028:0fdd (FUN_1028_0fdd)
//   Scene resource: set dimensions

// ArmToken @ 1028:1207 (FUN_1028_1207)
//   Scene resource: get width

// Reselect @ 1028:1280 (FUN_1028_1280)
//   Scene resource: get height

// SceneResource::RenderComposite @ 1028:132c (FUN_1028_132c)
//   Large function (~170 lines). Handles background rendering,
//   character positioning, and scene composition.

// Begin @ 1028:14fa (FUN_1028_14fa)
//   Handles scene transition animations.

// FadeIn @ 1028:155f (FUN_1028_155f)
//   Scene resource: fade in

// FadeOut @ 1028:15fe (FUN_1028_15fe)
//   Scene resource: fade out

// ReopenQuery @ 1028:1626 (FUN_1028_1626)
//   Scene resource: transition state accessor

// FlushRename @ 1028:16a8 (FUN_1028_16a8)
//   Scene resource: transition state setter


// ========================================================================
// SEGMENT 1030: Scene Background/Setting Objects (15 functions)
// ========================================================================

// CtrlRecordInit @ 1030:025c (FUN_1030_025c)
//   (the old "SceneSetting constructor" label was wrong — seg-1030 ctrl-record shell ctor (rope.rs))
//   Allocates 0x16 bytes. Initializes with:
//     vtable = "You_can_view..." + 2, type tag = 0x862
//     dimensions = 0x32 x 0x32, visibility flag = 1

// SceneSettingBaseDtor @ 1030:0303 (FUN_1030_0303)
//   SceneSetting destructor

// SetMovie @ 1030:035c (FUN_1030_035c)
//   (the old "render" label was wrong — ctrl-record set-verb (map))
//   Calls engine dispatch at offset 0x3E0 to draw the scene setting.

// Dir @ 1030:0461 (FUN_1030_0461)
//   SceneSetting: get background ID

// SetBgId @ 1030:04db (FUN_1030_04db)
//   SceneSetting: set background ID

// GetDims @ 1030:0520 (FUN_1030_0520)
//   SceneSetting: get scene dimensions

// SetDims @ 1030:0584 (FUN_1030_0584)
//   SceneSetting: set scene dimensions

// GetPos @ 1030:06ab (FUN_1030_06ab)
//   SceneSetting: get position

// Destroy @ 1030:0876 (FUN_1030_0876)
//   SceneSetting: update display

// SceneSetting::LoadFromResource @ 1030:0913 (FUN_1030_0913)
//   SceneSetting: load setting from resource

// ProxyInit @ 1030:0ca8 (FUN_1030_0ca8)
//   Large function (~70 lines). Reads multiple fields from setting object.

// ObjInit @ 1030:12dc (FUN_1030_12dc)
//   SceneSetting: compare settings

// SceneSettingBaseCtor @ 1030:13ae (FUN_1030_13ae)
//   Copies scene setting properties from a parent scene token.

// SceneSettingHeadDtor @ 1030:1406 (FUN_1030_1406)
//   SceneSetting: deep copy

// SceneSetting::Serialize @ 1030:16c8 (FUN_1030_16c8)
//   Large function (~85 lines). Writes scene setting to stream.


// ========================================================================
// SEGMENT 1038: Scene Utility (6 functions)
// ========================================================================

// SceneUtilCtor @ 1038:025c (FUN_1038_025c)
//   Scene utility: constructor
// SceneUtil::GetBounds @ 1038:1550 (FUN_1038_1550)
//   Scene utility: get bounding rect
// SceneUtil::SetBounds @ 1038:190f (FUN_1038_190f)
//   Scene utility: set bounding rect
// SceneUtil::GetVisible @ 1038:193d (FUN_1038_193d)
//   Scene utility: get visible flag
// SceneUtil::SetVisible @ 1038:196e (FUN_1038_196e)
//   Scene utility: set visible flag
// Scatter @ 1038:1998 (FUN_1038_1998)
//   Scene utility: compare/update


// ========================================================================
// SEGMENT 1040: Scene Stub (1 function)
// ========================================================================

// Ctor @ 1040:09ac (FUN_1040_09ac)
//   Single function, likely a factory or dispatch for scene objects.


// ========================================================================
// SEGMENT 1060: Scene Setup/Composition (10 functions)
// ========================================================================

// Draw @ 1060:0186 (FUN_1060_0186)
//   Large function (~30 lines). Initializes scene composition state.

// SceneComposer::AddChar @ 1060:023e (FUN_1060_023e)
//   Complex function (~50 lines). Validates character slot availability,
//   checks "More_active_characters_than_the_scene_can_handle".

// Repaint @ 1060:0315 (FUN_1060_0315)
//   (the old "remove character from scene" label was wrong — repaint finding (map))

// SceneComposer::GetCharCount @ 1060:034b (FUN_1060_034b)
//   SceneComposer: get character count

// SceneComposer::SetPos @ 1060:0381 (FUN_1060_0381)
//   Validates character is on-stage before setting position.
//   References: "Trying_to_set_the_position_of_an_offstage_character"

// ActorHide @ 1060:040f (FUN_1060_040f)
//   (the old "set character orientation" label was wrong — hide finding (map))
//   References: "Trying_to_set_the_orientation_of..."
//   "Trying_to_set_the_Orientation_of_..."

// SceneComposer::SetPose @ 1060:046c (FUN_1060_046c)
//   References: "Trying_to_set_the_pose_of_a_nil_character"
//   "Trying_to_set_the_pose_of_an_offstage_character"

// SceneComposer::SetMood @ 1060:04f1 (FUN_1060_04f1)
//   References: "Trying_to_set_the_mood_of_a_nil_character"
//   "Trying_to_set_the_mood_of_an_offstage_character"

// MirrorSet @ 1060:0563 (FUN_1060_0563)
//   (the old "set character mood" label was wrong — PROGRESS row MirrorSet (FUN_1060_0563) (THE MIRROR SETTER: token+0x14 = facing))
//   References: "Trying_to_put_an_onstage_character_offstage"
//   "Trying_to_take_an_offstage_character_..."

// SetSpeakState @ 1060:05f0 (FUN_1060_05f0)
//   Triggers scene redraw after character property changes.


// ========================================================================
// SEGMENT 1068: Scene Helper (6 functions)
// ========================================================================

// HelpHeaderCtor @ 1068:02d3 (FUN_1068_02d3)
//   (the old "validate scene state" label was wrong — help-header record ctor (rope.rs wave-28))
// DialogCtor @ 1068:085a (FUN_1068_085a)
//   (the old "get scene property" label was wrong — dialog record ctor shell (rope.rs wave-28))
//   Large function (~85 lines). Complex property access with validation.
// MenuCommandDispatch @ 1068:0dfc (FUN_1068_0dfc)
//   (the old "set scene property" label was wrong — menu command dispatch (rope.rs wave-28))
// MenuMeasure @ 1068:0e28 (FUN_1068_0e28)
//   (the old "notify scene changed" label was wrong — sums ref-array elements (rope.rs wave-28))
// FindById @ 1068:10e1 (FUN_1068_10e1)
//   (the old "compare scene states" label was wrong — find-by-id scan, fatal on miss (rope.rs wave-28))
// KeyPairLookup @ 1068:19f3 (FUN_1068_19f3)
//   (the old "allocate scene buffer" label was wrong — key-pair lookup passthrough (rope.rs wave-28))


// ========================================================================
// SEGMENT 10e8: Scene State Management (6 functions)
// ========================================================================

// SceneState::GetState @ 10e8:0c3a (FUN_10e8_0c3a)
//   SceneState: get current state
// SceneState::SetState @ 10e8:11aa (FUN_10e8_11aa)
//   SceneState: set current state
// PushState @ 10e8:16b2 (FUN_10e8_16b2)
//   SceneState: push state onto stack
// PopState @ 10e8:16ec (FUN_10e8_16ec)
//   SceneState: pop state from stack
// CompareStates @ 10e8:1c3f (FUN_10e8_1c3f)
//   Large function (~40 lines).
// CloneState @ 10e8:1c73 (FUN_10e8_1c73)
//   SceneState: clone state


// ========================================================================
// SEGMENT 10f0: Scene Utility 2 (2 functions)
// ========================================================================

// SceneUtil::Serialize @ 10f0:025c (FUN_10f0_025c)
//   Large function (~47 lines). Writes scene data to output stream.
// SceneUtil::Deserialize @ 10f0:04c1 (FUN_10f0_04c1)
//   Scene utility: deserialize scene


// ========================================================================
// SEGMENT 1100: Scene Display (12 functions)
// ========================================================================

// SceneDisplay::SceneDisplay @ 1100:028e (FUN_1100_028e)
//   SceneDisplay: constructor
// SceneDisplay::~SceneDisplay @ 1100:049e (FUN_1100_049e)
//   SceneDisplay: destructor
// RenderFrame @ 1100:055d (FUN_1100_055d)
//   SceneDisplay: render frame
// GetViewport @ 1100:0af5 (FUN_1100_0af5)
//   SceneDisplay: get viewport rect
// SetViewport @ 1100:0b98 (FUN_1100_0b98)
//   SceneDisplay: set viewport rect
// GetZoom @ 1100:0bb6 (FUN_1100_0bb6)
//   SceneDisplay: get zoom level
// SetZoom @ 1100:0bd4 (FUN_1100_0bd4)
//   SceneDisplay: set zoom level
// ScrollTo @ 1100:0f82 (FUN_1100_0f82)
//   SceneDisplay: scroll to position
// GetDisplayMode @ 1100:12a8 (FUN_1100_12a8)
//   SceneDisplay: get display mode
// SetDisplayMode @ 1100:136b (FUN_1100_136b)
//   SceneDisplay: set display mode
// InvalidateRegion @ 1100:1aeb (FUN_1100_1aeb)
//   SceneDisplay: invalidate region
// UpdateDisplay @ 1100:1b5d (FUN_1100_1b5d)
//   SceneDisplay: update display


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

// SceneToken::SceneToken @ 1148:02f8 (FUN_1148_02f8)
//   Large function (~880 lines!). Creates the complete scene token
//   including all sub-tokens, characters, settings, and action sequences.
//   This is one of the largest functions in the entire DLL.

// SceneToken::GetDocInfo @ 1148:11e1 (FUN_1148_11e1)
//   References: "Hollywood_High_Help"

// SceneToken::SaveDoc @ 1148:133e (FUN_1148_133e)
//   Handles file save workflow with error checking.

// SceneToken::OpenDoc @ 1148:14a0 (FUN_1148_14a0)
//   Handles file open workflow, checks for locked files.

// SceneToken::SaveAs @ 1148:15ab (FUN_1148_15ab)
//   Creates a new file from the current scene.

// SceneToken::InsertEvent @ 1148:169b (FUN_1148_169b)
//   Large function (~160 lines). Inserts an event token into the scene's
//   action sequence at the correct position.

// SceneToken::RemoveEvent @ 1148:1796 (FUN_1148_1796)
//   SceneToken: remove event token

// CreateEventToken @ 1148:1829 (FUN_1148_1829)
//   (the old "get event token at index" label was wrong — body dispatches token construction (calls BuildEventToken (FUN_1148_196e) / FUN_1148_1b16))
//   SceneToken: get event token at index

// BuildEventToken @ 1148:196e (FUN_1148_196e)
//   Large function (~180 lines). Constructs an EventToken for a
//   character action. References: "needed_to_construct_a_EventToken"

// EventToken::EventToken @ 1148:1b16 (FUN_1148_1b16)
//   Large function (~300 lines). Builds a complete EventToken with
//   character enter/exit actions, speech, and movement.
//   References: "_enters_from_offstage_left", "_enters_from_offstage_right"

// EventToken::Speech @ 1148:1db5 (FUN_1148_1db5)
//   Large function (~60 lines). Processes speech events.

// EventToken::Render @ 1148:1e81 (FUN_1148_1e81)
//   Large function (~150 lines). Renders the event's visual representation.
//   References: "The_selection_can_not_be_spoken_by_the_default..."

// EventToken::UpdateState @ 1148:22ee (FUN_1148_22ee)
//   Large function (~190 lines). Updates event token state.

// RecordCommand @ 1148:24cb (FUN_1148_24cb)
//   (the old "process instructions" label was wrong — PROGRESS row RecordCommand (FUN_1148_24cb) (EDITOR command recorder, op 2; NOT a playback processor))
//   Large function (~160 lines). Processes action sequence instructions.
//   References: "Trying_to_set_the_position_of_an_offstage_character",
//   "Trying_to_set_the_Orientation_of...", "Trying_to_set_the_pose_of_an_off_..."

// RecordMove @ 1148:27d6 (FUN_1148_27d6)
//   (PROGRESS row RecordMove (FUN_1148_27d6) — editor recorder, movement intent)
//   Large function (~160 lines). Processes character movement instructions.
//   References: "Trying_to_set_the_mood_of_an_off_...",
//   "Trying_to_put_an_onstage_charact_...", "Trying_to_take_an_offstage_chara_..."

// RecordAnimate @ 1148:2b64 (FUN_1148_2b64)
//   (PROGRESS row RecordAnimate (FUN_1148_2b64) — editor recorder, op 4 (animation intent))
//   Large function (~270 lines!). Processes animation frame instructions.
//   References: "Trying_to_set_the_pose_of_a_nil_c_...",
//   "Trying_update_a_nil_character", "nonactive_chracter_in_scenetoken"

// RecordHeader @ 1148:2dee (FUN_1148_2dee)
//   (PROGRESS row RecordHeader (FUN_1148_2dee) — editor recorder, op 19 ("%2hd%2hd%2hd%s" header))
//   Large function (~160 lines). Dispatches action instructions by type.
//   References: "Trying_perform_an_action_with_a_n_...",
//   "Trying_perform_a_move_with_a_nil_...",
//   "Trying_perform_a_flip_with_a_nil_..."

// ActionSet::GetCount @ 1148:3051 (FUN_1148_3051)
//   ActionSet: get instruction count

// Show::InsertTokenGeneral @ 1148:33a6 (FUN_1148_33a6)
//   (the old "get instruction at index" label was wrong — PROGRESS row Show::InsertTokenGeneral (FUN_1148_33a6) (asm-recovered))
//   Large function (~190 lines). Returns instruction details.
//   References: "Bad_instruction_type_in_ActionSe"

// ActionSet::SetInstruction @ 1148:3502 (FUN_1148_3502)
//   ActionSet: set instruction at index

// ActionSet::UpdateDisplay @ 1148:3544 (FUN_1148_3544)
//   ActionSet: update display

// ActionSet::ResizeInstructions @ 1148:391e (FUN_1148_391e)
//   Large function (~240 lines). Resizes and reorganizes instructions.
//   References: "Attempt_to_speak_an_empty_string"

// ActionSet::ClearAll @ 1148:3b4b (FUN_1148_3b4b)
//   ActionSet: clear all instructions
// ActionSet::Begin @ 1148:3b9d (FUN_1148_3b9d)
//   ActionSet: begin iterator
// ActionSet::End @ 1148:3be5 (FUN_1148_3be5)
//   ActionSet: end iterator
// ActionSet::FindInstruction @ 1148:3c46 (FUN_1148_3c46)
//   Large function (~100 lines). Searches for a specific instruction.
// ActionSet::Validate @ 1148:3ca1 (FUN_1148_3ca1)
//   Large function (~100 lines). Validates action sequence integrity.
// ActionSet::Serialize @ 1148:3d8d (FUN_1148_3d8d)
//   ActionSet: serialize


// ========================================================================
// SEGMENT 1150: Token Management (7 functions)
// ========================================================================

// Token::Token @ 1150:0362 (FUN_1150_0362)
//   Token: base constructor
// Token::~Token @ 1150:045b (FUN_1150_045b)
//   Token: base destructor
// Token::Compare @ 1150:04ed (FUN_1150_04ed)
//   Token: compare
// Token::GetType @ 1150:057f (FUN_1150_057f)
//   Token: get type
// Token::SetType @ 1150:071a (FUN_1150_071a)
//   Token: set type
// Token::Clone @ 1150:07bc (FUN_1150_07bc)
//   Token: clone
// Token::Serialize @ 1150:091e (FUN_1150_091e)
//   Token: serialize


// ========================================================================
// SEGMENT 1158: Token/Scene Operations (26 functions)
//
// String refs: "defaultCharacter == nil in demo",
// "defaultCharacter == nil in getCurrent", "Silence",
// "Trouble_with_PrepareToSpeakText", "Trouble_with_StopSpeech",
// "Token_is_not_in_textbuffer", "Attempting_to_insert_a_nil_token"
// ========================================================================

// ParaToken::ParaToken @ 1158:025c (FUN_1158_025c)
//   Initializes parameter token for character properties.

// TickBody @ 1158:02ea (FUN_1158_02ea)
//   (the old "ParaToken: large constructor" label was wrong — see PROGRESS row TickBody (FUN_1158_02ea) (tick body))
//   Large function (~540 lines!). Complex token initialization.

// ParaToken::GetCharName @ 1158:0b6a (FUN_1158_0b6a)
//   ParaToken: get character name
// ParaToken::GetMood @ 1158:0b96 (FUN_1158_0b96)
//   ParaToken: get character mood
// ParaToken::GetPose @ 1158:0bc9 (FUN_1158_0bc9)
//   References: "missing_Setting_token_for_pose"

// ParaToken::GetPosition @ 1158:0c11 (FUN_1158_0c11)
//   Large function (~80 lines). References: "missing_Setting_token_for_position"
//   "missing_Setting_token_for_mood", "missing_Setting_token_for_orient"

// ParaToken::SetCharName @ 1158:0cc6 (FUN_1158_0cc6)
//   ParaToken: set character name
// PostSpan @ 1158:0eec (FUN_1158_0eec)
//   (the old "set character mood" label was wrong — PROGRESS row Chop (FUN_1158_1c24): per-span cue posts go through FUN_1158_0eec)
// ParaToken::SetPose @ 1158:0f84 (FUN_1158_0f84)
//   Large function (~50 lines).

// ParaToken::SetPosition @ 1158:10a0 (FUN_1158_10a0)
//   ParaToken: set character position
// ParaToken::Orientation @ 1158:11fa (FUN_1158_11fa)
//   References: "missing_Setting_token_for_orientation"

// Chop @ 1158:1c24 (FUN_1158_1c24)
//   Large function (~85 lines). References: "Silence",
//   "Trouble_with_PrepareToSpeakText"

// StartSpeech @ 1158:1e01 (FUN_1158_1e01)
//   Large function (~90 lines). References: "defaultCharacter == nil in getCurrent"

// StopSpeech @ 1158:1eba (FUN_1158_1eba)
//   (the cited "Trouble_with_StopSpeech" literal is folklore — no such string in MAIN16 (PROGRESS row FUN_1158_1eba))
//   References: "Trouble_with_StopSpeech"

// ParaToken::SpeakText @ 1158:1f6f (FUN_1158_1f6f)
//   ParaToken: speak text
// ParaToken::GetSpeechText @ 1158:2004 (FUN_1158_2004)
//   ParaToken: get speech text

// ParaToken::Refresh @ 1158:2401 (FUN_1158_2401)
//   Large function (~540 lines!). Complex update processing.
//   References: "atempt reset maintain nil charac...",
//   "unexpected_token_type_in_maintai..."

// ApplyPasses @ 1158:24f1 (FUN_1158_24f1)
//   (the old "text buffer management" label was wrong — see PROGRESS row ApplyPasses (FUN_1158_24f1) (3 apply passes over scene+0x6e))
//   Large function (~640 lines!). THE LARGEST FUNCTION.
//   Manages text buffer operations for the script editor.
//   References: "token_is_not_in_textbuffer",
//   "Attempting_to_insert_a_nil_token",
//   "Attempting_to_insert_beyond_end_of_D"

// ParaToken::UpdateCharState @ 1158:2a1c (FUN_1158_2a1c)
//   ParaToken: update character state
// PumpTick @ 1158:2daa (FUN_1158_2daa)
//   (the old "validate character" label was wrong — see PROGRESS row PumpTick (FUN_1158_2daa) (playback pump))
//   Large function (~160 lines).

// BatchEnd @ 1158:2f79 (FUN_1158_2f79)
//   ParaToken: get speech duration
// ParaToken::GetProgress @ 1158:2ff5 (FUN_1158_2ff5)
//   ParaToken: get speech progress
// ParaToken::UpdateSpeech @ 1158:3080 (FUN_1158_3080)
//   Large function (~260 lines). References: "_No_update_was_requested",
//   "_Update_requested_before_prev..."

// ParaToken::Render @ 1158:3365 (FUN_1158_3365)
//   Large function (~380 lines!). Complex rendering.

// PrepareToSpeakText @ 1158:39be (FUN_1158_39be)
//   Large function (~240 lines).

// ChopSpans @ 1158:3c10 (FUN_1158_3c10)
//   Large function (~290 lines).


// ========================================================================
// SEGMENT 1160: String/Token Utility (11 functions)
// ========================================================================

// String::String @ 1160:025c (FUN_1160_025c)
//   String utility: constructor
// String::GetLength @ 1160:02ca (FUN_1160_02ca)
//   String utility: get length
// ArmStateOp @ 1160:0324 (FUN_1160_0324)
//   (the old "get character at index" label was wrong — PROGRESS row TickBody (FUN_1158_02ea) names ArmStateOp (FUN_1160_0324) as the arm primitive)
// CancelStale @ 1160:0389 (FUN_1160_0389)
//   (the old "set character at index" label was wrong — stale-cancel primitive (PROGRESS row FUN_1158_02ea))
// FireOnce @ 1160:03d1 (FUN_1160_03d1)
//   (the old "compare" label was wrong — fire-once primitive (PROGRESS row FUN_1158_02ea))
// StateOpMerge @ 1160:047c (FUN_1160_047c)
//   (the census "concatenate" label is suspect — seg-1160 also hosts the armed state-op primitives (PROGRESS row FUN_1158_02ea))
// String::Substr @ 1160:0536 (FUN_1160_0536)
//   String utility: substring
// String::FindChar @ 1160:0961 (FUN_1160_0961)
//   String utility: find character
// String::FindStr @ 1160:0982 (FUN_1160_0982)
//   String utility: find substring
// String::Tokenize @ 1160:09a8 (FUN_1160_09a8)
//   String utility: tokenize
// String::Detokenize @ 1160:09f7 (FUN_1160_09f7)
//   String utility: detokenize


// ========================================================================
// SEGMENT 1168: Array Utility (3 functions)
// ========================================================================

// DynArray::DynArray @ 1168:025c (FUN_1168_025c)
//   Large function (~100 lines). Dynamic array initialization.

// DynArray::GetAt @ 1168:070b (FUN_1168_070b)
//   DynArray: get element at index
// DynArray::SetAt @ 1168:0cb3 (FUN_1168_0cb3)
//   DynArray: set element at index


// ========================================================================
// SEGMENT 1170: Scene Token Operations 2 (22 functions)
// String refs: "nonactive_chracter_in_scenetoken", "defaultCharacter == nil in load",
// "No__positions_does_not_match_no_", "HobbyObjectPlural"
// ========================================================================

// SceneToken::GetCharCount @ 1170:0a60 (FUN_1170_0a60)
//   SceneToken: get character count
// SceneToken::GetCharAt @ 1170:0b88 (FUN_1170_0b88)
//   Large function (~180 lines). Complex character access with validation.

// SceneToken::AddChar @ 1170:0d16 (FUN_1170_0d16)
//   SceneToken: add character
// SceneToken::RemoveChar @ 1170:0e01 (FUN_1170_0e01)
//   SceneToken: remove character
// SceneToken::FindChar @ 1170:1087 (FUN_1170_1087)
//   SceneToken: find character by name
// SceneToken::GetActiveChars @ 1170:1355 (FUN_1170_1355)
//   SceneToken: get active characters
// SceneToken::SetActiveChar @ 1170:154f (FUN_1170_154f)
//   Large function (~40 lines).

// SceneToken::ProcessEvents @ 1170:164a (FUN_1170_164a)
//   Large function (~170 lines).

// SceneToken::GetDefaultChar @ 1170:1838 (FUN_1170_1838)
//   SceneToken: get default character
// SceneToken::GetSetting @ 1170:1876 (FUN_1170_1876)
//   SceneToken: get setting token
// SceneToken::SetSetting @ 1170:1897 (FUN_1170_1897)
//   SceneToken: set setting token
// SceneToken::GetSceneProp @ 1170:18f9 (FUN_1170_18f9)
//   Large function (~70 lines).

// SceneToken::SetSceneProp @ 1170:1b03 (FUN_1170_1b03)
//   SceneToken: set scene property
// SceneToken::GetHeader @ 1170:1bfa (FUN_1170_1bfa)
//   SceneToken: get header info
// SceneToken::SetHeader @ 1170:1c5b (FUN_1170_1c5b)
//   SceneToken: set header info
// SceneToken::Validate @ 1170:1c97 (FUN_1170_1c97)
//   Large function (~75 lines).

// SceneToken::Serialize @ 1170:1d5a (FUN_1170_1d5a)
//   Large function (~50 lines).

// SceneToken::UpdateDisplay @ 1170:1e55 (FUN_1170_1e55)
//   Large function (~60 lines).

// CastKey @ 1170:2010 (FUN_1170_2010)
//   (the old "get title" label was wrong — see PROGRESS row CastKey (FUN_1170_2010) (char-DB key))
// SceneToken::SetTitle @ 1170:203d (FUN_1170_203d)
//   SceneToken: set title
// SceneToken::GetAuthor @ 1170:2101 (FUN_1170_2101)
//   SceneToken: get author
// SceneToken::SetAuthor @ 1170:2122 (FUN_1170_2122)
//   SceneToken: set author


// ========================================================================
// SEGMENT 1178: Token Validation (9 functions)
// ========================================================================

// TokenValidator::ValidateScene @ 1178:09d2 (FUN_1178_09d2)
//   TokenValidator: validate scene
// ValidateChar @ 1178:0a42 (FUN_1178_0a42)
//   TokenValidator: validate character
// ValidateAction @ 1178:105f (FUN_1178_105f)
//   TokenValidator: validate action
// ValidateSpeech @ 1178:108d (FUN_1178_108d)
//   TokenValidator: validate speech
// ValidatePosition @ 1178:1c38 (FUN_1178_1c38)
//   Large function (~30 lines).
// ValidateOrientation @ 1178:1cd0 (FUN_1178_1cd0)
//   TokenValidator: validate orientation
// ValidatePose @ 1178:1d29 (FUN_1178_1d29)
//   TokenValidator: validate pose
// ValidateMood @ 1178:1d4a (FUN_1178_1d4a)
//   TokenValidator: validate mood
// ValidateName @ 1178:1d80 (FUN_1178_1d80)
//   TokenValidator: validate name


// ========================================================================
// SEGMENT 1180: Timer/Callback (2 functions)
// ========================================================================

// StartAnimTimer @ 1180:0786 (FUN_1180_0786)
//   Large function (~130 lines). Sets up a timer callback for
//   animation frame updates.

// StopAnimTimer @ 1180:0f9c (FUN_1180_0f9c)
//   Timer: stop animation timer


// ========================================================================
// SEGMENT 1188: Exception Handler (2 functions)
// ========================================================================

// ApplyCompositorKind @ 1188:0e6e (FUN_1188_0e6e)
//   (the old "Exception: catch handler" label was wrong — see PROGRESS row ApplyCompositorKind (FUN_1188_0e6e) (compositor-record applier))
// RequestUpdate @ 1188:1941 (FUN_1188_1941)
//   (the old "Exception: throw handler" label was wrong — body errors "_Update_requested_before_prev_"/"_No_update_was_requested_" (main16_raw.c))
