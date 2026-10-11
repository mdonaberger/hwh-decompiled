/*
 * HH16.EXE — Window Manager
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Covers segments: 1098 (78 functions), 1080 (47 functions), 1030 (16 functions)
 *
 * The window manager handles all Win16 window creation, message dispatch,
 * and widget management for the Hollywood High application. This includes
 * registering the application window class ("blt_db_window_class"),
 * creating the main scene window, managing dialog boxes, scrollbar
 * controls, button widgets, and the WinMain message pump.
 *
 * Segment 1098 is the largest — it contains the main window procedure
 * (WndProc) with WM_xxx message handlers for paint, timer, mouse,
 * keyboard, size, destroy, and custom messages.
 *
 * Segment 1080 contains the widget/property access layer — small get/set
 * functions for window attributes (position, size, visibility, title, etc).
 *
 * Segment 1030 contains the WinMain entry wrapper and initial window
 * creation logic.
 *
 * String references:
 *   "blt_db_window_class" — registered window class name
 *   "WinMain" — entry point string
 *   "BUTTON" — standard Win16 button control
 *   "scrollbar" — scrollbar control class
 *   "dragCursor" / "rotateCursor" — custom cursor resources
 *   "Refresh_Window" / "Copy_gFinal_To_Window"
 *   "Too_many_rects_in_one_time_slice"
 *
 * Raw Ghidra output: decomp/hh16_raw.c
 */

#include <stdint.h>

// ========================================================================
// SEGMENT 1030: Window Creation & WinMain (16 functions)
// ========================================================================

// FUN_1030_0000 @ 1030:0000 — Register window class
//   Registers "blt_db_window_class" with the Windows kernel.
//   Sets up WNDCLASS structure: style, wndproc, icon, cursor, brush,
//   menu, and instance handle. Called during application initialization.

// FUN_1030_007a @ 1030:007a — Create main application window
//   Creates the Hollywood High main window with specified dimensions
//   and style. Uses CREATEWINDOW API with the registered class name.

// FUN_1030_03cb @ 1030:03cb — Window class initialization helper
//   Large function (~60 lines). Sets up window class parameters
//   including background brush, icon, and cursor assignments.

// FUN_1030_0557 @ 1030:0557 — Initialize window position/size
//   Centers the main window on screen based on system metrics.

// FUN_1030_081d @ 1030:081d — Get system display metrics
//   Queries Win16 GetSystemMetrics for screen dimensions.

// FUN_1030_084a @ 1030:084a — Set window title text
//   Sets the main window title bar text.

// FUN_1030_08a7 @ 1030:08a7 — Show/hide window
//   Shows or hides a window using ShowWindow API.

// FUN_1030_094a @ 1030:094a — Window resize handler
//   Large function (~30 lines). Handles WM_SIZE message, updates
//   internal window dimensions and triggers redraw.

// FUN_1030_0a34 @ 1030:0a34 — Window move handler
//   Large function (~60 lines). Handles WM_MOVE message, updates
//   internal window position tracking.

// FUN_1030_0be4 @ 1030:0be4 — Full window creation pipeline
//   Large function (~150 lines). Complete window creation sequence:
//   registers class, creates window, positions it, sets up
//   double-buffering surfaces, and shows the window.

// FUN_1030_0ed2 @ 1030:0ed2 — Double-buffer initialization
//   Creates offscreen bitmaps for double-buffered rendering.
//   Allocates gFinal and gDressed DC/bitmap pairs.

// FUN_1030_0f3e @ 1030:0f3e — Double-buffer cleanup
//   Large function (~120 lines). Releases all offscreen bitmap
//   resources: gFinal, gDressed, and associated DCs/bitmaps.

// FUN_1030_1378 @ 1030:1378 — Window procedure dispatcher
//   Large function (~220 lines). Main WndProc — dispatches WM_*
//   messages to appropriate handlers:
//     WM_PAINT → trigger scene redraw
//     WM_TIMER → advance animation frame
//     WM_MOUSEMOVE → update cursor position
//     WM_LBUTTONDOWN → scene click handler
//     WM_LBUTTONUP → scene release handler
//     WM_SIZE → resize handler
//     WM_DESTROY → cleanup and PostQuitMessage
//     Custom messages → engine-specific commands

// FUN_1030_1e95 @ 1030:1e95 — WM_PAINT handler
//   Processes WM_PAINT by copying the offscreen buffer to the window.
//   References: "Copy_gFinal_To_Window"

