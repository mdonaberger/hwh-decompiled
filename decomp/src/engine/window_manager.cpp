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
 * NAMING PASS 2026-10-19 (wave 64, lane E) — evidence lines upgraded per
 * src/BCPP-STYLE.md §Naming. Sources: recomp/target/w64-rename-map.json,
 * recomp/PROGRESS.md ledger, recomp/target/w60-popup/FINDINGS.md, and the
 * HH16-native port recomp/crates/hwh-host/src/hh16_1080.rs (1:1). The
 * FUN_ id namespace is per-binary; every id in this file is HH16.EXE
 * (raw: decomp/hh16_raw.c) unless a note says otherwise. Laws that
 * overturned census glosses are flagged inline:
 *   - SEGMENT 1080 (HH16) is NOT a widget/property layer. The HH16 port
 *     proves it is three machines: (a) api-slot forwarders — each body
 *     guards one slot of the engine api object and lcalls it
 *     (slot +0x0c .. +0x78); (b) far-callback invokers (`lcall [bp+N]`
 *     through an argument pointer); (c) the rect-slot/popup registry
 *     (DGROUP 0x61e0..0x62d4, 8 rect slots, 20 popup slots) plus the
 *     LoadLibrary search drivers. The census "OWL-like widget get/set"
 *     model (and most of its per-entry labels) belongs to no HH16 body —
 *     retired. MAIN16's own segment 1080 is a different module (the
 *     dialog procs: RegistrationDlgProc etc., ledger rows 261-264); same
 *     seg number, different binary, different names.
 *   - SEGMENT 1030 is mixed: the window-class/WndProc trio the census
 *     named is real (ledger rows 201/203), but FUN_1030_0000..0f3e are a
 *     span/row record family (bodies read in hh16_raw.c:8069-8340) and
 *     FUN_1030_0ed2 is a text-rope offset getter (ledger row 202).
 *   - FUN_1098_015b's "advances animation frames" gloss is cover-doc
 *     embellishment per ledger row 205: the callback is the deferred
 *     rect-batch drain + palette-half reload.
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
// SEGMENT 1030: Window Creation, WndProc, and Span/Row Records
// (16 functions)
// ========================================================================

// SpanListDrain @ 1030:0000 (FUN_1030_0000) — walk a linked list from
//   +0x04, clearing each node's +0x17/+0x1b links and dispatching the
//   list object's +0x1c method per node [NAMED 2026-10-19; body at
//   hh16_raw.c:8069-8107]. (the old "Register window class" label was
//   wrong — the body wins; the map's span_unlink/span_alloc candidates
//   name this family.)

// SpanNodeCtor @ 1030:007a (FUN_1030_007a) — allocate 8 bytes
//   (FUN_1000_415e) and tag {method table far 0x1030:0x1fd5, dword 0}
//   [NAMED 2026-10-19; body at hh16_raw.c:8109-8136]. (the old "Create
//   main application window" label was wrong — the body wins.)

// SpanRowCtor @ 1030:03cb (FUN_1030_03cb) — allocate a 0x59-byte row;
//   format==0 fills the default text block at +0x0d..+0x18 (incl.
//   0xffff,0xffff,0xffff,0,9), else FUN_1000_480f sprintf-renders into
//   +0x0d; zeroes +0x04..+0x0b and +0x1c..+0x2c [NAMED 2026-10-19; body
//   at hh16_raw.c:8138-8196]. (the old "Window class initialization
//   helper" label was wrong — the body wins.)

// SpanRowCopy @ 1030:0557 (FUN_1030_0557) — same row ctor seeded from a
//   source record (text at src+0x1a, word +0x08 <- src+0x10, dword +0x20
//   <- src+0x40) [NAMED 2026-10-19; body at hh16_raw.c:8198-8235]. (the
//   old "Initialize window position/size" label was wrong — the body
//   wins.)

// SetSpanOwner @ 1030:081d (FUN_1030_081d) — two dword stores at
//   +0x12/+0x16 (map span_set_owner). (the old "Get system display
//   metrics" label was wrong — the body wins.)

// SpanInsertAfter @ 1030:084a (FUN_1030_084a) — doubly link at +0x08 /
//   +0x0c (map span_insert_after; body hh16_raw.c:8255-8286). (the old
//   "Set window title text" label was wrong — the body wins.)

