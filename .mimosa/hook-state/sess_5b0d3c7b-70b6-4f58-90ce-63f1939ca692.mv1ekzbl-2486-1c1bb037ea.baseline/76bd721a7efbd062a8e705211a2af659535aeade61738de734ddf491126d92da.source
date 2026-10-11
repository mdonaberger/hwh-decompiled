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
// SEGMENT 1120: Timer & Scheduled Event Management (54 functions)
// ========================================================================

// The core timer system. Manages a linked list of timed events
// that trigger callbacks at specified intervals. This is how the
// engine handles: animation frame advances, sound cue triggers,
// script callbacks, and delayed actions.

// FUN_1120_0ddd @ 1120:0ddd — Timer: create timer node
//   Allocates and initializes a timer event node.

// FUN_1120_0833 @ 1120:0833 — Timer: process tick
//   Large function. Main timer processing — advances all active
//   timers by one tick, fires expired callbacks, removes completed
//   timers from the linked list.

// FUN_1120_0fe6 @ 1120:0fe6 — Timer: add scheduled callback
//   Large function. Adds a callback to the timer queue with a
//   specified delay (in ticks). Used by the script engine to
//   schedule delayed actions like "wait 30 frames then do X".

// FUN_1120_00xx — Additional timer functions:
//   get/set delay, get/set callback, get/set user data,
//   cancel timer, pause/resume timer, timer expiry check,
//   linked list management, tick counter access.


// ========================================================================
// SEGMENT 1068: Animation Frame Sequencing (29 functions)
// ========================================================================

// Manages sprite animation frame sequences. Each animated sprite
// has a sequence of frames (stored as separate bitmap resources)
// that advance over time. This segment controls:
//   - Frame index tracking (current frame in sequence)
//   - Frame rate control (ticks per frame)
//   - Looping behavior (one-shot, loop, ping-pong)
//   - Frame callback triggers (onFrameComplete events)

// FUN_1068_0000 @ 1068:0000 — Animation: constructor
//   Large function (~50 lines). Initializes animation state with
//   default frame rate, loop mode, and starting frame.

// FUN_1068_0290 @ 1068:0290 — Animation: advance frame
//   Large function (~120 lines). Core animation advancement logic.
//   Increments frame counter, handles loop/ping-pong boundaries,
//   triggers on-complete callback if animation finished.

// FUN_1068_0623 @ 1068:0623 — Animation: get current frame index
// FUN_1068_07de @ 1068:07de — Animation: set current frame index
// FUN_1068_0a46 @ 1068:0a46 — Animation: get frame count
// FUN_1068_0b6d @ 1068:0b6d — Animation: set frame count
// FUN_1068_0bad @ 1068:0bad — Animation: get frame rate (ticks/frame)
// FUN_1068_0bf7 @ 1068:0bf7 — Animation: set frame rate
//   Large function (~40 lines). Adjusts the animation speed.
//   Frame rate is in "ticks per frame" — lower = faster.

// FUN_1068_0c92 @ 1068:0c92 — Animation: get loop mode
// FUN_1068_0d30 @ 1068:0d30 — Animation: set loop mode

// FUN_1068_0ea7 @ 1068:0ea7 — Animation: tick (advance if due)
//   Large function (~50 lines). Called every engine tick. Checks
//   if enough ticks have elapsed since last frame advance. If so,
//   calls FUN_1068_0290 to advance the frame.

// FUN_1068_0f9a @ 1068:0f9a — Animation: get tick counter
// FUN_1068_10a6 @ 1068:10a6 — Animation: reset tick counter
// FUN_1068_1180 @ 1068:1180 — Animation: is complete
//   Returns TRUE if the animation has reached its final frame
//   and is not set to loop.

// FUN_1068_123d @ 1068:123d — Animation: get on-complete callback
// FUN_1068_138a @ 1068:138a — Animation: set on-complete callback

// FUN_1068_141c @ 1068:141c — Animation: get sprite reference
// FUN_1068_14ba @ 1068:14ba — Animation: set sprite reference
//   Links the animation controller to a specific sprite.

// FUN_1068_15f6 @ 1068:15f6 — Animation: serialize to stream
//   Large function (~90 lines). Saves animation state to a file.

// FUN_1068_17b8 @ 1068:17b8 — Animation: get resource ID
// FUN_1068_1818 @ 1068:1818 — Animation: set resource ID
// FUN_1068_1878 @ 1068:1878 — Animation: get animation name
// FUN_1068_18e0 @ 1068:18e0 — Animation: set animation name
// FUN_1068_1930 @ 1068:1930 — Animation: get animation type
// FUN_1068_1980 @ 1068:1980 — Animation: set animation type

// FUN_1068_232f @ 1068:232f — Animation: load from resource
//   Large function (~50 lines). Loads an animation sequence
//   definition from the resource file (frame list, timing, etc.).

// FUN_1068_2499 @ 1068:2499 — Animation: play sound at frame
//   Large function (~150 lines). Associates a sound effect with
//   a specific animation frame. Plays the sound when that frame
//   is reached during playback.

// FUN_1068_3cdd @ 1068:3cdd — Animation: deserialize from stream
//   Large function (~280 lines). Restores animation state from a
//   saved file. Very large due to complex state reconstruction.

// FUN_1068_4e4e @ 1068:4e4e — Animation: deep copy
//   Large function (~170 lines). Creates a complete copy of an
//   animation object including all frame data and callbacks.


// ========================================================================
// SEGMENT 1128: Event Queue & Dispatch (38 functions)
// ========================================================================

// The event dispatch system. Manages a priority queue of engine
// events (animation complete, sprite click, timer expired, etc.)
// and dispatches them to registered handlers.

// FUN_1128_0000 @ 1128:0000 — EventQueue: constructor
// FUN_1128_00xx — EventQueue: enqueue, dequeue, peek, flush
//   References: "FlushEvents"
// FUN_1128_00xx — Event handlers for specific event types:
//   animation events, timer events, input events, script events
//   Total: 38 functions covering the full event lifecycle.


// ========================================================================
// SEGMENT 1038: Callback Management (12 functions)
// ========================================================================

// Manages registered callbacks for the timer and animation systems.
// Handles callback registration, deregistration, and invocation.

// FUN_1038_0000 @ 1038:0000 — Callback: register
//   Large function (~30 lines). Registers a callback function
//   with the engine's callback table.

// FUN_1038_0035 @ 1038:0035 — Callback: unregister
//   Removes a callback from the table.
//   References: "callback_deleted__op____d__chan"

// FUN_1038_0066 @ 1038:0066 — Callback: invoke
//   Calls a registered callback by its ID.

// FUN_1038_00d0 @ 1038:00d0 — Callback: get callback info
// FUN_1038_0105 @ 1038:0105 — Callback: set callback info
// FUN_1038_0131 @ 1038:0131 — Callback: get user data
// FUN_1038_0167 @ 1038:0167 — Callback: set user data

// FUN_1038_01d7 @ 1038:01d7 — Callback: validate
//   Large function (~35 lines). Validates that a callback ID
//   is still registered and hasn't been deleted.

// FUN_1038_01fd @ 1038:01fd — Callback: enumerate
//   Large function (~45 lines). Iterates through all registered
//   callbacks of a given type.

// FUN_1038_022a @ 1038:022a — Callback: get count
// FUN_1038_0289 @ 1038:0289 — Callback: purge expired
//   Removes all expired callbacks from the table.

// FUN_1038_0323 @ 1038:0323 — Callback: dispatch by type
//   Dispatches all pending callbacks of the specified type.