// FUN_1030_1ee7 @ 1030:1ee7 — WM_ERASEBKGND handler
//   Prevents background erasure by returning TRUE (double-buffered).

// FUN_1030_1f4f @ 1030:1f4f — WM_DESTROY handler
//   Cleanup: releases resources and calls PostQuitMessage(0).


// ========================================================================
// SEGMENT 1098: Window Procedure & Message Handlers (78 functions)
// ========================================================================

// This segment contains the core window management logic. Functions here
// handle the Win16 message loop, window creation/destruction, painting,
// timer events, mouse/keyboard input, and dialog management.

// FUN_1098_0000 @ 1098:0000 — WndProc main entry
//   Main window procedure. Dispatches messages to handlers.

// FUN_1098_001f @ 1098:001f — Initialize window data
//   Sets up window-private data on WM_NCCREATE/WM_CREATE.

// FUN_1098_0066 @ 1098:0066 — WM_CREATE handler
//   Large function (~30 lines). Creates child controls, sets up
//   double-buffering, initializes timers.

// FUN_1098_00e1 @ 1098:00e1 — WM_PAINT BeginPaint/EndPaint wrapper
//   Standard BeginPaint/EndPaint with offscreen buffer blit.

// FUN_1098_015b @ 1098:015b — WM_TIMER handler (animation tick)
//   Large function (~80 lines). The main animation timer callback.
//   Called at ~30fps (timer ID set during init). Advances animation
//   frames, processes sprite movement, and triggers scene refresh.

// FUN_1098_03ad @ 1098:03ad — WM_LBUTTONDOWN handler
//   Large function (~120 lines). Handles mouse click in scene area.
//   Performs hit-testing against scene objects (actors, buttons),
//   starts drag operations, and dispatches click events to the
//   script engine.

// FUN_1098_047d @ 1098:047d — WM_LBUTTONUP handler
//   Ends drag operation, dispatches mouse-up event.

// FUN_1098_0499 @ 1098:0499 — WM_RBUTTONDOWN handler
//   Right-click handling (context menu trigger).

// FUN_1098_04c9 @ 1098:04c9 — WM_MOUSEMOVE handler
//   Updates cursor position, handles drag tracking.

// FUN_1098_04fb @ 1098:04fb — WM_KEYDOWN handler
//   Large function (~30 lines). Processes keyboard input for
//   scene interaction (arrow keys, shortcuts, etc.).

// FUN_1098_055f @ 1098:055f — WM_CHAR handler
//   Processes character input for text entry.

// FUN_1098_05cf @ 1098:05cf — WM_SIZE handler
//   Resizes offscreen buffers to match new window size.

// FUN_1098_0646 @ 1098:0646 — WM_COMMAND handler
//   Large function (~100 lines). Dispatches menu and control
//   notifications. Handles button clicks, scrollbar changes,
//   and dialog results.

// FUN_1098_06f9 @ 1098:06f9 — WM_VSCROLL handler
//   Vertical scrollbar message processing.

// FUN_1098_0740 @ 1098:0740 — WM_HSCROLL handler
//   Large function (~100 lines). Horizontal scrollbar processing.

// FUN_1098_0846 @ 1098:0846 — WM_SYSCOMMAND handler
//   System menu command processing (close, minimize, etc.).

// FUN_1098_090d @ 1098:090d — WM_ACTIVATE handler
//   Large function (~130 lines). Window activation/deactivation.
//   Pauses/resumes animation and sound when focus changes.

// FUN_1098_0a3c @ 1098:0a3c — WM_ENABLE handler
//   Window enable/disable state change.

// FUN_1098_0a79 @ 1098:0a79 — WM_SETFOCUS handler
//   Window gains keyboard focus.

// FUN_1098_0ae1 @ 1098:0ae1 — WM_KILLFOCUS handler
//   Window loses keyboard focus.

// FUN_1098_0b24 @ 1098:0b24 — Create child button control
//   Creates a BUTTON child window in the scene area.

// FUN_1098_0b82 @ 1098:0b82 — Create scrollbar control
//   Large function (~30 lines). Creates a scrollbar child window.

// FUN_1098_0be7 @ 1098:0be7 — Set scrollbar range
//   Sets the min/max range of a scrollbar control.

// FUN_1098_0c3f @ 1098:0c3f — Set scrollbar position
//   Moves the scrollbar thumb to the specified position.