// SpanUnlink @ 1030:08a7 (FUN_1030_08a7) — splice self out of the
//   +0x08/+0x0c list (map span_unlink; body hh16_raw.c:8288-8320). (the
//   old "Show/hide window" label was wrong — the body wins.)

// WindowMoveHandler @ 1030:0a34 (FUN_1030_0a34) — census role: WM_MOVE
//   handler, updates internal window position tracking (~60 lines).
//   (census-sourced name; the span-family law proven for 081d-094a makes
//   this reading doubtful — no body read this wave settles it.)
//   [VERIFY]

// SpanListFree @ 1030:094a (FUN_1030_094a) — free a whole span list
//   (map free_span_list). (the old "Window resize handler" label was
//   wrong — the body wins.)

// WindowClassCreate @ 1030:0be4 (FUN_1030_0be4) — main window class
//   "blt_db_window_class" (ledger row 201: wave-26 1:1 port in
//   win16shell_hh16.rs; census "full window creation pipeline" kept as
//   the role).

// RopeOffsetAt @ 1030:0ed2 (FUN_1030_0ed2) — text-rope offset getter:
//   obj+0x12 far-ptr null-check -> FUN_1068_138a + *(int*)(obj+0x16);
//   wave-23 1:1 (hh16_raw.c:8585-8601) — ledger row 202. (the old
//   "Double-buffer initialization / gFinal+gDressed" label was wrong —
//   the law wins.)

// SpanNextRefuse @ 1030:0f3e (FUN_1030_0f3e) — span walk helper that
//   refuses when there is no next (map fun_1030_0f3e_without_next_refuses).
//   (the old "Double-buffer cleanup" label was wrong — the map family
//   wins.) [VERIFY]

// WndProc @ 1030:1378 (FUN_1030_1378) — the main window procedure
//   (ledger row 203: wave-26 1:1 port, win16shell_hh16.rs; census WM_*
//   dispatch notes kept).

// CopyGFinalToWindow @ 1030:1e95 (FUN_1030_1e95) — binary's own trace
//   string "Copy_gFinal_To_Window" names it (naming law 2a).

// WmEraseBkgnd @ 1030:1ee7 (FUN_1030_1ee7) — returns TRUE; the scene is
//   double-buffered (census role).

// WmDestroy @ 1030:1f4f (FUN_1030_1f4f) — cleanup + PostQuitMessage(0)
//   (census role).


// ========================================================================
// SEGMENT 1098: Window Procedure & Message Handlers (78 functions)
// ========================================================================

// This segment contains the core window management logic. Functions here
// handle the Win16 message loop, window creation/destruction, painting,
// timer events, mouse/keyboard input, and dialog management.

// WndProcMain @ 1098:0000 (FUN_1098_0000) — main window procedure entry
//   (census role). [VERIFY]

// WindowInitData @ 1098:001f (FUN_1098_001f) — sets up window-private
//   data on WM_NCCREATE/WM_CREATE (census role). [VERIFY]

// WmCreate @ 1098:0066 (FUN_1098_0066) — creates child controls, sets up
//   double-buffering, initializes timers (census role). [VERIFY]

// WmPaint @ 1098:00e1 (FUN_1098_00e1) — BeginPaint/EndPaint wrapper with
//   the offscreen buffer blit (census role). [VERIFY]

// WmTimer @ 1098:015b (FUN_1098_015b) — WM_TIMER ~30fps animation tick
//   (ledger row 205). The body is the deferred rect-batch drain +
//   palette-half reload (pending count *param_1+4, -1 sentinel; 8-byte
//   rects hh16_raw.c:18554-18585; FUN_1120_1c90;
//   "Too_many_rects_in_one_time_slice" cap, hh16_raw.c:18534-18616). The
//   census's "advances animation frames / processes sprite movement"
//   gloss was embellishment — movement is the thing-VM (FUN_1020_1412).

// WmLButtonDown @ 1098:03ad (FUN_1098_03ad) — hit-testing against scene
//   objects, drag start, click events to the script engine (census
//   role). [VERIFY]

// WmLButtonUp @ 1098:047d (FUN_1098_047d) — ends drag, dispatches
//   mouse-up (census role). [VERIFY]

// WmRButtonDown @ 1098:0499 (FUN_1098_0499) — right-click / context menu
//   trigger (census role). [VERIFY]

// WmMouseMove @ 1098:04c9 (FUN_1098_04c9) — cursor position, drag
//   tracking (census role). [VERIFY]

// WmKeyDown @ 1098:04fb (FUN_1098_04fb) — keyboard for scene interaction
//   (census role). [VERIFY]

// WmChar @ 1098:055f (FUN_1098_055f) — character input (census role).
//   [VERIFY]

// WmSize @ 1098:05cf (FUN_1098_05cf) — resizes offscreen buffers (census
//   role). [VERIFY]

// WmCommand @ 1098:0646 (FUN_1098_0646) — menu/control notifications,
//   button clicks, scrollbar changes, dialog results (census role).
//   [VERIFY]

// WmVScroll @ 1098:06f9 (FUN_1098_06f9) — vertical scrollbar (census
//   role). [VERIFY]

// WmHScroll @ 1098:0740 (FUN_1098_0740) — horizontal scrollbar (census
//   role). [VERIFY]

// WmSysCommand @ 1098:0846 (FUN_1098_0846) — system menu commands
//   (census role). [VERIFY]

// WmActivate @ 1098:090d (FUN_1098_090d) — activation: pauses/resumes
//   animation and sound (census role). [VERIFY]

// WmEnable @ 1098:0a3c (FUN_1098_0a3c) — enable/disable state (census
//   role). [VERIFY]

// WmSetFocus @ 1098:0a79 (FUN_1098_0a79) — keyboard focus gained (census
//   role). [VERIFY]

// WmKillFocus @ 1098:0ae1 (FUN_1098_0ae1) — keyboard focus lost (census
//   role). [VERIFY]

// ButtonCreate @ 1098:0b24 (FUN_1098_0b24) — creates a BUTTON child
//   window in the scene area (census role; "BUTTON" string).

// ScrollbarCreate @ 1098:0b82 (FUN_1098_0b82) — creates a scrollbar
//   child window (census role; "scrollbar" string).

// ScrollbarSetRange @ 1098:0be7 (FUN_1098_0be7) — min/max range (census
//   role). [VERIFY]

// ScrollbarSetPos @ 1098:0c3f (FUN_1098_0c3f) — thumb position (census
//   role). [VERIFY]

// ScrollbarGetPos @ 1098:0c5b (FUN_1098_0c5b) — current thumb position
//   (census role). [VERIFY]

// ScrollbarShow @ 1098:0c79 (FUN_1098_0c79) — ShowScrollBar wrapper
//   (census role; consumed by the popup CREATE chain — w60-popup §2.4
//   cites 1098:0c79 inside HH16 1080:0de4). [VERIFY]

// ScrollbarEnableArrows @ 1098:0d9f (FUN_1098_0d9f) — enable/disable
//   arrows (census role). [VERIFY]

// WindowInvalidate @ 1098:0e11 (FUN_1098_0e11) — InvalidateRect wrapper
//   (census role). [VERIFY]

// RefreshWindow @ 1098:0e39 (FUN_1098_0e39) — BitBlt helper named by the
//   binary's own trace string "Refresh_Window" (naming law 2a); the
//   ledger row 215 says the render pass bounds its output through this.

// GetWindowDC @ 1098:0f54 (FUN_1098_0f54) — thin Win16 wrapper (census
//   role). [VERIFY]

// ReleaseDC @ 1098:0f74 (FUN_1098_0f74) — thin Win16 wrapper (census
//   role). [VERIFY]

// CreateCompatibleDC @ 1098:1060 (FUN_1098_1060) — memory DC for
//   offscreen rendering (census role). [VERIFY]

// CreateCompatibleBitmap @ 1098:10bd (FUN_1098_10bd) — compatible bitmap
//   (census role). References: "No room for animation record". [VERIFY]

// SelectObject @ 1098:1192 (FUN_1098_1192) — GDI object into a DC
//   (census role). [VERIFY]

// DeleteGdiObject @ 1098:11f8 (FUN_1098_11f8) — ~30-line GDI delete
//   (census role). [VERIFY]