// FUN_1098_0c5b @ 1098:0c5b — Get scrollbar position
//   Returns the current scrollbar thumb position.

// FUN_1098_0c79 @ 1098:0c79 — Show scrollbar control
//   Shows or hides a scrollbar (ShowScrollBar API).

// FUN_1098_0d9f @ 1098:0d9f — Enable scrollbar arrows
//   Enables or disables scrollbar arrows.

// FUN_1098_0e11 @ 1098:0e11 — Invalidate window rectangle
//   Marks a rectangle as needing repaint (InvalidateRect).

// FUN_1098_0e39 @ 1098:0e39 — BitBlt helper (copy screen region)
//   Large function (~35 lines). Copies a rectangular region from
//   one DC to another using BitBlt. Used for double-buffer flip.
//   References: "Refresh_Window"

// FUN_1098_0f54 @ 1098:0f54 — Get window DC
//   Returns the device context for a window.

// FUN_1098_0f74 @ 1098:0f74 — Release window DC
//   Releases a device context obtained by GetDC/GetWindowDC.

// FUN_1098_1060 @ 1098:1060 — Create compatible DC
//   Creates a memory DC compatible with the screen (for offscreen
//   bitmap rendering).

// FUN_1098_10bd @ 1098:10bd — Create compatible bitmap
//   Creates a bitmap compatible with the specified DC.

// FUN_1098_1192 @ 1098:1192 — Select GDI object
//   Selects a GDI object (bitmap, pen, brush) into a DC.

// FUN_1098_11f8 @ 1098:11f8 — Delete GDI object
//   Large function (~30 lines). Deletes a GDI object to free resources.

// FUN_1098_125e @ 1098:125e — Set window text
//   Large function (~130 lines). Sets the text/title of a window.
//   Handles text rendering setup for scene elements.

// FUN_1098_14d0 @ 1098:14d0 — Dialog box creation
//   Creates a modal dialog box from a dialog resource.

// FUN_1098_159d @ 1098:159d — Get dialog item text
//   Large function (~50 lines). Retrieves text from a dialog control.

// FUN_1098_16d0 @ 1098:16d0 — Set dialog item text
//   Sets text in a dialog control.

// FUN_1098_170a @ 1098:170a — Check dialog button
//   Sets the check state of a radio button or check box.

// FUN_1098_1744 @ 1098:1744 — Is dialog button checked
//   Large function (~50 lines). Returns the check state of a button.

// FUN_1098_1798 @ 1098:1798 — Enable dialog item
//   Enables or disables a dialog control.

// FUN_1098_17ad @ 1098:17ad — Show dialog item
//   Shows or hides a dialog control.

// FUN_1098_17c2 @ 1098:17c2 — Set dialog item focus
//   Sets focus to a dialog control.

// FUN_1098_183d @ 1098:183d — Get dialog item rect
//   Gets the screen rectangle of a dialog control.

// FUN_1098_19ce @ 1098:19ce — Draw text helper
//   Draws text into a DC with formatting options.

// FUN_1098_1a01 @ 1098:1a01 — Fill rectangle
//   Fills a rectangle with a brush via FillRect API.

// FUN_1098_1a6e @ 1098:1a6e — Frame rectangle
//   Draws a border around a rectangle.

// FUN_1098_1ac5 @ 1098:1ac5 — Get text extent
//   Calculates the width/height of a text string.

// FUN_1098_1bb9 @ 1098:1bb9 — Set text color
//   Sets the foreground text color in a DC.

// FUN_1098_1c62 @ 1098:1c62 — Set background mode
//   Sets the background mix mode (transparent/opaque) for text.

// FUN_1098_1eca @ 1098:1eca — Set clip region
//   Large function (~30 lines). Sets a clipping region in a DC.
//   Used to restrict drawing to specific areas during partial redraws.

// FUN_1098_1fa3 @ 1098:1fa3 — Message loop (GetMessage/DispatchMessage)
//   Large function (~30 lines). The main message pump.
//   Loops calling GetMessage → TranslateMessage → DispatchMessage.
//   Also handles idle-time processing and WM_QUIT detection.


// ========================================================================
// SEGMENT 1080: Widget/Property Access Layer (47 functions)
// ========================================================================

// Small get/set functions for window and widget properties. Each
// function accesses a specific field in the widget data structure.
// The consistent pattern suggests a Borland OWL-like object model.

// FUN_1080_0000 @ 1080:0000 — Widget: constructor
//   Large function (~30 lines). Initializes widget base properties.