// WindowSetText @ 1098:125e (FUN_1098_125e) — ~130-line text/title
//   setter (census role; w60-popup notes it as a "GetPopupId returned
//   invalid id" trace site, hh16_raw.c:19993). [VERIFY]

// DialogCreate @ 1098:14d0 (FUN_1098_14d0) — modal dialog from a dialog
//   resource (census role). [VERIFY]

// DlgItemGetText @ 1098:159d (FUN_1098_159d) — ~50-line text fetch
//   (census role). [VERIFY]

// DlgItemSetText @ 1098:16d0 (FUN_1098_16d0) — set control text (census
//   role). [VERIFY]

// DlgItemCheck @ 1098:170a (FUN_1098_170a) — check radio/checkbox state
//   (census role). [VERIFY]

// DlgItemIsChecked @ 1098:1744 (FUN_1098_1744) — ~50-line check-state
//   query (census role). [VERIFY]

// DlgItemEnable @ 1098:1798 (FUN_1098_1798) — enable/disable control
//   (census role). [VERIFY]

// DlgItemShow @ 1098:17ad (FUN_1098_17ad) — show/hide control (census
//   role). [VERIFY]

// DlgItemSetFocus @ 1098:17c2 (FUN_1098_17c2) — focus to a control
//   (census role). [VERIFY]

// DlgItemGetRect @ 1098:183d (FUN_1098_183d) — screen rect of a control
//   (census role). [VERIFY]

// DrawTextHelper @ 1098:19ce (FUN_1098_19ce) — formatted text into a DC
//   (census role). [VERIFY]

// FillRect @ 1098:1a01 (FUN_1098_1a01) — brush fill via FillRect (census
//   role). [VERIFY]

// FrameRect @ 1098:1a6e (FUN_1098_1a6e) — border around a rectangle
//   (census role). [VERIFY]

// GetTextExtent @ 1098:1ac5 (FUN_1098_1ac5) — text width/height (census
//   role). [VERIFY]

// SetTextColor @ 1098:1bb9 (FUN_1098_1bb9) — foreground text color
//   (census role). [VERIFY]

// SetBkMode @ 1098:1c62 (FUN_1098_1c62) — background mix mode (census
//   role). [VERIFY]

// SetClipRegion @ 1098:1eca (FUN_1098_1eca) — ~30-line clip region for
//   partial redraws (census role). [VERIFY]

// MessagePump @ 1098:1fa3 (FUN_1098_1fa3) — the main message pump:
//   GetMessage -> TranslateMessage -> DispatchMessage (ledger row 204:
//   wave-26 1:1 port, win16shell_hh16.rs; census role kept).


// ========================================================================
// SEGMENT 1080 (HH16): API-Slot Forwarders, Callback Invokers, and the
// Popup/Rect-Slot Registry (47 functions)
//
// (The law wins — see the file header. The census's "Widget/Property
// Access Layer (OWL-like object model)" header and its get/set labels
// belong to no HH16 body: the 1:1 HH16 port hh16_1080.rs shows slot
// forwarders over the engine api object, far-callback invokers, and the
// popup/rect-slot registry machinery. MAIN16's segment 1080 is a
// different module with dialog procs — same seg number, different
// binary. Several bodies (08c4/0815/0856/097f/0b10 and the 0cac/16ae/
// 1708 family) are byte-identical twins shared with UNLOCK.EXE at the
// same offsets (wave-31 ALIAS notes, hh16_1080.rs) — DGROUP immediates
// differ by the +0x918 band.)
// ========================================================================

// ObjSlotCall0c @ 1080:0000 (FUN_1080_0000) — arg-object slot +0x0c
//   call, default al=1 (hh16_1080.rs:571). (the old "Widget: constructor"
//   label was wrong — the law wins.)

// ObjSlotCall10 @ 1080:0035 (FUN_1080_0035) — arg-object slot +0x10
//   call, void (hh16_1080.rs:582). (the old "Widget: destructor" label
//   was wrong — the law wins.)

// ApiSlotCall14 @ 1080:005c (FUN_1080_005c) — api slot +0x14 with a
//   dword arg -> dx:ax; fires the deferred null-engine-api call first
//   (hh16_1080.rs:591). (the old "Widget: get parent window" label was
//   wrong — the law wins.)

// ApiSlotCall18 @ 1080:00c0 (FUN_1080_00c0) — slot +0x18, (word, word,
//   dword), void (hh16_1080.rs:612). (the old "Widget: set parent
//   window" label was wrong — the law wins.)

// ApiSlotCall1c @ 1080:00f6 (FUN_1080_00f6) — double guard (api struct
//   ptr and slot +0x1c), void (hh16_1080.rs:620). (the old "Widget: get
//   x position" label was wrong — the law wins.)

// ApiSlotCall20 @ 1080:0127 (FUN_1080_0127) — slot +0x20, void
//   (hh16_1080.rs:628). (the old "Widget: set x position" label was
//   wrong — the law wins.)

// ObjSlotCall24 @ 1080:0150 (FUN_1080_0150) — arg-object slot +0x24,
//   void (hh16_1080.rs:635). (the old "Widget: get y position" label was
//   wrong — the law wins.)

// ObjSlotCall28 @ 1080:0177 (FUN_1080_0177) — arg-object slot +0x28,
//   void (hh16_1080.rs:643). (the old "Widget: set y position" label was
//   wrong — the law wins.)

// ApiSlotGet2c @ 1080:019e (FUN_1080_019e) — slot +0x2c, al, default 0
//   (hh16_1080.rs:651). (the old "Widget: get width" label was wrong —
//   the law wins.)

// ApiSlotGet30 @ 1080:01d5 (FUN_1080_01d5) — slot +0x30, al, default 1
//   (hh16_1080.rs:660). (the old "Widget: set width" label was wrong —
//   the law wins.)

// ApiSlotCall48 @ 1080:0347 (FUN_1080_0347) — slot +0x48, four words
//   (hh16_1080.rs:736). (the old "Widget: get depth (z-order)" label was
//   wrong — the law wins.)

// ApiDeferredCall @ 1080:03cc (FUN_1080_03cc) — the deferred-call
//   registrar: null engine api -> set the flag byte and park the dword
//   at DGROUP 0x6164; else dispatch slot +0x50 (hh16_1080.rs:762).
//   (the old "Widget: set depth (z-order)" label was wrong — the law
//   wins.)

// ApiSlotCall5c @ 1080:0487 (FUN_1080_0487) — slot +0x5c, one word
//   (hh16_1080.rs:798). (the old "Widget: get visible flag" label was
//   wrong — the law wins.)

// ApiSlotCall64 @ 1080:04e9 (FUN_1080_04e9) — slot +0x64, void
//   (hh16_1080.rs:814). (the old "Widget: set visible flag" label was
//   wrong — the law wins.)

// ApiSlotCall6c @ 1080:0545 (FUN_1080_0545) — slot +0x6c, dword
//   (hh16_1080.rs:829). (the old "Widget: get enabled flag" label was
//   wrong — the law wins.)

// ApiSlotCall74 @ 1080:05af (FUN_1080_05af) — slot +0x74, four words,
//   void (hh16_1080.rs:847). (the old "Widget: set enabled flag" label
//   was wrong — the law wins.)

// ApiSlotCall78 @ 1080:05e7 (FUN_1080_05e7) — slot +0x78, two words,
//   void (hh16_1080.rs:855; map popup_defer_1080_05e7 is this same
//   HH16-native reading). (the old "Widget: get clipped flag" label was
//   wrong — the law wins.)

// CallbackInvokeWord @ 1080:0619 (FUN_1080_0619) — far-callback invoker:
//   `lcall [bp+N]` with one word (hh16_1080.rs:867; consumed by the
//   1038 dispatch helpers Invoke/FUN_1038_0066). (the old "Widget: set
//   clipped flag" label was wrong — the law wins.)

// CallbackInvoke0 @ 1080:065d (FUN_1080_065d) — far-callback invoker,
//   no args (hh16_1080.rs:882). (the census "Widget: draw callback
//   dispatch" role survives as this same reading.)