// FUN_1080_0035 @ 1080:0035 — Widget: destructor
//   Releases widget resources.

// FUN_1080_005c @ 1080:005c — Widget: get parent window
// FUN_1080_00c0 @ 1080:00c0 — Widget: set parent window
// FUN_1080_00f6 @ 1080:00f6 — Widget: get x position
// FUN_1080_0127 @ 1080:0127 — Widget: set x position
// FUN_1080_0150 @ 1080:0150 — Widget: get y position
// FUN_1080_0177 @ 1080:0177 — Widget: set y position
// FUN_1080_019e @ 1080:019e — Widget: get width
// FUN_1080_01d5 @ 1080:01d5 — Widget: set width

// FUN_1080_0347 @ 1080:0347 — Widget: get depth (z-order)
//   Returns the z-order/depth index of the widget.

// FUN_1080_03cc @ 1080:03cc — Widget: set depth (z-order)
// FUN_1080_0487 @ 1080:0487 — Widget: get visible flag
// FUN_1080_04e9 @ 1080:04e9 — Widget: set visible flag
// FUN_1080_0545 @ 1080:0545 — Widget: get enabled flag
// FUN_1080_05af @ 1080:05af — Widget: set enabled flag
// FUN_1080_05e7 @ 1080:05e7 — Widget: get clipped flag
// FUN_1080_0619 @ 1080:0619 — Widget: set clipped flag

// FUN_1080_065d @ 1080:065d — Widget: draw callback dispatch
//   Calls the segment-specific draw function. Used when the engine
//   needs to draw a widget by its type code.

// FUN_1080_06b7 @ 1080:06b7 — Widget: get title text
// FUN_1080_06fa @ 1080:06fa — Widget: set title text

// FUN_1080_07a6 @ 1080:07a6 — Widget: hit test
//   Large function (~25 lines). Tests if a point (x,y) is inside
//   the widget's bounding rectangle.

// FUN_1080_0815 @ 1080:0815 — Widget: get bounding rect
// FUN_1080_0856 @ 1080:0856 — Widget: set bounding rect
// FUN_1080_08c4 @ 1080:08c4 — Widget: draw (main render entry)
//   Large function (~50 lines). Main widget drawing function.
//   Sets up DC, applies clip region, calls draw callback,
//   and restores DC state.

// FUN_1080_097f @ 1080:097f — Widget: get font
// FUN_1080_0a15 @ 1080:0a15 — Widget: set font
// FUN_1080_0a79 @ 1080:0a79 — Widget: get text color
// FUN_1080_0b10 @ 1080:0b10 — Widget: draw text centered
//   Large function (~80 lines). Draws text centered within the
//   widget's bounding rectangle.

// FUN_1080_0cac @ 1080:0cac — Widget: get pen color
// FUN_1080_0d2e @ 1080:0d2e — Widget: set pen color
// FUN_1080_0d89 @ 1080:0d89 — Widget: get brush color
// FUN_1080_0dac @ 1080:0dac — Widget: set brush color

// FUN_1080_0eaf @ 1080:0eaf — Widget: draw line
//   Draws a line from (x1,y1) to (x2,y2) using the widget's pen.

// FUN_1080_0f2d @ 1080:0f2d — Widget: draw rectangle outline
// FUN_1080_0fba @ 1080:0fba — Widget: fill rectangle
// FUN_1080_0fff @ 1080:0fff — Widget: draw rounded rectangle
//   Large function (~25 lines). Draws a rectangle with rounded corners.

// FUN_1080_106e @ 1080:106e — Widget: draw ellipse
// FUN_1080_1117 @ 1080:1117 — Widget: invalidate (mark dirty)
// FUN_1080_118b @ 1080:118b — Widget: update (force repaint)

// FUN_1080_1525 @ 1080:1525 — Widget: get first child
//   Returns the first child widget in the child list.

// FUN_1080_15c9 @ 1080:15c9 — Widget: get next sibling
// FUN_1080_15f2 @ 1080:15f2 — Widget: add child
// FUN_1080_16ae @ 1080:16ae — Widget: remove child
// FUN_1080_1708 @ 1080:1708 — Widget: bring to front
// FUN_1080_1876 @ 1080:1876 — Widget: send to back
// FUN_1080_1b62 @ 1080:1b62 — Widget: find by point
//   Large function (~25 lines). Returns the topmost child widget
//   that contains the given point (for mouse hit testing).