// CallbackInvokeBlocks @ 1080:06b7 (FUN_1080_06b7) — far(dword, blk8,
//   blk8, word) with the two 1000:4831 register-arg probes before the
//   call (hh16_1080.rs:909; map gport_draw_06b7/probe_block_4831). (the
//   old "Widget: get title text" label was wrong — the law wins.)

// CallbackInvoke4W @ 1080:06fa (FUN_1080_06fa) — far-callback invoker,
//   four words (hh16_1080.rs:929). (the old "Widget: set title text"
//   label was wrong — the law wins.)

// SpecEntryRegister @ 1080:07a6 (FUN_1080_07a6) — register an {off, seg}
//   value as a 6-byte spec entry unless any live entry probes busy or
//   the table is full (20) (hh16_1080.rs:962). (the old "Widget: hit
//   test" label was wrong — the law wins.)

// SpecScanPumped @ 1080:0a15 (FUN_1080_0a15) — pump-paced scan for the
//   first spec index whose 10a0:1609 probe misses (-1 sentinel);
//   returns di (0 = the never-succeeded path's uninitialized register,
//   header law note) (hh16_1080.rs:1022). (the old "Widget: set font"
//   label was wrong — the law wins.)

// SpecScanBare @ 1080:0a79 (FUN_1080_0a79) — the same scan without the
//   pumps, probe 10a0:163e, keeping the last -1 in di (hh16_1080.rs:1047).
//   (the old "Widget: get text color" label was wrong — the law wins.)

// ExtensionString @ 1080:0815 (FUN_1080_0815) — extension word ->
//   ".dll" / ".rf" / "" (hh16_1080.rs header; LoadLibrary search
//   family; UNLOCK-shared body). (the old "Widget: get bounding rect"
//   label was wrong — the law wins.)

// Dos83Clamp @ 1080:0856 (FUN_1080_0856) — 8.3 clamp+append
//   (hh16_1080.rs header; UNLOCK-shared body; map build_candidate).
//   (the old "Widget: set bounding rect" label was wrong — the law
//   wins.)

// SpecCandidateProbe @ 1080:08c4 (FUN_1080_08c4) — candidate render +
//   probe: (path, spec, index, token|None, w12, w14) -> probe word
//   (hh16_1080.rs:300; body owned by the unlock_loader module — the
//   HH16/UNLOCK same-offset twin). (the old "Widget: draw (main render
//   entry)" label was wrong — the law wins.)

// SpecProbeNoToken @ 1080:097f (FUN_1080_097f) — NULL-token probe shape
//   (hh16_1080.rs:314; UNLOCK-shared; map path_spec_count). (the old
//   "Widget: get font" label was wrong — the law wins.)

// LoadLibraryDriver @ 1080:0b10 (FUN_1080_0b10) — the LoadLibrary search
//   driver (hh16_1080.rs header:24; UNLOCK-shared body). (the old
//   "Widget: draw text centered" label was wrong — the law wins.)

// PromptSpecWalk @ 1080:0cac (FUN_1080_0cac) — registers the popup-mode
//   cell (ds:0x61e0) then walks spec indices 1.. rendering the
//   "Alternate Directory" prompt (10c0:0b96), piping through
//   10a8:004f + 1050:1dc7 (hh16_1080.rs:1122; wave-31 HH16/UNLOCK
//   byte-twin, DGROUP +0x918 band). (the old "Widget: get pen color"
//   label was wrong — the law wins.)

// PopupReset @ 1080:0d2e (FUN_1080_0d2e) — mode word 0x61e0 = 3 (the
//   reset posture), HH16 10c0:097f reset, spec walk (w60-popup §2.4;
//   hh16_1080.rs:1159). (the old "Widget: set pen color" label was
//   wrong — the law wins.)

// AnnounceForward @ 1080:0d89 (FUN_1080_0d89) — 1020:0c15 forwarder
//   (hh16_1080.rs:1182; Paint in the scene lane). (the old "Widget: get
//   brush color" label was wrong — the law wins.)

// PopupAnnounce @ 1080:0dac (FUN_1080_0dac) — 10c0:0582 renders the
//   popup name for the id, then 0d89 hands it to 1020:0c15
//   (w60-popup §2.4; hh16_1080.rs:1190). (the old "Widget: set brush
//   color" label was wrong — the law wins.)

// DisposeGamePopup @ 1080:0eaf (FUN_1080_0eaf) — close the popup with
//   this id: validate via 10c0:053c, trace-and-bail on an invalid id
//   (binary's own strings "DisposeGamePopup" and "GetPopupId returned
//   invalid id" — naming law 2a), else announce + 10c0:04d7 + clear the
//   slot (w60-popup §2.4; hh16_1080.rs:1254). (the old "Widget: draw
//   line" label was wrong — the law wins.)

// PopupCloseAll @ 1080:0f2d (FUN_1080_0f2d) — close every live popup
//   through 0eaf (w60-popup §2.4; hh16_1080.rs:1274). (the old "Widget:
//   fill rectangle" label was wrong — the law wins.)

// PopupFlush @ 1080:0fba (FUN_1080_0fba) — drive 10c0:06eb over every
//   live popup (w60-popup §2.4; hh16_1080.rs:1296; map popup_06eb/
//   flush_1080_0fba). (the old "Widget: draw rounded rectangle" label
//   was wrong — the law wins.)

// PopupShowAll @ 1080:0fff (FUN_1080_0fff) — 1090:0000 begin / 10c0:05af
//   (SHOW) per live popup / 1090:003a end (w60-popup §2.4;
//   hh16_1080.rs:1306). (the old "Widget: draw ellipse" label was wrong
//   — the law wins.)

// PopupMove @ 1080:106e (FUN_1080_106e) — move popup target: 10c0:0560
//   delta + 06fa (w60-popup §2.4). (the old "Widget: invalidate (mark
//   dirty)" label was wrong — the law wins.)

// SlotMarker @ 1080:1117 (FUN_1080_1117) — no-op body (prologue + stack
//   check only); the (slot, word) marker calls land in the host seam
//   (hh16_1080.rs:1362, marker_1117: 1 on show paths, 0xffff on
//   hide/clear). (the census "Widget: invalidate" role is retired.)

// SlotObjectClear @ 1080:118b (FUN_1080_118b) — clear the rect slot's
//   object ptr (0x6286/0x6288); fire the marker with 0xffff when the
//   slot was active (hh16_1080.rs:1396). (the old "Widget: update
//   (force repaint)" label was wrong — the law wins.)

// SlotDispose @ 1080:1525 (FUN_1080_1525) — blit-out and free slot:
//   1138:0000(0x10e0, 0x150f), guard slot, size via 1138:030b, credit
//   the DGROUP:0x10 accumulator, vt[0](obj, 3) raise, clear the slot
//   (hh16_1080.rs:1555). (the old "Widget: get first child" label was
//   wrong — the law wins.)

// SlotDisposeAll @ 1080:15c9 (FUN_1080_15c9) — 1525 over all 8 slots
//   (hh16_1080.rs:1579). (the old "Widget: get next sibling" label was
//   wrong — the law wins.)

// SlotRouteAll @ 1080:15f2 (FUN_1080_15f2) — 1876 over all 8 slots (far
//   call via fixup even though same-segment) (hh16_1080.rs:1587). (the
//   old "Widget: add child" label was wrong — the law wins.)

// SlotShow @ 1080:16ae (FUN_1080_16ae) — show: vt+0x5c, set active, fire
//   the 1117 marker(1) (hh16_1080.rs:1618; wave-31 HH16/UNLOCK
//   byte-twin). (the old "Widget: remove child" label was wrong — the
//   law wins.)

// SlotHide @ 1080:1708 (FUN_1080_1708) — hide: vt+0x60, clear active,
//   marker(0xffff) (hh16_1080.rs:1641; wave-31 byte-twin). (the old
//   "Widget: bring to front" label was wrong — the law wins.)

// SlotRoute @ 1080:1876 (FUN_1080_1876) — route by flag_c: 1 -> show
//   (16ae), 0 -> hide (1708); only for live, unflagged slots
//   (hh16_1080.rs:1709). (the old "Widget: send to back" label was wrong
//   — the law wins.)

// SlotVt20 @ 1080:1b62 (FUN_1080_1b62) — vt+0x20(obj, dword, word,
//   word) for a live slot (hh16_1080.rs:1838). (the old "Widget: find by
//   point" label was wrong — the law wins.)
